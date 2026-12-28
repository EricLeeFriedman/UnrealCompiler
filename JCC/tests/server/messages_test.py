#!/usr/bin/env python3
"""What a compile through the shim says of a file that only has warnings: our own words, with our object kept
(src/sema/sema_messages.h, src/server/cc_compile.cpp), and when clang-cl is asked after all.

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
unit.cpp(10,11): warning: an assignment used as a condition: "==" may have been meant [-Wparentheses]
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

    print("- an error is clang-cl's to say, and so are the warnings beside it", flush=True)
    code, err, obj, who = compile("wrong", ONE_WARNING + "int g() { return missing; }\n", "-Wall")
    test.check(who == "clang-cl" and "unused" not in err, "%s %r" % (who, err))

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
