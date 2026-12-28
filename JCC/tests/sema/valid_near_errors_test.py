#!/usr/bin/env python3
"""Valid programs that stand close to an error: any error `jcc-frontend --check` gives in one is a false one.

    python3 tests/sema/valid_near_errors_test.py <jcc-frontend> [--clang <clang++ 20.1.8>] [FILE ...]

A file (default: all of tests/sema/valid_near_errors/*.txt) holds many small programs, each after a line "//--- name"
("//--- c name" for C). With --clang, clang must accept each one too (Windows target, C++20 or C17): do that after adding
one, as a program clang rejects is a mistake in the file.
"""
import argparse
import os
import re
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
SYSROOT = HERE.parent / "conformance" / "sysroot"
CLANG = ["--target=x86_64-pc-windows-msvc", "-fms-extensions", "-fms-compatibility", "-fsyntax-only", "-w", "-nostdinc",
         "-isystem", str(SYSROOT / "include")]


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("jcc_frontend")
    p.add_argument("--clang")
    p.add_argument("files", nargs="*", type=Path)
    a = p.parse_args()
    frontend = os.path.abspath(a.jcc_frontend)

    def check(program):
        """What is wrong with one program, or \"\""""
        name, source, is_c = program
        if a.clang:
            language = ["-xc", "-std=c17"] if is_c else ["-xc++", "-std=c++20", "-fcxx-exceptions", "-fexceptions"]
            r = subprocess.run([a.clang, *CLANG, *language, str(source)], capture_output=True, text=True, errors="replace")
            if r.returncode:
                return f"CLANG REJECTS {name}\n" + "\n".join([l for l in r.stderr.splitlines() if "error" in l][:3])
        predefines = SYSROOT / ("predefines_c.h" if is_c else "predefines_cxx.h")
        job, jobs = source.with_suffix(".job"), source.with_suffix(".jobs")
        job.write_text(f"cwd {source.parent}\nmain {source}\nS {SYSROOT / 'include'}\npredefines {predefines}\nlang {'c' if is_c else 'c++'}\n",
                       encoding="utf-8", newline="\n")
        jobs.write_text(f"{job}\t{source.with_suffix('')}\n", encoding="utf-8", newline="\n")
        r = subprocess.run([frontend, "--jobs", str(jobs), "--check"], capture_output=True, text=True, errors="replace")
        errors = re.findall(r"^  error .*", r.stdout + r.stderr, re.M)
        if errors:
            return f"FALSE ERROR {name}\n" + "\n".join(errors[:4])
        if r.returncode != 0 or not re.search(r" errors \d+", r.stdout):
            return f"NO ANSWER {name}: exit {r.returncode}\n{(r.stdout + r.stderr)[-300:]}"
        return ""

    with tempfile.TemporaryDirectory() as tmp:
        folder = Path(tmp).resolve()  # (Windows may give a short name, "RUNNER~1", which the frontend finds in no listing)
        programs = []
        for file in a.files or sorted((HERE / "valid_near_errors").glob("*.txt")):
            for i, part in enumerate(re.split(r"^//--- ", file.read_text(encoding="utf-8"), flags=re.M)[1:]):
                name, body = part.split("\n", 1)
                is_c = name.startswith("c ")
                source = folder / f"{file.stem}_{i:03}.{'c' if is_c else 'cpp'}"
                source.write_text(body, encoding="utf-8", newline="\n")
                programs.append((f"{file.stem}: {name}", source, is_c))
        with ThreadPoolExecutor(os.cpu_count()) as pool:
            wrong = [w for w in pool.map(check, programs) if w]
    print("\n".join(wrong + [f"valid near errors: {len(programs) - len(wrong)} of {len(programs)} pass"]))
    return 1 if wrong or not programs else 0


if __name__ == "__main__":
    sys.exit(main())
