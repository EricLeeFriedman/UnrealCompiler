#!/usr/bin/env python3
r"""Compares our tables of virtual functions with clang's, on the quick benchmark's compiles.

    python tools/sema/compare_vtables.py --ucc-frontend build/default/tests/sema/Release/ucc-frontend.exe ^
        --quick-cache bench-results/quick-cache/clang [--only NAME] [--reuse-clang] [--show N]

Run tools/sema/compare_layouts.py first: this uses the job files it leaves in --work.

Each compile is given to clang-cl as the benchmark gives it, but to write its IR as text
(-Xclang -emit-llvm) instead of an object file. The IR has every table of virtual functions
the compile emits, as a constant with the functions' mangled names in slot order under the
table's name. `ucc-frontend --vtables` writes the same for each class that has one table.

A table falls in one group:

  same        both have it, and every slot names the same function
  different   both have it, and some slot does not
  ours only   clang did not emit it in this compile (nothing made an object of the class)
  clang only  ours did not write it: a class with more than one table, or one not worked out
"""
import argparse
import collections
import concurrent.futures
import importlib.util
import json
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


layouts = load("compare_layouts", os.path.join(HERE, "compare_layouts.py"))
cases = load("gen_vtable_cases", os.path.join(HERE, "gen_vtable_cases.py"))


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--ucc-frontend", "--sema-dump", required=True)
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--quick-cache", required=True)
    parser.add_argument("--work", default=os.path.join("bench-results", "sema-compare"))
    parser.add_argument("--only", action="append", default=[])
    parser.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 4) // 2))
    parser.add_argument("--show", type=int, default=5, help="how many different tables to print")
    parser.add_argument("--reuse-clang", action="store_true", help="keep clang's IR from an earlier run")
    args = parser.parse_args()

    work = os.path.abspath(args.work)
    capture = json.load(open(os.path.join(args.quick_cache, "capture.json"), encoding="utf-8"))
    actions = [a for a in capture["sample"] if not args.only or any(o in a["args"] or o in a.get("source", "") for o in args.only)]
    if not actions:
        sys.exit("no compiles selected")
    env = dict(os.environ, SOURCE_DATE_EPOCH=layouts.SOURCE_DATE_EPOCH)
    jobs = []
    for action in actions:
        flat = layouts.clang_args.flatten(action["args"], action["cwd"])
        source = layouts.split_job(flat)[0]
        command = []
        for arg in flat:
            if arg.startswith(("/FI", "-FI")):
                command += ["-Xclang", "-include", "-Xclang", arg[3:]]
            elif not arg.startswith(("/Fo", "-Fo")):
                command.append(arg)
        name = f"{capture['sample'].index(action):03d}_{os.path.basename(source)}"
        job = {"name": name, "cwd": action["cwd"], "source": source, "command": command, "ir": os.path.join(work, name + ".clang.ll"),
               "ours": os.path.join(work, name + ".ours.txt"), "job_file": os.path.join(work, name + ".job")}
        if not os.path.exists(job["job_file"]):
            sys.exit(f"{job['job_file']} is missing: run compare_layouts.py first")
        jobs.append(job)

    def run_clang(job):
        if args.reuse_clang and os.path.exists(job["ir"]):
            return job, None
        result = subprocess.run([args.clang, *job["command"], "/c", "-Xclang", "-emit-llvm", "/Fo" + job["ir"]], cwd=job["cwd"], capture_output=True, env=env)
        return job, result.stderr.decode(errors="replace")[:2000] if result.returncode != 0 else None

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for job, error in pool.map(run_clang, jobs):
            if error:
                sys.exit(f"clang failed on {job['source']}:\n{error}")

    list_path = os.path.join(work, "vtable_jobs.txt")
    with open(list_path, "w", encoding="utf-8", newline="\n") as f:
        f.writelines(f"{job['job_file']}\t{job['ours']}\n" for job in jobs)
    ran = subprocess.run([os.path.abspath(args.ucc_frontend), "--jobs", list_path, "--vtables"], capture_output=True)
    if ran.returncode not in (0, 1):
        sys.exit(f"ucc-frontend failed ({ran.returncode}): {ran.stderr.decode(errors='replace')[-2000:]}")

    totals = collections.Counter()
    shown = 0
    unnamed = 0
    for job in jobs:
        theirs = cases.clang_tables(open(job["ir"], encoding="utf-8", errors="replace").read())
        ours = cases.our_tables(open(job["ours"] + ".vtables", encoding="utf-8", errors="replace").read())
        for name, slots in ours.items():
            if name not in theirs:
                totals["ours only"] += 1
            elif theirs[name] == slots:
                totals["same"] += 1
            elif len(theirs[name]) == len(slots) and all(a == b or a == "?" for a, b in zip(slots, theirs[name])):
                # The same but for functions ours has no mangled name for yet.
                totals["same"] += 1
                unnamed += 1
            else:
                totals["different"] += 1
                if shown < args.show:
                    shown += 1
                    print(f"{job['name']}: {name}")
                    for i in range(max(len(slots), len(theirs[name]))):
                        a = slots[i] if i < len(slots) else "-"
                        b = theirs[name][i] if i < len(theirs[name]) else "-"
                        print(f"    {i:3d} {'  ' if a == b else '!='} ours {a}\n               clang {b}")
        totals["clang only"] += sum(1 for name in theirs if name not in ours)
    print(f"{len(jobs)} compiles, tables of virtual functions:")
    for key in ("same", "different", "ours only", "clang only"):
        print(f"    {key:12s} {totals[key]:8d}")
    print(f"    ({unnamed} of the same have a slot whose function ours has no mangled name for yet)")
    return 1 if totals["different"] else 0


if __name__ == "__main__":
    sys.exit(main())
