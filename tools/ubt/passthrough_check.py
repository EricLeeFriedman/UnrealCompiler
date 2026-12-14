#!/usr/bin/env python3
"""Check that compiling through the compile server changes nothing, and measure what it costs.

Takes compile commands from a UBT compile database (tools\\bench\\bench.bat compile-db) and runs each
one three ways:

  direct    the real compiler, exactly as the database has it
  shim      our driver with UCC_DISABLE=1: the shim starts the compiler itself (shim cost only)
  server    our driver through the compile server (the full path)

For every command it compares the exit code, stdout, stderr and every output file the compiler
wrote, then times repeated runs to report the overhead per compile.

A compiler can differ from itself: clang-cl stamps the build time into the COFF header unless
/Brepro is given. So the direct run happens twice first. Files that already differ between those
two runs are compared again with the COFF timestamp masked, and are reported as "not reproducible"
(and skipped) if they still differ.

Usage (after one normal build, so generated headers and output folders exist):

  tools\\bench\\bench.bat compile-db --projects blank --toolchains clang --unity off
  python tools\\ubt\\passthrough_check.py --commands bench-results\\<compile-db>\\blank\\clang-unity-off\\compile_commands.json --sample 50

The commands rewrite the object files they name, so UBT relinks those modules on its next build.
"""

from __future__ import annotations

import argparse
import csv
import json
import os
import random
import shlex
import statistics
import subprocess
import sys
import time
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple

WINDOWS = os.name == "nt"
REPO_ROOT = Path(__file__).resolve().parents[2]
MODES = ("direct", "shim", "server")


# --------------------------------------------------------------------------- pure helpers

def split_command(command: str) -> Tuple[str, str]:
    """Split a command line into (program, rest) without touching the rest.

    The rest is passed on character for character, so response files and UBT's quoting reach the
    compiler exactly as written."""
    command = command.strip()
    if command.startswith('"'):
        end = command.find('"', 1)
        if end < 0:
            raise ValueError(f"unterminated quote in command: {command[:80]}")
        return command[1:end], command[end + 1:]
    parts = command.split(None, 1)
    return parts[0], (" " + parts[1]) if len(parts) > 1 else ""


def mask_coff_timestamp(data: bytes) -> bytes:
    """Zero the TimeDateStamp of a COFF object (regular or /bigobj); other data is returned as is."""
    if len(data) >= 20 and data[0:2] in (b"\x64\x86", b"\x4c\x01", b"\x64\xaa"):  # x64, x86, arm64
        return data[:4] + b"\0\0\0\0" + data[8:]
    if len(data) >= 12 and data[0:4] == b"\x00\x00\xff\xff":  # ANON_OBJECT_HEADER_BIGOBJ
        return data[:8] + b"\0\0\0\0" + data[12:]
    return data


def read_config(path: Path) -> Dict[str, str]:
    values: Dict[str, str] = {}
    for line in path.read_text(encoding="utf-8-sig").splitlines():
        line = line.strip()
        if line and not line.startswith("#") and "=" in line:
            key, value = line.split("=", 1)
            values[key.strip()] = value.strip()
    return values


def compare_outputs(reference: Dict[str, bytes], other: Dict[str, bytes]) -> Tuple[str, List[str]]:
    """Returns ('identical' | 'timestamp-only' | 'different', names that differ)."""
    if reference.keys() != other.keys():
        return "different", sorted(set(reference) ^ set(other))
    exact = [n for n in reference if reference[n] != other[n]]
    if not exact:
        return "identical", []
    masked = [n for n in exact if mask_coff_timestamp(reference[n]) != mask_coff_timestamp(other[n])]
    return ("different", masked) if masked else ("timestamp-only", exact)


def percentile(values: List[float], q: float) -> float:
    ordered = sorted(values)
    return ordered[min(len(ordered) - 1, int(round(q * (len(ordered) - 1))))]


# --------------------------------------------------------------------------- running

class Run:
    def __init__(self, code: int, stdout: bytes, stderr: bytes, wall_s: float, outputs: Dict[str, bytes]):
        self.code, self.stdout, self.stderr, self.wall_s, self.outputs = code, stdout, stderr, wall_s, outputs


class Checker:
    def __init__(self, toolchain: Path, endpoint: Optional[str]):
        self.shim = toolchain / "bin" / ("clang-cl.exe" if WINDOWS else "clang-cl")
        cfg_path = toolchain / "bin" / "ucc.cfg"
        if not self.shim.is_file() or not cfg_path.is_file():
            raise SystemExit(f"{toolchain} is not a ucc toolchain folder "
                             f"(run tools\\ubt\\install-toolchain.ps1 first)")
        cfg = read_config(cfg_path)
        self.real_compiler = Path(cfg["real_compiler"])
        self.server = Path(cfg["server"]) if cfg.get("server") else None
        self.endpoint = endpoint or cfg.get("endpoint")

    def env(self, mode: str) -> Dict[str, str]:
        env = {k: v for k, v in os.environ.items() if not k.startswith("UCC_")}
        if self.endpoint:
            env["UCC_ENDPOINT"] = self.endpoint
        if mode == "shim":
            env["UCC_DISABLE"] = "1"
        elif mode == "server":
            env["UCC_REQUIRE_SERVER"] = "1"
        return env

    def server_command(self, flag: str) -> subprocess.CompletedProcess:
        cmd = [str(self.server), flag] + (["--endpoint", self.endpoint] if self.endpoint else [])
        return subprocess.run(cmd, capture_output=True, text=True, timeout=60)

    def server_stats(self) -> Dict[str, str]:
        if not self.server:
            return {}
        res = self.server_command("--stats")
        return dict(line.split("=", 1) for line in res.stdout.split() if "=" in line) if res.returncode == 0 else {}

    def run(self, mode: str, entry: Dict[str, Any], *, capture_outputs: bool) -> Run:
        _program, rest = split_command(entry["command"])
        exe = self.real_compiler if mode == "direct" else self.shim
        output = Path(entry["output"])
        # Windows: one string, handed to CreateProcess untouched. POSIX has no raw command line.
        command: Any = f'"{exe}"{rest}' if WINDOWS else [str(exe)] + shlex.split(rest)
        started_wall = time.time() - 2.0  # file time granularity slack
        start = time.perf_counter()
        res = subprocess.run(command, cwd=entry["directory"], env=self.env(mode), capture_output=True)
        wall = time.perf_counter() - start
        outputs: Dict[str, bytes] = {}
        if capture_outputs and output.parent.is_dir():
            # Everything the compiler wrote next to the object: the .obj, its .d, a -ftime-trace .json...
            stem = output.name.rsplit(".", 1)[0]
            for f in output.parent.iterdir():
                if f.is_file() and f.name.startswith(stem) and f.stat().st_mtime >= started_wall:
                    outputs[f.name] = f.read_bytes()
        return Run(res.returncode, res.stdout, res.stderr, wall, outputs)

    def check_entry(self, entry: Dict[str, Any], reps: int) -> Dict[str, Any]:
        row: Dict[str, Any] = {"file": entry["file"], "output": entry["output"]}
        first = self.run("direct", entry, capture_outputs=True)
        second = self.run("direct", entry, capture_outputs=True)
        row["exit_code"] = first.code
        baseline, baseline_diff = compare_outputs(first.outputs, second.outputs)
        row["direct_vs_direct"] = baseline
        row["output_files"] = len(first.outputs)
        row["output_bytes"] = sum(len(b) for b in first.outputs.values())

        verdicts = []
        for mode in ("shim", "server"):
            got = self.run(mode, entry, capture_outputs=True)
            problems = []
            if got.code != first.code:
                problems.append(f"exit code {got.code} != {first.code}")
            if got.stdout != first.stdout:
                problems.append("stdout differs")
            if got.stderr != first.stderr:
                problems.append("stderr differs")
            if baseline == "different":
                state = "not-reproducible"  # the compiler disagrees with itself; nothing to conclude
            else:
                state, names = compare_outputs(first.outputs, got.outputs)
                if state == "different":
                    problems.append("output differs: " + ", ".join(names))
            if problems:
                state = "MISMATCH"
            row[f"{mode}_result"] = state
            row[f"{mode}_problems"] = "; ".join(problems)
            verdicts.append(state)
        row["ok"] = "MISMATCH" not in verdicts

        # Timing: interleave the modes so drift (thermal, file cache) hits them equally.
        times: Dict[str, List[float]] = {m: [] for m in MODES}
        for _ in range(reps):
            for mode in MODES:
                times[mode].append(self.run(mode, entry, capture_outputs=False).wall_s)
        for mode in MODES:
            row[f"{mode}_ms"] = round(statistics.median(times[mode]) * 1000, 3) if times[mode] else None
        row["_times"] = times
        row["_baseline_diff"] = baseline_diff
        return row


def summarize(rows: List[Dict[str, Any]], stats_before: Dict[str, str], stats_after: Dict[str, str]) -> Dict[str, Any]:
    summary: Dict[str, Any] = {"commands": len(rows), "failed_compiles": sum(1 for r in rows if r["exit_code"] != 0)}
    for mode in ("shim", "server"):
        counts: Dict[str, int] = {}
        for r in rows:
            counts[r[f"{mode}_result"]] = counts.get(r[f"{mode}_result"], 0) + 1
        summary[f"{mode}_results"] = counts
    summary["mismatches"] = [{"file": r["file"], "shim": r["shim_problems"], "server": r["server_problems"]}
                             for r in rows if not r["ok"]]

    timed = [r for r in rows if r["_times"]["direct"]]
    if timed:
        direct = [statistics.median(r["_times"]["direct"]) * 1000 for r in timed]
        for mode in ("shim", "server"):
            # Overhead per command: median of this mode minus median of direct, on the same command.
            deltas = [statistics.median(r["_times"][mode]) * 1000 - d for r, d in zip(timed, direct)]
            # Fastest run against fastest run: the least noisy estimate on a machine doing other work.
            best = [(min(r["_times"][mode]) - min(r["_times"]["direct"])) * 1000 for r in timed]
            summary[f"{mode}_overhead_ms"] = {
                "median": round(statistics.median(deltas), 3), "mean": round(statistics.fmean(deltas), 3),
                "p90": round(percentile(deltas, 0.9), 3), "max": round(max(deltas), 3),
                "best_run_mean": round(statistics.fmean(best), 3),
            }
            total = sum(direct)
            summary[f"{mode}_overhead_percent_of_compile_time"] = round(100 * sum(deltas) / total, 3) if total else None
        summary["direct_ms"] = {"median": round(statistics.median(direct), 3), "mean": round(statistics.fmean(direct), 3)}

    if stats_after:
        def delta(key: str) -> float:
            return float(stats_after.get(key, 0)) - float(stats_before.get(key, 0))
        compiles = delta("compiles")
        summary["server_internal"] = {
            "compiles": int(compiles),
            "overhead_us_mean": round(delta("overhead_us_total") / compiles, 1) if compiles else None,
            "note": "time inside the server that is not the compiler process (request read, handle "
                    "duplication, bookkeeping, response)",
        }
    return summary


def print_summary(summary: Dict[str, Any]) -> None:
    print()
    print(f"Commands checked: {summary['commands']}  (compiles that failed on their own: {summary['failed_compiles']})")
    for mode in ("shim", "server"):
        print(f"  {mode:<6} results: " + ", ".join(f"{k} {v}" for k, v in sorted(summary[f"{mode}_results"].items())))
    if "direct_ms" in summary:
        print(f"Direct compile time: median {summary['direct_ms']['median']} ms, mean {summary['direct_ms']['mean']} ms")
        for mode in ("shim", "server"):
            o = summary[f"{mode}_overhead_ms"]
            print(f"  {mode:<6} overhead per compile: median {o['median']} ms, mean {o['mean']} ms, p90 {o['p90']} ms, "
                  f"max {o['max']} ms, fastest-run mean {o['best_run_mean']} ms  "
                  f"({summary[f'{mode}_overhead_percent_of_compile_time']}% of compile time)")
    if summary.get("server_internal"):
        s = summary["server_internal"]
        print(f"Inside the server: {s['overhead_us_mean']} us per compile over {s['compiles']} compiles")
    for m in summary["mismatches"]:
        print(f"MISMATCH {m['file']}: shim [{m['shim']}] server [{m['server']}]")
    print("RESULT: " + ("identical outputs" if not summary["mismatches"] else f"{len(summary['mismatches'])} mismatch(es)"))


def main(argv: Optional[List[str]] = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--commands", required=True, type=Path, help="compile_commands.json from UBT")
    parser.add_argument("--toolchain", type=Path, default=REPO_ROOT / "ucc-toolchain",
                        help="folder built by install-toolchain.ps1 (default: <repo>/ucc-toolchain)")
    parser.add_argument("--sample", type=int, default=25, help="how many commands to check (0 = all)")
    parser.add_argument("--seed", type=int, default=1, help="sample seed, so a run can be repeated")
    parser.add_argument("--filter", default="", help="only commands whose source path contains this text")
    parser.add_argument("--reps", type=int, default=5, help="timed runs per mode per command (0 = skip timing)")
    parser.add_argument("--endpoint", default=None, help="pipe name, if not the default")
    parser.add_argument("--out", type=Path, default=None, help="folder for results.csv and summary.json")
    args = parser.parse_args(argv)

    checker = Checker(args.toolchain.resolve(), args.endpoint)
    entries = json.loads(args.commands.read_text(encoding="utf-8"))
    wanted = args.filter.replace("\\", "/").lower()
    entries = [e for e in entries if wanted in e["file"].replace("\\", "/").lower()]
    if args.sample and len(entries) > args.sample:
        entries = random.Random(args.seed).sample(entries, args.sample)
    if not entries:
        raise SystemExit("no commands selected")
    print(f"Real compiler: {checker.real_compiler}")
    print(f"Shim:          {checker.shim}")
    print(f"Checking {len(entries)} command(s), {args.reps} timed run(s) per mode")

    stats_before = checker.server_stats()
    rows = []
    for i, entry in enumerate(entries, 1):
        row = checker.check_entry(entry, args.reps)
        rows.append(row)
        print(f"[{i}/{len(entries)}] {'ok      ' if row['ok'] else 'MISMATCH'} server={row['server_result']:<16} "
              f"direct {row['direct_ms']} ms, server {row['server_ms']} ms  {Path(row['file']).name}", flush=True)
    summary = summarize(rows, stats_before, checker.server_stats())
    print_summary(summary)

    if args.out:
        args.out.mkdir(parents=True, exist_ok=True)
        fields = [k for k in rows[0] if not k.startswith("_")]
        with open(args.out / "results.csv", "w", newline="", encoding="utf-8") as fh:
            writer = csv.DictWriter(fh, fields, extrasaction="ignore")
            writer.writeheader()
            writer.writerows(rows)
        (args.out / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")
        print(f"Wrote {args.out / 'results.csv'} and summary.json")
    return 1 if summary["mismatches"] else 0


if __name__ == "__main__":
    sys.exit(main())
