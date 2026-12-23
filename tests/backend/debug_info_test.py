#!/usr/bin/env python3
"""Our backend writes no debug information yet, so a module with it must become the same object as
the module without it: every case of tests/ir/cases, written both ways by the frontend.

    debug_info_test.py <ucc-frontend> <ucc-backend> <work dir>
"""
import concurrent.futures
import os
import pathlib
import subprocess
import sys

REPO = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "tests/ir"))
import debug_info_test as modules  # noqa: E402


def main():
    frontend, backend, work = sys.argv[1], sys.argv[2], pathlib.Path(sys.argv[3]).resolve()
    cases, failed = modules.write_modules(frontend, work, [])

    def compile_both(index):
        objects = []
        for kind in ("debug", "plain"):
            obj = work / f"{index}.{kind}.obj"
            ran = subprocess.run([backend, "compile", str(work / f"{index}.{kind}.ll"), "-o", str(obj)], capture_output=True, text=True, timeout=60)
            objects.append((ran.returncode, obj.read_bytes() if obj.exists() else b"", ran.stderr.strip()))
        return objects

    failures = int(failed)
    compiled = 0
    with concurrent.futures.ThreadPoolExecutor(os.cpu_count()) as pool:
        for case, (debug, plain) in zip(cases, pool.map(compile_both, range(len(cases)))):
            compiled += plain[0] == 0
            if debug[:2] != plain[:2]:
                failures += 1
                print(f"case {case['name']}: with debug information, " + (debug[2] or "another object"))
    print(f"{len(cases)} modules, {compiled} compiled, {failures} failures")
    return 1 if failures or not compiled else 0


if __name__ == "__main__":
    sys.exit(main())
