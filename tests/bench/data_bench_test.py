#!/usr/bin/env python3
r"""Tests the answers of the `data` and `vector` speed benchmarks: every build of it must compute the same checksums.

    python3 tests/bench/data_bench_test.py <data_bench> [--program data|vector] [--objrun <ucc-objrun>] [--clang clang] [--backend <ucc-backend>]

Runs the program at 1% of its size and compares each kernel's checksum with data_bench.scale1.txt or vector_bench.scale1.txt,
which holds the same number for a kernel and for its form with intrinsics. A build without SSE or
without popcnt leaves those forms out, and that is not a failure.

With --objrun, on Linux x86-64 with a clang: the program is also compiled for Windows, and run by
ucc-objrun as an -O2 object and, from LLVM IR text (at -O0, `vector` at -O1), by the backend's interpreter;
and, with --backend, as our code generator makes it from that text, with our optimizer.
"""
import os
import platform
import shutil
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
SYSROOT = os.path.join(os.path.dirname(HERE), "conformance", "sysroot", "include")
ARGUMENTS = ["--scale", "1", "--reps", "1", "--checksums"]
# (clang's intrinsics headers ask for malloc.h, which the small C library does not have.)
WINDOWS = ["--target=x86_64-pc-windows-msvc", "-nostdlibinc", "-isystem", SYSROOT, "-D__MM_MALLOC_H", "-DDATA_PLAIN_CLOCK", "-msse4.2",
           "-ffp-contract=off", "-fno-exceptions", "-fno-rtti", "-w"]

# (The interpreter takes 2 to 17 seconds for each, and in a build with sanitizers many times that, beside other tests. It runs
# `quats` and `groups`, floats and bytes, and tests/backend/vector_test.py compares it by the operation. The two code generators run all.)
SLOW = {"rotate", "compose", "inverse", "skin", "boxes", "angles", "colors", "text", "halves", "narrow", "moves"}


def expected(program):
    with open(os.path.join(HERE, program + ".scale1.txt"), encoding="utf-8") as f:
        return dict(line.split() for line in f if line.strip())


def check(what, command, want):
    """Whether the run printed a known checksum for every plain kernel, and no wrong one."""
    result = subprocess.run(command, capture_output=True, text=True, timeout=600)
    got = dict(line.split() for line in result.stdout.splitlines() if len(line.split()) == 2)
    wrong = ["%s: %s, expected %s" % (name, value, want.get(name, "no such kernel")) for name, value in got.items() if want.get(name) != value]
    wrong += ["%s: not run" % name for name in want if "." not in name and name not in got]
    if result.returncode != 0:
        wrong.append("exit status %d: %s" % (result.returncode, result.stderr.strip()[-400:]))
    print("%s %s (%d kernels)" % ("FAIL" if wrong else "ok  ", what, len(got)))
    for line in wrong:
        print("    " + line)
    return not wrong


def main():
    arguments = sys.argv[1:]
    options = {"--objrun": None, "--clang": "clang", "--program": "data", "--backend": None}
    for name in options:
        if name in arguments:
            at = arguments.index(name)
            options[name] = arguments[at + 1]
            del arguments[at:at + 2]
    program = options["--program"] + "_bench"
    source, want = os.path.join(HERE, program + ".cpp"), expected(program)
    ok = check("built here", [arguments[0]] + ARGUMENTS, want)
    objrun, clang = options["--objrun"], options["--clang"]
    if objrun and sys.platform.startswith("linux") and platform.machine() == "x86_64" and shutil.which(clang):
        with tempfile.TemporaryDirectory(prefix="uc-bench-") as folder:
            level = "-O0" if options["--program"] == "data" else "-O1"  # (four times the instructions at -O0)
            module, obj = os.path.join(folder, program + ".ll"), os.path.join(folder, program + ".obj")
            subprocess.check_call([clang] + WINDOWS + ["-x", "c++", level, "-S", "-emit-llvm", source, "-o", module])
            subprocess.check_call([clang] + WINDOWS + ["-x", "c++", "-O2", "-c", source, "-o", obj])
            ok = check("a Windows object at -O2, run by ucc-objrun", [objrun, obj, "--"] + ARGUMENTS, want) and ok
            if options["--backend"]:
                ours = os.path.join(folder, "ours.obj")
                subprocess.check_call([options["--backend"], "compile", "--opt", module, "-o", ours])
                ok = check("made from LLVM IR at %s by our backend" % level, [objrun, ours, "--"] + ARGUMENTS, want) and ok
            with ThreadPoolExecutor(os.cpu_count() or 1) as pool:
                kernels = [name for name in want if "." not in name and name not in SLOW]
                runs = [pool.submit(check, "LLVM IR at %s, run by the interpreter" % level, [objrun, module, "--", "--only", name] + ARGUMENTS,
                                    {k: v for k, v in want.items() if name in k}) for name in kernels]
                ok = all([run.result() for run in runs]) and ok
    else:
        print("not run here: the Windows object and the interpreter (they need Linux x86-64, ucc-objrun and clang)")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
