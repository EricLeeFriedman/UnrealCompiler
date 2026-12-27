#!/usr/bin/env python3
"""Runs modules through our own code generator, for what no suite has in it (docs/backend/codegen.md).

    codegen_test.py <jcc-backend> <jcc-objrun> <work folder>

Every tests/backend/codegen/*.ll is a program that returns 0 when all is well. It is run by the
interpreter first, which must agree that it is right, then compiled and run. (A module whose first
line is "; not interpreted: <why>" has something the interpreter does not do. "; bytes 2: 0faef0" says that
these are twice in the object, which is for instructions that make no difference to what is computed.
"; optimized bytes 2: 0faef0" says so of the object that is made with --opt, which has to work too.)

What the generator does not do must be an error, so that LLVM compiles the file, and never wrong code:
REFUSED has some of it.

Every module there and in tests/ir/cases that has a coroutine is also printed with its coroutines made into
ordinary functions, which must be a module with nothing of them left in it.

Then every module of tests/ir/cases is compiled, for the checks a debug or sanitizer build has in it:
what is not generated yet is an error, but nothing may stop the program.
"""
import glob
import os
import platform
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))

# Vectors of elements that no register holds, and of ones that are not whole bytes. (The type of %a, the
# result's, and what it is.)
REFUSED = (
    ("<2 x i128>", "<2 x i128>", "add <2 x i128> %a, %a"),
    ("<2 x i128>", "<2 x i128>", "lshr <2 x i128> %a, <i128 48, i128 80>"),
    ("<2 x i128>", "<2 x i32>", "trunc <2 x i128> %a to <2 x i32>"),
    ("<2 x i64>", "<2 x i128>", "zext <2 x i64> %a to <2 x i128>"),
    ("<2 x i128>", "<2 x i1>", "icmp ult <2 x i128> %a, zeroinitializer"),
    ("i126", "<18 x i7>", "bitcast i126 %a to <18 x i7>"),
)


def main():
    if not sys.platform.startswith("linux") or platform.machine() not in ("x86_64", "AMD64"):
        print("SKIPPED: jcc-objrun runs objects on Linux x86-64 only")
        return 0
    backend, objrun, work = sys.argv[1:4]
    os.makedirs(work, exist_ok=True)
    failed = 0
    modules = sorted(glob.glob(os.path.join(HERE, "codegen", "*.ll")))
    for module in modules:
        name = os.path.basename(module)
        obj = os.path.join(work, name[:-3] + ".obj")
        steps = [("the interpreter", [objrun, module]),
                 ("compiling with /Gy and /Gw", [backend, "compile", "--function-sections", "--data-sections", module, "-o", obj]),
                 ("the object with /Gy and /Gw", [objrun, obj]),
                 ("compiling", [backend, "compile", module, "-o", obj]), ("the object", [objrun, obj])]
        with open(module, encoding="utf-8") as f:
            if f.readline().startswith("; not interpreted: "):
                steps = steps[1:]
        for what, command in steps:
            r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=60)
            if r.returncode != 0:
                print(f"{name}: {what}: exit status {r.returncode}\n{r.stdout}{r.stderr}")
                failed += 1
                break
        else:
            with open(module, encoding="utf-8") as f, open(obj, "rb") as made:
                wanted, code = re.findall(r"^; bytes (\d+): ([0-9a-f]+)$", f.read(), re.M), made.read()
            # (A function that had too few registers is generated a second time, from what the first time left. It has to come out the same.)
            r = subprocess.run([backend, "compile", "--twice", module, "-o", obj], capture_output=True, encoding="utf-8", errors="replace", timeout=60)
            with open(obj, "rb") as made:
                same = r.returncode == 0 and made.read() == code
            if not same:
                print(f"{name}: generated twice (--twice), its object is another one: exit status {r.returncode}\n{r.stderr}")
                failed += 1
            wrong = [(n, b, code.count(bytes.fromhex(b))) for n, b in wanted if code.count(bytes.fromhex(b)) != int(n)]
            for n, b, found in wrong:
                print(f"{name}: {b} is {found} times in the object, not {n}")
            failed += bool(wrong)
            with open(module, encoding="utf-8") as f:
                wanted = re.findall(r"^; optimized bytes (\d+): ([0-9a-f]+)$", f.read(), re.M)
            if not wanted:
                continue
            for command in ([backend, "compile", "--opt", module, "-o", obj], [objrun, obj]):
                r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=60)
                if r.returncode != 0:
                    print(f"{name}: with --opt: exit status {r.returncode}\n{r.stdout}{r.stderr}")
                    failed += 1
                    break
            else:
                with open(obj, "rb") as made:
                    code = made.read()
                wrong = [(n, b, code.count(bytes.fromhex(b))) for n, b in wanted if code.count(bytes.fromhex(b)) != int(n)]
                for n, b, found in wrong:
                    print(f"{name}: {b} is {found} times in the object made with --opt, not {n}")
                failed += bool(wrong)
    print(f"{len(modules) - failed} of {len(modules)} programs work")
    refused = os.path.join(work, "refused.ll")
    for given, made, operation in REFUSED:
        with open(refused, "w", encoding="utf-8") as f:
            f.write(f"define void @f({given} %a, ptr %to) {{\n  %r = {operation}\n  store {made} %r, ptr %to\n  ret void\n}}\n")
        r = subprocess.run([backend, "compile", refused, "-o", refused + ".obj"], capture_output=True, encoding="utf-8", errors="replace", timeout=60)
        if r.returncode != 1 or "not generated: f: " not in r.stderr:
            print(f"{operation}: exit status {r.returncode} and not refused\n{r.stderr}")
            failed += 1
    cases = sorted(glob.glob(os.path.join(HERE, "..", "ir", "cases", "*.ll")))
    obj = os.path.join(work, "case.obj")
    split = os.path.join(work, "split.ll")
    coroutines = [m for m in modules + cases if "@llvm.coro." in open(m, encoding="utf-8").read()]
    for module in coroutines:
        for command in ([backend, "print", "--split-coroutines", module, "-o", split], [backend, "roundtrip", split]):
            r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=60)
            left = [] if r.returncode else [line for line in open(split, encoding="utf-8") if "call" in line and "@llvm.coro." in line or " presplitcoroutine" in line]
            if r.returncode or left:
                print(f"{os.path.basename(module)}: its coroutines, split: exit status {r.returncode}\n{r.stderr}{''.join(left)}")
                failed += 1
                break
    print(f"{len(coroutines)} modules with coroutines")

    def stopped(batch):
        command = [backend, "compile"] + [a for module in batch for a in (module, "-o", obj)]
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
    return 1 if failed or not modules or not coroutines else 0


if __name__ == "__main__":
    sys.exit(main())
