#!/usr/bin/env python3
"""Times builds of ucc-frontend against each other on the same compiles, and checks their IR is the same.

    python tools/bench/time_jobs.py --jobs eval-jobs.txt --out <scratch dir> \
        msvc=build/ship-msvc/tests/sema/ucc-frontend.exe clang-cl=build/ship-clang-cl/tests/sema/ucc-frontend.exe

--jobs is a ucc-frontend jobs file (a line per compile: the job file, a tab, an output path; the
output path is replaced). For each compile, every build runs in turn, so they see the same file
cache; --parallel compiles run at once. Prints each build's pp, parse and sema seconds summed over
the compiles (ucc-frontend's "parse" includes pp), and how many compiles' IR differs between builds.
Evaluate on files the profile was not trained on (tools/bench/pgo.py).
"""

import argparse
import concurrent.futures
import hashlib
import os
import re
import subprocess
import sys
from pathlib import Path


def one(job: str, index: int, builds, out: Path, windows_root):
    result = {}
    for name, exe in builds:
        where = out / name / str(index)
        where.parent.mkdir(parents=True, exist_ok=True)
        jobs = out / name / f"{index}.jobs.txt"
        jobs.write_text(f"{job}\t{where}\n", encoding="utf-8")
        cmd = [exe, "--jobs", str(jobs), "--ir", "--no-debug-info"]
        if windows_root:
            cmd += ["--windows-root", windows_root]
        text = subprocess.run(cmd, capture_output=True, text=True, errors="replace").stdout
        line = next((l for l in text.splitlines() if l.startswith("job ")), "")
        times = {k: float(v) for k, v in re.findall(r"\b(pp|parse|sema) ([0-9.]+)", line)}
        ll = Path(str(where) + ".ll")
        digest = hashlib.md5(ll.read_bytes()).hexdigest() if ll.exists() else ""
        if ll.exists():
            ll.unlink()  # (a unity file's module is tens of MB)
        result[name] = (times, digest)
    return job, result


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--jobs", required=True, type=Path)
    ap.add_argument("--out", required=True, type=Path, help="scratch directory for the modules")
    ap.add_argument("--windows-root")
    ap.add_argument("--parallel", type=int, default=2)
    ap.add_argument("builds", nargs="+", help="name=path of a ucc-frontend")
    args = ap.parse_args()
    builds = []
    for b in args.builds:
        name, _, path = b.partition("=")
        if not path or not os.path.exists(path):
            sys.exit(f"time_jobs.py: expected name=path of an existing ucc-frontend, not {b}")
        builds.append((name, os.path.abspath(path)))
    jobs = [l.split("\t")[0] for l in args.jobs.read_text(encoding="utf-8").splitlines() if l.strip()]
    totals = {name: {"pp": 0.0, "parse": 0.0, "sema": 0.0} for name, _ in builds}
    differ = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.parallel) as pool:
        futures = [pool.submit(one, job, i, builds, args.out, args.windows_root) for i, job in enumerate(jobs)]
        for f in concurrent.futures.as_completed(futures):
            job, result = f.result()
            for name, (times, _) in result.items():
                for k in totals[name]:
                    totals[name][k] += times.get(k, 0.0)
            if len({digest for _, digest in result.values()}) > 1:
                differ.append(job)
    print(f"{len(jobs)} compiles, {args.parallel} at a time (seconds; total = parse incl. pp + sema)")
    for name, t in totals.items():
        print(f"{name:>12}: pp {t['pp']:.1f}  parse without pp {t['parse'] - t['pp']:.1f}  sema {t['sema']:.1f}  total {t['parse'] + t['sema']:.1f}")
    print(f"IR differs between builds in {len(differ)} compiles" + "".join(f"\n  {j}" for j in differ[:20]))
    return 1 if differ else 0


if __name__ == "__main__":
    sys.exit(main())
