#!/usr/bin/env python3
r"""Our frontend on many more of the editor build's compiles than the quick benchmark's 72.

Three steps, each its own command, each writing into --work (bench-results/corpus):

  export  UBT writes the action graph of the quick benchmark's target (the non-unity BlankCpp
          editor build, clang-cl), building nothing: actions.json.
  jobs    A sample of its C++ compiles is turned into sema_dump job files, as
          tools/sema/compare_layouts.py does for the 72: per module, the files ordered by the
          SHA-1 of their name and the first --per-module taken (0: all of them).
  run     sema_dump --ir runs on each job (--jobs at a time, each with a time limit) and the
          report says which compiles are complete (every function generated, no errors), which
          are not and why, and which crash or time out: report.md and results.json.

    python tools/sema/corpus.py export
    python tools/sema/corpus.py jobs [--per-module 10]
    python tools/sema/corpus.py run [--jobs 8] [--timeout 120]

The compiles read the engine's own Intermediate folder (generated headers, response files), so
UBT's makefile and the headers it writes must be there: export writes them. Nothing is built.
"""
from __future__ import annotations

import argparse
import collections
import concurrent.futures
import hashlib
import json
import os
import re
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, os.path.join(REPO, "tools", "pp"))
sys.path.insert(0, os.path.join(REPO, "tools", "bench"))
import clang_args  # noqa: E402
from compare_with_clang import DATE, SOURCE_DATE_EPOCH, TIME, split_job  # noqa: E402


def cmd_export(args) -> int:
    import bench  # (Windows: runs UBT)
    cfg = bench.load_config(None)
    engine = bench.resolve_engine_root(argparse.Namespace(engine=None), cfg)
    q = cfg["quick"]
    proj = cfg["projects"][q["project"]]
    v = bench.Vars(engine, bench.project_dir(proj, bench.Vars(engine)))
    runner = bench.Runner(False, False)
    os.makedirs(args.work, exist_ok=True)
    actions = os.path.join(args.work, "actions.json")
    cmd = bench.ubt_command(cfg, v, proj, "clang", "off", timing=False,
                            extra=[f"-WriteOutdatedActions={actions}", f"-Log={os.path.join(args.work, 'ubt.log')}"])
    bench.forget_makefiles(cfg, proj, v, runner)
    code, wall = runner.run(cmd, bench.Path(args.work) / "stdout.log", env=bench.toolchain_env(cfg, v, "clang"))
    if code != 0 or not os.path.exists(actions):
        print(f"UBT could not export its actions (exit code {code}); see {os.path.join(args.work, 'stdout.log')}")
        return 1
    print(f"actions.json written in {wall:.0f} s")
    return 0


def cmd_jobs(args) -> int:
    exported = json.load(open(os.path.join(args.work, "actions.json"), encoding="utf-8-sig"))
    # A C++ compile: its object is <module folder>/<file>.cpp.obj, and its source is named in its
    # response file.
    compiles = [a for a in exported["Actions"] if a.get("Type") == "Compile" and "clang-cl" in os.path.basename(a.get("CommandPath", "")).lower()
                and len(a.get("ProducedItems", [])) != 0 and a["ProducedItems"][0].lower().endswith(".cpp.obj")]
    by_module = collections.defaultdict(list)
    for a in compiles:
        by_module[os.path.basename(os.path.dirname(a["ProducedItems"][0]))].append(a)
    picked = []
    for module in sorted(by_module):
        group = sorted(by_module[module], key=lambda a: hashlib.sha1(os.path.basename(a["ProducedItems"][0]).lower().encode()).hexdigest())
        picked += group if args.per_module == 0 else group[:args.per_module]
    jobs_dir = os.path.join(args.work, "jobs")
    os.makedirs(jobs_dir, exist_ok=True)
    clang = args.clang
    env = dict(os.environ, SOURCE_DATE_EPOCH=SOURCE_DATE_EPOCH)
    empty = os.path.join(args.work, "empty.cpp")
    open(empty, "w").close()
    predefines = {}
    written = []
    for index, a in enumerate(picked):
        cwd = a["WorkingDirectory"]
        flat = clang_args.flatten(a["CommandArguments"], cwd)
        source, includes, systems, forced, rest = split_job(flat)
        if source is None:
            continue
        for arg in rest:
            if arg.startswith("-resource-dir="):
                systems.insert(0, arg[len("-resource-dir="):] + "\\include")
        pack = 0
        for arg in flat:
            if arg.startswith(("/Zp", "-Zp")):
                pack = int(arg[3:]) if arg[3:].isdigit() else 1
        key = (cwd, tuple(rest))
        if key not in predefines:
            path = os.path.join(jobs_dir, f"predefines_{len(predefines)}.h")
            result = subprocess.run([clang, empty, *rest, "-E", "-Xclang", "-dM"], cwd=cwd, capture_output=True, env=env)
            if result.returncode != 0:
                print(f"clang could not list its predefined macros for {source}:\n{result.stderr.decode(errors='replace')[:500]}")
                continue
            open(path, "wb").write(result.stdout.replace(b"\r\n", b"\n"))
            predefines[key] = path
        name = f"{index:04d}_{os.path.basename(os.path.dirname(a['ProducedItems'][0]))}_{os.path.basename(source)}"
        job_file = os.path.join(jobs_dir, name + ".job")
        with open(job_file, "w", encoding="utf-8", newline="\n") as f:
            f.write(f"cwd {cwd}\nmain {source}\npredefines {predefines[key]}\ndate {DATE}\ntime {TIME}\npack {pack}\n")
            f.writelines(f"I {d}\n" for d in includes)
            f.writelines(f"S {d}\n" for d in systems)
            f.writelines(f"FI {d}\n" for d in forced)
        written.append(name)
    json.dump({"modules": len(by_module), "compiles": len(compiles), "jobs": written}, open(os.path.join(args.work, "jobs.json"), "w"), indent=1)
    print(f"{len(compiles)} compiles in {len(by_module)} modules; {len(written)} jobs written to {jobs_dir}")
    return 0


NOT_GENERATED = re.compile(r"^; not generated: (\S+): (.*)$", re.M)
WHERE = re.compile(r"^; not generated: \S+: (.*)\n;   at (.*)$", re.M)


def run_one(sema_dump: str, work: str, name: str, timeout: int):
    jobs_dir = os.path.join(work, "jobs")
    out_dir = os.path.join(work, "out")
    listing = os.path.join(out_dir, name + ".list")
    with open(listing, "w", encoding="utf-8") as f:
        f.write(os.path.join(jobs_dir, name + ".job") + "\t" + os.path.join(out_dir, name) + "\n")
    start = time.time()
    try:
        r = subprocess.run([sema_dump, "--jobs", listing, "--ir", "--no-debug-info"], capture_output=True, text=True, timeout=timeout, errors="replace")
    except subprocess.TimeoutExpired:
        return {"name": name, "status": "timeout", "seconds": timeout}
    seconds = time.time() - start
    result = {"name": name, "seconds": round(seconds, 2), "code": r.returncode}
    m = re.search(r" errors (\d+)", r.stdout)
    result["errors"] = int(m.group(1)) if m else -1
    m = re.search(r" functions (\d+) generated (\d+)", r.stdout)
    result["functions"], result["generated"] = (int(m.group(1)), int(m.group(2))) if m else (0, 0)
    ll = os.path.join(out_dir, name + ".ll")
    reasons = []
    if os.path.exists(ll):
        text = open(ll, encoding="utf-8", errors="replace").read()
        reasons = [why for _name, why in NOT_GENERATED.findall(text)]
        result["not_generated_names"] = [name for name, _why in NOT_GENERATED.findall(text)]
        result["not_generated_at"] = [f"{where} {why}" for why, where in WHERE.findall(text)]
        os.remove(ll)  # (hundreds of them: only what is said of them is kept)
    result["not_generated"] = reasons
    if r.returncode not in (0, 1) or not m:
        result["status"] = "crash"
        result["stderr"] = (r.stderr or r.stdout)[-400:]
    elif result["errors"] != 0:
        result["status"] = "errors"
    elif reasons or result["generated"] != result["functions"]:
        result["status"] = "incomplete"
    else:
        result["status"] = "complete"
    return result


def cmd_run(args) -> int:
    names = json.load(open(os.path.join(args.work, "jobs.json")))["jobs"]
    if args.only:
        names = [n for n in names if any(o in n for o in args.only)]
    os.makedirs(os.path.join(args.work, "out"), exist_ok=True)
    sema_dump = os.path.abspath(args.sema_dump)
    start = time.time()
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
        results = list(pool.map(lambda n: run_one(sema_dump, args.work, n, args.timeout), names))
    wall = time.time() - start
    counts = collections.Counter(r["status"] for r in results)
    reasons = collections.Counter(why for r in results for why in r.get("not_generated", []))
    json.dump({"wall_s": wall, "counts": counts, "results": results}, open(os.path.join(args.work, "results.json"), "w"), indent=1)
    lines = [f"# Frontend corpus: {len(results)} compiles", "",
             f"{counts['complete']} complete, {counts['incomplete']} with functions not generated, {counts['errors']} with errors, "
             f"{counts['crash']} crashed, {counts['timeout']} timed out ({args.timeout} s). Wall {wall:.0f} s at {args.jobs} at a time.", "",
             "## Why functions were not generated", ""]
    lines += [f"- {n} × {why}" for why, n in reasons.most_common(40)]
    places = collections.Counter(at for r in results for at in set(r.get("not_generated_at", [])))
    lines += ["", "## Where (the compiles each place stops a function in)", ""]
    lines += [f"- {n} × {at}" for at, n in places.most_common(40)]
    for status in ("crash", "timeout", "errors"):
        bad = [r for r in results if r["status"] == status]
        if bad:
            lines += ["", f"## {status} ({len(bad)})", ""]
            lines += [f"- {r['name']}" + (f": {r.get('stderr', '').strip().splitlines()[-1] if r.get('stderr', '').strip() else ''}" if status == "crash" else "")
                      for r in bad[:60]]
    open(os.path.join(args.work, "report.md"), "w", encoding="utf-8").write("\n".join(lines) + "\n")
    print("\n".join(lines[:4]))
    return 0 if counts["crash"] == 0 else 1


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--work", default=os.path.join(REPO, "bench-results", "corpus"))
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("export").set_defaults(func=cmd_export)
    sp = sub.add_parser("jobs")
    sp.add_argument("--per-module", type=int, default=10)
    sp.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    sp.set_defaults(func=cmd_jobs)
    sp = sub.add_parser("run")
    sp.add_argument("--sema-dump", default=os.path.join(REPO, "build", "default", "tests", "sema", "Release", "sema_dump.exe"))
    sp.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 4) // 2))
    sp.add_argument("--timeout", type=int, default=120)
    sp.add_argument("--only", action="append", default=[])
    sp.set_defaults(func=cmd_run)
    args = parser.parse_args()
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())
