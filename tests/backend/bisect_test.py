#!/usr/bin/env python3
r"""Tests of the module splitter and the bisector (tools/backend, docs/backend-bisect.md).

    python3 tests/backend/bisect_test.py <work folder> [--clang <clang>]
    python3 tests/backend/bisect_test.py <work folder> --cases tests/ir/cases [--only <text>]

The first form is the test build.py runs. The text checks of the splitter need nothing. The rest
needs a clang that can link a program here, and says SKIPPED without one: a three-module C program
is built by a reference backend (clang -O2) and by a backend with one wrong instruction planted in
one function (planted_backend.py), and the bisector must name that module and that function.

The second form splits every recorded module of tests/ir/cases in half and checks that the two
halves, compiled at each mix of -O0 and -O2, link and return what the whole module returns. It is
for Linux (the modules are retargeted to the host, as tools/ir/gen_ir_cases.py does).
"""
import argparse
import os
import shutil
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(REPO, "tools", "backend"))
sys.path.insert(0, os.path.join(REPO, "tools", "ir"))
import bisect_backends  # noqa: E402
import split_module  # noqa: E402

FAILURES = []


def check(condition, what):
    if not condition:
        FAILURES.append(what)
        print("FAILED: " + what)


# ---- the splitter, on text -------------------------------------------------------------------------

MODULE = r'''target triple = "x86_64-pc-windows-msvc"

%struct.S = type { i32, ptr }

$"?shared@@YAHXZ" = comdat any
$"?table@@3PAHA" = comdat any
$group = comdat any

@0 = private unnamed_addr constant [3 x i8] c"a;\00", align 1
@1 = private unnamed_addr constant [6 x i8] c"@1 {\22\00", align 1
@counter = internal global i32 0, align 4
@"?table@@3PAHA" = linkonce_odr dso_local global [4 x i32] zeroinitializer, comdat, align 16
@plain = dso_local global %struct.S { i32 1, ptr @counter }, align 8
@exported = dso_local dllexport constant i32 7
@elsewhere = external dllimport global i32
@tls = internal thread_local global i32 5, align 4
@unused_local = internal global i32 0
@in_group = linkonce_odr dso_local global i32 0, comdat($group)
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @init, ptr null }]
@also = dso_local alias i32 (i32), ptr @aliased

declare dso_local i32 @printf(ptr, ...)

define internal void @init() {
  store i32 3, ptr @counter, align 4
  ret void
}

define internal i32 @helper(i32 %x) #0 {
  %a = load i32, ptr @counter, align 4
  %b = add nsw i32 %a, %x
  ret i32 %b
}

define linkonce_odr dso_local i32 @"?shared@@YAHXZ"() comdat {
  %a = call i32 @helper(i32 1)
  ret i32 %a
}

define linkonce_odr dso_local i32 @grouped() comdat($group) {
  ret i32 4
}

define dso_local i32 @aliased(i32 %x) {
  ret i32 %x
}

define dso_local dllexport i32 @entry(ptr noundef %p, i32 %n) "target-features"="+sse4.2" personality ptr @handler !dbg !3 {
  %a = call i32 @"?shared@@YAHXZ"()
  %b = call i32 @only_here(i32 %a)
  %c = call i32 (ptr, ...) @printf(ptr @1, ptr @0)
  %d = load i32, ptr @tls, align 4
  ret i32 %b
}

define internal i32 @only_here(i32 %x) {
  ret i32 %x
}

define dso_local i32 @handler(...) {
  ret i32 0
}

attributes #0 = { noinline "frame-pointer"="none" }

!llvm.module.flags = !{!0}
!0 = !{i32 1, !"wchar_size", i32 2}
!1 = !{ptr @unused_local, ptr @counter, ptr @0}
!3 = distinct !{}
'''


def lines_with(text, start):
    return [line for line in text.split("\n") if line.startswith(start)]


def assembles(clang, work, name, text):
    """Whether an LLVM here reads the module (None: no llvm-as beside clang)."""
    tool = shutil.which("llvm-as", path=os.path.dirname(shutil.which(clang) or "") or None) or shutil.which("llvm-as")
    if tool is None:
        return None
    path = os.path.join(work, name)
    with open(path, "w", encoding="utf-8", newline="") as f:
        f.write(text)
    r = subprocess.run([tool, path, "-o", os.devnull], capture_output=True, encoding="utf-8", errors="replace")
    if r.returncode != 0:
        print(r.stderr[:600])
    return r.returncode == 0


def test_splitter_text(clang, work):
    module = split_module.Module(MODULE)
    movable, pinned = module.movable(), module.pinned()
    check(movable == ["init", "helper", "?shared@@YAHXZ", "entry", "only_here", "handler"], "movable functions: %s" % movable)
    check(set(pinned) == {"grouped", "aliased"}, "functions that stay: %s" % pinned)
    try:
        module.split(["aliased"])
        check(False, "choosing a function that stays is refused")
    except ValueError:
        pass

    rest, part = module.split(["entry", "only_here"], "T")
    # The chosen functions are whole in one module and declared, if used, in the other.
    check(len(lines_with(part, "define ")) == 2 and len(lines_with(rest, "define ")) == 6, "each function is defined once")
    check(not lines_with(rest, "define dso_local dllexport i32 @entry") and 'declare dso_local i32 @entry(ptr noundef %p, i32 %n) "target-features"="+sse4.2"' in rest.split("\n"),
          "a chosen function is declared in the rest without what only a definition has:\n" + "\n".join(lines_with(rest, "declare ")))
    check("only_here" not in rest, "a local function only the chosen module uses is not named in the rest")
    check('define internal i32 @only_here(i32 %x) {' in part, "and stays local where it is")
    # Local symbols the split crosses are external under a new name, on both sides.
    check('@"1.ucsT" = dso_local unnamed_addr constant [6 x i8] c"@1 {\\22\\00", align 1' in rest, "a private constant the chosen module uses is made external:\n" + "\n".join(lines_with(rest, "@")))
    check('@"1.ucsT" = external dso_local unnamed_addr constant [6 x i8], align 1' in part, "and declared there:\n" + "\n".join(lines_with(part, "@")))
    check('ptr @"1.ucsT", ptr @"0.ucsT")' in part, "and named so in the function")
    check('@"tls.ucsT" = external dso_local thread_local global i32, align 4' in part, "a thread-local keeps its kind when declared")
    check("@counter = internal global i32 0, align 4" in rest and "@counter" not in part.replace("ptr null", ""), "a local variable the chosen module does not use stays local")
    check("!1 = !{ptr null, ptr null, ptr @\"0.ucsT\"}" in part, "metadata in the chosen module does not name what it cannot see:\n" + "\n".join(lines_with(part, "!1")))
    # What the other module uses must not be dropped by an optimizer.
    check('define weak_odr dso_local i32 @"?shared@@YAHXZ"() comdat {' in rest, "a linkonce_odr function the other module calls is kept")
    check("@exported = external dso_local constant i32" in part and "@elsewhere = external dllimport global i32" in part, "exports are not repeated, imports are")
    check("llvm.global_ctors" not in part and "@also" in part, "initializers stay with the rest")
    check("declare i32 @also(i32)" in part, "an alias of a function is declared as one")

    rest2, part2 = module.split(["init", "helper", "?shared@@YAHXZ"], "T")
    check('define dso_local void @"init.ucsT"() {' in part2 and 'ptr @"init.ucsT", ptr null' in rest2, "a local initializer that moves is external and still listed")
    check('define dso_local i32 @"helper.ucsT"(i32 %x) #0 {' not in part2 and "define internal i32 @helper(i32 %x) #0 {" in part2,
          "a local function whose callers moved with it stays local")
    check('@"counter.ucsT" = dso_local global i32 0, align 4' in rest2, "a local variable the chosen module uses is made external")
    for name, text in (("rest.ll", rest), ("chosen.ll", part), ("rest2.ll", rest2), ("chosen2.ll", part2)):
        check(assembles(clang, work, name, text) is not False, name + " is a module LLVM reads")
    # Nothing chosen and everything chosen are splits too.
    for chosen in ([], movable):
        a, b = module.split(chosen, "T")
        check(len(lines_with(a, "define ")) + len(lines_with(b, "define ")) == 8, "every function is in one of the two")
        check(assembles(clang, work, "edge.ll", a) is not False and assembles(clang, work, "edge.ll", b) is not False, "the split with %d chosen reads" % len(chosen))


    # A variable with an alias: whoever names either stays, so that both are not seen as two externals.
    twin = split_module.Module('''@a = dso_local global i32 0, align 4
@b = dso_local alias i32, ptr @a

define i32 @both() {
  %v = load i32, ptr @b
  ret i32 %v
}

define i32 @neither() {
  ret i32 0
}
''')
    check(twin.movable() == ["neither"] and set(twin.pinned()) == {"both"}, "a function that names an aliased variable stays: %s" % twin.pinned())


def test_ddmin():
    calls = []

    def one(items):
        calls.append(len(items))
        return 37 in items

    check(bisect_backends.ddmin(list(range(100)), one) == [37], "one item of a hundred is found")
    check(len(calls) <= 16, "in about 2 x log2(100) tests, not %d" % len(calls))
    check(sorted(bisect_backends.ddmin(list(range(64)), lambda items: 3 in items and 50 in items)) == [3, 50], "two items that are both needed are found")
    check(sorted(bisect_backends.ddmin(list(range(20)), lambda items: None if len(items) == 10 else 7 in items)) == [7], "tests that cannot tell are passed over")


# ---- the bisector, on a program ---------------------------------------------------------------------

SOURCES = {
    "main.c": r'''
#include <stdio.h>
int total(int n);
int scale(int v);
static int seed = 3;
static int twice(int v) { return v + v; }
int main(void) {
  int r = total(10) + scale(seed) + twice(4);
  printf("result %d\n", r);
  return r & 1;
}
''',
    "sum.c": r'''
int weigh_all(const int* v, int n);
static int table[10];
static void fill(int n) { for (int i = 0; i < n; ++i) table[i] = i * 3; }
int limit(int n) { return n > 10 ? 10 : n; }
int total(int n) { n = limit(n); fill(n); return weigh_all(table, n); }
''',
    "weigh.c": r'''
static int bias = 2;
static const char* const names[] = {"zero", "one"};
static int weigh(int v, int i) { return v * 2 + i + bias; }
static int length(const char* s) { int n = 0; while (s[n]) ++n; return n; }
int scale(int v) { return v * 5 - length(names[1]); }
int weigh_all(const int* v, int n) {
  int s = 0;
  for (int i = 0; i < n; ++i) s += weigh(v[i], i);
  return s - length(names[0]);
}
int unused_here(int a) { return a - 1; }
''',
}


def test_bisector(clang, work):
    modules = []
    for name, text in SOURCES.items():
        with open(os.path.join(work, name), "w", encoding="utf-8") as f:
            f.write(text)
        module = os.path.join(work, name[:-2] + ".ll")
        # (As the modules our frontend writes: nothing optimized yet, and nothing forbids it.)
        r = subprocess.run([clang, "-w", "-O1", "-Xclang", "-disable-llvm-passes", "-S", "-emit-llvm", os.path.join(work, name), "-o", module],
                           capture_output=True, encoding="utf-8", errors="replace")
        if r.returncode != 0:
            print("SKIPPED: %s does not compile C here: %s" % (clang, r.stderr[-300:]))
            return
        modules.append(module)
    link = "%s -w {objects} -o {exe}" % clang
    exe = os.path.join(work, "probe" + (".exe" if os.name == "nt" else ""))
    probe = os.path.join(work, "probe" + bisect_backends.OBJ)
    ok, _ = bisect_backends.backend_from("llvm-O0", clang)(modules[1], probe)
    rc, out = bisect_backends.run_command(bisect_backends.fill(link, objects=[probe, probe], exe=exe))
    if not ok or "duplicate" not in out and "multipl" not in out:
        # (Two copies of an object must fail to link by a duplicate symbol: else there is no linker.)
        print("SKIPPED: %s does not link programs here: %s" % (clang, out[-300:]))
        return

    planted = '"%s" "%s" --clang "%s" --function %%s {in} {out}' % (sys.executable, os.path.join(HERE, "planted_backend.py"), clang)
    good = bisect_backends.backend_from("llvm-O2", clang)
    log = []

    def bisect(name, functions, test=None):
        folder = os.path.join(work, name)
        os.makedirs(folder, exist_ok=True)
        bad = bisect_backends.backend_from(planted % " --function ".join(functions), clang)
        del log[:]
        return bisect_backends.Bisector(modules, good, bad, test or bisect_backends.program_test(link, None, folder, 60), folder, log=log.append).run()

    # A wrong instruction in a local function: found, with the module split around it.
    result = bisect("one", ["weigh"])
    found = result["found"]
    check(result["error"] == "" and len(found) == 1 and os.path.basename(found[0]["module"]) == "weigh.ll" and found[0]["functions"] == ["weigh"],
          "the planted function is found: %s\n%s" % (bisect_backends.describe(result), "\n".join(log)))
    check(result["tests"] <= 12, "in few tests: %d" % result["tests"])
    if found and found[0]["functions"]:
        chosen = open(found[0]["chosen"], encoding="utf-8").read()
        check(len(lines_with(chosen, "define ")) == 1 and "weigh.ucs" in chosen, "the reproducer's module has that function alone")
    # Planted in two modules at once.
    result = bisect("two", ["weigh", "limit"])
    names = sorted((os.path.basename(e["module"]), tuple(e["functions"] or ())) for e in result["found"])
    # (Either alone makes the program fail, so the minimum is one of them.)
    check(result["error"] == "" and len(names) == 1 and names[0] in (("weigh.ll", ("weigh",)), ("sum.ll", ("limit",))),
          "with two planted functions, one that fails alone is found: %s" % (names,))
    # A function nothing runs: nothing fails, and the bisector says so.
    result = bisect("none", ["unused_here"])
    check("nothing to find" in result["error"], "a fault that does not show is reported as none: %r" % result["error"])
    # Through the command line, with a test command.
    folder = os.path.join(work, "cli")
    script = os.path.join(work, "check.py")
    with open(script, "w", encoding="utf-8") as f:
        f.write("import subprocess, sys\nobjects = open(sys.argv[2]).read().split('\\n')[:-1]\n"
                "if subprocess.run([sys.argv[1], '-w', *objects, '-o', sys.argv[3]]).returncode: sys.exit(125)\n"
                "r = subprocess.run([sys.argv[3]], capture_output=True, text=True)\nsys.exit(0 if r.stdout.strip() == 'result 351' else 1)\n")
    r = subprocess.run([sys.executable, os.path.join(REPO, "tools", "backend", "bisect_backends.py"), "--work", folder, "--clang", clang, "--good", "llvm-O2",
                        "--bad", planted % "length", "--test", '"%s" "%s" "%s" {rsp} "%s"' % (sys.executable, script, clang, exe), *modules],
                       capture_output=True, encoding="utf-8", errors="replace")
    check(r.returncode == 0 and "1 of 5 functions: length" in r.stdout, "the command line finds it with a test command:\n" + r.stdout[-1500:] + r.stderr[-500:])


# ---- a program that never ends -----------------------------------------------------------------------

def test_hang_check(clang, work):
    """The fuzz loop's verdict on a backend whose program does not end, and on one that is only slow."""
    folder = os.path.join(work, "hang")
    os.makedirs(folder)
    source = os.path.join(folder, "program.c")
    with open(source, "w", encoding="utf-8") as f:
        f.write("int printf(const char *, ...);\nint twice(int x) { return x + x; }\nint main(void) { printf(\"checksum = %d\\n\", twice(21)); return 0; }\n")
    planted = '"%s" "%s" --clang "%s" %%s {in} {out}' % (sys.executable, os.path.join(HERE, "planted_backend.py"), clang)
    fuzz = [sys.executable, os.path.join(REPO, "tools", "backend", "fuzz.py"), "check", "--tools", folder, "--clang", clang, "--good", "llvm-O2", "--timeout", "1"]

    def verdict(name, bad, *more):
        r = subprocess.run([*fuzz, "--work", os.path.join(folder, name), "--bad", bad, *more, source], capture_output=True, encoding="utf-8", errors="replace")
        return r.returncode, r.stdout + r.stderr

    code, out = verdict("hangs", planted % "--hang twice")
    check(code == 0 and "clang: hang" in out, "a program that does not end, where LLVM -O0's ends, is a hang:\n" + out[-800:])
    code, out = verdict("slowest", planted % "--hang twice", "--slowest", planted % "--hang twice")
    check(code == 1 and "clang: timed out" in out, "when the slowest backend's program does not end either, it is timed out:\n" + out[-800:])
    code, out = verdict("same", planted % "")
    check(code == 1 and "clang: same" in out, "a backend with nothing planted gives the same program:\n" + out[-800:])


# ---- every recorded module, split in half ------------------------------------------------------------

def run_cases(args):
    import gen_ir_cases as g
    cases = g.read_cases(args.cases, args.only)
    clang = args.clang

    def sh(command, cwd):
        return bisect_backends.run_command(command, 120, cwd)

    def one(case):
        if case["dll"] is not None or case["recorded"] is None:
            return case["name"], "skip"
        folder = os.path.join(args.work, case["name"])
        shutil.rmtree(folder, ignore_errors=True)
        os.makedirs(folder)
        in_c = case["name"].endswith("_in_c")
        texts = {"host_driver.cpp": g.HOST_DRIVER_C if in_c else g.HOST_DRIVER, "host_runtime.cpp": g.HOST_RUNTIME, "whole.win.ll": case["recorded"]}
        module = split_module.Module(case["recorded"])
        texts["rest.win.ll"], texts["chosen.win.ll"] = module.split(split_module.half(module, args.seed))
        for name, text in texts.items():
            with open(os.path.join(folder, name), "w", encoding="utf-8", newline="") as f:
                f.write(text)
        for name in ("whole", "rest", "chosen"):
            error = g.retarget(clang, folder, name + ".win.ll", name + ".ll")
            if error:
                return case["name"], "retarget: " + error
        base = [clang, "-msse4.2", "-w", "-no-pie", "host_driver.cpp", "host_runtime.cpp"]
        rc, out = sh(base + ["-O0", "whole.ll", "-o", "whole"], folder)
        if rc != 0:
            return case["name"], "skip"
        rc, want = sh(["./whole"], folder)
        if rc != 0:
            return case["name"], "skip"
        for level_rest, level_chosen in (("-O0", "-O0"), ("-O2", "-O0"), ("-O0", "-O2")):
            for name, level in (("rest", level_rest), ("chosen", level_chosen)):
                rc, out = sh([clang, "-msse4.2", "-w", "-c", level, name + ".ll", "-o", name + ".o"], folder)
                if rc != 0:
                    return case["name"], "%s does not compile at %s: %s" % (name, level, out[-400:])
            rc, out = sh(base + ["rest.o", "chosen.o", "-o", "mixed"], folder)
            if rc != 0:
                return case["name"], "rest %s and chosen %s do not link: %s" % (level_rest, level_chosen, out[-600:])
            rc, got = sh(["./mixed"], folder)
            if rc != 0 or got != want:
                return case["name"], "rest %s and chosen %s: exit %s, %r, not %r" % (level_rest, level_chosen, rc, got[-80:], want[-80:])
        shutil.rmtree(folder, ignore_errors=True)
        return case["name"], ""

    bad = skipped = 0
    with ThreadPoolExecutor(os.cpu_count() or 4) as pool:
        for name, error in pool.map(one, cases):
            if error == "skip":
                skipped += 1
            elif error:
                bad += 1
                print("%s: %s" % (name, error))
    print("%d modules, %d not run (they export to another module, or do not run here), %d split wrongly" % (len(cases), skipped, bad))
    return 1 if bad else 0


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("work")
    parser.add_argument("--clang", default="clang")
    parser.add_argument("--cases")
    parser.add_argument("--only", action="append", default=[])
    parser.add_argument("--seed", type=int, default=1)
    args = parser.parse_args()
    args.work = os.path.abspath(args.work)
    shutil.rmtree(args.work, ignore_errors=True)
    os.makedirs(args.work)
    if args.cases:
        return run_cases(args)
    test_splitter_text(args.clang, args.work)
    test_ddmin()
    if shutil.which(args.clang) is None:
        print("SKIPPED: no %s here, so the bisector was not run on a program" % args.clang)
    else:
        test_bisector(args.clang, args.work)
        # (The fuzz loop links each program for the machine it runs on, which it does on Linux only.)
        if sys.platform.startswith("linux"):
            test_hang_check(args.clang, args.work)
    if FAILURES:
        print("%d checks failed" % len(FAILURES))
        return 1
    print("backend bisect tests passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
