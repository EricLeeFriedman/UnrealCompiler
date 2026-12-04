#!/usr/bin/env python3
r"""Writes tests/ir/ir_cases.inc from tests/ir/ir_cases.txt: each case with the LLVM module generated for it.

    python tools/ir/gen_ir_cases.py --sema-dump build/default/tests/sema/Release/sema_dump.exe

Every case defines `int run()`. It is checked by running it: clang compiles the case itself
and a main that prints what run() returns, and that is what the answer should be. Then
`sema_dump --ir` writes the case's module, clang compiles that module in place of the case,
once without optimization and once with (-O2), and both programs must print the same number.
So what is recorded is IR that LLVM accepts and that computes what clang's own does.

The module then goes into the generated file with the case's text, and the unit test, which
needs no clang, requires the same module.

A function that is not generated is a failure, except in a case whose name starts with
"not_generated": those record what is left out and why.
"""
import argparse
import importlib.util
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("pp_gen_unit_cases", os.path.join(HERE, "..", "pp", "gen_unit_cases.py"))
_pp_cases = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_pp_cases)
c_string = _pp_cases.c_string

DRIVER = '#include <stdio.h>\nint run();\nint main() { printf("%d\\n", run()); return 0; }\n'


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


def build_and_run(clang, folder, source, exe, optimize):
    command = [clang, "--target=x86_64-pc-windows-msvc", "-std=c++20", "-w", "-O2" if optimize else "-O0", source, "driver.cpp", "-o", exe]
    built = subprocess.run(command, cwd=folder, capture_output=True, encoding="utf-8", errors="replace")
    if built.returncode != 0:
        return None, built.stderr
    ran = subprocess.run([os.path.join(folder, exe)], cwd=folder, capture_output=True, encoding="utf-8", errors="replace")
    if ran.returncode != 0:
        return None, f"{exe} exited with {ran.returncode}"
    return ran.stdout.strip(), ""


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--sema-dump", required=True)
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang++.exe")
    parser.add_argument("--cases", default=os.path.join(HERE, "..", "..", "tests", "ir", "ir_cases.txt"))
    parser.add_argument("--out", default=os.path.join(HERE, "..", "..", "tests", "ir", "ir_cases.inc"))
    args = parser.parse_args()

    cases = parse_cases(open(args.cases, encoding="utf-8").read())
    work = tempfile.mkdtemp(prefix="uc_ir_")
    failures = 0
    functions = 0
    try:
        for index, case in enumerate(cases):
            folder = os.path.join(work, f"{index:03d}")
            os.makedirs(folder)
            for name, text in (("main.cpp", case["text"]), ("driver.cpp", DRIVER), ("predefines.h", "")):
                with open(os.path.join(folder, name), "w", encoding="utf-8", newline="\n") as f:
                    f.write(text)
            job, jobs, ours_path = (os.path.join(folder, name) for name in ("job.txt", "jobs.txt", "ours"))
            with open(job, "w", encoding="utf-8", newline="\n") as f:
                f.write(f"cwd {folder}\nmain main.cpp\npredefines {os.path.join(folder, 'predefines.h')}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n")
            with open(jobs, "w", encoding="utf-8", newline="\n") as f:
                f.write(f"{job}\t{ours_path}\n")
            ran = subprocess.run([os.path.abspath(args.sema_dump), "--jobs", jobs, "--ir"], capture_output=True)
            if ran.returncode != 0:
                sys.exit(f"case {case['name']}: sema_dump failed:\n{ran.stdout.decode(errors='replace')}{ran.stderr.decode(errors='replace')}")
            case["expected"] = open(ours_path + ".ll", encoding="utf-8").read()
            functions += case["expected"].count("\ndefine ")
            left_out = [line for line in case["expected"].split("\n") if line.startswith("; not generated")]
            if left_out and not case["name"].startswith("not_generated"):
                failures += 1
                print(f"case {case['name']}: " + "\n    ".join(left_out))
                continue
            wanted, error = build_and_run(args.clang, folder, "main.cpp", "theirs.exe", False)
            if wanted is None:
                sys.exit(f"case {case['name']}: clang could not build or run the case itself:\n{error}")
            for optimize in (False, True):
                got, error = build_and_run(args.clang, folder, "ours.ll", "ours.exe", optimize)
                how = "-O2" if optimize else "-O0"
                if got is None:
                    failures += 1
                    print(f"case {case['name']}: our module, {how}: {error}")
                elif got != wanted:
                    failures += 1
                    print(f"case {case['name']}: our module, {how}, returns {got}; clang's own returns {wanted}")
    finally:
        shutil.rmtree(work, ignore_errors=True)
    print(f"{len(cases)} cases, {functions} functions generated, {failures} failures")
    if failures:
        sys.exit("not written: a module does not do what clang's does")
    with open(args.out, "w", encoding="utf-8", newline="\n") as f:
        f.write("// Generated by tools/ir/gen_ir_cases.py from tests/ir/ir_cases.txt, checked by running each module against clang's. Do not edit.\n")
        f.write("const TypeCase kIrCases[] = {\n")
        for case in cases:
            f.write(f"    {{{c_string(case['name'])},\n     {c_string(case['text'])},\n     {c_string(case['expected'])}}},\n")
        f.write("};\n")
    print(f"written to {os.path.normpath(args.out)}")


if __name__ == "__main__":
    sys.exit(main())
