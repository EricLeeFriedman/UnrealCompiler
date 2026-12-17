#!/usr/bin/env python3
"""Editor speed: run one CPU-heavy Unreal workload built several ways, and compare the frame times.

The workload is a game or editor run that Unreal's CSV profiler records: one row a frame, with the
time the game thread took. This tool starts the run for each build, keeps the recorded files, and
compares the builds. See docs/backend/editor-speed.md.

    editor_speed.py run --label llvm-O2 --exe <the build's executable> --csv-dir <project>/Saved/Profiling/CSV
                        --out results -- <project and map arguments>
    editor_speed.py compare results --reference llvm-O2 --candidate ours

`compare` needs no Unreal: it reads results/<label>/run-<n>.csv, so recorded files can be
compared on any machine.
"""
from __future__ import annotations

import argparse
import csv
import json
import os
import shutil
import subprocess
import sys

BAR = 1.25  # The code-quality target: our build may take this many times the reference's frame time.
METRIC = "GameThreadTime"
RUNS = 2
FRAMES = 3600
WARMUP = 600
# What every run gets besides the caller's arguments. A fixed time step makes each run simulate the
# same frames, so game-thread time measures the code and not how far the simulation got.
RUN_ARGUMENTS = ["-unattended", "-nosplash", "-nosound", "-benchmark", "-deterministic", "-fps=30", "-novsync",
                 "-csvExitOnCompletion"]


def read_frames(path, metric=METRIC):
    """The metric's value for each frame of one recorded file, in milliseconds.

    The profiler writes a row of column names (first, and by default again last), one row a frame,
    and a last row of facts about the run that starts with "[". Rows of another width are left out.
    """
    with open(path, newline="", encoding="utf-8-sig", errors="replace") as f:
        rows = list(csv.reader(f))
    column = -1
    width = 0
    for row in rows:
        if metric in row:
            column = row.index(metric)
            width = len(row)
            break
    if column < 0:
        raise ValueError("%s: no %s column" % (path, metric))
    frames = []
    for row in rows:
        if len(row) != width or row[0].startswith("["):
            continue
        try:
            frames.append(float(row[column]))
        except ValueError:
            pass  # The row of names.
    return frames


def percentile(ordered, fraction):
    if not ordered:
        return 0.0
    position = fraction * (len(ordered) - 1)
    low = int(position)
    high = min(low + 1, len(ordered) - 1)
    return ordered[low] + (ordered[high] - ordered[low]) * (position - low)


def summarize_run(frames, warmup):
    kept = sorted(frames[warmup:])
    return {"frames": len(kept), "median": percentile(kept, 0.5), "p95": percentile(kept, 0.95),
            "mean": sum(kept) / len(kept) if kept else 0.0}


def read_results(folder, metric=METRIC, warmup=WARMUP):
    """{label: [summary of each run]} for every results/<label>/run-<n>.csv."""
    results = {}
    for label in sorted(os.listdir(folder)):
        runs_folder = os.path.join(folder, label)
        if not os.path.isdir(runs_folder):
            continue
        runs = []
        for name in sorted(os.listdir(runs_folder)):
            if not name.endswith(".csv"):
                continue
            summary = summarize_run(read_frames(os.path.join(runs_folder, name), metric), warmup)
            if not summary["frames"]:
                raise ValueError("%s/%s: no frames after the first %d" % (label, name, warmup))
            summary["file"] = name
            runs.append(summary)
        if runs:
            results[label] = runs
    return results


def compare(results, reference, candidate=None, separates=None, bar=BAR):
    """Each label's time against the reference, the noise, and the verdicts.

    A label's time is the mean of its runs' medians. Its noise is how far its runs' medians are
    apart, as a fraction of the smaller. The noise of the whole comparison is the largest of these.
    """
    if reference not in results:
        raise ValueError("no runs for the reference %s" % reference)
    labels = {}
    for label, runs in results.items():
        medians = [r["median"] for r in runs]
        labels[label] = {"runs": len(runs), "median": sum(medians) / len(medians),
                         "p95": sum(r["p95"] for r in runs) / len(runs),
                         "noise": (max(medians) - min(medians)) / min(medians) if min(medians) > 0 else 0.0}
    base = labels[reference]["median"]
    for entry in labels.values():
        entry["ratio"] = entry["median"] / base if base > 0 else 0.0
    report = {"reference": reference, "bar": bar, "labels": labels,
              "noise": max(entry["noise"] for entry in labels.values()), "verdicts": []}
    ok = True
    if separates:
        if separates not in labels:
            raise ValueError("no runs for %s" % separates)
        apart = abs(labels[separates]["ratio"] - 1.0)
        measures = labels[separates]["runs"] > 1 and labels[reference]["runs"] > 1 and apart > report["noise"]
        report["verdicts"].append({"what": "the workload separates %s from %s by more than its noise" % (separates, reference),
                                   "pass": measures, "apart": apart})
        ok = ok and measures
    if candidate:
        if candidate not in labels:
            raise ValueError("no runs for the candidate %s" % candidate)
        within = labels[candidate]["ratio"] <= bar
        report["verdicts"].append({"what": "%s is within %.2fx of %s" % (candidate, bar, reference), "pass": within,
                                   "ratio": labels[candidate]["ratio"]})
        ok = ok and within
    report["pass"] = ok
    return report


def print_report(report, metric, out=sys.stdout):
    out.write("%s per frame, milliseconds (median of each run, averaged over the runs)\n\n" % metric)
    out.write("| Build | Runs | Median | 95th percentile | Against %s | Run to run |\n|---|---|---|---|---|---|\n" % report["reference"])
    for label, entry in sorted(report["labels"].items(), key=lambda item: item[1]["median"]):
        out.write("| %s | %d | %.2f | %.2f | %.2fx | %.1f%% |\n" % (label, entry["runs"], entry["median"], entry["p95"],
                                                                 entry["ratio"], entry["noise"] * 100))
    out.write("\nNoise: %.1f%%\n" % (report["noise"] * 100))
    for verdict in report["verdicts"]:
        out.write("%s: %s\n" % ("PASS" if verdict["pass"] else "FAIL", verdict["what"]))


def csv_times(folder):
    """{path: (time last written, size)} of each .csv in the folder."""
    times = {}
    if os.path.isdir(folder):
        for name in os.listdir(folder):
            if name.endswith(".csv"):
                path = os.path.join(folder, name)
                times[path] = (os.path.getmtime(path), os.path.getsize(path))
    return times


def run_once(command, csv_dir, timeout):
    """Run the workload once; the path of the file it recorded, or None with the reason printed."""
    before = csv_times(csv_dir)
    try:
        status = subprocess.run(command, timeout=timeout).returncode
    except subprocess.TimeoutExpired:
        print("editor_speed: still running after %d seconds, stopped" % timeout, file=sys.stderr)
        return None
    written = [(stamp, path) for path, stamp in csv_times(csv_dir).items() if before.get(path) != stamp]
    if not written:
        print("editor_speed: exit status %d and no new .csv in %s" % (status, csv_dir), file=sys.stderr)
        return None
    return max(written)[1]


def run(args):
    folder = os.path.join(args.out, args.label)
    os.makedirs(folder, exist_ok=True)
    command = [args.exe] + args.arguments + RUN_ARGUMENTS + ["-csvCaptureFrames=%d" % args.frames]
    for index in range(args.runs):
        print("editor_speed: %s run %d of %d: %s" % (args.label, index + 1, args.runs, " ".join(command)), flush=True)
        recorded = run_once(command, args.csv_dir, args.timeout)
        if recorded is None:
            return 1
        kept = os.path.join(folder, "run-%d.csv" % (index + 1))
        shutil.copyfile(recorded, kept)
        frames = read_frames(kept, args.metric)
        if len(frames) <= args.warmup:
            print("editor_speed: %s has %d frames, and the first %d are warm-up" % (kept, len(frames), args.warmup), file=sys.stderr)
            return 1
        summary = summarize_run(frames, args.warmup)
        print("editor_speed: %d frames, median %.2f ms" % (summary["frames"], summary["median"]), flush=True)
    return 0


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    commands = parser.add_subparsers(dest="command", required=True)
    r = commands.add_parser("run", help="run the workload for one build and keep what it records")
    r.add_argument("--label", required=True, help="the build's name in the comparison, such as msvc, llvm-O2 or ours")
    r.add_argument("--exe", required=True, help="the build's executable")
    r.add_argument("--csv-dir", required=True, help="where the run writes its .csv: <project>/Saved/Profiling/CSV")
    r.add_argument("--out", required=True, help="results folder; the files go in <out>/<label>")
    r.add_argument("--runs", type=int, default=RUNS)
    r.add_argument("--frames", type=int, default=FRAMES, help="frames to record (default %d)" % FRAMES)
    r.add_argument("--warmup", type=int, default=WARMUP, help="frames at the start that are not counted (default %d)" % WARMUP)
    r.add_argument("--metric", default=METRIC)
    r.add_argument("--timeout", type=int, default=1800, help="seconds one run may take")
    r.add_argument("arguments", nargs="*", help="after --: the project, map and options the executable is started with")
    c = commands.add_parser("compare", help="compare the builds in a results folder")
    c.add_argument("results")
    c.add_argument("--reference", default="llvm-O2")
    c.add_argument("--candidate", help="the build that must be within the bar of the reference")
    c.add_argument("--separates", help="a build the workload must tell from the reference by more than its noise, such as llvm-O1")
    c.add_argument("--bar", type=float, default=BAR)
    c.add_argument("--warmup", type=int, default=WARMUP)
    c.add_argument("--metric", default=METRIC)
    c.add_argument("--json", help="also write the comparison here")
    args = parser.parse_args(argv)
    if args.command == "run":
        return run(args)
    try:
        report = compare(read_results(args.results, args.metric, args.warmup), args.reference, args.candidate, args.separates, args.bar)
    except (ValueError, OSError) as error:
        print("editor_speed: %s" % error, file=sys.stderr)
        return 2
    print_report(report, args.metric)
    if args.json:
        with open(args.json, "w", encoding="utf-8") as f:
            json.dump(report, f, indent=1, sort_keys=True)
    return 0 if report["pass"] else 1


if __name__ == "__main__":
    sys.exit(main())
