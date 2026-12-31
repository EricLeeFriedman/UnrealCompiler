#!/usr/bin/env python3
"""The optimizer (docs/backend/optimizer.md) on small modules made for it.

    opt_test.py <jcc-backend> <jcc-objrun> <work folder>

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
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
PASSES = "ipfrlbudtjhwsacmkvqneo"


def check(backend, objrun, work, module, is_own):
    """What is wrong with one module: a line for each."""
    wrong = []
    name = os.path.basename(module)
    obj = os.path.join(work, name[:-3] + ".obj")

    def run(what, command):
        r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=120)
        if r.returncode != 0:
            wrong.append(f"{name}: {what}: exit status {r.returncode}\n{r.stdout[-400:]}{r.stderr[-800:]}")
        return r.returncode == 0

    def compiled(flags):
        what = " ".join(flags)
        if run("compiling with " + what, [backend, "compile", "--opt", "--opt-check", *flags, module, "-o", obj]):
            run("the object made with --opt " + what, [objrun, obj])
            # (A function that had too few registers is generated a second time, from what the first time left. It has to come out the same.)
            if run("generating twice with " + what, [backend, "compile", "--opt", "--twice", *flags, module, "-o", obj + ".twice"]):
                with open(obj, "rb") as once, open(obj + ".twice", "rb") as twice:
                    if once.read() != twice.read():
                        wrong.append(f"{name}: generated twice (--opt --twice {what}), its object is another one")

    if not is_own:
        compiled([])
        compiled(["--random-hints"])
        return wrong
    optimized = os.path.join(work, name[:-3] + ".opt.ll")
    with open(module, encoding="utf-8") as f:
        source = f.read()
    interpreted = not source.startswith("; not interpreted: ")
    if interpreted:
        run("the interpreter", [objrun, module])
    if not run("optimizing", [backend, "opt", module, "-o", optimized]):
        return wrong
    if interpreted:
        run("the interpreter, on the optimized module", [objrun, optimized])
    compiled([])
    for count, code in re.findall(r"^; bytes (\d+): ([0-9a-f]+)$", source, re.M):
        with open(obj, "rb") as f:
            found = f.read().count(bytes.fromhex(code))
        if found != int(count):
            wrong.append(f"{name}: `{code}` is in the object {found} times, not {count}")
    compiled(["--random-hints"])
    for letter in PASSES:
        compiled(["--no-pass=" + letter])
    for limit in (1, 2, 5, 10, 20):
        compiled(["--opt-limit=%d" % limit])
    with open(optimized, encoding="utf-8") as f:
        text = f.read()
    for kind, count, pattern in re.findall(r"^; (gone|want|count (\d+)): (.*)$", source, re.M):
        found = len(re.findall(pattern, text, re.M))
        if (kind == "gone" and found) or (kind == "want" and not found) or (count and found != int(count)):
            wrong.append(f"{name}: `{pattern}` is in the optimized module {found} times, not as `{kind}` says ({optimized})")
    return wrong


def main():
    if not sys.platform.startswith("linux") or platform.machine() not in ("x86_64", "AMD64"):
        print("SKIPPED: jcc-objrun runs objects on Linux x86-64 only")
        return 0
    backend, objrun, work = sys.argv[1:4]
    modules = sorted(glob.glob(os.path.join(HERE, "opt", "*.ll")))
    others = sorted(glob.glob(os.path.join(HERE, "codegen", "*.ll")))
    wrong = []
    with ThreadPoolExecutor(os.cpu_count() or 4) as pool:
        for folder, these in (("opt", modules), ("codegen", others)):
            made = os.path.join(work, folder)
            os.makedirs(made, exist_ok=True)
            for lines in pool.map(lambda module: check(backend, objrun, made, module, folder == "opt"), these):
                wrong += lines
    for line in wrong:
        print(line)
    print(f"{len(modules)} modules for the optimizer and {len(others)} for the code generator, {len(wrong)} failures")
    return 1 if wrong else 0


if __name__ == "__main__":
    sys.exit(main())
