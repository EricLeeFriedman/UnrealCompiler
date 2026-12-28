#!/usr/bin/env python3
"""What to work on next in clang-verify: its failing tests, file by file, with what each one misses.

    python3 tools/conformance/worklist.py RESULTS.json --cache <conformance cache> --out <folder>

RESULTS.json is what `conformance.py run clang-verify --out` wrote. Writes into --out:
    summary.md       counts to compare from day to day
    <folder>.tsv     for each folder of clang/test: missed lines, unexpected lines, test, the kinds of message it
                     misses; the tests nearest to passing first
"""
import argparse
import json
import os
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

DIRECTIVE = re.compile(r"[\w-]*?-(error|warning)(?:-re)?(?:@([^\s{]+))?\s*(?:[\d+*-]+\s*)?\{\{(.*?)\}\}")


def message_kinds(path, missed):
    """How often each kind of message is missed: the text the test expects, with its names and numbers taken out."""
    lines = path.read_text(errors="replace").split("\n")
    markers = {m.group(1): i for i, line in enumerate(lines, 1) for m in re.finditer(r"//\s*(#[\w-]+)", line)}
    at = {}
    for i, line in enumerate(lines, 1):
        for severity, offset, text in DIRECTIVE.findall(line):
            if re.fullmatch(r"[+-]\d+", offset):
                where = i + int(offset)
            elif offset.isdigit():
                where = int(offset)
            else:
                where = markers.get(offset) if offset else i
            kind = re.sub(r"\d+", "N", re.sub(r"'[^']*'", "'X'", text))[:80]
            at.setdefault((severity, where), f"{severity[0]}: {kind}")
    return Counter(at.get((severity, line), f"{severity[0]}: ?") for severity, line in missed)


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("results", type=Path)
    p.add_argument("--cache", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    a = p.parse_args()
    tests = json.loads(a.results.read_text())["tests"]
    root = Path(os.path.expanduser(a.cache)) / "llvm-project" / "clang" / "test"
    rows, status, missed_lines, near = defaultdict(list), Counter(), Counter(), Counter()
    for name, test in tests.items():
        status[test["status"]] += 1
        if test["status"] in ("pass", "not-counted"):
            continue
        if test["status"].startswith("missing"):
            detail = json.loads(test["detail"])
            missed, extra = [tuple(m) for m in detail["miss"]], detail["extra"]
            kinds = message_kinds(root / name, missed)
            note = "; ".join(f"{n}x {kind}" if n > 1 else kind for kind, n in kinds.most_common(8))
            missed_lines.update(severity for severity, _ in missed)
            if not extra:
                near[len(missed)] += 1
        else:
            missed, extra, note = [], 1, f"{test['status']}: {' '.join(test['detail'].split())[:160]}"
        rows[name.split("/")[0]].append((len(missed), extra, name, note.replace("\t", " ")))
    a.out.mkdir(parents=True, exist_ok=True)
    for folder, tests_of in rows.items():
        tests_of.sort(key=lambda r: (r[0] + r[1], r[2]))
        (a.out / f"{folder}.tsv").write_text("missed\textra\ttest\tkinds\n" + "".join("\t".join(map(str, r)) + "\n" for r in tests_of))
    counted = sum(status.values()) - status["not-counted"]
    summary = (f"# clang-verify\n\n{status['pass']} of {counted} pass. Missed lines: {missed_lines['error']} errors, "
               f"{missed_lines['warning']} warnings.\nTests with nothing extra that miss exactly 1, 2 or 3 lines: "
               f"{near[1]}, {near[2]}, {near[3]}.\n\n| Folder | Failing | Missed lines |\n|---|---|---|\n")
    summary += "".join(f"| {f} | {len(r)} | {sum(x[0] for x in r)} |\n" for f, r in sorted(rows.items(), key=lambda x: -len(x[1])))
    (a.out / "summary.md").write_text(summary)
    print(summary)
    return 0


if __name__ == "__main__":
    sys.exit(main())
