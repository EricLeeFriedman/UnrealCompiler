#!/usr/bin/env python3
"""A switch with thousands of case labels in a row before one statement, as Clang's over its builtins have, is generated. (It is made
here, not kept in tests/ir/cases, as its module is a few hundred kilobytes.)

    many_cases_test.py <ucc-frontend> <work dir>
"""
import pathlib
import re
import subprocess
import sys

LABELS = 6000

SOURCE = """\
struct Counted { int n; Counted(int n) : n(n) {} ~Counted() { n = 0; } };
int kind_of(int builtin) {
  int seen = 0;
  switch (builtin) {
%s
    Counted held(3);
    auto more = [&](int by) { seen += by + held.n; };
    more(4);
    break;
  }
  default: seen = 1;
  }
  return seen;
}
"""


def main():
    frontend, work = sys.argv[1], pathlib.Path(sys.argv[2]).resolve()
    work.mkdir(parents=True, exist_ok=True)
    labels = "\n".join(f"  case {k * 3}:" for k in range(LABELS)) + " {"
    (work / "many.cpp").write_text(SOURCE % labels, encoding="utf-8", newline="\n")
    (work / "predefines.h").write_text("#define _MSC_VER 1944\n#define _WIN64 1\n", encoding="utf-8", newline="\n")
    (work / "many.job").write_text(f"cwd {work}\nmain many.cpp\npredefines {work / 'predefines.h'}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n",
                                   encoding="utf-8", newline="\n")
    (work / "many.list").write_text(f"{work / 'many.job'}\t{work / 'many'}\n", encoding="utf-8", newline="\n")
    subprocess.run([frontend, "--jobs", str(work / "many.list"), "--ir"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=60)
    text = (work / "many.ll").read_text(encoding="utf-8")
    refused = re.findall(r"^; not generated: .*$", text, re.M)
    cases = len(re.findall(r"^    i32 \d+, label %L\d+$", text, re.M))
    if refused or cases != LABELS:
        print("\n".join(refused) or f"{cases} of {LABELS} cases are in the switch")
        return 1
    print(f"a switch with {LABELS} labels in a row is generated")
    return 0


if __name__ == "__main__":
    sys.exit(main())
