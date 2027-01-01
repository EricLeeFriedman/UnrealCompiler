#!/usr/bin/env python3
r"""Times the LLVM step (our module to an object, full_build.py's BACKEND_FLAGS) with two or more
clang builds on the same modules, and checks they make the same objects.

    python tools\bench\llvm_ab.py --ll-dir <full_build work>\ll --count 20 ^
        --clang official="C:\Program Files\LLVM\bin\clang.exe" --clang plain=D:\llvm-plain\bin\clang.exe

It takes the `count` largest .ll files in --ll-dir (or every one given with --ll), and compiles
each once per clang per repetition, one at a time, in turns (a, b, a, b, ...), so that the
machine's drift falls on all of them alike. The first clang is the baseline. It prints each
clang's total seconds and its change against the baseline, and whether every object is the same
bytes as the baseline's (the COFF header's time stamp is left out). --jobs runs that many modules
at once (default 1: the cleanest timing). Results go to --out as JSON.

The first question it answers: is the installed LLVM (the official Windows release, which LLVM
builds with PGO since 18) faster than a plain Release build of the same version, and is a build
trained on our own modules faster still? See /perf/llvm-wall.md.

Standard library only, Python 3.9+.
"""
from __future__ import annotations

import argparse
import json
import os
import subprocess
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from typing import Dict, List, Tuple

sys.path.insert(0, str(Path(__file__).resolve().parent))
from full_build import BACKEND_FLAGS  # noqa: E402


def object_bytes(path: Path) -> bytes:
    """An object's bytes without what changes from run to run: the COFF header's time stamp."""
    data = bytearray(path.read_bytes())
    if data[0:4] == b"\x00\x00\xff\xff":  # /bigobj: the time stamp is at 8
        data[8:12] = b"\0\0\0\0"
    elif len(data) >= 8:
        data[4:8] = b"\0\0\0\0"
    return bytes(data)


def compile_one(clang: str, ll: Path, obj: Path) -> Tuple[int, float, str]:
    started = time.perf_counter()
    r = subprocess.run([clang, *BACKEND_FLAGS, "-ffunction-sections", "-fdata-sections", "-c", "-x", "ir", str(ll), "-o", str(obj)], capture_output=True, text=True, errors="replace")
    return r.returncode, time.perf_counter() - started, (r.stderr or "")[:300]


def parse_clangs(values: List[str]) -> List[Tuple[str, str]]:
    out = []
    for v in values:
        name, sep, path = v.partition("=")
        if not sep:
            name, path = Path(v).parent.parent.name or v, v
        out.append((name, path))
    return out


def main(argv: List[str] = None) -> int:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--clang", action="append", required=True, metavar="NAME=PATH", help="a clang to time; the first is the baseline")
    p.add_argument("--ll-dir", help="a folder of our modules (full_build.py's <work>/ll)")
    p.add_argument("--ll", action="append", default=[], help="a module (instead of, or as well as, --ll-dir)")
    p.add_argument("--count", type=int, default=20, help="the largest this many of --ll-dir (default 20)")
    p.add_argument("--repeat", type=int, default=1)
    p.add_argument("--jobs", type=int, default=1)
    p.add_argument("--out", default="llvm-ab.json")
    args = p.parse_args(argv)
    clangs = parse_clangs(args.clang)
    if len(clangs) < 2:
        p.error("give at least two --clang")
    modules = [Path(x) for x in args.ll]
    if args.ll_dir:
        found = sorted(Path(args.ll_dir).glob("*.ll"), key=lambda f: f.stat().st_size, reverse=True)
        modules += found[:args.count]
    if not modules:
        p.error("no modules: give --ll-dir or --ll")
    work = Path(tempfile.mkdtemp(prefix="llvm_ab_"))
    seconds: Dict[str, float] = {name: 0.0 for name, _ in clangs}
    per_module: List[Dict] = []
    same = 0
    failed = []
    print(f"{len(modules)} modules ({sum(m.stat().st_size for m in modules) / 2**20:.0f} MB of IR), {len(clangs)} clangs, "
          f"{args.repeat} repetitions, {args.jobs} at once")

    def one(m_index: int) -> Dict:
        ll = modules[m_index]
        row = {"module": ll.name, "bytes": ll.stat().st_size, "s": {name: [] for name, _ in clangs}}
        objects = {}
        for rep in range(args.repeat):
            order = clangs if (rep + m_index) % 2 == 0 else list(reversed(clangs))
            for name, path in order:
                obj = work / f"{m_index}.{name}.obj"
                code, wall, err = compile_one(path, ll, obj)
                if code != 0:
                    row.setdefault("errors", {})[name] = err
                    continue
                row["s"][name].append(round(wall, 2))
                objects[name] = obj
        base = clangs[0][0]
        if base in objects:
            ref = object_bytes(objects[base])
            row["same_object"] = all(object_bytes(o) == ref for n, o in objects.items())
        for o in objects.values():
            o.unlink(missing_ok=True)
        return row

    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for row in pool.map(one, range(len(modules))):
            per_module.append(row)
            if row.get("errors"):
                failed.append(row["module"])
            same += 1 if row.get("same_object") else 0
            mins = {n: min(v) for n, v in row["s"].items() if v}
            for n, v in mins.items():
                seconds[n] += v
            print(f"  {row['module']}: " + ", ".join(f"{n} {v:.1f} s" for n, v in mins.items())
                  + ("" if row.get("same_object") else "  (objects DIFFER)"), flush=True)
    base = clangs[0][0]
    print(f"\ntotal (fastest of {args.repeat} per module):")
    for name, _ in clangs:
        change = (seconds[name] / seconds[base] - 1) * 100 if seconds[base] else 0.0
        print(f"  {name}: {seconds[name]:.1f} s" + ("" if name == base else f" ({change:+.1f}% against {base})"))
    print(f"objects the same as {base}'s: {same} of {len(modules)}" + (f"; failed: {failed}" if failed else ""))
    Path(args.out).write_text(json.dumps({"clangs": dict(clangs), "total_s": seconds, "same_objects": same, "modules": per_module,
                                          "failed": failed, "flags": BACKEND_FLAGS}, indent=1), encoding="utf-8")
    return 0 if same == len(modules) and not failed else 1


if __name__ == "__main__":
    sys.exit(main())
