#!/usr/bin/env python3
r"""The headline benchmark: one clean build of the BlankCpp editor target (Win64 Development,
unity on, debug info off unless --debug-info) in three ways, each timed from its first command to the
build's exit. docs/benchmark-headline.md says how to prepare the machine and read the numbers.

  msvc      stock UBT, MSVC
  clang-cl  stock UBT, clang-cl 20.1.8
  ours      our build scheduler and frontend: UBT exports its actions, full_build.py plans them and
            ucc-build runs the plan (full_build.py build --fallback); with --package, the compiles
            are the package's ucc.exe, and --backend says who makes the objects

    tools\bench\headline.bat state
    tools\bench\headline.bat run msvc --repeat 3
    tools\bench\headline.bat run ours --repeat 3 [--history] [--package DIR [--backend ours]]
    tools\bench\headline.bat run all --repeat 3
    tools\bench\headline.bat run all --repeat 2 --debug-info
    tools\bench\headline.bat check

Every run starts with UBT -Clean of the target (not timed), then the row's commands (timed).
Results go to bench-results/headline/<time>-<row>/: one folder per repetition with each
command's log, and results.json with every wall time and the median. --dry-run prints the
commands without running anything, on any OS.

Standard library only, Python 3.9+.
"""
from __future__ import annotations

import argparse
import datetime as _dt
import json
import os
import shutil
import statistics
import subprocess
import sys
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple

sys.path.insert(0, str(Path(__file__).resolve().parent))
import bench  # noqa: E402

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
ROWS = ["msvc", "clang-cl", "ours"]
PROJECT = "blank"
JOBS = 12
TOOLCHAIN = {"msvc": "msvc", "clang-cl": "clang", "ours": "clang"}
FREE_DISK_GB = 150  # a clean editor build with our modules on disk, plus room to spare


def setup(args: argparse.Namespace) -> Tuple[Dict[str, Any], "bench.Vars", Dict[str, Any]]:
    cfg = bench.load_config(None)
    engine = bench.resolve_engine_root(argparse.Namespace(engine=args.engine), cfg)
    proj = cfg["projects"][PROJECT]
    v = bench.Vars(engine, bench.project_dir(proj, bench.Vars(engine)))
    return cfg, v, proj


def ubt(cfg: Dict[str, Any], v: "bench.Vars", proj: Dict[str, Any], row: str, extra: List[str], jobs: int,
        debug_info: bool = False) -> List[str]:
    """UBT on the target with the row's toolchain, unity on, without timing captures, on this
    machine only (bench.json's executor_args), and at most `jobs` actions at once. Debug info is
    off, or with `debug_info` as UBT makes it by default (full, with PDBs). Our modules follow:
    full_build.py plan's --debug-info, or the package's ucc.cfg (package_debug_info)."""
    return bench.ubt_command(cfg, v, proj, TOOLCHAIN[row], "on", timing=False,
                             extra=[*([] if debug_info else ["-NoDebugInfo"]), f"-MaxParallelActions={jobs}", *extra])


def package_debug_info(package: Path) -> Optional[bool]:
    """Whether the package's ucc.exe makes debug info (frontend_debug_info in its ucc.cfg), or
    None when the package has no ucc.cfg to read."""
    found = sorted(package.rglob("ucc.cfg")) if package.is_dir() else []
    if not found:
        return None
    on = []
    for cfg in found:
        pairs = (line.split("=", 1) for line in cfg.read_text(encoding="utf-8", errors="replace").splitlines() if "=" in line)
        on.append({k.strip(): x.strip() for k, x in pairs}.get("frontend_debug_info") == "1")
    return all(on)


def row_commands(args: argparse.Namespace, row: str, cfg: Dict[str, Any], v: "bench.Vars", proj: Dict[str, Any],
                 work: Path) -> List[Tuple[str, List[str]]]:
    """The timed commands of one repetition of a row, in order, each with a name for its log."""
    if row != "ours":
        return [("build", ubt(cfg, v, proj, row, [], args.jobs, args.debug_info))]
    py = sys.executable or "python"
    full_build = [py, str(HERE / "full_build.py"), "--work", str(work)]
    actions = work / "actions.json"
    if args.package:
        ucc_build = str(Path(args.package) / "Win64" / "ucc-build.exe")
        plan = ["--package", args.package]
        build = [*full_build, "build", "--jobs", str(args.jobs), "--ucc-build", ucc_build]
    else:
        plan = ["--ucc-frontend", args.ucc_frontend, "--clang", args.clang, "--clang-cl", args.clang_cl,
                *(["--debug-info"] if args.debug_info else [])]
        build = [*full_build, "build", "--jobs", str(args.jobs), "--fallback", "--ucc-build", args.ucc_build]
    if args.history:
        build += ["--history", str(Path(args.results) / "ucc-build-history.txt")]
    return [
        # UBT writes its action graph and runs UHT, building nothing.
        ("export", ubt(cfg, v, proj, "ours", [f"-WriteOutdatedActions={actions}", f"-Log={work / 'ubt-export.log'}"], args.jobs, args.debug_info)),
        ("plan", [*full_build, "plan", "--actions", str(actions), *plan]),
        ("build", build),
    ]


def package_env(args: argparse.Namespace, work: Path) -> Dict[str, str]:
    """What the package's ucc.exe reads: the backend, and a log and an empty cache of the repetition's own."""
    return {"UCC_BACKEND": args.backend, "UCC_FRONTEND_LOG": str(work / "frontend.log"), "UCC_CACHE_DIR": str(work / "cache")}


def compiled_by(log: Path) -> Dict[str, int]:
    """How many compiles each compiler and backend made, from ucc.exe's log (shim_main.cpp's frontend_log)."""
    counts: Dict[str, int] = {}
    if log.exists():
        for line in log.read_text(encoding="utf-8", errors="replace").splitlines():
            parts = line.split("\t")
            if len(parts) >= 4:
                who = ", ".join([parts[0], *([":".join(parts[3].split(":")[:2])] if parts[3].startswith("backend: ") else [])])
                counts[who] = counts.get(who, 0) + 1
    return counts


def run_once(args: argparse.Namespace, row: str, rep: int, cfg: Dict[str, Any], v: "bench.Vars", proj: Dict[str, Any],
             runner: "bench.Runner", folder: Path) -> Dict[str, Any]:
    """One repetition of a row: clean (not timed), then its commands (timed together)."""
    folder.mkdir(parents=True, exist_ok=True)
    env = bench.toolchain_env(cfg, v, TOOLCHAIN[row])
    runner.say(f"{row}, repetition {rep} of {args.repeat}: clean (not timed)")
    # UBT reuses its makefile while the command line is unchanged: start every run from a fresh one.
    bench.forget_makefiles(cfg, proj, v, runner)
    code, _ = runner.run(ubt(cfg, v, proj, row, ["-Clean"], args.jobs, args.debug_info), folder / "clean.log", env=env)
    if code != 0:
        runner.say(f"{row}: clean failed with exit code {code} ({folder / 'clean.log'})")
        return {"rep": rep, "ok": False, "wall_s": 0.0, "steps": [], "clean_exit_code": code}
    work = folder / "full-build"
    with_package = row == "ours" and bool(args.package)
    if with_package:
        env = {**env, **package_env(args, work)}
    steps = []
    total = 0.0
    ok = True
    for name, command in row_commands(args, row, cfg, v, proj, work):
        if name == "export":
            work.mkdir(parents=True, exist_ok=True)
        code, wall = runner.run(command, folder / f"{name}.log", env=env)
        steps.append({"step": name, "exit_code": code, "wall_s": round(wall, 1), "command": command})
        total += wall
        if code != 0:
            ok = False
            break
    runner.say(f"{row}, repetition {rep}: {'ok' if ok else 'FAILED'} in {total:.1f} s"
               + "".join(f"; {s['step']} {s['wall_s']} s" for s in steps if len(steps) > 1))
    result = {"rep": rep, "ok": ok, "wall_s": round(total, 1), "steps": steps}
    if with_package:
        result["compiled_by"] = compiled_by(work / "frontend.log")
        runner.say(f"{row}, repetition {rep}: compiled by {result['compiled_by']}")
    return result


def cmd_run(args: argparse.Namespace) -> int:
    """Each repetition runs every row asked for, in turn, so slow drift in the machine affects
    them alike. A row stops at its first failed repetition; the others go on."""
    cfg, v, proj = setup(args)
    runner = bench.Runner(args.dry_run, args.quiet)
    rows = ROWS if "all" in args.rows else list(dict.fromkeys(args.rows))
    # The package's debug info is set in its ucc.cfg: it must say what the stock rows are told.
    if "ours" in rows and args.package:
        packaged = package_debug_info(Path(args.package))
        if packaged is not None and packaged != args.debug_info:
            print(f"ours: the package's ucc.cfg has debug info {'on' if packaged else 'off'} and this run has it "
                  f"{'on' if args.debug_info else 'off'}: set frontend_debug_info in ucc.cfg, or "
                  f"{'add' if packaged else 'drop'} --debug-info")
            return 2
    stamp = _dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    outs = {row: Path(args.results) / f"{stamp}-{row}" for row in rows}
    reps: Dict[str, List[Dict[str, Any]]] = {row: [] for row in rows}
    for rep in range(1, args.repeat + 1):
        for row in rows:
            if reps[row] and not reps[row][-1]["ok"]:
                continue
            reps[row].append(run_once(args, row, rep, cfg, v, proj, runner, outs[row] / f"rep-{rep}"))
    machine = bench.machine_info(runner)
    failed = 0
    for row in rows:
        good = [r["wall_s"] for r in reps[row] if r["ok"]]
        result = {"row": row, "project": proj["target"], "jobs": args.jobs, "history": bool(args.history and row == "ours"),
                  "repeat": args.repeat, "debug_info": args.debug_info, "median_s": round(statistics.median(good), 1) if good else None, "reps": reps[row],
                  "machine": machine, "dry_run": args.dry_run}
        if row == "ours" and args.package:
            result.update({"package": args.package, "backend": args.backend})
        outs[row].mkdir(parents=True, exist_ok=True)
        (outs[row] / "results.json").write_text(json.dumps(result, indent=1), encoding="utf-8")
        if len(good) == args.repeat:
            print(f"{row}: median {result['median_s']} s of {len(good)} runs ({', '.join(f'{w} s' for w in good)}); {outs[row] / 'results.json'}")
        else:
            failed += 1
            print(f"{row}: FAILED after {len(good)} good runs; {outs[row] / 'results.json'}")
    return 0 if failed == 0 else 1


def powershell(script: str) -> Optional[str]:
    try:
        r = subprocess.run(["powershell", "-NoProfile", "-NonInteractive", "-Command", script], capture_output=True, text=True, timeout=60)
        return r.stdout.strip() if r.returncode == 0 else None
    except (OSError, subprocess.SubprocessError):
        return None


def state_report(args: argparse.Namespace, engine: Path) -> List[Tuple[bool, str]]:
    """The machine-state checklist of docs/benchmark-headline.md, as (fine, what) lines."""
    lines: List[Tuple[bool, str]] = []
    cores = os.cpu_count() or 0
    lines.append((cores >= args.jobs, f"{cores} logical processors for {args.jobs} jobs"))
    anchor = engine if engine.exists() else REPO
    free_gb = shutil.disk_usage(anchor).free / 2**30
    lines.append((free_gb >= FREE_DISK_GB, f"{free_gb:.0f} GB free on the engine's drive (want {FREE_DISK_GB})"))
    history = Path(args.results) / "ucc-build-history.txt"
    lines.append((True, f"ucc-build history: {'present, used only with run ours --history' if history.exists() else 'none (a first build)'} ({history})"))
    if os.name != "nt":
        lines.append((False, "not Windows: power plan and Defender not checked"))
        return lines
    plan = powershell("(powercfg /getactivescheme) -join ' '") or ""
    lines.append((any(k in plan for k in ("High performance", "Ultimate Performance")), f"power plan: {plan or 'unknown'}"))
    mp = powershell("$p = Get-MpPreference; [pscustomobject]@{rt=$p.DisableRealtimeMonitoring; paths=$p.ExclusionPath; procs=$p.ExclusionProcess} | ConvertTo-Json")
    if mp is None:
        lines.append((False, "Defender settings unreadable (run as administrator to check exclusions)"))
    else:
        doc = json.loads(mp)
        paths = [p.lower().rstrip("\\") for p in (doc.get("paths") or []) if p]
        def covered(path: Path) -> bool:
            p = str(path).lower()
            return any(p == x or p.startswith(x + "\\") for x in paths)
        wanted = [REPO, engine, Path(os.environ.get("ProgramFiles", r"C:\Program Files")) / "LLVM"]
        missing = [str(w) for w in wanted if not covered(w)]
        realtime_off = bool(doc.get("rt"))
        lines.append((realtime_off or not missing, "Defender: " + ("real-time scanning off" if realtime_off else
                                                                ("folders excluded" if not missing else f"not excluded: {', '.join(missing)}"))))
    busy = powershell("(Get-Process UnrealBuildTool,clang-cl,clang,cl,link,lld-link,ucc-build,ucc-frontend -ErrorAction SilentlyContinue | Measure-Object).Count")
    lines.append((busy in ("0", None), f"other build processes running: {busy if busy is not None else 'unknown'}"))
    return lines


def cmd_state(args: argparse.Namespace) -> int:
    cfg = bench.load_config(None)
    engine = bench.resolve_engine_root(argparse.Namespace(engine=args.engine), cfg)
    lines = state_report(args, engine)
    for fine, what in lines:
        print(f"{'ok  ' if fine else 'FIX '} {what}")
    return 0 if all(fine for fine, _ in lines) else 1


def cmd_check(args: argparse.Namespace) -> int:
    """The editor that the last build made: starts and quits, then the Core tests and the Smoke filter."""
    cfg, v, proj = setup(args)
    work = Path(args.results) / "check"
    work.mkdir(parents=True, exist_ok=True)
    command = [sys.executable or "python", str(HERE / "full_build.py"), "--work", str(work), "check", "--engine", str(v.engine),
               "--project", str(v.path(proj["uproject"])), "--tests", *args.tests, "--filters", *args.filters]
    print("  $ " + subprocess.list2cmdline(command))
    if args.dry_run:
        return 0
    return subprocess.run(command).returncode


def main(argv: Optional[List[str]] = None) -> int:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--engine", help="engine root (default: UC_ENGINE_ROOT, else bench.json's engine_root)")
    p.add_argument("--results", default=str(REPO / "bench-results" / "headline"))
    p.add_argument("--jobs", type=int, default=JOBS, help="processes at once, for every row (default 12)")
    p.add_argument("--dry-run", action="store_true", help="print the commands, run nothing")
    sub = p.add_subparsers(dest="command", required=True)
    r = sub.add_parser("run", help="clean, then time one row")
    r.add_argument("rows", nargs="+", choices=[*ROWS, "all"], metavar="row",
                   help=f"one or more of {', '.join(ROWS)}, or all; with several, each repetition runs them in turn")
    r.add_argument("--repeat", type=int, default=1)
    r.add_argument("--quiet", action="store_true", help="logs only, no build output on screen")
    r.add_argument("--debug-info", action="store_true", help="every row makes full debug info and PDBs, as UBT does by default")
    r.add_argument("--history", action="store_true",
                   help="ours: ucc-build schedules by the times of earlier runs (results/ucc-build-history.txt) and adds this run's")
    r.add_argument("--ucc-frontend", "--sema-dump", default=str(REPO / "build" / "release" / "bin" / ("ucc-frontend.exe" if os.name == "nt" else "ucc-frontend")))
    r.add_argument("--ucc-build", default=str(REPO / "build" / "default" / "src" / "exec" / "Release" / "ucc-build.exe"))
    r.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang.exe")
    r.add_argument("--clang-cl", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    r.add_argument("--package", metavar="DIR", help="ours: this package's ucc.exe and ucc-build.exe (docs/packaging.md), in place of the four programs above")
    r.add_argument("--backend", choices=["llvm", "ours", "ours-only"], default="llvm", help="with --package: who makes the objects (UCC_BACKEND)")
    sub.add_parser("state", help="check the machine before a run")
    c = sub.add_parser("check", help="the built editor starts and quits, and passes the tests")
    c.add_argument("--tests", nargs="*", default=["System.Core"])
    c.add_argument("--filters", nargs="*", default=["Smoke"])
    args = p.parse_args(argv)
    if args.command == "run":
        return cmd_run(args)
    if args.command == "state":
        return cmd_state(args)
    return cmd_check(args)


if __name__ == "__main__":
    sys.exit(main())
