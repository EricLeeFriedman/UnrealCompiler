#!/usr/bin/env python3
r"""The two steps every backend test is made of: a module to an object, and objects to a result.

    compile_module(backend, ll_path, obj_path) -> (ok, log)
    run_objects([obj, ...], timeout=60, args=(), entry=None) -> (exit status, stdout, stderr)

A backend is "llvm-O0", "llvm-O1" or "llvm-O2" (clang compiling the module for
x86_64-pc-windows-msvc at that level: the reference), "printed-O0" or "printed-O2" (the same after
our reader and printer), "interp" (no object: ucc-objrun runs the module itself with the backend's
interpreter, once ucc-backend has checked it), "ours" (our own backend), "ours-on-O2" (our own
backend on the module as LLVM's -O2 passes leave it: our code generator alone, on optimized IR),
"ours-opt" (our own optimizer and backend), "opt-O0" and "opt-interp" (the module our optimizer made,
compiled by LLVM without optimizing or run by the interpreter: our optimizer alone), or a command with
{in} and {out} in it:

    "build/release/bin/ucc-backend compile {in} -o {out}"

Objects are run by ucc-objrun (tests/objrun), which loads Windows x64 objects on Linux x86-64: no
Windows and no linker. The exit status is the program's; negative when a signal ended it; None
when it ran out of time. 120 means ucc-objrun could not load the objects and 121 that the
program needed what its stand-in runtime lacks; either way the reason is on stderr, on a line
that starts with "ucc-objrun:".

As a command, it does both for one module and prints the result:

    python3 tools/backend/backends.py llvm-O2 module.ll [--entry <symbol>] [--objrun <exe>]
"""
import argparse
import os
import re
import shlex
import shutil
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
TRIPLE = "x86_64-pc-windows-msvc"
LLVM_BACKENDS = {"llvm-O0": "-O0", "llvm-O1": "-O1", "llvm-O2": "-O2"}
# LLVM again, on the module as our own reader and printer hand it on (docs/backend-testing.md).
PRINTED_BACKENDS = {"printed-O0": "llvm-O0", "printed-O2": "llvm-O2"}
# Our interpreter (src/backend/interp.cpp): the "object" is the module itself, which ucc-objrun runs.
INTERP_BACKEND = "interp"
# Our own backend (src/backend/codegen.cpp), by `ucc-backend compile`.
OUR_BACKEND = "ours"
# The same on what LLVM's optimizer makes of the module: what our code generator does with optimized IR.
OUR_BACKEND_ON_O2 = "ours-on-O2"
# Our own optimizer (src/backend/opt.h) before our code generator, before LLVM at -O0, and before the interpreter. What is in
# UCC_OPT_FLAGS goes to it too, as in UCC_OPT_FLAGS=--no-pass=ir.
OUR_OPTIMIZED = "ours-opt"
OPTIMIZED_BACKENDS = {"opt-O0": "llvm-O0", "opt-interp": INTERP_BACKEND}
# The backends of ours that make a Windows object (which only ucc-objrun or Windows runs).
OURS = (OUR_BACKEND, OUR_BACKEND_ON_O2, OUR_OPTIMIZED)
REFUSED, UNSUPPORTED = 120, 121

_clang_major = {}


def clang_major(clang):
    if clang not in _clang_major:
        try:
            out = subprocess.run([clang, "--version"], capture_output=True, encoding="utf-8").stdout
        except OSError:
            out = ""
        m = re.search(r"clang version (\d+)", out)
        _clang_major[clang] = int(m.group(1)) if m else 0
    return _clang_major[clang]


def for_older_clang(text, major):
    """A module written for the pinned LLVM (20), as an older clang reads it."""
    if major and major < 19:
        text = re.sub(r"@llvm\.va_(start|end|copy)\.p0\b", r"@llvm.va_\1", text)
    return text


def default_ucc_backend():
    found = os.environ.get("UCC_BACKEND_EXE")
    if found:
        return found
    for config in ("release", "relwithdebinfo", "debug", ""):
        candidate = os.path.join(REPO, "build", config, "bin", "ucc-backend")
        if os.path.exists(candidate):
            return candidate
    return "ucc-backend"


CRASHED = "the compiler crashed (status"  # at the end of compile_module's log, when it did


def compile_module(backend, ll_path, obj_path, clang="clang", timeout=600):
    """(ok, log): `ll_path` compiled to the COFF object `obj_path` by `backend`."""
    opt_flags = shlex.split(os.environ.get("UCC_OPT_FLAGS", ""))
    if backend in OPTIMIZED_BACKENDS:
        optimized = obj_path + ".opt.ll"
        try:
            r = subprocess.run([default_ucc_backend(), "opt", *opt_flags, ll_path, "-o", optimized], capture_output=True, stdin=subprocess.DEVNULL,
                               encoding="utf-8", errors="replace", timeout=timeout)
        except (subprocess.TimeoutExpired, OSError) as e:
            return False, f"ucc-backend opt: {e}"
        if r.returncode != 0:
            return False, "ucc-backend opt: " + (r.stdout + r.stderr)
        ll_path = optimized
        backend = OPTIMIZED_BACKENDS[backend]
    source = ll_path
    if backend == INTERP_BACKEND:
        try:
            r = subprocess.run([default_ucc_backend(), "check", ll_path], capture_output=True, stdin=subprocess.DEVNULL,
                               encoding="utf-8", errors="replace", timeout=timeout)
        except (subprocess.TimeoutExpired, OSError) as e:
            return False, f"ucc-backend check: {e}"
        if r.returncode != 0:
            return False, "ucc-backend check: " + (r.stdout + r.stderr)
        shutil.copyfile(ll_path, obj_path)
        return True, ""
    if backend in PRINTED_BACKENDS:
        # Through our IR first: read by our reader, written back by our printer, then LLVM.
        printed = obj_path + ".printed.ll"
        try:
            r = subprocess.run([default_ucc_backend(), "print", "--split-coroutines", ll_path, "-o", printed], capture_output=True, stdin=subprocess.DEVNULL,
                               encoding="utf-8", errors="replace", timeout=timeout)
        except (subprocess.TimeoutExpired, OSError) as e:
            return False, f"ucc-backend print: {e}"
        if r.returncode != 0:
            return False, "ucc-backend print: " + (r.stdout + r.stderr)
        ll_path = source = printed
        backend = PRINTED_BACKENDS[backend]
    if backend == OUR_BACKEND_ON_O2:
        source = obj_path + ".O2.ll"
        try:
            r = subprocess.run([clang, f"--target={TRIPLE}", "-S", "-emit-llvm", "-O2", "-w", "-x", "ir", ll_path, "-o", source], capture_output=True,
                               stdin=subprocess.DEVNULL, encoding="utf-8", errors="replace", timeout=timeout)
        except (subprocess.TimeoutExpired, OSError) as e:
            return False, f"clang -O2: {e}"
        if r.returncode != 0:
            return False, "clang -O2: " + r.stderr
        ll_path = source
    if backend in LLVM_BACKENDS:
        major = clang_major(clang)
        if major and major < 19:
            text = open(ll_path, encoding="utf-8", errors="replace").read()
            adapted = for_older_clang(text, major)
            if adapted != text:
                source = obj_path + ".older.ll"
                with open(source, "w", encoding="utf-8") as f:
                    f.write(adapted)
        command = [clang, f"--target={TRIPLE}", "-c", LLVM_BACKENDS[backend], "-w", "-x", "ir", source, "-o", obj_path]
    elif backend in (OUR_BACKEND, OUR_BACKEND_ON_O2):
        command = [default_ucc_backend(), "compile", ll_path, "-o", obj_path]
    elif backend == OUR_OPTIMIZED:
        command = [default_ucc_backend(), "compile", "--opt", "--opt-check", *opt_flags, ll_path, "-o", obj_path]
    else:
        command = [part.replace("{in}", ll_path).replace("{out}", obj_path) for part in shlex.split(backend, posix=os.name != "nt")]
        if not any("{in}" in part for part in shlex.split(backend, posix=os.name != "nt")):
            return False, f"not a backend: {backend!r} (llvm-O0, llvm-O1, llvm-O2, ours, or a command with {{in}} and {{out}})"
    try:
        r = subprocess.run(command, capture_output=True, stdin=subprocess.DEVNULL, encoding="utf-8", errors="replace", timeout=timeout)
    except subprocess.TimeoutExpired:
        return False, "timed out"
    except OSError as e:
        return False, str(e)
    log = r.stdout + r.stderr
    if r.returncode < 0 or r.returncode > 0xFFFF:  # a signal, or an exception's code on Windows
        log += "\n%s %#x)" % (CRASHED, r.returncode & 0xFFFFFFFF)
    return r.returncode == 0 and os.path.exists(obj_path), log


def default_objrun():
    found = os.environ.get("UCC_OBJRUN")
    if found:
        return found
    for config in ("release", "relwithdebinfo", "debug", ""):
        candidate = os.path.join(REPO, "build", config, "bin", "ucc-objrun")
        if os.path.exists(candidate):
            return candidate
    return "ucc-objrun"


def run_objects(objects, timeout=60, args=(), entry=None, objrun=None, cwd=None):
    """(exit status, stdout, stderr) of the program the objects make; the status is None on a timeout."""
    command = [objrun or default_objrun()] + (["--entry", entry] if entry else []) + list(objects) + (["--", *args] if args else [])
    try:
        r = subprocess.run(command, capture_output=True, stdin=subprocess.DEVNULL, encoding="utf-8", errors="replace", timeout=timeout, cwd=cwd)
    except subprocess.TimeoutExpired as e:
        text = lambda b: b.decode("utf-8", "replace") if isinstance(b, bytes) else (b or "")
        return None, text(e.stdout), text(e.stderr)
    return r.returncode, r.stdout, r.stderr


def runner_lines(stderr):
    """(what the program wrote to stderr, what ucc-objrun said)."""
    lines = stderr.splitlines(keepends=True)
    return "".join(l for l in lines if not l.startswith("ucc-objrun:")), "".join(l for l in lines if l.startswith("ucc-objrun:"))


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("backend")
    parser.add_argument("module")
    parser.add_argument("--entry")
    parser.add_argument("--objrun")
    parser.add_argument("--clang", default="clang")
    parser.add_argument("--out", help="where the object goes (default: beside the module)")
    args = parser.parse_args()
    obj = args.out or os.path.splitext(args.module)[0] + ".obj"
    ok, log = compile_module(args.backend, args.module, obj, args.clang)
    if not ok:
        sys.exit(f"backends.py: {args.backend} did not compile {args.module}:\n{log}")
    status, out, err = run_objects([obj], entry=args.entry, objrun=args.objrun)
    sys.stdout.write(out)
    sys.stderr.write(err)
    print(f"exit status: {'timed out' if status is None else status}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
