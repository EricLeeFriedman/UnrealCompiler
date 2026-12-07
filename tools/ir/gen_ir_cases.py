#!/usr/bin/env python3
r"""Writes tests/ir/ir_cases.inc from tests/ir/ir_cases.txt: each case with the LLVM module generated for it.

    python tools/ir/gen_ir_cases.py --sema-dump build/default/tests/sema/Release/sema_dump.exe

Every case defines `int run()`. It is checked by running it: clang compiles the case itself
and a main that prints what run() returns, and that is what the answer should be. Then
`sema_dump --ir` writes the case's module, clang compiles that module in place of the case,
once without optimization and once with (-O2), and both programs must print the same number.
So what is recorded is IR that LLVM accepts and that computes what clang's own does.

Running a case does not show that its functions could be called from code clang compiled,
since both sides of every call are ours. So each function's signature is also compared with
the one in clang's own IR for the case (`-emit-llvm`): the machine type of the result and of
each parameter, and which parameter is the pointer a result is returned through.

The module then goes into the generated file with the case's text, and the unit test, which
needs no clang, requires the same module.

A function that is not generated is a failure, except in a case whose name starts with
"not_generated": those record what is left out and why.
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


DEFINE = re.compile(r'^define\s+(.*?)@"?([^"(]+)"?\((.*)\)[^)]*\{\s*$')
MACHINE_TYPE = re.compile(r"^(ptr|void|float|double|i\d+)$")


def signatures(text):
    """Each defined function's name to its shape: the result's machine type, then each
    parameter's, "sret" for the pointer a result is returned through."""
    found = {}
    for line in text.split("\n"):
        m = DEFINE.match(line)
        if not m:
            continue
        before, name, params = m.groups()
        result = [word for word in before.split() if MACHINE_TYPE.match(word)]
        shape = [result[-1] if result else "?"]
        depth = 0
        current = ""
        pieces = []
        for ch in params:
            if ch in "([":
                depth += 1
            elif ch in ")]":
                depth -= 1
            if ch == "," and depth == 0:
                pieces.append(current)
                current = ""
            else:
                current += ch
        if current.strip():
            pieces.append(current)
        for piece in pieces:
            words = piece.split()
            shape.append("sret" if any(word.startswith("sret") for word in words) else words[0])
        found[name] = shape
    return found


GLOBAL = re.compile(r'^@"?([^"\s=]+)"?\s*=\s*(.*?)\b(global|constant)\b')
SHARED = ("linkonce_odr", "weak_odr", "linkonce", "weak", "available_externally")


def linkages(text):
    """Each function and variable the module defines, to how the linker treats it: "internal"
    (this object file's own), "shared" (every object file that needs it brings one and the
    linker keeps one), or "strong" (the one definition in the program), and "+dllexport" when
    the DLL exports it. Two object files that both define a strong one do not link, and one that
    is missing is missed by every other object file."""
    found = {}
    for line in text.split("\n"):
        m = DEFINE.match(line)
        if m:
            name, words = m.group(2), m.group(1).split()
        else:
            g = GLOBAL.match(line)
            if not g or " external " in f" {g.group(2)} " or g.group(2).startswith("extern_weak"):
                continue
            name, words = g.group(1), g.group(2).split()
        if "internal" in words or "private" in words:
            kind = "internal"
        elif any(w in SHARED for w in words):
            kind = "shared"
        else:
            kind = "strong"
        found[name] = kind + ("+dllexport" if "dllexport" in words else "")
    return found


def clang_ir(clang, folder):
    command = [clang, "--target=x86_64-pc-windows-msvc", "-msse4.2", "-std=c++20", "-w", "-O0", "-S", "-emit-llvm", "-o", "theirs.ll", "main.cpp"]
    built = subprocess.run(command, cwd=folder, capture_output=True, encoding="utf-8", errors="replace")
    if built.returncode != 0:
        sys.exit(f"clang could not write its IR:\n{built.stderr}")
    return open(os.path.join(folder, "theirs.ll"), encoding="utf-8").read()


def build_and_run(clang, folder, source, exe, optimize):
    command = [clang, "--target=x86_64-pc-windows-msvc", "-msse4.2", "-std=c++20", "-w", "-O2" if optimize else "-O0", source, "driver.cpp", "-o", exe]
    built = subprocess.run(command, cwd=folder, capture_output=True, encoding="utf-8", errors="replace")
    if built.returncode != 0:
        return None, built.stderr
    try:
        ran = subprocess.run([os.path.join(folder, exe)], cwd=folder, capture_output=True, encoding="utf-8", errors="replace", timeout=60)
    except subprocess.TimeoutExpired:
        return None, f"{exe} did not finish in a minute"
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
    compared = 0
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
            ran = subprocess.run([os.path.abspath(args.sema_dump), "--jobs", jobs, "--ir", "--no-debug-info"], capture_output=True)
            if ran.returncode != 0:
                sys.exit(f"case {case['name']}: sema_dump failed:\n{ran.stdout.decode(errors='replace')}{ran.stderr.decode(errors='replace')}")
            case["expected"] = open(ours_path + ".ll", encoding="utf-8").read()
            functions += case["expected"].count("\ndefine ")
            left_out = [line for line in case["expected"].split("\n") if line.startswith("; not generated")]
            if left_out and not case["name"].startswith("not_generated"):
                failures += 1
                print(f"case {case['name']}: " + "\n    ".join(left_out))
                continue
            their_ir = clang_ir(args.clang, folder)
            theirs = signatures(their_ir)
            for name, shape in signatures(case["expected"]).items():
                if name not in theirs:
                    continue  # one clang did not need to write: nothing calls it
                compared += 1
                if theirs[name] != shape:
                    failures += 1
                    print(f"case {case['name']}: {name} is {' '.join(shape)}; clang's is {' '.join(theirs[name])}")
            # Linking with other object files: what both define must be linked the same way, and
            # what clang's alone must define (strong, or exported) must be in ours too.
            # (A function of a template's instance for a lambda or a class declared in a function
            # is this object file's own in clang's and kept once in ours: either links, as its
            # name is the program's only one. An inline constant of a namespace, shared in clang's,
            # may be this object file's own copy in ours, so that LLVM can make it a constant:
            # every object file that uses it has its own, so that links too.)
            our_links, their_links = linkages(case["expected"]), linkages(their_ir)
            for name, kind in their_links.items():
                mine = our_links.get(name)
                if name.startswith("llvm.") or case["name"].startswith("not_generated") or (mine == "shared" and kind == "internal") or (mine == "internal" and kind == "shared"):
                    continue
                if mine is None and (kind.startswith("strong") or kind.endswith("dllexport")):
                    failures += 1
                    print(f"case {case['name']}: clang's object file defines {name} ({kind}); ours does not")
                elif mine is not None and mine != kind:
                    failures += 1
                    print(f"case {case['name']}: {name} is {mine}; clang's is {kind}")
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
    print(f"{len(cases)} cases, {functions} functions generated, {compared} signatures the same as clang's, {failures} failures")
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
