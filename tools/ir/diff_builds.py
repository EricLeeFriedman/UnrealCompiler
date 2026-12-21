#!/usr/bin/env python3
"""Compares the LLVM IR two builds of ucc-frontend make of the same compiles.

    python tools/ir/diff_builds.py --old <ucc-frontend> --new <ucc-frontend> --jobs-dir <dir of *.job> \
        --predefines-dir <dir> [--windows-root <dir>] [--step 7] [--offset 0] [--work <scratch dir>]

Every STEP-th job file of the directory (in name order, starting at OFFSET) is compiled by both builds
with `--ir --no-debug-info`, and the two modules are compared. A compile whose module is missing or
empty in either build is an error, not a match: this tool never compares anything but IR. Prints the
jobs that differ, then a count, and exits 1 if any differ or failed.
"""

import argparse
import concurrent.futures
import re
import shutil
import subprocess
import sys
from pathlib import Path


def compile_one(exe, job, predefines_dir, windows_root, where):
    where.mkdir(parents=True, exist_ok=True)
    text = job.read_text(encoding="utf-8", errors="replace")
    text = re.sub(r"^predefines .*$", lambda m: "predefines " + str(Path(predefines_dir) / re.split(r"[\\/]", m.group(0))[-1]),
                  text, flags=re.M)
    (where / "j.job").write_text(text, encoding="utf-8")
    (where / "l").write_text(f"{where / 'j.job'}\t{where / 'out'}\n", encoding="utf-8")
    cmd = [exe, "--jobs", str(where / "l"), "--ir", "--no-debug-info"] + (["--windows-root", windows_root] if windows_root else [])
    try:
        subprocess.run(cmd, capture_output=True, timeout=600)
    except subprocess.TimeoutExpired:
        return None
    ll = where / "out.ll"
    return ll.read_text(encoding="utf-8", errors="replace") if ll.exists() and ll.stat().st_size > 0 else None


def one(args, job):
    results = []
    for name, exe in (("old", args.old), ("new", args.new)):
        results.append(compile_one(exe, job, args.predefines_dir, args.windows_root, Path(args.work) / job.stem / name))
    if results[0] is None or results[1] is None:
        return job.stem, "FAILED"
    return job.stem, "same" if results[0] == results[1] else "DIFF"


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--old", required=True)
    p.add_argument("--new", required=True)
    p.add_argument("--jobs-dir", required=True)
    p.add_argument("--predefines-dir", required=True)
    p.add_argument("--windows-root")
    p.add_argument("--step", type=int, default=7)
    p.add_argument("--offset", type=int, default=0)
    p.add_argument("--parallel", type=int, default=6)
    p.add_argument("--work", default="/tmp/ir_diff_builds")
    args = p.parse_args()
    jobs = sorted(Path(args.jobs_dir).glob("*.job"))[args.offset::args.step]
    shutil.rmtree(args.work, ignore_errors=True)
    with concurrent.futures.ThreadPoolExecutor(args.parallel) as pool:
        results = list(pool.map(lambda job: one(args, job), jobs))
    bad = [(j, r) for j, r in results if r != "same"]
    for j, r in bad:
        print(f"{r} {j}")
    print(f"{len(results)} compiles of IR: {len(results) - len(bad)} same, {sum(r == 'DIFF' for _, r in bad)} differ, {sum(r == 'FAILED' for _, r in bad)} failed")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
