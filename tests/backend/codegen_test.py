#!/usr/bin/env python3
"""Runs modules through our own code generator, for what no suite has in it (docs/backend/codegen.md).

    codegen_test.py <ucc-backend> <ucc-objrun> <work folder>

Every tests/backend/codegen/*.ll is a program that returns 0 when all is well. It is run by the
interpreter first, which must agree that it is right, then compiled and run.
"""
import glob
import os
import platform
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def main():
    if not sys.platform.startswith("linux") or platform.machine() not in ("x86_64", "AMD64"):
        print("SKIPPED: ucc-objrun runs objects on Linux x86-64 only")
        return 0
    backend, objrun, work = sys.argv[1:4]
    os.makedirs(work, exist_ok=True)
    failed = 0
    modules = sorted(glob.glob(os.path.join(HERE, "codegen", "*.ll")))
    for module in modules:
        name = os.path.basename(module)
        obj = os.path.join(work, name[:-3] + ".obj")
        for what, command in (("the interpreter", [objrun, module]), ("compiling", [backend, "compile", module, "-o", obj]), ("the object", [objrun, obj])):
            r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=60)
            if r.returncode != 0:
                print(f"{name}: {what}: exit status {r.returncode}\n{r.stdout}{r.stderr}")
                failed += 1
                break
    print(f"{len(modules) - failed} of {len(modules)} programs work")
    return 1 if failed or not modules else 0


if __name__ == "__main__":
    sys.exit(main())
