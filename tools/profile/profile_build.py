#!/usr/bin/env python3
"""Profiles a whole build: where its time went by phase, module and file, and which functions
were hot across every compiler process at once. docs/profiling.md describes the files it writes.

  python profile_build.py run [--out DIR] [--sample] [--baseline PROFILE] -- <ucc-build> run|ubt [its options] ...
      Runs the build through ucc-build with --profile and --report, then writes DIR/profile.json,
      DIR/profile.md and, with --sample, DIR/stacks.folded and DIR/flame.svg. With --baseline,
      compares the result with an earlier profile.json and exits with 1 on a regression.

  python profile_build.py report <ucc-build report.json> [--samples FILE] [--out DIR]
      The same from a report written earlier (ucc-build --profile --report FILE, for example by a
      build through Unreal Build Tool with UCC_BUILD_ARGS="--profile --report FILE").
      FILE for --samples: perf.data, the text of `perf script`, a .etl trace, the text of
      `xperf -a dumper`, or stacks already folded (*.folded).

  python profile_build.py compare <baseline profile.json> <profile.json> [--threshold PCT] [--min-ms MS]
      The regression check: each phase's time over the actions both builds ran. Exits with 1 when
      a phase (or the whole) grew by more than PCT percent and MS milliseconds.

Sampling is the operating system's profiler, recording every process of the build at once:
perf on Linux (`perf record -g`, following every process the build starts; --system-wide for a
compile server that was already running), Windows Performance Recorder on Windows (`wpr -start
CPU`, the whole machine, from an elevated prompt), turned into stacks with xperf when it is
installed (Windows Performance Toolkit; found on PATH or in its default folder). Either way the stacks of every process are merged by
process name, so the flame graph is one for the whole build.
"""
from __future__ import annotations

import argparse
import html
import json
import os
import re
import shutil
import subprocess
import sys
import zlib
from collections import defaultdict
from pathlib import Path

WINDOWS = os.name == "nt"
FORMAT = "ucc-build-profile"
VERSION = 1

# The phases of a build, in the order a compile goes through them. The first group is our frontend's
# own record (cc_compile.cpp, CcProfile); the rest come from the actions' times.
RECORD_PHASES = ["predefines", "pch_image", "init", "preprocess", "parse", "sema_ir", "write", "share_apply", "backend", "llvm"]
PHASES = RECORD_PHASES[:-1] + ["frontend_other", "llvm", "shim", "clang_cl_fallback", "clang_cl", "link", "other"]
PHASE_NOTES = {
    "predefines": "arguments, response files, predefined macros",
    "pch_image": "writing our image of a precompiled header",
    "init": "the frontend's memory, mapping a PCH image",
    "preprocess": "preprocessor",
    "parse": "parser",
    "sema_ir": "semantic analysis and IR text",
    "write": "writing the module, share index, dependency file",
    "share_apply": "applying the share step's decisions",
    "backend": "our own backend, in place of LLVM (UCC_BACKEND=ours)",
    "frontend_other": "the rest of our frontend process",
    "llvm": "LLVM: -O2 and code generation (clang)",
    "shim": "process starts, the shim, the compile server",
    "clang_cl_fallback": "clang-cl after our frontend gave up",
    "clang_cl": "compiles our frontend did not take",
    "link": "links",
    "other": "other actions",
}

# Processes whose samples belong to the build when a trace holds the whole machine (ETW).
DEFAULT_PROCESSES = r"^(ucc.*|clang.*|lld.*|link|cl|ld)$"


# ---- the phase profile ---------------------------------------------------------------------------


def module_of(action: dict, groups: dict) -> str:
    """UBT's module: the folder its object goes to (a settings group's label), else the source's."""
    label = groups.get(action.get("group") or 0)
    if label:
        return label
    for key in ("object", "source", "status"):
        path = (action.get(key) or "").replace("\\", "/")
        if "/" in path:
            return path.rsplit("/", 2)[-2]
    return "(none)"


def action_phases(action: dict) -> tuple[dict, dict]:
    """(phases in ms, details) of one action from ucc-build's report."""
    wall = float(action.get("wall_ms", 0))
    kind = action.get("type", "")
    phases: dict = defaultdict(float)
    details: dict = {}
    records = action.get("profile") or []
    if kind != "Compile" or not records:
        phases["link" if kind == "Link" else "clang_cl" if kind == "Compile" else "other"] = wall
        return phases, details
    route = next((r for r in records if r.get("stage") == "route"), None)
    in_frontend = 0.0
    for r in records:
        if r.get("stage") == "route":
            continue
        measured = 0.0
        for p in RECORD_PHASES:
            ms = r.get(p + "_us", 0) / 1000.0
            phases[p] += ms
            measured += ms
        total = r.get("total_us", 0) / 1000.0
        phases["frontend_other"] += max(total - measured, 0.0)
        in_frontend += total
        for k in ("module_bytes", "functions", "generated"):
            if r.get(k):
                details[k] = details.get(k, 0) + r[k]
        if r.get("from_image"):
            details["from_image"] = True
        if r.get("exit", 0) != 0:
            details["frontend_exit"] = r["exit"]
    if route:
        details["route"] = route.get("route", "")
        if route.get("why"):
            details["why"] = route["why"]
        tried = max(route.get("frontend_us", 0) / 1000.0, in_frontend)
        phases["shim"] += tried - in_frontend  # (starting the frontend's process, and its exit)
        rest = max(wall - tried, 0.0)
        if route.get("route") == "ours":
            phases["shim"] += rest
        else:
            phases["clang_cl_fallback" if route.get("frontend_us", 0) else "clang_cl"] += rest
            # (The frontend's own phases stay: that time was spent too, on a try that was thrown away.)
    else:
        phases["shim"] += max(wall - in_frontend, 0.0)
    return phases, details


def action_key(action: dict) -> str:
    """What names an action across two builds of the same tree: its source, else its kind and status."""
    if action.get("source"):
        return "src:" + action["source"].replace("\\", "/").lower()
    return f"{action.get('type', '')}:{(action.get('object') or action.get('status') or '').lower()}"


def build_profile(report: dict) -> dict:
    run = report.get("run")
    if not run:
        raise SystemExit("profile_build: the report is of an analysis only (no run): run the build with --report")
    groups = {g["index"]: g.get("label", "") for g in report.get("groups", [])}
    totals: dict = defaultdict(float)
    counts: dict = defaultdict(int)
    modules: dict = {}
    actions = []
    recorded = 0
    for a in report.get("action_list", []):
        if a.get("state") not in ("ok", "failed") or "wall_ms" not in a:
            continue
        phases, details = action_phases(a)
        recorded += bool(a.get("profile"))
        module = module_of(a, groups)
        m = modules.setdefault(module, {"module": module, "ms": 0.0, "actions": 0, "phases": defaultdict(float)})
        m["actions"] += 1
        for p, ms in phases.items():
            totals[p] += ms
            counts[p] += 1
            m["phases"][p] += ms
            m["ms"] += ms
        entry = {"key": action_key(a), "id": a.get("id"), "type": a.get("type", ""), "module": module,
                 "source": a.get("source") or a.get("status") or "", "wall_ms": a.get("wall_ms", 0), "cpu_ms": a.get("cpu_ms", 0),
                 "start_ms": a.get("start_ms", 0), "phases": {p: round(ms, 1) for p, ms in phases.items() if ms}}
        entry.update(details)
        actions.append(entry)
    slot_ms = sum(totals.values()) or 1.0
    phase_list = [{"phase": p, "ms": round(totals[p], 1), "share": round(totals[p] / slot_ms, 4), "actions": counts[p],
                   "what": PHASE_NOTES[p]} for p in PHASES if totals.get(p)]
    phase_list.sort(key=lambda x: -x["ms"])
    module_list = sorted(({"module": m["module"], "ms": round(m["ms"], 1), "actions": m["actions"],
                           "phases": {p: round(v, 1) for p, v in m["phases"].items() if v}} for m in modules.values()),
                         key=lambda x: -x["ms"])
    actions.sort(key=lambda x: -x["wall_ms"])
    return {"format": FORMAT, "version": VERSION,
            "build": {"wall_ms": run.get("wall_ms", 0), "cpu_ms": run.get("cpu_ms", 0), "jobs": run.get("jobs", 0),
                      "succeeded": run.get("succeeded", 0), "failed": run.get("failed", 0), "skipped": run.get("skipped", 0),
                      "slot_ms": round(slot_ms, 1), "recorded_compiles": recorded},
            "phases": phase_list, "modules": module_list, "actions": actions}


# ---- sampled stacks ------------------------------------------------------------------------------


def clean_process(name: str) -> str:
    name = name.strip()
    name = re.sub(r"\s*\(\s*\d+\s*\)$", "", name)  # "clang.exe (1234)"
    name = re.sub(r"[-/]\d+$", "", name)          # "clang-1234" from perf's comm-pid
    return name[:-4] if name.lower().endswith(".exe") else name


def fold_perf_script(lines) -> dict:
    """`perf script` output, as text or an iterable of lines -> {"process;caller;...;leaf": samples}.
    A sample is a header line (the command first) and then one frame per line, leaf first, ended
    by a blank line."""
    if isinstance(lines, str):
        lines = lines.splitlines()
    folded: dict = defaultdict(int)
    process = None
    frames: list = []

    def flush():
        if process is not None:
            stack = [process] + [f for f in reversed(frames)]
            folded[";".join(stack)] += 1

    for line in lines:
        line = line.rstrip("\r\n")
        if not line.strip():
            flush()
            process, frames = None, []
            continue
        if line[0] not in " \t":
            flush()
            frames = []
            process = clean_process(line.split()[0])
            continue
        if process is None:
            continue
        # "\t    7f12abcd symbol+0x1f (/path/to/dso)"
        parts = line.strip().split(None, 1)
        if len(parts) < 2:
            continue
        sym = parts[1]
        dso = ""
        m = re.match(r"^(.*?)\s+\(([^()]*)\)$", sym)
        if m:
            sym, dso = m.group(1), m.group(2)
        sym = re.sub(r"\+0x[0-9a-f]+$", "", sym)
        if sym in ("[unknown]", ""):
            sym = "[" + (dso.rsplit("/", 1)[-1] or "unknown") + "]"
        frames.append(frame_name(sym))
    flush()
    return dict(folded)


UNRESOLVED = re.compile(r"^(?:(.*)!)?0x[0-9a-fA-F]+$")


def frame_name(frame: str) -> str:
    """A frame as the flame graph shows it. An address without a symbol becomes its module's
    `module!?`, so the samples of a program without symbols add up per module instead of each
    address being a function of its own."""
    frame = frame.replace(";", ":")
    m = UNRESOLVED.match(frame)
    if m:
        return (m.group(1) + "!?") if m.group(1) else "?"
    return frame or "?"


def fold_xperf_dump(lines, processes: str) -> dict:
    """The text of `xperf -i trace.etl -symbols -a dumper -stacktimeshifting` -> folded stacks,
    from an iterable of lines (a dump runs to tens of GB: it is read one line at a time).
    SampledProfile events name the process and thread; the Stack lines after one (same time
    stamp and thread) are its frames, the leaf first. The column order comes from the dump's own
    header lines, which name each event's fields."""
    if isinstance(lines, str):
        lines = lines.splitlines()
    keep = re.compile(processes, re.I) if processes else None
    folded: dict = defaultdict(int)
    columns: dict = {}
    current = None  # [process, timestamp, thread, frames, kept]

    def flush():
        if current and current[3] and current[4]:
            folded[";".join([current[0]] + [f for f in reversed(current[3])])] += 1

    for line in lines:
        comma = line.find(",")
        if comma <= 0:
            continue
        event = line[:comma].strip()
        if event != "SampledProfile" and event != "Stack":
            continue  # (most of a dump: every other kind of event)
        cols = columns.get(event)
        line = line.rstrip("\r\n")
        # (Split no further than the header's columns, so the last, a function name, keeps its commas.)
        fields = [f.strip() for f in (line.split(",", len(cols) - 1) if cols else line.split(","))]
        if cols is None and len(fields) > 2 and fields[1] == "TimeStamp":
            columns[event] = fields  # the event's header line
            continue
        cols = cols or []

        def get(name, default):
            i = cols.index(name) if name in cols else -1
            return fields[i] if 0 <= i < len(fields) else default

        if event == "SampledProfile":
            flush()
            process = clean_process(get("Process Name ( PID)", fields[2] if len(fields) > 2 else "?"))
            current = [process, get("TimeStamp", fields[1]), get("ThreadID", ""), [], not keep or bool(keep.search(process))]
        elif current is not None and current[4]:
            if get("TimeStamp", fields[1]) != current[1] or (current[2] and get("ThreadID", current[2]) != current[2]):
                continue
            current[3].append(frame_name(get("Image!Function", fields[-1])))
    flush()
    return dict(folded)


def read_folded(text: str) -> dict:
    folded: dict = defaultdict(int)
    for line in text.splitlines():
        stack, _, count = line.rstrip().rpartition(" ")
        if stack and count.isdigit():
            folded[stack] += int(count)
    return dict(folded)


def find_xperf() -> str | None:
    """xperf on PATH, or where the Windows Performance Toolkit installs it (not on PATH by default)."""
    found = shutil.which("xperf")
    if found or not WINDOWS:
        return found
    for base in (os.environ.get("ProgramFiles(x86)"), os.environ.get("ProgramFiles")):
        candidate = Path(base or "") / "Windows Kits" / "10" / "Windows Performance Toolkit" / "xperf.exe"
        if base and candidate.is_file():
            return str(candidate)
    return None


def load_samples(path: Path, processes: str, keep_dump: bool = False, symbols: str = "") -> dict:
    """Folded stacks from any of the forms --samples takes. Text is read a line at a time."""
    name = path.name.lower()
    if name.endswith(".folded"):
        return read_folded(path.read_text(encoding="utf-8", errors="replace"))
    if name.endswith(".etl"):
        xperf = find_xperf()
        if not xperf:
            raise SystemExit("profile_build: turning a .etl trace into stacks needs xperf (Windows Performance Toolkit, in the "
                             "Windows ADK); without it, open the trace in Windows Performance Analyzer")
        dump = path.with_suffix(".dump.txt")
        env = dict(os.environ)
        if symbols:
            env["_NT_SYMBOL_PATH"] = symbols + (";" + env["_NT_SYMBOL_PATH"] if env.get("_NT_SYMBOL_PATH") else "")
        print(f"profile_build: xperf is writing the trace's events as text (symbols from {env.get('_NT_SYMBOL_PATH') or 'nowhere'}); "
              "this takes minutes and many GB")
        subprocess.run([xperf, "-i", str(path), "-o", str(dump), "-symbols", "-a", "dumper", "-stacktimeshifting"], check=True, env=env)
        try:
            with dump.open(encoding="utf-8", errors="replace") as f:
                return fold_xperf_dump(f, processes)
        finally:
            if not keep_dump:
                dump.unlink(missing_ok=True)  # (about 10 times the trace; stacks.folded keeps what it says)
    if name.endswith(".data"):
        perf = shutil.which("perf")
        if not perf:
            raise SystemExit("profile_build: reading perf.data needs perf")
        with subprocess.Popen([perf, "script", "-i", str(path), "-F", "comm,tid,time,ip,sym,dso"], stdout=subprocess.PIPE, text=True,
                              errors="replace") as script:
            folded = fold_perf_script(script.stdout)
        if script.returncode != 0:
            raise SystemExit(f"profile_build: perf script failed (exit code {script.returncode})")
        return folded
    with path.open(encoding="utf-8", errors="replace") as f:
        is_xperf = "SampledProfile" in f.read(200000)
    with path.open(encoding="utf-8", errors="replace") as f:
        return fold_xperf_dump(f, processes) if is_xperf else fold_perf_script(f)


def hot_functions(folded: dict, top: int) -> list:
    """The functions with the most samples of their own, over every process, with their inclusive
    count (samples with the function anywhere on the stack)."""
    self_count: dict = defaultdict(int)
    total_count: dict = defaultdict(int)
    for stack, n in folded.items():
        frames = stack.split(";")
        process = frames[0]
        leaf = frames[-1] if len(frames) > 1 else "[no stack]"
        self_count[(process, leaf)] += n
        for f in set(frames[1:]):
            total_count[(process, f)] += n
    all_samples = sum(folded.values()) or 1
    ranked = sorted(self_count.items(), key=lambda kv: -kv[1])[:top]
    return [{"process": p, "function": f, "self_samples": n, "self_share": round(n / all_samples, 4),
             "total_samples": total_count.get((p, f), n)} for (p, f), n in ranked]


def by_process(folded: dict) -> list:
    counts: dict = defaultdict(int)
    for stack, n in folded.items():
        counts[stack.split(";", 1)[0]] += n
    all_samples = sum(counts.values()) or 1
    return [{"process": p, "samples": n, "share": round(n / all_samples, 4)} for p, n in sorted(counts.items(), key=lambda kv: -kv[1])]


def flame_svg(folded: dict, title: str, width: int = 1600) -> str:
    """A flame graph of the folded stacks, the whole build at its root. Plain SVG: each frame's
    tooltip names it with its samples."""
    root = {"n": 0, "c": {}}
    for stack, count in folded.items():
        node = root
        node["n"] += count
        for frame in stack.split(";"):
            node = node["c"].setdefault(frame, {"n": 0, "c": {}})
            node["n"] += count
    total = root["n"] or 1
    row, pad, top = 16, 10, 40
    min_width = 0.3
    rects = []
    depth_max = 0

    def walk(node, name, x, depth):
        nonlocal depth_max
        w = node["n"] / total * (width - 2 * pad)
        if w < min_width:
            return
        depth_max = max(depth_max, depth)
        rects.append((name, x, depth, w, node["n"]))
        cx = x
        for child_name, child in sorted(node["c"].items()):
            walk(child, child_name, cx, depth + 1)
            cx += child["n"] / total * (width - 2 * pad)

    walk(root, "all", pad, 0)
    height = top + (depth_max + 1) * row + pad
    out = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" font-family="Verdana,sans-serif" font-size="11">',
           f'<rect width="100%" height="100%" fill="#fbfbf8"/>',
           f'<text x="{width / 2}" y="24" text-anchor="middle" font-size="16">{html.escape(title)}</text>']
    for name, x, depth, w, n in rects:
        y = height - pad - (depth + 1) * row
        hue = zlib.crc32(name.encode()) % 55
        fill = f"rgb({205 + hue % 50},{80 + hue * 2},{40 + hue % 30})" if depth else "rgb(200,200,200)"
        label = html.escape(f"{name} ({n} samples, {n / total * 100:.2f}%)")
        out.append(f'<g><title>{label}</title><rect x="{x:.1f}" y="{y}" width="{w:.1f}" height="{row - 1}" fill="{fill}" rx="1"/>')
        chars = int(w / 7)
        if chars >= 3:
            text = name if len(name) <= chars else name[: chars - 2] + ".."
            out.append(f'<text x="{x + 3:.1f}" y="{y + 11}">{html.escape(text)}</text>')
        out.append("</g>")
    out.append("</svg>")
    return "\n".join(out) + "\n"


# ---- writing it down -----------------------------------------------------------------------------


def seconds(ms: float) -> str:
    return f"{ms / 1000:.1f}"


def markdown(profile: dict, top: int) -> str:
    b = profile["build"]
    lines = ["# Build profile", "",
             f"{b['succeeded']} actions succeeded, {b['failed']} failed on {b['jobs']} jobs. Wall {seconds(b['wall_ms'])} s, "
             f"CPU {seconds(b['cpu_ms'])} s, time in job slots {seconds(b['slot_ms'])} s. "
             f"{b['recorded_compiles']} compiles recorded their phases.", "",
             "## By phase", "", "| phase | s | share | actions | what |", "|---|---:|---:|---:|---|"]
    for p in profile["phases"]:
        lines.append(f"| {p['phase']} | {seconds(p['ms'])} | {p['share'] * 100:.1f}% | {p['actions']} | {p['what']} |")
    shown = [p["phase"] for p in profile["phases"]][:6]
    lines += ["", f"## By module (top {top})", "", "| module | s | actions | " + " | ".join(shown) + " |",
              "|---|---:|---:|" + "---:|" * len(shown)]
    for m in profile["modules"][:top]:
        lines.append(f"| {m['module']} | {seconds(m['ms'])} | {m['actions']} | " +
                     " | ".join(seconds(m["phases"].get(p, 0)) for p in shown) + " |")
    lines += ["", f"## By file (top {top} by wall time)", "", "| file | module | wall s | " + " | ".join(shown) + " | route |",
              "|---|---|---:|" + "---:|" * len(shown) + "---|"]
    for a in profile["actions"][:top]:
        name = a["source"].replace("\\", "/").rsplit("/", 1)[-1]
        route = a.get("route", "")
        if a.get("why"):
            route += f" ({a['why']})"
        lines.append(f"| {name} | {a['module']} | {seconds(a['wall_ms'])} | " +
                     " | ".join(seconds(a["phases"].get(p, 0)) for p in shown) + f" | {route} |")
    if profile.get("samples"):
        s = profile["samples"]
        lines += ["", "## Sampled", "", f"{s['total']} samples from {s['source']}.", "", "| process | samples | share |", "|---|---:|---:|"]
        for p in s["processes"][:top]:
            lines.append(f"| {p['process']} | {p['samples']} | {p['share'] * 100:.1f}% |")
        lines += ["", f"### Hottest functions (top {top}, by samples of their own)", "",
                  "| process | function | self | self share | inclusive |", "|---|---|---:|---:|---:|"]
        for f in profile["functions"][:top]:
            fn = f["function"].replace("|", "\\|")
            lines.append(f"| {f['process']} | `{fn[:120]}` | {f['self_samples']} | {f['self_share'] * 100:.2f}% | {f['total_samples']} |")
    return "\n".join(lines) + "\n"


def write_outputs(profile: dict, folded: dict | None, sample_source: str, out: Path, top: int) -> None:
    out.mkdir(parents=True, exist_ok=True)
    if folded is not None:
        profile["samples"] = {"total": sum(folded.values()), "source": sample_source, "processes": by_process(folded)}
        profile["functions"] = hot_functions(folded, 200)
        (out / "stacks.folded").write_text("".join(f"{k} {v}\n" for k, v in sorted(folded.items())), encoding="utf-8")
        (out / "flame.svg").write_text(flame_svg(folded, "Whole build, every process"), encoding="utf-8")
    (out / "profile.json").write_text(json.dumps(profile, indent=1) + "\n", encoding="utf-8")
    (out / "profile.md").write_text(markdown(profile, top), encoding="utf-8")


# ---- the regression check ------------------------------------------------------------------------


def compare(base: dict, cur: dict, threshold: float, min_ms: float) -> tuple[bool, list]:
    """(regressed, lines): each phase's time over the actions both profiles have."""
    for p in (base, cur):
        if p.get("format") != FORMAT:
            raise SystemExit("profile_build: not a profile.json of profile_build.py")
    b_actions = {a["key"]: a for a in base["actions"]}
    common = [(b_actions[a["key"]], a) for a in cur["actions"] if a["key"] in b_actions]
    b_tot: dict = defaultdict(float)
    c_tot: dict = defaultdict(float)
    for b, c in common:
        for p, ms in b["phases"].items():
            b_tot[p] += ms
        for p, ms in c["phases"].items():
            c_tot[p] += ms
    lines = [f"{len(common)} actions in both builds ({len(base['actions'])} before, {len(cur['actions'])} now)",
             f"{'phase':20s} {'before s':>10s} {'now s':>10s} {'change':>8s}"]
    regressed = False
    rows = [(p, b_tot.get(p, 0.0), c_tot.get(p, 0.0)) for p in PHASES if b_tot.get(p) or c_tot.get(p)]
    rows.append(("(all)", sum(b_tot.values()), sum(c_tot.values())))
    for p, b, c in rows:
        change = (c - b) / b * 100 if b else float("inf") if c else 0.0
        bad = c - b > min_ms and change > threshold
        regressed |= bad
        lines.append(f"{p:20s} {b / 1000:10.1f} {c / 1000:10.1f} {change:+7.1f}%{'  REGRESSION' if bad else ''}")
    worst = sorted(common, key=lambda bc: -(sum(bc[1]["phases"].values()) - sum(bc[0]["phases"].values())))[:10]
    worst = [bc for bc in worst if sum(bc[1]["phases"].values()) - sum(bc[0]["phases"].values()) > 0]
    if worst:
        lines.append("slower actions:")
        for b, c in worst:
            delta = sum(c["phases"].values()) - sum(b["phases"].values())
            lines.append(f"  +{delta / 1000:7.2f} s  {c['source']}")
    return regressed, lines


# ---- running a build -----------------------------------------------------------------------------


def with_profile_options(command: list, report: Path) -> list:
    """The ucc-build command with --profile and --report after its subcommand (run, ubt)."""
    for i, word in enumerate(command[1:], 1):
        if word in ("run", "ubt"):
            return command[: i + 1] + ["--profile", "--report", str(report)] + command[i + 1:]
        if word == "--":
            break
    raise SystemExit("profile_build: the command is not ucc-build run or ucc-build ubt")


def run_sampled(command: list, out: Path, args) -> tuple[int, Path | None]:
    """Runs the build under the system's sampling profiler. (exit code, the trace)."""
    if WINDOWS:
        wpr = shutil.which("wpr")
        if not wpr:
            raise SystemExit("profile_build: --sample needs wpr.exe (Windows Performance Recorder, part of Windows 10 and later)")
        trace = out / "trace.etl"
        subprocess.run([wpr, "-cancel"], capture_output=True)  # (a recording left running by an earlier attempt)
        started = subprocess.run([wpr, "-start", "CPU", "-filemode"], capture_output=True, text=True)
        if started.returncode != 0:
            raise SystemExit("profile_build: wpr -start CPU failed (it needs an elevated prompt): " + (started.stderr or started.stdout).strip())
        try:
            code = subprocess.run(command).returncode
        finally:
            subprocess.run([wpr, "-stop", str(trace)], check=False)
        return code, trace
    perf = shutil.which("perf")
    if not perf:
        raise SystemExit("profile_build: --sample needs perf (linux-tools)")
    data = out / "perf.data"
    record = [perf, "record", "-F", str(args.frequency), "-g", "-o", str(data)]
    record += ["-a", "--"] if args.system_wide else ["--"]
    code = subprocess.run(record + command).returncode
    return code, data


def cmd_run(args) -> int:
    out = Path(args.out).resolve()
    out.mkdir(parents=True, exist_ok=True)
    command = list(args.command)
    if command and command[0] == "--":
        command = command[1:]
    if not command:
        raise SystemExit("profile_build run: give the ucc-build command after --")
    report = out / "ucc-build-report.json"
    command = with_profile_options(command, report)
    trace = None
    if args.sample:
        code, trace = run_sampled(command, out, args)
    else:
        code = subprocess.run(command).returncode
    if not report.exists():
        print(f"profile_build: the build wrote no report (exit code {code})", file=sys.stderr)
        return code or 2
    # (Our programs' PDBs are beside them: the folder of the ucc-build that ran, and of the shim.)
    symbols = args.symbols or ";".join(sorted({str(Path(c).resolve().parent) for c in command if c.lower().endswith(("ucc-build.exe", "ucc-shim.exe", "ucc.exe"))}))
    folded = load_samples(trace, args.processes, args.keep_dump, symbols) if trace and trace.exists() else None
    profile = build_profile(json.loads(report.read_text(encoding="utf-8")))
    write_outputs(profile, folded, str(trace) if trace else "", out, args.top)
    print(f"profile_build: {out / 'profile.md'}" + (f", {out / 'flame.svg'}" if folded is not None else ""))
    print_phases(profile)
    if not no_records_warning(profile):
        return code or 3
    if args.baseline:
        regressed, lines = compare(json.loads(Path(args.baseline).read_text(encoding="utf-8")), profile, args.threshold, args.min_ms)
        print("\n".join(lines))
        if regressed:
            return 1
    return code


def no_records_warning(profile: dict) -> bool:
    """False, after saying why, when compiles ran but none recorded its phases: the profile then
    holds nothing about our frontend, which is almost always a setup mistake."""
    compiles = sum(1 for a in profile["actions"] if a["type"] == "Compile")
    if compiles == 0 or profile["build"]["recorded_compiles"] != 0:
        return True
    print(f"profile_build: {compiles} compiles ran and none recorded its phases. Phase records come only from compiles "
          "through our shim's frontend route: with ucc-build --frontend <ucc-shim>, the shim needs a ucc.cfg beside it "
          "with frontend = 1 (docs/profiling.md); under Compiler=Ucc they come from ucc.exe.", file=sys.stderr)
    return False


def print_phases(profile: dict) -> None:
    for p in profile["phases"]:
        print(f"  {p['phase']:18s} {p['ms'] / 1000:10.1f} s  {p['share'] * 100:5.1f}%  {p['what']}")


def cmd_report(args) -> int:
    report = json.loads(Path(args.report).read_text(encoding="utf-8"))
    profile = build_profile(report)
    folded = load_samples(Path(args.samples), args.processes, args.keep_dump, args.symbols) if args.samples else None
    out = Path(args.out).resolve()
    write_outputs(profile, folded, args.samples or "", out, args.top)
    print(f"profile_build: {out / 'profile.md'}")
    print_phases(profile)
    return 0 if no_records_warning(profile) else 3


def cmd_compare(args) -> int:
    base = json.loads(Path(args.baseline).read_text(encoding="utf-8"))
    cur = json.loads(Path(args.current).read_text(encoding="utf-8"))
    regressed, lines = compare(base, cur, args.threshold, args.min_ms)
    print("\n".join(lines))
    return 1 if regressed else 0


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="cmd", required=True)
    common = argparse.ArgumentParser(add_help=False)
    common.add_argument("--out", default="build-profile", help="where the profile goes (default build-profile)")
    common.add_argument("--top", type=int, default=25, help="rows per table in profile.md")
    common.add_argument("--processes", default=DEFAULT_PROCESSES, help="regex: the processes of a whole-machine trace (ETW) that count")
    common.add_argument("--symbols", default="", help="ETW: folders of PDBs for xperf, before _NT_SYMBOL_PATH (run: the folders of ucc-build and the shim)")
    common.add_argument("--keep-dump", action="store_true", help="ETW: keep xperf's text dump (about 10 times the trace)")
    check = argparse.ArgumentParser(add_help=False)
    check.add_argument("--threshold", type=float, default=10.0, help="percent a phase may grow (default 10)")
    check.add_argument("--min-ms", type=float, default=2000.0, help="growth below this many ms is noise (default 2000)")

    r = sub.add_parser("run", parents=[common, check], help="run a build through ucc-build and profile it")
    r.add_argument("--sample", action="store_true", help="also sample every process (perf, or WPR on Windows)")
    r.add_argument("--frequency", type=int, default=999, help="perf: samples per second (default 999)")
    r.add_argument("--system-wide", action="store_true", help="perf: the whole machine (a compile server started before the build)")
    r.add_argument("--baseline", help="an earlier profile.json to check this one against")
    r.add_argument("command", nargs=argparse.REMAINDER)
    r.set_defaults(fn=cmd_run)

    p = sub.add_parser("report", parents=[common], help="profile from a report written earlier")
    p.add_argument("report")
    p.add_argument("--samples", help="perf.data, perf script text, .etl, xperf dumper text or .folded")
    p.set_defaults(fn=cmd_report)

    c = sub.add_parser("compare", parents=[check], help="the regression check")
    c.add_argument("baseline")
    c.add_argument("current")
    c.set_defaults(fn=cmd_compare)

    args = parser.parse_args(argv)
    return args.fn(args)


if __name__ == "__main__":
    sys.exit(main())
