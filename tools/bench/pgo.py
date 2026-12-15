#!/usr/bin/env python3
"""Builds the shipping compiler with profile-guided optimization (build.py --lto --pgo).

    python tools/bench/pgo.py --build-dir build/shipping-pgo --jobs train-jobs.txt \
        [--compiler clang-cl] [--windows-root R] [--build-arg=ARG ...]

On Windows, tools/bench/pgo-clang-cl.bat and pgo-msvc.bat run it in a Visual Studio x64
environment. Measured on 60 held-out editor unity files: clang-cl (ThinLTO, -O3) + PGO is about 5%
faster than MSVC (/GL /LTCG) + PGO, and PGO is worth about 8% on MSVC; the IR is the same.

1. Builds the release config with link-time optimization in --build-dir with --pgo generate:
   the instrumented programs, ucc-frontend among them.
2. Runs ucc-frontend on the training compiles: --jobs is a ucc-frontend jobs file (a line per
   compile: the job file, a tab, the output path without .ll), compiled with --ir --no-debug-info
   as the full build does (tools/bench/full_build.py). Train on the editor's unity files.
3. Turns what it wrote into the profile: clang and clang-cl merge their .profraw files with
   llvm-profdata; MSVC (.pgc beside ucc-frontend.exe) and gcc (.gcda beside the objects) read theirs
   where they are.
4. Builds again with --pgo use in the same directory: the shipping compiler.

Only ucc-frontend is trained: it is the frontend the full build runs for every file.
"""

import argparse
import glob
import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def run(cmd, **kwargs):
    print("+ " + " ".join(str(c) for c in cmd), flush=True)
    return subprocess.run([str(c) for c in cmd], check=True, **kwargs)


def ucc_frontend_path(build: Path) -> Path:
    exe = build / "bin" / ("ucc-frontend.exe" if os.name == "nt" else "ucc-frontend")
    if not exe.exists():
        sys.exit(f"pgo.py: {exe} was not built")
    return exe


def build_with(build: Path, mode: str, extra, args):
    cmd = [sys.executable, ROOT / "build.py", "--config", "release", "--lto", "--pgo", mode, "--out", build]
    if args.compiler:
        cmd += ["--compiler", args.compiler]
    run(cmd + list(extra) + list(args.build_arg), cwd=ROOT)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--build-dir", required=True, type=Path)
    ap.add_argument("--jobs", required=True, type=Path, help="ucc-frontend jobs file of the training compiles")
    ap.add_argument("--windows-root", help="passed to ucc-frontend (compile suite jobs on Linux)")
    ap.add_argument("--build-arg", action="append", default=[], help="extra argument for build.py")
    ap.add_argument("--llvm-profdata", default="llvm-profdata", help="clang/clang-cl: the llvm-profdata of the same LLVM")
    ap.add_argument("--parallel", type=int, default=0, help="training processes at once (default: all CPUs)")
    ap.add_argument("--compiler", help="build.py --compiler (clang-cl: ThinLTO, -O3; default: build.py's)")
    args = ap.parse_args()
    build = args.build_dir if args.build_dir.is_absolute() else ROOT / args.build_dir

    build_with(build, "generate", [], args)
    compiler = json.loads((build / "build.json").read_text())["compiler"]
    kind = "clang" if compiler in ("clang", "clang-cl") else "msvc" if compiler == "cl" else "gcc" if compiler == "gcc" else ""
    if not kind:
        sys.exit(f"pgo.py: no profile-guided optimization for {compiler}")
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
        extra = ["--pgo-profile", merged.as_posix()]
    elif kind == "msvc" and not glob.glob(str(exe.parent / "*.pgc")):
        sys.exit("pgo.py: the training wrote no .pgc files beside ucc-frontend.exe")
    elif kind == "gcc" and not glob.glob(str(build / "**" / "*.gcda"), recursive=True):
        sys.exit("pgo.py: the training wrote no .gcda files")

    build_with(build, "use", extra, args)
    print(f"shipping compiler: {ucc_frontend_path(build)} ({compiler})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
