#!/usr/bin/env python3
r"""Writes tests/sema/sema_mangle_cases.inc from tests/sema/mangle_cases.txt: each case with the mangled names of its functions and variables.

    python tools/sema/gen_mangle_cases.py --jcc-frontend build/release/bin/jcc-frontend.exe

Every case is written to a scratch folder and given to clang-cl (C++20, -fsyntax-only -Xclang
-ast-dump=json, which has a "mangledName" for each function and variable) and to
`jcc-frontend --mangle`. Every name ours writes must be one of clang's. Then our lines go into the
generated file with the case's text, and the unit test, which needs no clang, requires the same
lines. A name of clang's that ours does not write is one we do not mangle yet: they are
counted, and listed with --show-missing.

clang's dump names a destructor by the variant it calls first ("??_D...XXZ"); the name of the
destructor itself, which is what ours writes, is "??1...@XZ": compared as that.

An unnamed namespace is "?A0x" and eight digits, a hash of the file's name that tells one
translation unit's from another's. Ours and clang's are different hashes, and nothing outside
the translation unit can name what is inside, so the digits are not compared.
"""
import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "pp"))
from unit_cases import ours_or_exit, parse_cases, write_cases, write_text  # noqa: E402

MANGLED = re.compile(r'"mangledName": "([^"]*)"')
VARIANT_DESTRUCTOR = re.compile(r"^\?\?_D(.*)XXZ$")
UNNAMED_NAMESPACE = re.compile(r"\?A0x[0-9A-Fa-f]{1,8}@")


def comparable(name):
    """One of our names as clang's dump would have it: a virtual destructor's, which the dump
    shows only by a variant that is never virtual, with the letter of one that is not."""
    name = UNNAMED_NAMESPACE.sub("?A0x@", name)
    if not name.startswith("??1"):
        return name
    at = name.find("@@")
    letter = {"E": "A", "M": "I", "U": "Q"}.get(name[at + 2:at + 3]) if at >= 0 else None
    return name[:at + 2] + letter + name[at + 3:] if letter else name


def clang_names(clang, folder):
    command = [clang, "-std:c++20", "-Zp8", "-EHsc", "-w", "-fsyntax-only", "-Xclang", "-ast-dump=json", "main.cpp"]
    result = subprocess.run(command, cwd=folder, capture_output=True, encoding="utf-8", errors="replace")
    if result.returncode != 0:
        sys.exit(f"clang failed:\n{result.stderr}")
    names = set()
    for name in MANGLED.findall(result.stdout):
        name = UNNAMED_NAMESPACE.sub("?A0x@", name)
        m = VARIANT_DESTRUCTOR.match(name)
        names.add("??1" + m.group(1) + "@XZ" if m else name)
    return names


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--jcc-frontend", "--sema-dump", required=True)
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--cases", default=os.path.join(HERE, "..", "..", "tests", "sema", "mangle_cases.txt"))
    parser.add_argument("--out", default=os.path.join(HERE, "..", "..", "tests", "sema", "sema_mangle_cases.inc"))
    parser.add_argument("--show-missing", action="store_true", help="list clang's names that ours does not write")
    args = parser.parse_args()

    cases = parse_cases(open(args.cases, encoding="utf-8").read())
    work = tempfile.mkdtemp(prefix="uc_sema_mangle_")
    wrong = same = missing = 0
    try:
        for index, case in enumerate(cases):
            folder = os.path.join(work, f"{index:03d}")
            os.makedirs(folder)
            write_text(os.path.join(folder, "main.cpp"), case["text"])
            theirs = clang_names(args.clang, folder)
            ours_path = ours_or_exit(args.jcc_frontend, case, folder, "--mangle")
            case["expected"] = open(ours_path + ".mangled", encoding="utf-8").read()
            ours = {comparable(name) for name in case["expected"].split("\n")} - {""}
            for name in sorted(ours - theirs):
                wrong += 1
                print(f"case {case['name']}: ours writes {name}, which is not one of clang's")
            same += len(ours & theirs)
            not_ours = sorted(theirs - ours)
            missing += len(not_ours)
            if args.show_missing:
                for name in not_ours:
                    print(f"case {case['name']}: not written by us: {name}")
    finally:
        shutil.rmtree(work, ignore_errors=True)
    print(f"{len(cases)} cases: {same} names as clang has them, {wrong} that clang does not have, {missing} of clang's not written by us")
    if wrong:
        sys.exit("not written: ours and clang's disagree")
    write_cases(args.out, "tools/sema/gen_mangle_cases.py from tests/sema/mangle_cases.txt, checked against clang", "TypeCase kMangleCases", cases)
    print(f"written to {os.path.normpath(args.out)}")


if __name__ == "__main__":
    sys.exit(main())
