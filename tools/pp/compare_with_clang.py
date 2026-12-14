#!/usr/bin/env python3
r"""Compare our preprocessor with clang's, token for token, on the quick benchmark's compiles.

For every captured compile, clang preprocesses the translation unit (`clang-cl -E`, with the
precompiled header switched off so the forced includes are read as text) and so does our
`ucc-preprocess` tool. clang's output text is lexed back into tokens, and the two token sequences
must be equal: same spellings in the same order.

    python tools/pp/compare_with_clang.py --ucc-preprocess build/tests/pp/Release/ucc-preprocess.exe ^
        --quick-cache bench-results/quick-cache/ucc

It also reports the CPU time each side took, which is the first number of ours that can be
held against clang's: clang's is the sum over its processes, ours is one process that keeps
every header it has read.

Options: --only NAME keeps the compiles whose source path contains NAME; --keep leaves the
work files in --work for inspection; --passes N times our side N times in one session.
"""
import argparse
import concurrent.futures
import ctypes
import json
import os
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import clang_args  # noqa: E402

SOURCE_DATE_EPOCH = "1767225600"  # 2026-01-01 00:00:00 UTC, so __DATE__ and __TIME__ are the same on both sides
DATE, TIME = "Jan  1 2026", "00:00:00"


def run_timed(command, cwd, stdout, env=None):
    """Runs a process; returns (exit code, stdout if piped, stderr, CPU seconds it used)."""
    process = subprocess.Popen(command, cwd=cwd, stdout=stdout, stderr=subprocess.PIPE, env=env)
    out, err = process.communicate()
    cpu = 0.0
    if os.name == "nt":
        times = [ctypes.c_ulonglong() for _ in range(4)]
        if ctypes.windll.kernel32.GetProcessTimes(int(process._handle), *[ctypes.byref(t) for t in times]):
            cpu = (times[2].value + times[3].value) / 1e7
    return process.returncode, out, err, cpu


def split_job(args):
    """(source, include dirs, system dirs, forced includes, the other arguments) of a flattened command."""
    source, includes, systems, forced, rest = None, [], [], [], []
    i = 0
    while i < len(args):
        arg = args[i]
        take = None
        for prefix, target in (("/imsvc", systems), ("-imsvc", systems), ("/external:I", systems), ("-isystem", systems),
                               ("/FI", forced), ("-FI", forced), ("/I", includes), ("-I", includes)):
            if arg.startswith(prefix):
                value = arg[len(prefix):]
                if not value:
                    i += 1
                    value = args[i]
                target.append(value.strip())
                take = prefix
                break
        if take is None:
            if arg in ("-Xclang", "-vctoolsdir", "-resource-dir") and i + 1 < len(args):
                rest += [arg, args[i + 1]]
                i += 1
            elif not arg.startswith(("/", "-")) and source is None:
                source = arg
            else:
                rest.append(arg)
        i += 1
    return source, includes, systems, forced, rest


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--ucc-preprocess", "--pp-dump", required=True)
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--quick-cache", required=True)
    parser.add_argument("--work", default=os.path.join("bench-results", "pp-compare"))
    parser.add_argument("--only", action="append", default=[])
    parser.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 4) // 2))
    parser.add_argument("--passes", type=int, default=1)
    parser.add_argument("--show", type=int, default=5, help="how many differing compiles to describe")
    parser.add_argument("--reuse-clang", action="store_true", help="keep clang's output from an earlier run")
    args = parser.parse_args()

    ucc_preprocess = os.path.abspath(args.ucc_preprocess)
    work = os.path.abspath(args.work)
    os.makedirs(work, exist_ok=True)
    capture = json.load(open(os.path.join(args.quick_cache, "capture.json"), encoding="utf-8"))
    actions = [a for a in capture["sample"] if not args.only or any(o in a["args"] or o in a.get("source", "") for o in args.only)]
    if not actions:
        sys.exit("no compiles selected")

    env = dict(os.environ, SOURCE_DATE_EPOCH=SOURCE_DATE_EPOCH)
    empty = os.path.join(work, "empty.cpp")
    open(empty, "w").close()
    predefines_cache = {}
    jobs = []
    for index, action in enumerate(actions):
        flat = clang_args.flatten(action["args"], action["cwd"])
        source, includes, systems, forced, rest = split_job(flat)
        # clang searches its own headers (stddef.h, the intrinsics) before the system directories.
        for arg in rest:
            if arg.startswith("-resource-dir="):
                systems.insert(0, arg[len("-resource-dir="):] + "\\include")
        name = f"{index:03d}_{os.path.basename(source)}"
        job = {"name": name, "cwd": action["cwd"], "source": source, "flat": flat,
               "clang_out": os.path.join(work, name + ".clang.i"), "clang_tok": os.path.join(work, name + ".clang.tok"),
               "ours_tok": os.path.join(work, name + ".ours.tok"), "job_file": os.path.join(work, name + ".job")}
        # The predefined macros are clang's own for these flags, command-line -D included.
        key = (action["cwd"], tuple(rest))
        if key not in predefines_cache:
            path = os.path.join(work, f"predefines_{len(predefines_cache)}.h")
            result = subprocess.run([args.clang, empty, *rest, "-E", "-Xclang", "-dM"], cwd=action["cwd"], capture_output=True, env=env)
            if result.returncode != 0:
                sys.exit(f"clang could not list its predefined macros:\n{result.stderr.decode(errors='replace')}")
            open(path, "wb").write(result.stdout.replace(b"\r\n", b"\n"))
            predefines_cache[key] = path
        with open(job["job_file"], "w", encoding="utf-8", newline="\n") as f:
            f.write(f"cwd {action['cwd']}\nmain {source}\npredefines {predefines_cache[key]}\ndate {DATE}\ntime {TIME}\n")
            f.writelines(f"I {d}\n" for d in includes)
            f.writelines(f"S {d}\n" for d in systems)
            f.writelines(f"FI {d}\n" for d in forced)
        jobs.append(job)

    def run_clang(job):
        if args.reuse_clang and os.path.exists(job["clang_tok"]):
            return job, 0.0, None
        with open(job["clang_out"], "wb") as out:
            code, _, err, cpu = run_timed([args.clang, *job["flat"], "-E", "-EP"], job["cwd"], out, env)
        if code != 0:
            return job, cpu, err.decode(errors="replace")[:2000]
        subprocess.run([ucc_preprocess, "--lex", job["clang_out"], job["clang_tok"]], check=True)
        return job, cpu, None

    clang_cpu, clang_start = 0.0, time.time()
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for job, cpu, error in pool.map(run_clang, jobs):
            clang_cpu += cpu
            if error:
                sys.exit(f"clang failed on {job['source']}:\n{error}")
    clang_wall = time.time() - clang_start

    list_path = os.path.join(work, "jobs.txt")
    with open(list_path, "w", encoding="utf-8", newline="\n") as f:
        f.writelines(f"{job['job_file']}\t{job['ours_tok']}\n" for job in jobs)
    code, out, err, ours_cpu = run_timed([ucc_preprocess, "--jobs", list_path, "--passes", str(args.passes)], None, subprocess.PIPE)
    if code not in (0, 1):
        sys.exit(f"ucc-preprocess failed ({code}): {err.decode(errors='replace')[-2000:]}")
    lines = out.decode(errors="replace").splitlines()
    problems = [line for line in lines if line.startswith(("error ", "unknown-query "))]
    passes = [line for line in lines if line.startswith("pass ")]
    with open(os.path.join(work, "problems.txt"), "w", encoding="utf-8", newline="\n") as f:
        f.writelines(line + "\n" for line in sorted(set(problems)))

    different = []
    tokens = 0
    for job in jobs:
        ours = open(job["ours_tok"], "rb").read() if os.path.exists(job["ours_tok"]) else b""
        theirs = open(job["clang_tok"], "rb").read()
        tokens += theirs.count(b"\n")
        if ours != theirs:
            different.append(job)

    for job in different[:args.show]:
        ours = open(job["ours_tok"], "rb").read().split(b"\n")
        theirs = open(job["clang_tok"], "rb").read().split(b"\n")
        at = next((i for i, (a, b) in enumerate(zip(ours, theirs)) if a != b), min(len(ours), len(theirs)))
        # Where that is in the source: ask our side again for locations.
        one = os.path.join(work, "one.txt")
        located = job["ours_tok"] + ".loc"
        open(one, "w", encoding="utf-8", newline="\n").write(f"{job['job_file']}\t{located}\n")
        subprocess.run([ucc_preprocess, "--jobs", one, "--locations"], capture_output=True)
        where = open(located, "rb").read().split(b"\n")
        print(f"\n{job['source']}: token {at} of {len(theirs)} differs")
        for k in range(max(0, at - 6), min(at + 6, max(len(ours), len(theirs)))):
            a = where[k].decode(errors="replace") if k < len(where) else "(end)"
            b = theirs[k].decode(errors="replace") if k < len(theirs) else "(end)"
            print(f"  {'>' if k == at else ' '} ours: {a:<70} clang: {b}")

    seen = set()
    for line in problems:
        if line not in seen:
            seen.add(line)
            if len(seen) <= 40:
                print(line)
    for line in passes:
        print("ours:", line)
    print(f"clang -E: {clang_cpu:.1f} CPU s over {len(jobs)} processes ({clang_wall:.1f} s wall with {args.jobs} at once)")
    print(f"ours: {ours_cpu:.2f} CPU s in one process, {args.passes} pass(es), including writing the token files")
    print(f"{len(jobs)} compiles, {tokens} tokens compared, {len(different)} differ, {len(seen)} distinct errors or unknown queries")
    return 1 if different or problems else 0


if __name__ == "__main__":
    sys.exit(main())
