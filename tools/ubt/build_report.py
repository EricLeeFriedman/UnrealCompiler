#!/usr/bin/env python3
"""Says where a build's time went, from the file `ucc-build --report` writes after a run.

  python build_report.py report.json [--top 15]

Prints the run's totals, time by kind of action, the precompiled headers, and the settings
groups that cost the most. A group is the set of translation units compiled with identical
settings: the unit our compiler will parse shared headers for once, so a group's total and its
average per file show where that sharing has the most to give.
"""

import argparse
import json
import sys
from collections import defaultdict


def seconds(ms: float) -> str:
    return f"{ms / 1000:10.1f}"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("report")
    parser.add_argument("--top", type=int, default=15)
    args = parser.parse_args()

    with open(args.report, encoding="utf-8") as f:
        report = json.load(f)
    run = report.get("run")
    if not run:
        print("this report is of an analysis only; run the build with --report to get times")
        return 1
    actions = report["action_list"]
    by_id = {a["id"]: a for a in actions}
    ran = [a for a in actions if a.get("state") == "ok"]

    print(f"{run['succeeded']} succeeded, {run['failed']} failed, {run['skipped']} skipped on {run['jobs']} jobs")
    print(f"wall {seconds(run['wall_ms'])} s   CPU {seconds(run['cpu_ms'])} s   "
          f"({run['cpu_ms'] / max(run['wall_ms'], 1):.1f} cores busy on average)")

    by_type = defaultdict(lambda: [0, 0, 0])
    for a in ran:
        entry = by_type[a["type"]]
        entry[0] += 1
        entry[1] += a["wall_ms"]
        entry[2] += a["cpu_ms"]
    print("\nby kind of action        count   sum of wall s        CPU s")
    for kind, (count, wall, cpu) in sorted(by_type.items(), key=lambda kv: -kv[1][1]):
        print(f"  {kind:20s} {count:7d}   {seconds(wall)}   {seconds(cpu)}")

    print("\nprecompiled headers              users       wall s        CPU s")
    for pch in sorted(report["pchs"], key=lambda p: -p["users"]):
        a = by_id.get(pch["action"], {})
        name = pch["file"].replace("\\", "/").rsplit("/", 1)[-1]
        print(f"  {name:30s} {pch['users']:6d}   {seconds(a.get('wall_ms', 0))}   {seconds(a.get('cpu_ms', 0))}")

    groups = [g for g in report["groups"] if g.get("wall_ms")]
    total_wall = sum(g["wall_ms"] for g in groups) or 1
    print(f"\nsettings groups ({len(groups)} ran), the costliest first")
    print("  label                           files   sum of wall s   share   average s   slowest s")
    for g in sorted(groups, key=lambda g: -g["wall_ms"])[: args.top]:
        times = [by_id[i]["wall_ms"] for i in g["actions"] if by_id[i].get("state") == "ok"]
        slowest = max(times) if times else 0
        average = sum(times) / len(times) if times else 0
        print(f"  {g['label'][:30]:30s} {g['count']:6d}      {seconds(g['wall_ms'])}  {g['wall_ms'] / total_wall * 100:5.1f}%"
              f"  {average / 1000:9.2f}   {slowest / 1000:9.2f}")

    slow = sorted(ran, key=lambda a: -a["wall_ms"])[: args.top]
    print("\nslowest actions                                   wall s   started at s")
    for a in slow:
        print(f"  {a['type']:8s} {(a.get('status') or '')[:36]:36s} {a['wall_ms'] / 1000:8.1f}   {a['start_ms'] / 1000:10.1f}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
