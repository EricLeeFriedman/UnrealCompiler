#!/usr/bin/env python3
"""Random C++ programs that throw, through our backend and LLVM, compared (docs/backend-testing.md).

    python3 tests/backend/eh_fuzz.py <ucc-backend> <ucc-objrun> --work <dir> [--clang <clang 20>] [--seeds FROM TO] [--optimize] [-j N]

A program is made from its seed: functions of nested try blocks, handlers by type, objects with
destructors, loops left from inside handlers, exceptions thrown again and calls that throw through
several frames. Each prints a running checksum of everything that happens in order, so a clean-up
that is missed, repeated or out of order shows, and so does a variable with a wrong value.

clang writes a module for x86_64-pc-windows-msvc, at -O0 and at -O2; our backend compiles both, and
ucc-objrun must print the same for them as for LLVM's object. The reference is made at -O0: at -O2
LLVM 20 gives some variables used by nested handlers an older value. A program that differs while LLVM's
-O2 object differs from the reference too is not counted against us.

A program that differs, or that our backend does not compile, stays in <work>/<seed>. Exit status 1 if
there is one.
"""
import argparse
import concurrent.futures
import os
import re
import random
import shutil
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SYSROOT = os.path.join(REPO, "tests", "conformance", "sysroot", "include")
TARGET = "--target=x86_64-pc-windows-msvc"

HEAD = '''#include <stdio.h>
static int budget = 400; static unsigned trace = 1; static int depth;
static void t(int x) { trace = trace * 31 + (unsigned)x; if (trace % 7 == 0) printf("%u ", trace % 1000); }
struct A { int v; A(int x) : v(x) {} virtual ~A() {} };
struct B1 : A { double d; B1(int x) : A(x), d(x * 0.5) {} };
struct Big { long long a[5]; Big(int x) { for (int i = 0; i < 5; i++) a[i] = x + i; } Big(const Big& o) { for (int i = 0; i < 5; i++) a[i] = o.a[i] + 1; t(3); } ~Big() { t((int)a[2]); } };
struct D { int v; D(int x) : v(x) { t(v); } ~D() { t(-v); } };
__declspec(noinline) static int thrower(int k) {
  if (--budget < 0) return k;
  switch ((unsigned)(k + (int)trace) % 9) { case 0: throw k; case 1: throw (double)k; case 2: throw A(k); case 3: throw B1(k); case 4: throw Big(k); case 5: throw "text"; default: return k + 1; }
}
'''
MAIN = '''int main() {
  for (int i = 0; i < 12; i++) {
    budget = 60;
    try { t(LAST(i, 7 - i, i * 1.25)); }
    catch (int e) { t(e); } catch (double e) { t((int)e); } catch (A& e) { t(e.v); } catch (Big& e) { t((int)e.a[0]); } catch (...) { t(77); }
    printf("| %d %u\\n", i, trace);
  }
  return depth;
}'''

# A handler's type, and what it reads of the exception.
HANDLERS = (
    ("int", "{}"), ("double", "(int){}"), ("A&", "{}.v"), ("const B1&", "{0}.v + (int){0}.d"),
    ("Big", "(int){}.a[3]"), ("Big&", "(int){}.a[4]"), ("const char*", "{}[1]"),
)


class Program:
    """The C++ text of one seed."""

    def __init__(self, seed):
        self.r = random.Random(seed)
        self.names = 0
        self.functions = 0  # those that may be called: the ones before
        count = self.r.randint(2, 5)
        out = [HEAD]
        for f in range(count):
            body = self.block(["a", "b", "c"], 0, False, False)
            out.append(f"__declspec(noinline) static int f{f}(int a, int b, double x) {{\n"
                       "  struct Q { Q() { depth++; } ~Q() { depth--; } } q; int c = a ^ b; double y = x + a; if (--budget < 0) return c;\n"
                       f"  {body}\n  t((int)y); t(c); return a + b + (int)x;\n}}")
            self.functions = f + 1
        out.append(MAIN.replace("LAST", f"f{count - 1}"))
        self.text = "\n".join(out)

    def name(self, prefix):
        self.names += 1
        return f"{prefix}{self.names}"

    def value(self, ints):
        r, kind, v = self.r, self.r.random(), self.r.choice(ints)
        if kind < .35:
            return f"thrower({v} + {r.randint(0, 20)})"
        if kind < .7 and self.functions:
            return f"(depth < 12 ? f{r.randrange(self.functions)}({v}, {r.choice(ints)}, {r.randint(1, 9)}.5) : 1)"
        return f"({v} * {r.randint(1, 5)} + {r.randint(0, 9)})"

    def block(self, ints, level, in_loop, in_handler):
        """Statements; `ints` are the variables in scope."""
        r, out, ints = self.r, [], list(ints)
        inner = lambda more=(), loop=in_loop, handler=in_handler: self.block(ints + list(more), level + 1, loop, handler)
        for _ in range(r.randint(1, 4)):
            kind = r.random()
            if kind < .12:
                x = self.name("v")
                out.append(f"int {x} = {self.value(ints)};")
                ints.append(x)
            elif kind < .22:
                out.append(f"D {self.name('o')}({self.value(ints)});")
            elif kind < .27:
                x = self.name("b")
                out.append(f"Big {x}({r.choice(ints)}); t((int){x}.a[1]);")
            elif kind < .33:
                out.append(f"{r.choice(['x', 'y'])} += {self.value(ints)};")
            elif kind < .50:
                out.append(f"{r.choice(ints)} = {self.value(ints)};")
            elif kind < .58:
                out.append(f"t({r.choice(ints)});")
            elif kind < .66 and level < 4:
                out.append(f"if ({r.choice(ints)} % {r.randint(2, 4)}) {{ {inner()} }} else {{ {inner()} }}")
            elif kind < .73 and level < 4:
                x = self.name("i")
                out.append(f"for (int {x} = 0; {x} < {r.randint(2, 4)}; {x}++) {{ {inner(loop=True)} t({x}); }}")
            elif kind < .76 and in_loop:
                out.append(f"if ({r.choice(ints)} % 3 == 0) {r.choice(['break', 'continue'])};")
            elif kind < .79 and in_handler:
                out.append(f"if ({r.choice(ints)} % 3 == 1) throw;")
            elif kind < .81:
                out.append(f"if ({r.choice(ints)} % 5 == 1) return {self.value(ints)};")
            elif level < 4:
                handlers = []
                for declared, use in r.sample(HANDLERS, r.randint(0, 3)):
                    e, y = self.name("e"), self.name("v")
                    handlers.append(f"catch ({declared} {e}) {{ int {y} = {use.format(e)}; t({y}); {inner([y], handler=True)} }}")
                if not handlers or r.random() < .4:
                    handlers.append(f"catch (...) {{ {inner(handler=True)} }}")
                out.append(f"try {{ {inner()} }} {' '.join(handlers)}")
        return "\n  ".join(out)


def run(*command, timeout=60):
    try:
        return subprocess.run(command, capture_output=True, text=True, errors="replace", timeout=timeout)
    except subprocess.TimeoutExpired:
        return subprocess.CompletedProcess(command, "timeout", "", "")


def is_broken(module):
    """Whether LLVM's own module has a call that unwinds to a block with something before its pad, which LLVM's verifier refuses
    (LLVM 20's -O2 moves a truncation there now and then, and its code generator may then never end)."""
    with open(module, encoding="utf-8") as f:
        for function in re.findall(r"^define .*?^}$", f.read(), re.M | re.S):
            blocks = dict(re.findall(r"^([-\w.$]+):[^\n]*\n(?:  %[-\w.$]+ = phi [^\n]*\n)*([^\n]*)", function, re.M))
            if any(not re.search(r"= (cleanuppad|catchswitch|catchpad) ", blocks.get(to, "")) for to in re.findall(r"unwind label %([-\w.$]+)", function)):
                return True
    return False


def check(args, seed):
    """Why the seed's program fails, or None."""
    folder = os.path.join(args.work, str(seed))
    os.makedirs(folder, exist_ok=True)
    source, reference = os.path.join(folder, "a.cpp"), os.path.join(folder, "llvm.obj")
    with open(source, "w", encoding="utf-8") as f:
        f.write(Program(seed).text)
    expected = None
    for level in ("-O0", "-O2"):
        module, ours = os.path.join(folder, f"a{level}.ll"), os.path.join(folder, f"ours{level}.obj")
        r = run(args.clang, TARGET, "-nostdinc", "-isystem", SYSROOT, "-isystem", SYSROOT + "_cxx", "-w", level, "-Xclang", "-disable-O0-optnone", "-S", "-emit-llvm",
                "-std=c++20", "-fexceptions", "-fcxx-exceptions", "-fms-extensions", source, "-o", module)
        if r.returncode != 0:
            return f"clang: {r.stderr[:500]}"
        if expected is None:
            r = run(args.clang, TARGET, "-c", level, "-w", "-x", "ir", module, "-o", reference)
            if r.returncode != 0:
                return f"clang: {r.stderr[:500]}"
            expected = run(args.objrun, reference)
        r = run(args.backend, "compile", *(["--opt", "--opt-check"] if args.optimize else []), module, "-o", ours)
        if r.returncode != 0:
            if level == "-O2" and is_broken(module):
                break
            return f"{level}: not compiled: {r.stderr[:500]}"
        r = run(args.objrun, ours)
        if (r.returncode, r.stdout) != (expected.returncode, expected.stdout):
            # (Where LLVM's own levels disagree there is nothing to compare with.)
            other = os.path.join(folder, "llvm-O2.obj")
            run(args.clang, TARGET, "-c", "-O2", "-w", "-x", "ir", module, "-o", other)
            again = run(args.objrun, other)
            if (again.returncode, again.stdout) != (expected.returncode, expected.stdout):
                break
            return f"{level}: exit status {r.returncode}, LLVM's {expected.returncode}, or other output. {r.stderr[:300]}"
    shutil.rmtree(folder)
    return None


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("backend")
    p.add_argument("objrun")
    p.add_argument("--clang", default="clang")
    p.add_argument("--work", required=True)
    p.add_argument("--seeds", nargs=2, type=int, default=(1, 101), metavar=("FROM", "TO"))
    p.add_argument("--optimize", action="store_true", help="our backend with its optimizer")
    p.add_argument("-j", type=int, default=os.cpu_count())
    args = p.parse_args()
    args.backend, args.objrun = os.path.abspath(args.backend), os.path.abspath(args.objrun)
    seeds, failed = range(*args.seeds), 0
    with concurrent.futures.ThreadPoolExecutor(args.j) as pool:
        for seed, why in zip(seeds, pool.map(lambda s: check(args, s), seeds)):
            if why:
                failed += 1
                print(f"seed {seed}: {why}")
    print(f"{len(seeds) - failed} of {len(seeds)} programs the same")
    return 1 if failed or not seeds else 0


if __name__ == "__main__":
    sys.exit(main())
