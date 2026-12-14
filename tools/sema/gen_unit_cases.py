#!/usr/bin/env python3
r"""Writes tests/sema/sema_cases.inc from tests/sema/cases.txt: each case with clang's layouts.

    python tools/sema/gen_unit_cases.py [--ucc-frontend build/tests/sema/Release/ucc-frontend.exe]

Every case is written to a scratch folder and given to clang-cl (C++20, /Zp8 as Unreal's
command lines have it, -fsyntax-only -Xclang -fdump-record-layouts-complete). The layouts it
prints, without lambdas and with unnamed classes named as compare_layouts.py names them, go into
the generated file with the case's text. The unit test
needs no clang: it runs our semantic analysis on the same text, held in memory, and compares.

With --ucc-frontend, our side is run on each case too and every case it disagrees on is shown.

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

_spec = importlib.util.spec_from_file_location("compare_layouts", os.path.join(HERE, "compare_layouts.py"))
compare_layouts = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(compare_layouts)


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


def layouts(path):
    """The records of a dump that this stage lays out, as text, sorted: clang prints a record
    when it is complete, our side in the order the records are declared."""
    records, _ = compare_layouts.read_records(path)
    kept = []
    for name, lines in records:
        if "(lambda at" in name or name.startswith("struct __NSConstantString_tag"):
            continue
        kept.append("".join(line + "\n" for line in lines))
    return "".join(record + "\n" for record in sorted(kept))


def same_layouts(ours, clang):
    """Whether our text is clang's, line for line in any order. ucc-frontend marks the value
    arguments that clang may print or leave out (compare_layouts.forms); the unit test itself
    runs without the marks."""
    unmatched = clang.split("\n")
    for line in ours.split("\n"):
        hit = next((form for form in compare_layouts.forms(line) if form in unmatched), None)
        if hit is None:
            return False
        unmatched.remove(hit)
    return not unmatched


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--ucc-frontend", "--sema-dump")
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--cases", default=os.path.join(HERE, "..", "..", "tests", "sema", "cases.txt"))
    parser.add_argument("--out", default=os.path.join(HERE, "..", "..", "tests", "sema", "sema_cases.inc"))
    args = parser.parse_args()

    cases = parse_cases(open(args.cases, encoding="utf-8").read())
    work = tempfile.mkdtemp(prefix="uc_sema_cases_")
    differing = 0
    try:
        for index, case in enumerate(cases):
            folder = os.path.join(work, f"{index:03d}")
            os.makedirs(folder)
            main_file = os.path.join(folder, "main.cpp")
            with open(main_file, "w", encoding="utf-8", newline="\n") as f:
                f.write(case["text"])
            clang_out = os.path.join(folder, "clang.txt")
            command = [args.clang, "-std:c++20", "-Zp8", "-EHsc", "-w", "-fsyntax-only", "-Xclang", "-fdump-record-layouts-complete", "main.cpp"]
            with open(clang_out, "wb") as out:
                result = subprocess.run(command, cwd=folder, stdout=out, stderr=subprocess.PIPE)
            if result.returncode != 0:
                sys.exit(f"case {case['name']}: clang failed:\n{result.stderr.decode(errors='replace')}")
            case["expected"] = layouts(clang_out)
            if args.ucc_frontend:
                empty = os.path.join(folder, "predefines.h")
                open(empty, "w").close()
                job, jobs, ours = (os.path.join(folder, name) for name in ("job.txt", "jobs.txt", "ours.txt"))
                with open(job, "w", encoding="utf-8", newline="\n") as f:
                    f.write(f"cwd {folder}\nmain main.cpp\npredefines {empty}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n")
                with open(jobs, "w", encoding="utf-8", newline="\n") as f:
                    f.write(f"{job}\t{ours}\n")
                subprocess.run([os.path.abspath(args.ucc_frontend), "--jobs", jobs], capture_output=True)
                got = layouts(ours)
                if not same_layouts(got, case["expected"]):
                    differing += 1
                    print(f"case {case['name']}: our layouts differ")
                    a, b = got.split("\n"), case["expected"].split("\n")
                    for k in range(max(len(a), len(b))):
                        x = a[k] if k < len(a) else "<end>"
                        y = b[k] if k < len(b) else "<end>"
                        if x != y:
                            print(f"    line {k + 1}:\n      ours:  {x}\n      clang: {y}")
                            break
    finally:
        shutil.rmtree(work, ignore_errors=True)

    with open(args.out, "w", encoding="utf-8", newline="\n") as f:
        f.write("// Generated by tools/sema/gen_unit_cases.py from tests/sema/cases.txt and clang's output. Do not edit.\n")
        f.write("const Case kCases[] = {\n")
        for case in cases:
            f.write(f"    {{{c_string(case['name'])},\n     {c_string(case['text'])},\n     {c_string(case['expected'])}}},\n")
        f.write("};\n")
    print(f"{len(cases)} cases written to {os.path.normpath(args.out)}" + (f", {differing} of them differ from ours" if args.ucc_frontend else ""))


if __name__ == "__main__":
    sys.exit(main())
