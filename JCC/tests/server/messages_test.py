#!/usr/bin/env python3
"""What a compile through the shim says: our own words, with our object kept for a file that only has warnings, and for
one with errors those that clang-cl has too (src/sema/sema_messages.h, src/server/cc_compile.cpp, src/server/merge_messages.h).

The compiler beside the shim is the fake one, whose own output would show that it was asked.

    python messages_test.py --shim jcc-shim --compiler jcc_fake_compiler --objrun jcc-objrun
"""

import argparse
import shutil
import sys
import tempfile
from pathlib import Path

from backend_switch_test import Test

HEADER = """#pragma once
#define ONE(b) if (b == 1) return 1;
[[deprecated("use New")]] int Old(int);
struct Base { virtual void Turn(int); virtual void Go(); };
struct Derived : Base { void Turn(float); void Go() override; void Stop(); };
"""
SOURCE = """#include "warned.h"
#define TWICE(x) (x + x)
#warning not finished
#pragma message("a note")
int f(int a) {
\tint unused = 1;
    int* p = new int[3]; delete p;
    TWICE(a);
    { int a = 2; (void)a; }
    if (a = 4) return 1;
    return Old(3);
}
int g(bool b) { ONE(b) return 0; }
"""
# (Columns count bytes, a tab as one; the line under the source keeps the tab's place.)
EXPECTED = """unit.cpp(3,2): warning: not finished [-W#warnings]
    3 | #warning not finished
      |  ^~~~~~~
unit.cpp(4,1): warning: a note [-W#pragma-messages]
    4 | #pragma message("a note")
      | ^
unit.cpp(6,6): warning: the variable 'unused' is never used [-Wunused-variable]
    6 |         int unused = 1;
      |             ^~~~~~
unit.cpp(7,26): warning: what "new[]" made is for "delete[]", and what "new" made for "delete" [-Wmismatched-new-delete]
    7 |     int* p = new int[3]; delete p;
      |                          ^~~~~~
unit.cpp(7,14): note: it is made here
    7 |     int* p = new int[3]; delete p;
      |              ^~~
unit.cpp(9,11): warning: 'a' hides a local variable or parameter of the same name [-Wshadow]
    9 |     { int a = 2; (void)a; }
      |           ^
unit.cpp(5,11): note: the hidden one is declared here
    5 | int f(int a) {
      |           ^
unit.cpp(10,11): warning: an assignment used as a condition: write "==" to compare, or put it in another pair of parentheses to keep it [-Wparentheses]
   10 |     if (a = 4) return 1;
      |           ^
unit.cpp(11,12): warning: 'Old' is deprecated: use New [-Wdeprecated-declarations]
   11 |     return Old(3);
      |            ^~~
.\\warned.h(3,3): note: it is marked deprecated here
    3 | [[deprecated("use New")]] int Old(int);
      |   ^~~~~~~~~~
"""
ONE_WARNING = "int f() { int unused = 1; return 0; }\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    for name in ("shim", "compiler", "objrun"):
        parser.add_argument("--" + name, required=True, type=lambda p: str(Path(p).resolve()))
    args = parser.parse_args()
    root = Path(tempfile.mkdtemp(prefix="jcc-messages-")).resolve()
    test = Test(args, root)
    try:
        run(test)
    finally:
        shutil.rmtree(root, ignore_errors=True)
    print("%d/%d checks passed" % (test.checks - test.failures, test.checks))
    return 1 if test.failures else 0


def run(test):
    ours = lambda o: o is not None and o[:2] == b"\x64\x86"

    def compile(folder, source, *flags, **env):
        (test.root / folder).mkdir(exist_ok=True)
        (test.root / folder / "warned.h").write_text(HEADER, encoding="utf-8")
        code, err, obj, log = test.compile(folder, source, "/Ox", *flags, backend="ours", **env)
        test.last_log = log
        return code, err.replace("\r\n", "\n"), obj, log[0][0] if log else None

    print("- every kind of message", flush=True)
    code, err, obj, who = compile("all", SOURCE, "-Wall", "-Wextra", "-Wshadow", "-Woverloaded-virtual")
    test.check(code == 0 and ours(obj) and who == "ours", "the object is ours: %d %s" % (code, who))
    test.check(err == EXPECTED, "the text is\n%s" % err)

    print("- the options about how it is written", flush=True)
    place = "unit.cpp(1,15): warning: the variable 'unused' is never used"
    line = "    1 | int f() { int unused = 1; return 0; }\n      |               ^~~~~~\n"
    full = str(test.root / "one" / "unit.cpp")
    for flags, want in (
            ([], ""), (["-Wall"], place + " [-Wunused-variable]\n" + line), (["/W4"], place + " [-Wunused-variable]\n" + line),
            (["-Wall", "/w"], ""), (["-Wall", "-Wno-unused-variable"], ""), (["-Wall", "-Wno-all"], ""),
            (["-Wall", "-fno-caret-diagnostics"], place + " [-Wunused-variable]\n"),
            (["-Wall", "/diagnostics:classic"], place.replace(",15", "") + " [-Wunused-variable]\n"),
            (["-Wall", "-fno-diagnostics-show-option"], place + "\n" + line),
            (["-Wall", "-fdiagnostics-absolute-paths"], place.replace("unit.cpp", full) + " [-Wunused-variable]\n" + line)):
        code, err, obj, who = compile("one", ONE_WARNING, *flags)
        test.check(code == 0 and ours(obj) and who == "ours" and err == want, "%s: %d %s %r" % (flags, code, who, err))
    code, err, obj, who = compile("one", ONE_WARNING, "-Wall", JCC_CHECK="off")
    test.check(code == 0 and ours(obj) and err == "", "JCC_CHECK=off says nothing: %d %s %r" % (code, who, err))

    # A warning that stops the build is clang-cl's to say: where ours is wrong, the file still builds.
    print("- warnings that are errors", flush=True)
    for flags, want in ((["-Wall", "-Werror"], "clang-cl"), (["/W4", "/WX"], "clang-cl"), (["-Wall", "-Werror=unused-variable"], "clang-cl"),
                        (["-Werror=unused-variable"], "clang-cl"), (["-Werror"], "ours"), (["-Wall", "-Werror=shadow"], "ours"),
                        (["-Wall", "-Werror", "-Wno-error=unused-variable"], "ours"), (["-Wall", "/WX", "/WX-"], "ours")):
        code, err, obj, who = compile("errors", ONE_WARNING, *flags)
        test.check(who == want and ours(obj) == (want == "ours"), "%s: %s, not %s: %d %r" % (flags, who, want, code, err))
    code, err, obj, who = compile("errors", '#pragma clang diagnostic error "-Wunused-variable"\n' + ONE_WARNING, "-Wall")
    test.check(who == "clang-cl", "a pragma that makes it an error: %s %r" % (who, err))

    print("- errors: in our words where clang-cl has them too", flush=True)

    def compile_with(folder, source, clangs, *flags, **env):
        said = test.root / "clangs.txt"
        said.write_bytes(clangs.encode())
        code, err, _, who = compile(folder, source, *flags, JCC_TEST_MESSAGES=str(said), **env)
        left = sorted(p.name for p in (test.root / folder).iterdir() if ".jcc." in p.name)
        test.check(left == [], "%s: nothing is left beside the object: %s" % (folder, left))
        return code, err, who, test.last_log[0][3] if test.last_log else None

    plain = "our frontend reported errors"
    wrong = "int g() { return missing; }\n"
    ours_text = "unit.cpp(1,18): error: 'missing' is not declared\n    1 | int g() { return missing; }\n      |                  ^~~~~~~\n"
    clangs = "unit.cpp(1,18): error: use of undeclared identifier 'missing'\n    1 | int g() { return missing; }\n      |                  ^\n1 error generated.\n"
    for flags in ([], ["--jcc-stage=ir"]):
        code, err, who, why = compile_with("wrong", wrong, clangs, *flags)
        test.check(code == 1 and who == "clang-cl" and why == plain and err == ours_text + "1 error generated.\n", "%s: %d %s %s\n%s" % (flags, code, who, why, err))
    code, err, who, why = compile_with("syntax", "int g() { return 1 }\n", "unit.cpp(1,19): error: expected ';' after return statement\n")
    test.check(code == 1 and why == plain and err.startswith("unit.cpp(1,19): error: expected ';' after return\n") and "after return statement" not in err, "syntax: %d %s\n%s" % (code, why, err))
    code, err, who, why = compile_with("include", '#include "none.h"\n', "unit.cpp(1,10): fatal error: 'none.h' file not found\n")
    test.check(code == 1 and why == plain and err.startswith("unit.cpp(1,") and "file not found: none.h" in err, "an #include: %d %s\n%s" % (code, why, err))

    print("- errors only one of the two has", flush=True)
    code, err, who, why = compile_with("other", wrong, "unit.cpp(1,5): warning: hm [-Whm]\n")
    test.check(code == 0 and err == "unit.cpp(1,5): warning: hm [-Whm]\n" and why == plain + ", and clang-cl none: unit.cpp(1,18): error: 'missing' is not declared", "ours alone: %d %s\n%s" % (code, why, err))
    code, err, who, why = compile_with("other", wrong, "unit.cpp(7,5): error: hm\n")
    test.check(code == 1 and err == "unit.cpp(7,5): error: hm\n" and ", and clang-cl others: unit.cpp(1,18)" in why, "both alone: %d %s\n%s" % (code, why, err))

    print("- warnings that are errors, as Unreal's builds have them", flush=True)
    for flags in (["-Wall", "-Werror"], ["/W4", "/WX"]):
        said = "unit.cpp(1,15): error: unused variable 'unused' [-Werror,-Wunused-variable]\n"
        code, err, who, why = compile_with("werror", ONE_WARNING, said, *flags)
        test.check(code == 1 and why == plain and err == place.replace("warning", "error") + " [-Werror,-Wunused-variable]\n" + line, "%s: %d %s\n%s" % (flags, code, why, err))

    print("- a split compile says it once, with the module", flush=True)
    code, err, obj, who = compile("split", ONE_WARNING, "-Wall", "--jcc-stage=ir")
    test.check(code == 0 and err.startswith(place), "the first half: %d %r" % (code, err))
    code, err, obj, who = compile("split", ONE_WARNING, "-Wall", "--jcc-stage=llvm")
    test.check(code == 0 and ours(obj) and err == "", "the second half: %d %r" % (code, err))

    print("- a precompiled header's warnings are said when it is made, not by each file that uses it", flush=True)
    header = '#pragma once\n#warning in the header\ninline int from_header() { return 40; }\n'
    (test.root / "pch").mkdir()
    (test.root / "pch" / "pch.h").write_text(header, encoding="utf-8")
    code, err, obj, who = compile("pch", '#include "pch.h"\n', "-Wall", "/Ycpch.h", "/Fpunit.pch")
    test.check(code == 0 and who == "ours" and err.count("warning: ") == 1 and "in the header [-W#warnings]" in err, "making it: %d %s %r" % (code, who, err))
    code, err, obj, who = compile("pch", '#include "pch.h"\n' + ONE_WARNING, "-Wall", "/Yupch.h", "/Fpunit.pch")
    if (test.root / "pch" / "unit.pch.img").exists():
        test.check(code == 0 and ours(obj) and err.startswith(place.replace("(1,", "(2,")) and err.count("warning: ") == 1, "using it: %d %s %r" % (code, who, err))


if __name__ == "__main__":
    sys.exit(main())
