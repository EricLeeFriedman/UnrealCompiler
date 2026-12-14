#!/usr/bin/env python3
"""Groups a compile_suite.py results.json by cause: one row per (reason, source location), by number of jobs.

    python group_compile_errors.py results.json out.md [--top 150]

Row: jobs, reason, location, 3 sample job numbers, the first "not generated" name of a sample.
Then the same by reason alone, the initializer reasons, and the jobs with errors or crashes.
"""
import argparse
import collections
import json
import re


def job_number(name):
    return name.split("_", 1)[0]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("results")
    ap.add_argument("out")
    ap.add_argument("--top", type=int, default=150)
    a = ap.parse_args()
    d = json.load(open(a.results, encoding="utf-8"))
    rs = d["results"]
    counts = d["counts"]
    loc = re.compile(r"^(.*?\(\d+\)) (.*)$")
    by_place = collections.defaultdict(list)   # (reason, place) -> [(job, name)]
    by_reason = collections.defaultdict(set)
    by_init = collections.defaultdict(list)
    for r in rs:
        seen = set()
        for i, at in enumerate(r.get("not_generated_at", [])):
            m = loc.match(at)
            if not m:
                continue
            place, reason = m.group(1), m.group(2)
            if (reason, place) in seen:
                continue
            seen.add((reason, place))
            names = r.get("not_generated_names", [])
            by_place[(reason, place)].append((r["name"], names[i] if i < len(names) else ""))
        for reason in set(r.get("not_generated", [])):
            by_reason[reason].add(r["name"])
        for i in r.get("initializers_not_generated", []):
            var, _, why = i.partition(": ")
            by_init[why].append((r["name"], var))
    lines = [f"# UE compile suite by cause ({len(rs)} compiles)", "",
             ", ".join(f"{k} {v}" for k, v in counts.items()), "",
             "Jobs are numbered by the prefix of the job name (job file `<number>_<Module>_<File>.job`).", "",
             f"## By reason and source location (top {a.top} of {len(by_place)})", "",
             "| jobs | reason | location | sample jobs | first not-generated symbol |", "|---|---|---|---|---|"]
    for (reason, place), jobs in sorted(by_place.items(), key=lambda kv: (-len(kv[1]), kv[0]))[:a.top]:
        lines.append(f"| {len(jobs)} | {reason} | `{place}` | {', '.join(job_number(j[0]) for j in jobs[:3])} | `{jobs[0][1][:90]}` |")
    lines += ["", "## By reason alone (jobs it stops a function in)", ""]
    for reason, jobs in sorted(by_reason.items(), key=lambda kv: -len(kv[1])):
        s = sorted(jobs)[:3]
        lines.append(f"- {len(jobs)} × {reason} (jobs {', '.join(job_number(j) for j in s)})")
    lines += ["", "## Initializers not generated, by reason", ""]
    for why, items in sorted(by_init.items(), key=lambda kv: -len(kv[1])):
        lines.append(f"- {len(items)} × {why} (e.g. job {job_number(items[0][0])}: `{items[0][1][:80]}`)")
    for status in ("errors", "crash", "timeout", "invalid"):
        bad = [r for r in rs if r["status"] == status]
        if bad:
            lines += ["", f"## {status} ({len(bad)})", ""] + [f"- job {job_number(r['name'])} {r['name']} {r.get('stderr', '')[-200:]}" for r in bad[:60]]
    open(a.out, "w", encoding="utf-8").write("\n".join(lines) + "\n")
    print(f"{len(by_place)} buckets, {len(by_reason)} reasons")


main()
