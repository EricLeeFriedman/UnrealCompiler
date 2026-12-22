#!/usr/bin/env python3
"""Runs modules through our own code generator, for what no suite has in it (docs/backend/codegen.md).

    codegen_test.py <ucc-backend> <ucc-objrun> <work folder>

Every tests/backend/codegen/*.ll is a program that returns 0 when all is well. It is run by the
interpreter first, which must agree that it is right, then compiled and run. (A module whose first
line is "; not interpreted: <why>" has something the interpreter does not do.)

Then every module of tests/ir/cases is compiled, for the checks a debug or sanitizer build has in it:
what is not generated yet is an error, but nothing may stop the program.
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
        steps = [("the interpreter", [objrun, module]), ("compiling", [backend, "compile", module, "-o", obj]), ("the object", [objrun, obj])]
        with open(module, encoding="utf-8") as f:
            if f.readline().startswith("; not interpreted: "):
                steps = steps[1:]
        for what, command in steps:
            r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=60)
            if r.returncode != 0:
                print(f"{name}: {what}: exit status {r.returncode}\n{r.stdout}{r.stderr}")
                failed += 1
                break
    print(f"{len(modules) - failed} of {len(modules)} programs work")
    cases = sorted(glob.glob(os.path.join(HERE, "..", "ir", "cases", "*.ll")))
    obj = os.path.join(work, "case.obj")

    def stopped(batch):
        command = [backend, "compile", "--no-handlers"] + [a for module in batch for a in (module, "-o", obj)]
        r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=600)
        if r.returncode in (0, 1) and "runtime error" not in r.stderr:
            return []
        if len(batch) == 1:
            return [(batch[0], r.returncode, r.stderr)]
        return stopped(batch[:len(batch) // 2]) + stopped(batch[len(batch) // 2:])

    for start in range(0, len(cases), 100):
        for module, status, text in stopped(cases[start:start + 100]):
            print(f"{os.path.basename(module)}: compiling stopped: exit status {status}\n{text[:2000]}")
            failed += 1
    return 1 if failed or not modules else 0


if __name__ == "__main__":
    sys.exit(main())
