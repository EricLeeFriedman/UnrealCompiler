#!/usr/bin/env python3
r"""Writes tests/sema/sema_type_cases.inc from tests/sema/type_cases.txt: each case with the types of its expressions.

    python tools/sema/gen_type_cases.py --ucc-frontend build/default/tests/sema/Release/ucc-frontend.exe

Every case is written to a scratch folder and given to clang-cl (C++20, -fsyntax-only -Xclang
-ast-dump) and to `ucc-frontend --types`. The two are compared as tools/sema/compare_types.py
compares whole translation units: every function body must pair up, and every expression our
analysis gives a type must have the type and value category clang gave it. Then our lines go
into the generated file with the case's text, and the unit test, which needs no clang, requires
the same lines from our analysis. So the expected text is ours, checked against clang when it
was generated; an expression our analysis does not type is in it as "@?" and its reason.

Run it again after changing type_cases.txt or what the analysis types. A case clang reports an
error for, or one where ours and clang disagree, stops the run.
"""
import argparse
import collections
import importlib.util
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "pp"))
sys.path.insert(0, os.path.join(HERE, "..", "parse"))
from compare_bodies import bodies_of  # noqa: E402
from compare_types import compare_rows, describe, load, load_typedefs, pair_instances  # noqa: E402

# tools/pp/gen_unit_cases.py, by its path: tools/parse and this folder have files of that name too.
_spec = importlib.util.spec_from_file_location("pp_gen_unit_cases", os.path.join(HERE, "..", "pp", "gen_unit_cases.py"))
_pp_cases = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_pp_cases)
c_string = _pp_cases.c_string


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
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--cases", default=os.path.join(HERE, "..", "..", "tests", "sema", "type_cases.txt"))
    parser.add_argument("--out", default=os.path.join(HERE, "..", "..", "tests", "sema", "sema_type_cases.inc"))
    parser.add_argument("--show-untyped", action="store_true", help="list the expressions ours did not type")
    args = parser.parse_args()

    cases = parse_cases(open(args.cases, encoding="utf-8").read())
    work = tempfile.mkdtemp(prefix="uc_sema_types_")
    failed = 0
    counts = collections.Counter()
    try:
        for index, case in enumerate(cases):
            folder = os.path.join(work, f"{index:03d}")
            os.makedirs(folder)
            with open(os.path.join(folder, "main.cpp"), "w", encoding="utf-8", newline="\n") as f:
                f.write(case["text"])
            command = [args.clang, "-std:c++20", "-Zp8", "-EHsc", "-w", "-fsyntax-only", "-Xclang", "-ast-dump", "-fno-color-diagnostics", "main.cpp"]
            result = subprocess.run(command, cwd=folder, capture_output=True, encoding="utf-8", errors="replace")
            if result.returncode != 0:
                sys.exit(f"case {case['name']}: clang failed:\n{result.stderr}")
            clang_path = os.path.join(folder, "clang.types")
            with open(clang_path, "w", encoding="utf-8", newline="\n") as f:
                for name, words in bodies_of(result.stdout.splitlines(), types=True):
                    f.write(name + "\t" + ("?" if words is None else " ".join(words)) + "\n")
            empty = os.path.join(folder, "predefines.h")
            open(empty, "w").close()
            job, jobs, ours_path = (os.path.join(folder, name) for name in ("job.txt", "jobs.txt", "ours.txt"))
            with open(job, "w", encoding="utf-8", newline="\n") as f:
                f.write(f"cwd {folder}\nmain main.cpp\npredefines {empty}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n")
            with open(jobs, "w", encoding="utf-8", newline="\n") as f:
                f.write(f"{job}\t{ours_path}\n")
            ran = subprocess.run([os.path.abspath(args.ucc_frontend), "--jobs", jobs, "--types"], capture_output=True)
            if ran.returncode != 0:
                sys.exit(f"case {case['name']}: ucc-frontend failed:\n{ran.stdout.decode(errors='replace')}{ran.stderr.decode(errors='replace')}")
            case["expected"] = open(ours_path + ".types", encoding="utf-8").read()
            theirs = load(clang_path)
            ours = load(ours_path + ".types")
            paired = 0
            typedefs = load_typedefs(ours_path + ".typedefs")
            # The bodies of template instances: all of ours must be among clang's.
            my_instances = load(ours_path + ".types", instances=True)
            both, clangs = pair_instances(my_instances, load(clang_path, instances=True), typedefs)
            if len(both) != len(my_instances):
                failed += 1
                missing = [row[0] for row in my_instances if row not in both]
                print(f"case {case['name']}: clang has no instance like ours: {missing[0]}")
            verdicts = list(compare_rows(ours, theirs, typedefs)) + [v for v in compare_rows(both, clangs, typedefs) if v[3] != "paired"]
            for name, a, at, verdict, mine, my_category, their, their_category in verdicts:
                if verdict == "paired":
                    paired += 1
                    continue
                counts[verdict] += 1
                if verdict.startswith("different") or verdict in ("call different", "calls not aligned", "constructor different", "operator different"):
                    failed += 1
                    print(f"case {case['name']}: " + describe(name, a, at, verdict, mine, my_category, their, their_category))
                elif verdict == "constructor not resolved" and args.show_untyped:
                    print(f"case {case['name']}: {name}, word {at}: a variable's constructor is {their.replace('~', ' ')}, not resolved")
                elif verdict == "not typed" and args.show_untyped:
                    print(f"case {case['name']}: {name}, word {at}: {a[at][0]} is {their.replace('~', ' ')} {their_category}, not typed ({mine[1:]})")
            if paired != len(theirs) or paired != len(ours):
                failed += 1
                print(f"case {case['name']}: {len(ours)} function bodies of ours and {len(theirs)} of clang's, {paired} with the same words")
                for (n1, w1, *_), (n2, w2, *_) in zip(ours, theirs):
                    if (n1, w1) != (n2, w2):
                        print(f"    ours:  {n1} {' '.join(w1)}\n    clang: {n2} {' '.join(w2)}")
                        break
    finally:
        shutil.rmtree(work, ignore_errors=True)
    total = sum(counts.values())
    print(f"{len(cases)} cases, {total} expressions: {counts['same'] + counts['same by names']} as clang has them, "
          f"{counts['different'] + counts['different category']} different, {counts['not typed']} not typed")
    if failed:
        sys.exit("not written: ours and clang's disagree")
    with open(args.out, "w", encoding="utf-8", newline="\n") as f:
        f.write("// Generated by tools/sema/gen_type_cases.py from tests/sema/type_cases.txt, checked against clang. Do not edit.\n")
        f.write("const TypeCase kTypeCases[] = {\n")
        for case in cases:
            f.write(f"    {{{c_string(case['name'])},\n     {c_string(case['text'])},\n     {c_string(case['expected'])}}},\n")
        f.write("};\n")
    print(f"written to {os.path.normpath(args.out)}")


if __name__ == "__main__":
    sys.exit(main())
