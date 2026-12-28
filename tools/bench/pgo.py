#!/usr/bin/env python3
"""Builds the shipping compiler with profile-guided optimization (build.py --lto --pgo).

    python tools/bench/pgo.py --build-dir build/shipping-pgo [--compiler clang-cl] [--jobs train-jobs.txt]
        [--windows-root R] [--build-arg=ARG ...]

This is how the published package is built (.github/workflows/package.yml). On Windows, tools/bench/pgo-clang-cl.bat and
pgo-msvc.bat run it in a Visual Studio x64 environment.

1. Builds jcc-frontend and jcc-backend with link-time optimization and --pgo generate: instrumented.
2. Compiles the training files with them: the frontend with --ir and jcc.exe's checks, the backend with --opt. Without --jobs these are
   public files that are here anyway, so every release records its own profile, of the code it is made from: half of our own
   sources, the cases of tests/ir/cases, and pgo_training.cpp, which has what our sources do not (the standard library's
   classes, exceptions, virtual functions), once from a precompiled header's image. INCLUDE has the headers' folders, as a
   Visual Studio environment sets it. --jobs is a jcc-frontend jobs file to train on instead (a line per compile: the
   job file, a tab, the output path without .ll).
3. Turns what they wrote into the profile: clang and clang-cl merge their .profraw files with llvm-profdata; MSVC (.pgc
   beside the programs) and gcc (.gcda beside the objects) read theirs where they are.
4. Builds everything again with --pgo use in the same directory: the shipping compiler.

What is measured, and against what: docs/full-build.md.
"""

import argparse
import concurrent.futures
import glob
import json
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def run(cmd, **kwargs):
    print("+ " + " ".join(str(c) for c in cmd), flush=True)
    return subprocess.run([str(c) for c in cmd], check=True, **kwargs)


def program(build: Path, name: str) -> Path:
    exe = build / "bin" / (name + (".exe" if os.name == "nt" else ""))
    if not exe.exists():
        sys.exit(f"pgo.py: {exe} was not built")
    return exe


def build_with(build: Path, mode: str, extra, args):
    cmd = [sys.executable, ROOT / "build.py", "--config", "release", "--lto", "--pgo", mode, "--out", build]
    if args.compiler:
        cmd += ["--compiler", args.compiler]
    run(cmd + list(extra) + list(args.build_arg), cwd=ROOT)


def public_training(work: Path, args):
    """The training files the repository has itself: (header job, [(job line, frontend flags, optimized by the backend)])."""
    clang_cl = args.clang_cl
    folders = [f for f in os.environ.get("INCLUDE", "").split(";") if f]
    if not folders:
        sys.exit("pgo.py: INCLUDE is not set: run this in a Visual Studio x64 environment, or give --jobs")
    resource = subprocess.run([clang_cl, "/clang:-print-resource-dir"], check=True, capture_output=True, text=True).stdout.strip()
    (work / "empty.cpp").write_text("")
    flags = ["/std:c++20", "/permissive-", "/O2", "/MT", "/EHsc", "/D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"]
    macros = subprocess.run([clang_cl, *flags, "/E", "-Xclang", "-dM", str(work / "empty.cpp")], check=True, capture_output=True).stdout
    (work / "predefines.h").write_bytes(macros.replace(b"\r\n", b"\n"))

    def job(name, source, more=""):
        (work / (name + ".job")).write_text(
            f"cwd {ROOT}\nmain {source}\npredefines {work / 'predefines.h'}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n"
            f"I {ROOT / 'src'}\n" + "".join(f"S {f}\n" for f in [str(Path(resource) / "include")] + folders) + more, encoding="utf-8")
        return f"{work / (name + '.job')}\t{work / name}"

    header = job("header", "tools/bench/pgo_training.cpp", f"FI {ROOT / 'tools/bench/pgo_training.h'}\n")
    plain = ["--no-debug-info"]
    compiles = [(header, ["--pch", str(work / "header.pch"), "--pch-types"], True),
                (job("training", "tools/bench/pgo_training.cpp"), plain, True)]
    for n, source in enumerate(sorted((ROOT / "src").glob("*/*.cpp"))[::2]):
        compiles.append((job("source" + str(n), source.relative_to(ROOT).as_posix()), [] if n % 2 else plain, True))
    for n, case in enumerate(sorted((ROOT / "tests/ir/cases").glob("*.case"))):
        compiles.append((job("case" + str(n), case.relative_to(ROOT).as_posix()), plain, n % 25 == 0))
    return header, compiles


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--build-dir", required=True, type=Path)
    ap.add_argument("--jobs", type=Path, help="jcc-frontend jobs file of the training compiles (default: public files of this repository)")
    ap.add_argument("--windows-root", help="passed to jcc-frontend (Windows paths on Linux)")
    ap.add_argument("--clang-cl", help="lists the predefined macros for the public files (default: --compiler if it is one, else clang-cl)")
    ap.add_argument("--build-arg", action="append", default=[], help="extra argument for build.py")
    ap.add_argument("--llvm-profdata", help="clang/clang-cl: the llvm-profdata of the same LLVM (default: beside --compiler, else on PATH)")
    ap.add_argument("--parallel", type=int, default=0, help="training processes at once (default: all CPUs)")
    ap.add_argument("--compiler", help="build.py --compiler (clang-cl: ThinLTO, -O3; default: build.py's)")
    args = ap.parse_args()
    build = args.build_dir if args.build_dir.is_absolute() else ROOT / args.build_dir
    if not args.clang_cl:
        args.clang_cl = args.compiler if args.compiler and "clang-cl" in Path(args.compiler).name else "clang-cl"
    if not args.llvm_profdata:
        beside = Path(args.compiler or "").with_name("llvm-profdata" + (".exe" if os.name == "nt" else "")) if args.compiler else None
        args.llvm_profdata = str(beside) if beside and beside.is_file() else "llvm-profdata"

    # (The two programs have all the code that is worth training, and clang's and gcc's profiles are of the code, whatever
    # program has it. MSVC's are of a program.)
    msvc = Path(args.compiler or "").name.lower() in ("cl", "cl.exe") or (os.name == "nt" and not args.compiler and shutil.which("cl"))
    build_with(build, "generate", [] if msvc else ["--programs", "jcc-frontend,jcc-backend"], args)
    compiler = json.loads((build / "build.json").read_text())["compiler"]
    kind = "clang" if compiler in ("clang", "clang-cl") else "msvc" if compiler == "cl" else "gcc" if compiler == "gcc" else ""
    if not kind:
        sys.exit(f"pgo.py: no profile-guided optimization for {compiler}")
    frontend, backend = program(build, "jcc-frontend"), program(build, "jcc-backend")

    # Last round's profile out of the way: a stale one would be merged with this one.
    profiles = build / "pgo-profiles"
    shutil.rmtree(profiles, ignore_errors=True)
    work = profiles / "work"
    work.mkdir(parents=True)
    for stale in glob.glob(str(build / "**" / "*.gcda"), recursive=True) + glob.glob(str(frontend.parent / "*.pgc")):
        os.remove(stale)

    header = None
    if args.jobs:
        compiles = [(l, ["--no-debug-info"], True) for l in args.jobs.read_text(encoding="utf-8").splitlines() if l.strip()]
    else:
        header, compiles = public_training(work, args)
    # (jcc-frontend writes each output beside its path and does not make the folder.)
    for line, _, _ in compiles:
        Path(line.split("\t")[-1]).parent.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ)
    if kind == "clang":
        env["LLVM_PROFILE_FILE"] = str(profiles / "jcc-%4m.profraw")  # (four files a program, each of many processes)

    def execute(cmd):
        ran = subprocess.run([str(c) for c in cmd], env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace")
        # (A compile that fails still trains what it ran; only a crash is worth stopping for.)
        if ran.returncode not in (0, 1):
            sys.exit(f"pgo.py: a training process ended with {ran.returncode}: {cmd}\n{ran.stdout[-2000:]}")
        return ran.stdout

    def compile_part(part):
        n, (flags, items) = part
        jobs = work / f"jobs{n}.txt"
        jobs.write_text("\n".join(line for line, _ in items) + "\n", encoding="utf-8")
        root = ["--windows-root", args.windows_root] if args.windows_root else []
        good = len(re.findall(r"^job .* errors 0$", execute([frontend, "--jobs", jobs, "--ir", "--check-sources", *flags, *root]), re.M))
        for line, optimized in items:
            module = Path(line.split("\t")[-1] + ".ll")
            if optimized and module.exists():
                execute([backend, "compile", "--opt", module, "-o", module.with_suffix(".obj")])
            module.unlink(missing_ok=True)
        return good

    if header:
        jobs = work / "header.txt"
        jobs.write_text(header + "\n", encoding="utf-8")
        execute([frontend, "--jobs", jobs, "--pch-out", work / "header.pch"] + (["--windows-root", args.windows_root] if args.windows_root else []))
    # A process compiles some of the files that have the same flags.
    parts = []
    for flags in sorted({tuple(f) for _, f, _ in compiles}):
        items = [(line, optimized) for line, f, optimized in compiles if tuple(f) == flags]
        size = 40 if len(items) > 400 else 4
        parts += [(flags, items[at:at + size]) for at in range(0, len(items), size)]
    print(f"training on {len(compiles)} compiles", flush=True)
    with concurrent.futures.ThreadPoolExecutor(args.parallel or os.cpu_count() or 1) as pool:
        good = sum(pool.map(compile_part, enumerate(parts)))
    print(f"{good} of them without an error", flush=True)
    if not args.jobs and good < len(compiles) * 0.95:
        sys.exit("pgo.py: too few of the training files compiled: the profile would not be of what the compiler does")
    shutil.rmtree(work, ignore_errors=True)

    extra = []
    if kind == "clang":
        raw = sorted(glob.glob(str(profiles / "*.profraw")))
        if not raw:
            sys.exit("pgo.py: the training wrote no .profraw files")
        merged = profiles / "jcc.profdata"
        run([args.llvm_profdata, "merge", "-o", merged] + raw)
        extra = ["--pgo-profile", merged.as_posix()]
    elif kind == "msvc" and not glob.glob(str(frontend.parent / "*.pgc")):
        sys.exit("pgo.py: the training wrote no .pgc files beside jcc-frontend.exe")
    elif kind == "gcc" and not glob.glob(str(build / "**" / "*.gcda"), recursive=True):
        sys.exit("pgo.py: the training wrote no .gcda files")

    build_with(build, "use", extra, args)
    print(f"shipping compiler: {program(build, 'jcc-shim')} ({compiler})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
