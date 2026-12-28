#!/usr/bin/env python3
"""Speed benchmarks: run a benchmark program built several ways, and compare the kernels' times.

A benchmark program (tests/bench) times its kernels and writes one JSON file a run: each kernel's
name, the checksum of what it computed, and the time of each repetition. This tool runs a build's
program, keeps the files, and compares the builds. See docs/backend/speed-benchmarks.md.

    speed_bench.py run --label llvm-O2 --out results -- <the build's program> [its arguments]
    speed_bench.py compare results --reference llvm-O2 --candidate ours

`compare` reads results/<label>/run-<n>.json, so recorded files can be compared on any machine.
"""
from __future__ import annotations

import argparse
import json
import math
import os
import subprocess
import sys

BAR = 1.01  # No kernel of our build may take more than this many times the reference's time, and nor may their geometric mean.
RUNS = 2
FORM = ".simd"  # A kernel written with intrinsics has the plain kernel's name and this ending.


def read_run(path):
    """{kernel: (answer, fastest repetition in nanoseconds, threaded)} of one recorded run.

    The answer is the kernel's checksum, or for a kernel that records a floating-point "value"
    instead, that number: builds may differ in its last bits.
    """
    with open(path, encoding="utf-8") as f:
        data = json.load(f)
    kernels = {}
    for kernel in data["kernels"]:
        if not kernel["ns"]:
            raise ValueError("%s: %s has no times" % (path, kernel["name"]))
        answer = kernel["value"] if "value" in kernel else kernel["checksum"]
        kernels[kernel["name"]] = (answer, min(kernel["ns"]), bool(kernel.get("threaded")))
    return kernels


def read_results(folder):
    """{label: [each run's kernels]} for every results/<label>/run-<n>.json."""
    results = {}
    for label in sorted(os.listdir(folder)):
        runs_folder = os.path.join(folder, label)
        if not os.path.isdir(runs_folder):
            continue
        runs = [read_run(os.path.join(runs_folder, name)) for name in sorted(os.listdir(runs_folder)) if name.endswith(".json")]
        if runs:
            results[label] = runs
    return results


TOLERANCE = 1e-6  # How far two builds' floating-point answers may be apart, as a fraction.


def same_answer(a, b):
    if isinstance(a, float) and isinstance(b, float):
        return abs(a - b) <= TOLERANCE * max(abs(a), abs(b))
    return a == b


def geometric_mean(values):
    return math.exp(sum(math.log(v) for v in values) / len(values)) if values else 0.0


def error_of_mean(times):
    """The standard error of the mean of `times`, as a fraction of it. One time says nothing of its own error: infinite."""
    if len(times) < 2:
        return math.inf
    mean = sum(times) / len(times)
    return math.sqrt(sum((t - mean) ** 2 for t in times) / (len(times) - 1) / len(times)) / mean if mean else 0.0


def compare(results, reference, candidate=None, separates=None, bar=BAR, count_plain=False):
    """Each build's kernels against the reference's, and the verdicts.

    A kernel's time in a build is the mean over the runs of each run's fastest repetition; its
    noise is how far those are apart, as a fraction of the smallest. A plain kernel that also has
    an intrinsics form is shown but not counted toward the bar, unless count_plain. A kernel
    that uses threads is not in the mean either: it is held to the bar by itself.

    Every counted kernel is held to the bar. So that a verdict is not luck, the runs must be enough
    to know each ratio to within bar - 1: that is twice its standard error.
    """
    if reference not in results:
        raise ValueError("no runs for the reference %s" % reference)
    order = list(results[reference][0])
    builds = {}
    different = []
    for label, runs in results.items():
        kernels = {}
        for name in runs[0]:
            if not all(name in run for run in runs):
                continue
            times = [run[name][1] for run in runs]
            answers = [run[name][0] for run in runs]
            kernels[name] = {"ns": sum(times) / len(times), "noise": (max(times) - min(times)) / min(times) if min(times) else 0.0, "error": error_of_mean(times),
                             "answer": answers[0], "threaded": runs[0][name][2]}
            if not all(same_answer(answers[0], answer) for answer in answers):
                different.append("%s %s (between its runs)" % (label, name))
        builds[label] = kernels
    base = builds[reference]
    threaded = [name for name in order if base[name]["threaded"]]
    counted = [name for name in order if name not in threaded and (count_plain or name + FORM not in base)]
    for label, kernels in builds.items():
        for name, kernel in kernels.items():
            if name in base:
                kernel["ratio"] = kernel["ns"] / base[name]["ns"] if base[name]["ns"] else 0.0
                kernel["within"] = 0.0 if label == reference else 2 * math.hypot(kernel["error"], base[name]["error"])
                if not same_answer(kernel["answer"], base[name]["answer"]):
                    different.append("%s %s" % (label, name))
    report = {"reference": reference, "bar": bar, "kernels": order, "counted": counted, "threaded": threaded, "builds": builds,
              "verdicts": []}
    for label, kernels in builds.items():
        ratios = [kernels[name]["ratio"] for name in counted if name in kernels]
        report.setdefault("means", {})[label] = geometric_mean(ratios)
    report["verdicts"].append({"what": "every build computes the same answers" + ("" if not different else ": not " + ", ".join(different)),
                               "pass": not different})
    if separates:
        if separates not in builds:
            raise ValueError("no runs for %s" % separates)
        runs_enough = len(results[separates]) > 1 and len(results[reference]) > 1
        same = [name for name in order if name in builds[separates]
                and abs(builds[separates][name]["ratio"] - 1.0) <= max(builds[separates][name]["noise"], base[name]["noise"])]
        what = "every kernel separates %s from %s by more than its noise" % (separates, reference)
        if not runs_enough:
            what += ": two runs of each are needed to know the noise"
        elif same:
            what += ": not " + ", ".join(same)
        report["verdicts"].append({"what": what, "pass": runs_enough and not same, "kernels": same})
    if candidate:
        if candidate not in builds:
            raise ValueError("no runs for the candidate %s" % candidate)
        mean = report["means"][candidate]
        report["verdicts"].append({"what": "%s is within %.2fx of %s over the counted kernels (%.3fx)" % (candidate, bar, reference, mean),
                                   "pass": 0.0 < mean <= bar})
        held = [name for name in counted + threaded if name in builds[candidate]]
        slow = [name for name in held if builds[candidate][name]["ratio"] > bar]
        unsure = [name for name in held if builds[candidate][name]["within"] > bar - 1.0]
        missing = [name for name in order if name not in builds[candidate]]
        what = "each counted kernel of %s, and each that uses threads, is within %.2fx" % (candidate, bar)
        if slow:
            what += ": not " + ", ".join(slow)
        if missing:
            what += "; not run: " + ", ".join(missing)
        report["verdicts"].append({"what": what, "pass": not slow and not missing, "kernels": slow})
        what = "the runs are enough to know each of those to within %.1f%%" % ((bar - 1.0) * 100)
        if unsure:
            what += ": not " + ", ".join(unsure)
        report["verdicts"].append({"what": what, "pass": not unsure, "kernels": unsure})
    report["pass"] = all(verdict["pass"] for verdict in report["verdicts"])
    return report


def ratio_text(kernel):
    return "%.3fx" % kernel["ratio"] + (" ±%.1f%%" % (kernel["within"] * 100) if kernel["within"] < math.inf else "")


def print_report(report, out=sys.stdout):
    reference = report["reference"]
    labels = [reference] + sorted((label for label in report["builds"] if label != reference), key=lambda label: report["means"][label])
    out.write("Fastest repetition of each kernel, averaged over the runs. %s in milliseconds, the others against it.\n" % reference)
    out.write("After ± is twice the standard error, for which it takes two runs of each build or more.\n")
    out.write("A kernel in brackets is not counted toward the mean: it has a form with intrinsics that is, or it uses threads.\n\n")
    out.write("| Kernel | " + " | ".join(labels) + " | Noise |\n|---|" + "---|" * (len(labels) + 1) + "\n")
    for name in report["kernels"]:
        cells = []
        noise = 0.0
        for label in labels:
            kernel = report["builds"][label].get(name)
            if kernel is None:
                cells.append("")
                continue
            noise = max(noise, kernel["noise"])
            cells.append("%.1f" % (kernel["ns"] / 1e6) if label == reference else ratio_text(kernel))
        shown = name if name in report["counted"] else "(%s)" % name
        out.write("| %s | %s | %.1f%% |\n" % (shown, " | ".join(cells), noise * 100))
    out.write("| Geometric mean | " + " | ".join("" if label == reference else "%.3fx" % report["means"][label] for label in labels) + " | |\n\n")
    for verdict in report["verdicts"]:
        out.write("%s: %s\n" % ("PASS" if verdict["pass"] else "FAIL", verdict["what"]))


def run(args):
    if not args.program:
        print("speed_bench: give the program after --", file=sys.stderr)
        return 2
    folder = os.path.join(args.out, args.label)
    os.makedirs(folder, exist_ok=True)
    first = sum(1 for name in os.listdir(folder) if name.endswith(".json")) if args.add else 0
    for index in range(first, first + args.runs):
        recorded = os.path.join(folder, "run-%d.json" % (index + 1))
        if os.path.exists(recorded):
            os.remove(recorded)
        command = args.program + ["--json", recorded]
        print("speed_bench: %s run %d of %d: %s" % (args.label, index + 1, first + args.runs, " ".join(command)), flush=True)
        try:
            status = subprocess.run(command, timeout=args.timeout).returncode
        except subprocess.TimeoutExpired:
            print("speed_bench: still running after %d seconds, stopped" % args.timeout, file=sys.stderr)
            return 1
        if status != 0 or not os.path.exists(recorded):
            print("speed_bench: exit status %d%s" % (status, "" if os.path.exists(recorded) else " and nothing recorded"), file=sys.stderr)
            return 1
    return 0


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    commands = parser.add_subparsers(dest="command", required=True)
    r = commands.add_parser("run", help="run one build's benchmark program and keep what it records")
    r.add_argument("--label", required=True, help="the build's name in the comparison, such as msvc, llvm-O2 or ours")
    r.add_argument("--out", required=True, help="results folder; the files go in <out>/<label>")
    r.add_argument("--runs", type=int, default=RUNS)
    r.add_argument("--add", action="store_true", help="keep the runs that are there, and number on: to run the builds in turn")
    r.add_argument("--timeout", type=int, default=1800, help="seconds one run may take")
    r.add_argument("program", nargs="*", help="after --: the program and its arguments")
    c = commands.add_parser("compare", help="compare the builds in a results folder")
    c.add_argument("results")
    c.add_argument("--reference", default="llvm-O2")
    c.add_argument("--candidate", help="the build whose every kernel must be within the bar of the reference")
    c.add_argument("--separates", help="a build every kernel must tell from the reference by more than its noise, such as llvm-O1")
    c.add_argument("--bar", type=float, default=BAR)
    c.add_argument("--count-plain", action="store_true", help="count plain kernels that have a form with intrinsics too")
    c.add_argument("--json", help="also write the comparison here")
    args = parser.parse_args(argv)
    if args.command == "run":
        return run(args)
    try:
        report = compare(read_results(args.results), args.reference, args.candidate, args.separates, args.bar, args.count_plain)
    except (ValueError, OSError, KeyError) as error:
        print("speed_bench: %s" % error, file=sys.stderr)
        return 2
    print_report(report)
    if args.json:
        with open(args.json, "w", encoding="utf-8") as f:
            json.dump(report, f, indent=1, sort_keys=True)
    return 0 if report["pass"] else 1


if __name__ == "__main__":
    sys.exit(main())
