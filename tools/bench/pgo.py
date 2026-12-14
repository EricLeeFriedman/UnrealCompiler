#!/usr/bin/env python3
"""Builds the shipping compiler with profile-guided optimization (CMake option UC_PGO).

    python tools/bench/pgo.py --build-dir build/shipping-pgo --jobs train-jobs.txt \
        [--preset shipping-clang-cl] [--windows-root R] [--cmake-arg=-DNAME=VALUE ...]

On Windows, tools/bench/pgo-clang-cl.bat and pgo-msvc.bat run it in a Visual Studio x64
environment. Measured on 60 held-out editor unity files: clang-cl (ThinLTO, -O3) + PGO is about 5%
faster than MSVC (/GL /LTCG) + PGO, and PGO is worth about 8% on MSVC; the IR is the same.

1. Configures the "shipping" preset (Release with link-time optimization) in --build-dir with
   UC_PGO=generate, and builds the instrumented ucc-frontend.
2. Runs it on the training compiles: --jobs is a ucc-frontend jobs file (a line per compile: the job
   file, a tab, the output path without .ll), compiled with --ir --no-debug-info as the full build
   does (tools/bench/full_build.py). Train on the editor's unity files.
3. Turns what it wrote into the profile: clang and clang-cl merge their .profraw files with
   llvm-profdata; MSVC (.pgc beside ucc-frontend.exe) and gcc (.gcda beside the objects) read theirs
   where they are.
4. Configures UC_PGO=use in the same directory and builds ucc-frontend again: the shipping compiler.

Only ucc-frontend is trained: it is the frontend the full build runs for every file.
"""

import argparse
import glob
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


def compiler_value(build: Path, name: str) -> str:
    """A variable CMake found out about the C++ compiler (CMakeFiles/<version>/CMakeCXXCompiler.cmake)."""
    for found in glob.glob(str(build / "CMakeFiles" / "*" / "CMakeCXXCompiler.cmake")):
        text = Path(found).read_text(encoding="utf-8", errors="replace")
        m = re.search(r'^set\(' + re.escape(name) + r' "([^"]*)"\)', text, re.M)
        if m:
            return m.group(1)
    return ""


def ucc_frontend_path(build: Path) -> Path:
    exe = build / "tests" / "sema" / ("ucc-frontend.exe" if os.name == "nt" else "ucc-frontend")
    if not exe.exists():
        sys.exit(f"pgo.py: {exe} was not built")
    return exe


def configure(build: Path, mode: str, extra, args):
    cmd = ["cmake", "--preset", args.preset, "-B", build, f"-DUC_PGO={mode}"] + list(extra) + list(args.cmake_arg)
    run(cmd, cwd=ROOT)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--build-dir", required=True, type=Path)
    ap.add_argument("--jobs", required=True, type=Path, help="ucc-frontend jobs file of the training compiles")
    ap.add_argument("--windows-root", help="passed to ucc-frontend (compile suite jobs on Linux)")
    ap.add_argument("--cmake-arg", action="append", default=[], help="extra argument for the configure steps")
    ap.add_argument("--llvm-profdata", default="llvm-profdata", help="clang/clang-cl: the llvm-profdata of the same LLVM")
    ap.add_argument("--parallel", type=int, default=0, help="training processes at once (default: all CPUs)")
    ap.add_argument("--preset", default="shipping", help="configure preset (shipping-clang-cl: clang-cl, ThinLTO, -O3)")
    args = ap.parse_args()
    build = args.build_dir if args.build_dir.is_absolute() else ROOT / args.build_dir

    configure(build, "generate", [], args)
    compiler = compiler_value(build, "CMAKE_CXX_COMPILER_ID")
    msvc_like = compiler_value(build, "CMAKE_CXX_COMPILER_FRONTEND_VARIANT") == "MSVC"
    kind = "clang" if compiler == "Clang" else "msvc" if compiler == "MSVC" else "gcc" if compiler == "GNU" else ""
    if not kind:
        sys.exit(f"pgo.py: no profile-guided optimization for {compiler}")
    run(["cmake", "--build", build, "--target", "ucc-frontend"])
    exe = ucc_frontend_path(build)

    # Last round's profile out of the way: a stale one would be merged with this one.
    profiles = build / "pgo-profiles"
    shutil.rmtree(profiles, ignore_errors=True)
    profiles.mkdir(parents=True)
    for stale in glob.glob(str(build / "**" / "*.gcda"), recursive=True) + glob.glob(str(exe.parent / "*.pgc")):
        os.remove(stale)

    # The training: the jobs split over processes, each its own jobs file.
    lines = [l for l in args.jobs.read_text(encoding="utf-8").splitlines() if l.strip()]
    # (ucc-frontend writes each output beside its path and does not make the folder.)
    for l in lines:
        out = l.split("\t")[-1]
        if os.path.dirname(out):
            os.makedirs(os.path.dirname(out), exist_ok=True)
    workers = max(1, min(args.parallel or os.cpu_count() or 1, len(lines)))
    env = dict(os.environ)
    if kind == "clang":
        env["LLVM_PROFILE_FILE"] = str(profiles / "ucc-frontend-%p.profraw")
    procs = []
    for w in range(workers):
        part = profiles / f"jobs-{w}.txt"
        part.write_text("\n".join(lines[w::workers]) + "\n", encoding="utf-8")
        cmd = [str(exe), "--jobs", str(part), "--ir", "--no-debug-info"]
        if args.windows_root:
            cmd += ["--windows-root", args.windows_root]
        log = open(profiles / f"train-{w}.log", "w", encoding="utf-8")
        procs.append((subprocess.Popen(cmd, env=env, stdout=log, stderr=subprocess.STDOUT), log))
    print(f"training on {len(lines)} compiles in {workers} processes", flush=True)
    for proc, log in procs:
        proc.wait()
        log.close()
        # (A compile that fails still trains what it ran; only a crash is worth stopping for.)
        if proc.returncode not in (0, 1):
            sys.exit(f"pgo.py: a training process ended with {proc.returncode}; see {profiles}")

    extra = []
    if kind == "clang":
        raw = sorted(glob.glob(str(profiles / "*.profraw")))
        if not raw:
            sys.exit("pgo.py: the training wrote no .profraw files")
        merged = profiles / "ucc-frontend.profdata"
        run([args.llvm_profdata, "merge", "-o", merged] + raw)
        extra = [f"-DUC_PGO_PROFILE={merged.as_posix()}"]
    elif kind == "msvc" and not glob.glob(str(exe.parent / "*.pgc")):
        sys.exit("pgo.py: the training wrote no .pgc files beside ucc-frontend.exe")
    elif kind == "gcc" and not glob.glob(str(build / "**" / "*.gcda"), recursive=True):
        sys.exit("pgo.py: the training wrote no .gcda files")

    configure(build, "use", extra, args)
    run(["cmake", "--build", build, "--target", "ucc-frontend"])
    print(f"shipping compiler: {ucc_frontend_path(build)} ({kind}{', clang-cl' if msvc_like and kind == 'clang' else ''})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
