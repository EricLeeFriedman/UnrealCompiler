#!/usr/bin/env python3
"""Times ucc-build against Unreal Build Tool's own executor on the same actions.

Both are given one action file (written by UBT's -WriteOutdatedActions): UBT replays it with
-Mode=Execute, ucc-build with `run`. Before every run the files the actions produce are deleted,
and after it they must all exist again, so each run does all of the work and is checked to have
done it. Runs alternate between the two so that drift in the machine's load hits both.

  python compare_executors.py --actions actions.json --ucc-build path/to/ucc-build.exe
      --ubt engine/Engine/Binaries/DotNET/UnrealBuildTool/UnrealBuildTool.exe [--repeats 3]
      -- UnrealEditor Win64 Development -NoUBA

Everything after `--` is passed to UBT. Its Execute mode wants a target named even though it only
replays the file, so give at least `UnrealEditor Win64 Development`; add -NoUBA to have UBT run
the tools itself, as ucc-build does, instead of through UBA.
"""

import argparse
import json
import os
import statistics
import subprocess
import sys
import tempfile
import time
from pathlib import Path


def produced_items(actions_path: Path):
    doc = json.loads(actions_path.read_text(encoding="utf-8-sig"))
    files = []
    for action in doc["Actions"]:
        files.extend(action.get("ProducedItems") or [])
    return len(doc["Actions"]), sorted(set(files))


def write_for_ubt(actions_path: Path, out_path: Path):
    """UBT's export names each action's prerequisite actions, but its Execute mode rebuilds the
    order from PrerequisiteItems, which the export leaves out: replayed as written, every action
    starts at once and the links fail. Give each action the files its prerequisites produce."""
    doc = json.loads(actions_path.read_text(encoding="utf-8-sig"))
    produced = {a["Id"]: a.get("ProducedItems") or [] for a in doc["Actions"]}
    for action in doc["Actions"]:
        items = []
        for before in action.get("PrerequisiteActions") or []:
            items.extend(produced[before])
        action["PrerequisiteItems"] = items
    out_path.write_text(json.dumps(doc), encoding="utf-8")


def stay_awake():
    """Keeps Windows from idle-sleeping for as long as this script runs. A machine left alone
    for a long comparison otherwise drops into standby, where the build crawls and the times
    mean nothing."""
    if os.name != "nt":
        return
    import ctypes
    ES_CONTINUOUS, ES_SYSTEM_REQUIRED = 0x80000000, 0x00000001
    ctypes.windll.kernel32.SetThreadExecutionState(ES_CONTINUOUS | ES_SYSTEM_REQUIRED)


def delete_outputs(files):
    for name in files:
        try:
            os.remove(name)
        except FileNotFoundError:
            pass


def run_once(label, command, files, log_dir: Path, index: int):
    delete_outputs(files)
    log = log_dir / f"{label}-{index}.log"
    started = time.perf_counter()
    # UBT must use its own executor, not the ucc-build one tools/engine/install-ucc-executor.ps1 adds.
    env = {**os.environ, "UCC_BUILD_DISABLE": "1"}
    with open(log, "w", encoding="utf-8", errors="replace") as out:
        code = subprocess.run(command, stdout=out, stderr=subprocess.STDOUT, env=env).returncode
    seconds = time.perf_counter() - started
    missing = [name for name in files if not os.path.exists(name)]
    ok = code == 0 and not missing
    note = "" if ok else f"  FAILED (exit {code}, {len(missing)} outputs missing, see {log})"
    print(f"  {label:10s} run {index}: {seconds:8.1f} s{note}", flush=True)
    return seconds if ok else None


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--actions", required=True, type=Path)
    parser.add_argument("--ucc-build", required=True, type=Path)
    parser.add_argument("--ubt", required=True, type=Path)
    parser.add_argument("--repeats", type=int, default=3)
    parser.add_argument("--jobs", type=int, default=0, help="ucc-build --jobs (default: its own default)")
    parser.add_argument("--history", action="store_true",
                        help="give ucc-build a history file, so its runs after the first schedule by measured times")
    parser.add_argument("--ucc-first", action="store_true", help="start with ucc-build instead of UBT")
    parser.add_argument("--logs", type=Path, default=None, help="where to keep each run's output")
    parser.add_argument("ubt_args", nargs="*", help="after --: extra arguments for UBT")
    args = parser.parse_args()

    stay_awake()
    count, files = produced_items(args.actions)
    log_dir = args.logs or Path(tempfile.mkdtemp(prefix="compare-executors-"))
    log_dir.mkdir(parents=True, exist_ok=True)
    print(f"{count} actions, {len(files)} output files; logs in {log_dir}")

    # The report of the last ucc-build run stays in the log directory, for build_report.py.
    ucc = [str(args.ucc_build), "run", str(args.actions), "--quiet", "--report", str(log_dir / "report.json")]
    if args.jobs:
        ucc += ["--jobs", str(args.jobs)]
    if args.history:
        history = log_dir / "history.txt"
        if history.exists():
            history.unlink()
        ucc += ["--history", str(history)]
    for_ubt = log_dir / "actions-for-ubt.json"
    write_for_ubt(args.actions, for_ubt)
    ubt = [str(args.ubt), "-Mode=Execute", f"-Actions={for_ubt}"] + args.ubt_args

    times = {"ubt": [], "ucc-build": []}
    for index in range(1, args.repeats + 1):
        # Alternate who goes first.
        order = [("ubt", ubt), ("ucc-build", ucc)]
        if (index % 2 == 0) != args.ucc_first:
            order.reverse()
        for label, command in order:
            seconds = run_once(label, command, files, log_dir, index)
            if seconds is None:
                return 1  # a comparison with a failed run in it says nothing
            times[label].append(seconds)

    for label, values in times.items():
        if values:
            print(f"{label:10s} median {statistics.median(values):8.1f} s  min {min(values):8.1f} s  ({len(values)} runs)")
    if times["ubt"] and times["ucc-build"]:
        ratio = statistics.median(times["ucc-build"]) / statistics.median(times["ubt"])
        print(f"ucc-build takes {ratio * 100:.1f}% of UBT's time")
    return 0


if __name__ == "__main__":
    sys.exit(main())
