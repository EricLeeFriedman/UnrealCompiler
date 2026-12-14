#!/usr/bin/env python3
r"""Writes tests/parse/parse_cases.inc from tests/parse/cases.txt: each case with what clang makes of it.

    python tools/parse/gen_unit_cases.py [--ucc-parse build/tests/parse/Release/ucc-parse.exe]

Every case is written to a scratch folder and parsed by clang-cl twice (C++20, -fsyntax-only):
with -Xclang -ast-list for its declarations, normalized the way compare_with_clang.py does it,
and with -Xclang -ast-dump for its function bodies, reduced to a line each the way
compare_bodies.py does it. The case's text and both go into the generated file. The unit test
needs no clang: it runs our parser on the same text, held in memory, and compares.

With --ucc-parse, our parser is run on each case too and every case it disagrees on is shown:
the quick way to find out what a new case exercises.

Run it again after changing cases.txt. A case clang reports an error for stops the run.
"""
import argparse
import importlib.util
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "pp"))
from gen_unit_cases import c_string  # noqa: E402

_spec = importlib.util.spec_from_file_location("parse_compare", os.path.join(HERE, "compare_with_clang.py"))
parse_compare = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(parse_compare)
import compare_bodies  # noqa: E402


def parse_cases(text):
    cases, current = [], None
    for line in text.splitlines():
        if line.startswith("==== "):
            current = []
            cases.append({"name": line[5:].strip(), "lines": current})
        elif current is not None:
            current.append(line)
    for case in cases:
        while case["lines"] and case["lines"][-1] == "":
            case["lines"].pop()
        case["text"] = "".join(line + "\n" for line in case["lines"])
    return cases


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--ucc-parse", "--parse-dump")
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--cases", default=os.path.join(HERE, "..", "..", "tests", "parse", "cases.txt"))
    parser.add_argument("--out", default=os.path.join(HERE, "..", "..", "tests", "parse", "parse_cases.inc"))
    args = parser.parse_args()

    cases = parse_cases(open(args.cases, encoding="utf-8").read())
    work = tempfile.mkdtemp(prefix="uc_parse_cases_")
    differing = 0
    try:
        for index, case in enumerate(cases):
            folder = os.path.join(work, f"{index:03d}")
            os.makedirs(folder)
            main_file = os.path.join(folder, "main.cpp")
            with open(main_file, "w", encoding="utf-8", newline="\n") as f:
                f.write(case["text"])
            command = [args.clang, "-std:c++20", "-EHsc", "-w", "-fsyntax-only", "-Xclang", "-ast-list", "main.cpp"]
            result = subprocess.run(command, cwd=folder, capture_output=True)
            if result.returncode != 0:
                sys.exit(f"case {case['name']}: clang failed:\n{result.stderr.decode(errors='replace')}")
            lines = result.stdout.decode(errors="replace").replace("\r\n", "\n").split("\n")[:-1]
            case["expected"] = "".join(parse_compare.normalize(line) + "\n" for line in lines)
            dump = subprocess.run([*command[:-3], "-Xclang", "-ast-dump", "-fno-color-diagnostics", "main.cpp"], cwd=folder, capture_output=True)
            if dump.returncode != 0:
                sys.exit(f"case {case['name']}: clang failed:\n{dump.stderr.decode(errors='replace')}")
            bodies = compare_bodies.bodies_of(dump.stdout.decode(errors="replace").replace("\r\n", "\n").split("\n"))
            if any(words is None for _, words in bodies):
                sys.exit(f"case {case['name']}: clang reorders the operands of an expression in it, so its bodies cannot be compared")
            case["bodies"] = "".join(name + "\t" + " ".join(words) + "\n" for name, words in bodies)
            if args.ucc_parse:
                empty = os.path.join(folder, "predefines.h")
                open(empty, "w").close()
                job, jobs, ours = (os.path.join(folder, name) for name in ("job.txt", "jobs.txt", "ours.txt"))
                with open(job, "w", encoding="utf-8", newline="\n") as f:
                    f.write(f"cwd {folder}\nmain {main_file}\npredefines {empty}\ndate Jan  1 2026\ntime 00:00:00\n")
                with open(jobs, "w", encoding="utf-8", newline="\n") as f:
                    f.write(f"{job}\t{ours}\n")
                run = subprocess.run([os.path.abspath(args.ucc_parse), "--jobs", jobs, "--bodies"], capture_output=True)
                notes = [l for l in run.stdout.decode(errors="replace").splitlines() if l.startswith(("error", "guess"))]
                got = open(ours, encoding="utf-8", errors="replace").read() if os.path.exists(ours) else ""
                if got != case["expected"] or notes:
                    differing += 1
                    print(f"case {case['name']}: our parser disagrees")
                    for note in notes:
                        print("   ", note)
                    a, b = got.split("\n"), case["expected"].split("\n")
                    for k in range(max(len(a), len(b))):
                        x = a[k] if k < len(a) else "<end>"
                        y = b[k] if k < len(b) else "<end>"
                        if x != y:
                            print(f"    line {k + 1}: ours '{x}', clang '{y}'")
                            print("    before:", " | ".join(b[max(0, k - 4):k]))
                            break
                got = open(ours + ".bodies", encoding="utf-8", errors="replace").read() if os.path.exists(ours + ".bodies") else ""
                if got != case["bodies"]:
                    differing += 1
                    print(f"case {case['name']}: our parser disagrees on a function body")
                    a, b = got.split("\n"), case["bodies"].split("\n")
                    for k in range(max(len(a), len(b))):
                        x = a[k] if k < len(a) else "<end>"
                        y = b[k] if k < len(b) else "<end>"
                        if x != y:
                            print(f"    ours:  {x}\n    clang: {y}")
                            break
    finally:
        shutil.rmtree(work, ignore_errors=True)

    with open(args.out, "w", encoding="utf-8", newline="\n") as f:
        f.write("// Generated by tools/parse/gen_unit_cases.py from tests/parse/cases.txt and clang's output. Do not edit.\n")
        f.write("const Case kCases[] = {\n")
        for case in cases:
            f.write(f"    {{{c_string(case['name'])},\n     {c_string(case['text'])},\n     {c_string(case['expected'])},\n     {c_string(case['bodies'])}}},\n")
        f.write("};\n")
    print(f"{len(cases)} cases written to {os.path.normpath(args.out)}" + (f", {differing} of them differ from our parser" if args.ucc_parse else ""))


if __name__ == "__main__":
    sys.exit(main())
