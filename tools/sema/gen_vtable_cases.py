#!/usr/bin/env python3
r"""Writes tests/sema/sema_vtable_cases.inc from tests/sema/vtable_cases.txt: each case with its classes' tables of virtual functions.

    python tools/sema/gen_vtable_cases.py --ucc-frontend build/default/tests/sema/Release/ucc-frontend.exe

Every case is given to clang (C++20, the Microsoft ABI, -emit-llvm), whose IR has each table it
emits as a constant: the functions' mangled names in slot order, under the table's own name
("??_7S@@6B@"). `ucc-frontend --vtables` writes the same for each class that has one table. Every
table ours writes that clang emitted must be the same, slot for slot. Then our lines go into
the generated file with the case's text, and the unit test, which needs no clang, requires the
same lines.

clang emits a table only where the translation unit needs it (a constructor is generated), so
a case defines its virtual functions and makes an object of each class. A table of ours that
clang did not emit is counted and listed.
"""
import argparse
import importlib.util
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("pp_gen_unit_cases", os.path.join(HERE, "..", "pp", "gen_unit_cases.py"))
_pp_cases = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_pp_cases)
c_string = _pp_cases.c_string

TABLE = re.compile(r'constant \{ \[\d+ x ptr\] \} \{ \[\d+ x ptr\] \[(.*)\] \}, comdat\(\$"?([^")]+)"?\)')
# Without run-time type information the table is the constant itself, under its own name.
NAMED_TABLE = re.compile(r'^@"?(\?\?_7[^" ]+)"? = .*constant \{ \[\d+ x ptr\] \} \{ \[\d+ x ptr\] \[(.*)\] \}')


def clang_tables(text):
    """The tables in clang's IR: a table's name to its slots' names. The first slot of a
    table with run-time type information is that, and is not a function's."""
    tables = {}
    for line in text.split("\n"):
        m = TABLE.search(line)
        named = NAMED_TABLE.match(line) if not m else None
        if not m and not named:
            continue
        entries, name = (m.group(1), m.group(2)) if m else (named.group(2), named.group(1))
        slots = [entry.strip().removeprefix("ptr ").lstrip("@").strip('"') for entry in entries.split(", ")]
        if slots and slots[0].startswith("??_R4"):
            slots = slots[1:]
        tables[name] = slots
    return tables


def our_tables(text):
    tables = {}
    for line in text.split("\n"):
        if line:
            parts = line.split("\t")
            tables[parts[0]] = parts[1:]
    return tables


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
    parser.add_argument("--ucc-frontend", "--sema-dump", required=True)
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang++.exe")
    parser.add_argument("--cases", default=os.path.join(HERE, "..", "..", "tests", "sema", "vtable_cases.txt"))
    parser.add_argument("--out", default=os.path.join(HERE, "..", "..", "tests", "sema", "sema_vtable_cases.inc"))
    args = parser.parse_args()

    cases = parse_cases(open(args.cases, encoding="utf-8").read())
    work = tempfile.mkdtemp(prefix="uc_sema_vtable_")
    same = different = ours_only = 0
    try:
        for index, case in enumerate(cases):
            folder = os.path.join(work, f"{index:03d}")
            os.makedirs(folder)
            for name, text in (("main.cpp", case["text"]), ("predefines.h", "")):
                with open(os.path.join(folder, name), "w", encoding="utf-8", newline="\n") as f:
                    f.write(text)
            built = subprocess.run([args.clang, "--target=x86_64-pc-windows-msvc", "-std=c++20", "-w", "-O0", "-S", "-emit-llvm", "-o", "theirs.ll", "main.cpp"],
                                   cwd=folder, capture_output=True, encoding="utf-8", errors="replace")
            if built.returncode != 0:
                sys.exit(f"case {case['name']}: clang failed:\n{built.stderr}")
            theirs = clang_tables(open(os.path.join(folder, "theirs.ll"), encoding="utf-8").read())
            job, jobs, ours_path = (os.path.join(folder, name) for name in ("job.txt", "jobs.txt", "ours"))
            with open(job, "w", encoding="utf-8", newline="\n") as f:
                f.write(f"cwd {folder}\nmain main.cpp\npredefines {os.path.join(folder, 'predefines.h')}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n")
            with open(jobs, "w", encoding="utf-8", newline="\n") as f:
                f.write(f"{job}\t{ours_path}\n")
            ran = subprocess.run([os.path.abspath(args.ucc_frontend), "--jobs", jobs, "--vtables"], capture_output=True)
            if ran.returncode != 0:
                sys.exit(f"case {case['name']}: ucc-frontend failed:\n{ran.stdout.decode(errors='replace')}{ran.stderr.decode(errors='replace')}")
            case["expected"] = open(ours_path + ".vtables", encoding="utf-8").read()
            for name, slots in our_tables(case["expected"]).items():
                if name not in theirs:
                    ours_only += 1
                    print(f"case {case['name']}: clang did not emit {name}")
                elif theirs[name] == slots:
                    same += 1
                else:
                    different += 1
                    print(f"case {case['name']}: {name}\n    ours   {' '.join(slots)}\n    clang  {' '.join(theirs[name])}")
    finally:
        shutil.rmtree(work, ignore_errors=True)
    print(f"{len(cases)} cases: {same} tables as clang has them, {different} different, {ours_only} that clang did not emit")
    if different:
        sys.exit("not written: ours and clang's disagree")
    with open(args.out, "w", encoding="utf-8", newline="\n") as f:
        f.write("// Generated by tools/sema/gen_vtable_cases.py from tests/sema/vtable_cases.txt, checked against clang. Do not edit.\n")
        f.write("const TypeCase kVtableCases[] = {\n")
        for case in cases:
            f.write(f"    {{{c_string(case['name'])},\n     {c_string(case['text'])},\n     {c_string(case['expected'])}}},\n")
        f.write("};\n")
    print(f"written to {os.path.normpath(args.out)}")


if __name__ == "__main__":
    sys.exit(main())
