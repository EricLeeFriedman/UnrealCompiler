#!/usr/bin/env python3
"""The optimizer (docs/backend/optimizer.md) on small modules made for it.

    opt_test.py <ucc-backend> <ucc-objrun> <work folder>

Every tests/backend/opt/*.ll is a program that returns 0 when all is well. The interpreter runs it as it is
and as the optimizer leaves it, and our code generator compiles it with the optimizer, with each pass off by
itself, and stopped after the first few changes. Comment lines at its top say what the optimized module's text
must look like, by regular expressions (and "; not interpreted: <why>" on the first that the interpreter
does not run it):

    ; gone: <what no line has>
    ; want: <what is somewhere in it>
    ; count <n>: <what is there that many times>
    ; bytes <n>: <the bytes that are in the object's code that many times, in hexadecimal>

The modules of tests/backend/codegen are compiled with the optimizer and run too.
"""
import glob
import os
import platform
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
PASSES = "ipfrlbudtjhwsacmk"


def main():
    if not sys.platform.startswith("linux") or platform.machine() not in ("x86_64", "AMD64"):
        print("SKIPPED: ucc-objrun runs objects on Linux x86-64 only")
        return 0
    backend, objrun, work = sys.argv[1:4]
    os.makedirs(work, exist_ok=True)
    failed = 0

    def run(module, what, command):
        nonlocal failed
        r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=120)
        if r.returncode != 0:
            print(f"{os.path.basename(module)}: {what}: exit status {r.returncode}\n{r.stdout[-400:]}{r.stderr[-800:]}")
            failed += 1
        return r.returncode == 0

    def compiled(module, flags):
        nonlocal failed
        obj = os.path.join(work, os.path.basename(module)[:-3] + ".obj")
        what = " ".join(flags)
        if run(module, "compiling with " + what, [backend, "compile", "--opt", "--opt-check", *flags, module, "-o", obj]):
            run(module, "the object made with --opt " + what, [objrun, obj])
            # (A function that had too few registers is generated a second time, from what the first time left. It has to come out the same.)
            if run(module, "generating twice with " + what, [backend, "compile", "--opt", "--twice", *flags, module, "-o", obj + ".twice"]):
                with open(obj, "rb") as once, open(obj + ".twice", "rb") as twice:
                    if once.read() != twice.read():
                        print(f"{os.path.basename(module)}: generated twice (--opt --twice {what}), its object is another one")
                        failed += 1

    modules = sorted(glob.glob(os.path.join(HERE, "opt", "*.ll")))
    for module in modules:
        optimized = os.path.join(work, os.path.basename(module)[:-3] + ".opt.ll")
        with open(module, encoding="utf-8") as f:
            source = f.read()
        interpreted = not source.startswith("; not interpreted: ")
        if interpreted:
            run(module, "the interpreter", [objrun, module])
        if not run(module, "optimizing", [backend, "opt", module, "-o", optimized]):
            continue
        if interpreted:
            run(module, "the interpreter, on the optimized module", [objrun, optimized])
        compiled(module, [])
        for count, code in re.findall(r"^; bytes (\d+): ([0-9a-f]+)$", source, re.M):
            with open(os.path.join(work, os.path.basename(module)[:-3] + ".obj"), "rb") as f:
                found = f.read().count(bytes.fromhex(code))
            if found != int(count):
                print(f"{os.path.basename(module)}: `{code}` is in the object {found} times, not {count}")
                failed += 1
        for letter in PASSES:
            compiled(module, ["--no-pass=" + letter])
        for limit in (1, 2, 5, 10, 20):
            compiled(module, ["--opt-limit=%d" % limit])
        with open(optimized, encoding="utf-8") as f:
            text = f.read()
        wants = re.findall(r"^; (gone|want|count (\d+)): (.*)$", source, re.M)
        for kind, count, pattern in wants:
            found = len(re.findall(pattern, text, re.M))
            if (kind == "gone" and found) or (kind == "want" and not found) or (count and found != int(count)):
                print(f"{os.path.basename(module)}: `{pattern}` is in the optimized module {found} times, not as `{kind}` says ({optimized})")
                failed += 1
    others = sorted(glob.glob(os.path.join(HERE, "codegen", "*.ll")))
    for module in others:
        compiled(module, [])
    print(f"{len(modules)} modules for the optimizer and {len(others)} for the code generator, {failed} failures")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
