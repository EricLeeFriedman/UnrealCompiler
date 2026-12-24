#!/usr/bin/env python3
"""Random programs with Windows' own exceptions (__try, __except, __finally), through our backend and LLVM, compared.

    seh_fuzz.py UCC_BACKEND UCC_OBJRUN [--seeds A B] [--seconds N] [-j N] [--clang clang] [--work DIR]
                [--ucc-frontend EXE] [--backends ours-opt,ours,ours-on-O2]

A program is functions of nested __try blocks: filters that look at the exception and change variables of the function they
are in, that take the exception, pass it on, or let the program go on where it was raised; __finally blocks that run after a
return, a __leave, a break, or an exception; exceptions raised in handlers; functions between them that have C++ objects to
destroy or a C++ try; hardware exceptions in a function that is called; C++ exceptions that pass through. What happens is
printed in order, with the variables. How programs are compared is wide_fuzz.py's.
"""

import argparse
import concurrent.futures
import os
import random
import shutil
import sys
import time

import wide_fuzz

HEAD = """extern "C" int printf(const char*, ...);
extern "C" void RaiseException(unsigned long, unsigned long, unsigned long, const unsigned long long*);
extern "C" unsigned long _exception_code();
extern "C" void* _exception_info();
extern "C" int _abnormal_termination();
struct Record { unsigned code, flags; Record* next; void* at; unsigned count; unsigned long long words[15]; };
struct Pointers { Record* record; void* context; };
static int budget = 150;
static unsigned total = 1;
int* volatile nowhere;
__declspec(noinline) static void t(int where, int x) { total = total * 31 + (unsigned)x; if (budget-- > 0) printf("%d:%d\\n", where, x); }
__declspec(noinline) static int filter(int where, int answer, unsigned code, Pointers* p) {
  // (Only what RaiseException raised can go on.)
  if (answer < 0 && (code >> 28 != 0xE || code == 0xE06D7363u)) answer = 1;
  t(where, (int)(code & 0xFFFF) + (p->record->code == code) + (code >> 28 == 0xE && code != 0xE06D7363u ? (int)p->record->words[0] : 0));
  return answer;
}
struct D { int v; D(int x) : v(x) { t(1, v); } ~D() { t(2, v); } };
__declspec(noinline) static int raise(int k) {
  if (budget < 0) return k;
  unsigned long long word = (unsigned)k % 1000;
  switch (((unsigned)k + total) % 7) {
  case 0: case 1: RaiseException(0xE0000000u | ((unsigned)k % 5), 0, 1, &word); return k + 3;
  case 2: *nowhere = k; return k;
  case 3: throw k;
  default: return k + 1;
  }
}
"""


class Program:
    def __init__(self, seed):
        self.r, self.count, self.functions = random.Random(seed), 0, []

    def place(self):
        self.count += 1
        return self.count + 10

    def number(self, depth=2):
        r = self.r
        if depth == 0 or r.random() < .4:
            return r.choice(self.names + [str(r.randrange(100))])
        return f"({self.number(depth - 1)} {r.choice('+-*^&|')} {self.number(depth - 1)})"

    def call(self):
        r = self.r
        if self.functions and r.random() < .4:
            name, count = r.choice(self.functions[-3:])
            return f"{name}({', '.join(self.number(1) for _ in range(count))})"
        return f"raise({self.number(1)})"

    def block(self, depth, inside):
        return "{ " + " ".join(self.statement(depth, inside) for _ in range(self.r.randint(1, 4))) + " }"

    def statement(self, depth, inside):
        """`inside`: what may leave from here: "try", "loop", "function"."""
        r, k = self.r, self.r.random()
        writable = [n for n in self.names if n not in self.fixed]
        if k < .2 or (depth == 0 and k < .45):
            return f"{r.choice(writable)} {r.choice(('=', '+=', '^=', '-='))} {self.number()};"
        if k < .45:
            return f"{r.choice(writable)} {r.choice(('=', '+='))} {self.call()};"
        if k < .55:
            return f"t({self.place()}, {self.number()});"
        if k < .65 and inside:
            leave = r.choice(sorted(inside))
            leave = {"try": "__leave;", "loop": r.choice(("break;", "continue;")), "function": f"return {self.number()};"}[leave]
            return f"if ({self.number()} & {r.choice((1, 2, 4, 6))}) {leave}"
        if depth == 0:
            return f"{r.choice(writable)} += {self.call()};"
        if k < .75:
            return f"if ({self.number()} & {r.choice((1, 2, 3))}) {self.block(depth - 1, inside)}" + (f" else {self.block(depth - 1, inside)}" if r.random() < .4 else "")
        if k < .82:
            self.count += 1
            i = f"i{self.count}"
            self.names.append(i)
            self.fixed.add(i)
            body = self.block(depth - 1, inside | {"loop"})
            self.names.remove(i)
            return f"for (int {i} = 0; {i} < {r.choice((1, 2, 3))}; {i}++) {body}"
        body = self.block(depth - 1, inside | {"try"})
        if r.random() < .4:
            # (Nothing leaves a __finally block but by its end: what that means while an exception passes is Windows' own affair.)
            return f"__try {body} __finally {{ t({self.place()}, _abnormal_termination() != 0); {r.choice(writable)} += {self.number()}; {self.finish()} t({self.place()}, {self.number()}); }}"
        answer = r.choice(("1", "1", "0", "-1", f"({self.number(1)} & 1)", f"({self.number(1)} & 3) - 1 > 0 ? 1 : 0"))
        test = f"filter({self.place()}, {answer}, _exception_code(), (Pointers*)_exception_info())"
        if r.random() < .3:
            test = f"({r.choice(writable)} += {self.number(1)}, {test})"
        handler = self.block(depth - 1, inside)
        code = f"t({self.place()}, (int)(_exception_code() & 0xFFFF));" if r.random() < .6 else ""
        return f"__try {body} __except ({test}) {{ {code} {handler[1:]}"

    def finish(self):
        """Something for a __finally block: a loop, or a __try of its own."""
        r = self.r
        writable = [n for n in self.names if n not in self.fixed]
        if r.random() < .3:
            return f"for (int k = 0; k < 2; k++) {r.choice(writable)} += k * {self.number(1)};"
        return ""

    def function(self, number):
        r = self.r
        arguments = [f"a{i}" for i in range(r.randint(1, 5))]
        self.names, self.fixed = arguments + ["x", "y"], set()
        kind = r.random()
        if kind < .7:
            body = " ".join(self.statement(3, {"function"}) for _ in range(r.randint(1, 4)))
            body = f"int x = {r.randrange(50)}, y = a0; __try {{ {body} }} __finally {{ t({self.place()}, x + y); }}" if r.random() < .15 else f"int x = {r.randrange(50)}, y = a0; {body}"
        elif kind < .85:
            body = f"int x = a0, y = 3; D d(x); x += {self.call()}; {{ D e({self.number()}); y += {self.call()}; }}"
        else:
            body = f"int x = a0, y = 3; try {{ D d(y); x += {self.call()}; y += {self.call()}; }} catch (int e) {{ y += e; t({self.place()}, y); x += {self.call()}; }}"
        text = f"{r.choice(('__declspec(noinline) ', '', ''))}static int f{number}({', '.join('int ' + a for a in arguments)}) {{ {body} t({self.place()}, x); return x + y{''.join(' + ' + a for a in arguments)}; }}\n"
        self.functions.append((f"f{number}", len(arguments)))
        return text

    def text(self):
        text = HEAD + "".join(self.function(k) for k in range(self.r.randint(2, 7)))
        calls = ""
        for name, count in self.functions:
            for _ in range(3):
                passed = ", ".join(str(self.r.randrange(-20, 100)) for _ in range(count))
                calls += f"  budget = 150; __try {{ t(3, {name}({passed})); }} __except (filter(4, 1, _exception_code(), (Pointers*)_exception_info())) {{ t(5, 0); }}\n"
        return text + "int main() {\n" + calls + '  printf("%u\\n", total);\n  return 0;\n}\n'


def check(args, seed):
    folder = os.path.join(args.work, str(seed))
    verdict = wide_fuzz.compare(args, folder, Program(seed).text(), args.backends.split(","), ["clang"] + (["ucc"] if args.ucc_frontend else []), wraps=True)
    if verdict[0] == "same":
        shutil.rmtree(folder, ignore_errors=True)
    return verdict


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("backend")
    p.add_argument("objrun")
    p.add_argument("--seeds", type=int, nargs=2, default=(1, 1001), metavar=("A", "B"))
    p.add_argument("--seconds", type=float, default=0, help="go on past B for so long")
    p.add_argument("-j", type=int, default=os.cpu_count())
    p.add_argument("--clang", default="clang")
    p.add_argument("--ucc-frontend")
    p.add_argument("--backends", default="ours-opt,ours,ours-on-O2")
    p.add_argument("--work", default="seh-fuzz-work")
    args = p.parse_args()
    args.opt_flags = []
    wide_fuzz.prepare(args)
    counts, seed, end, deadline = {}, args.seeds[0], args.seeds[1], time.monotonic() + args.seconds
    with concurrent.futures.ThreadPoolExecutor(args.j) as pool:
        while seed < end or time.monotonic() < deadline:
            some = range(seed, seed + 8 * args.j if args.seconds else min(end, seed + 8 * args.j))
            for s, (verdict, why, frontend, backend) in zip(some, pool.map(lambda s: check(args, s), some)):
                counts[verdict] = counts.get(verdict, 0) + 1
                if verdict != "same":
                    print(f"seed {s}: {verdict}: {frontend} {backend}: {why}".rstrip(), flush=True)
            seed = some.stop
    print(f"seeds {args.seeds[0]} to {seed - 1}: " + ", ".join(f"{n} {v}" for v, n in sorted(counts.items())))
    return 1 if counts.get("different") or counts.get("not compiled") else 0


if __name__ == "__main__":
    sys.exit(main())
