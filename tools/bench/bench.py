#!/usr/bin/env python3
"""Incremental build benchmark runner for Unreal Engine 5.8 on Windows.

Runs each project (engine editor, Lyra, blank C++) through the scenarios
(clean full build, touch a game .cpp, touch a widely included game header,
touch a Core header) for each toolchain (MSVC, clang-cl) and unity setting,
with compiler timing captures turned on. Everything lands in
bench-results/<timestamp>[-label]/.

Usage (from the repo root, on Windows):
    tools\\bench\\bench.bat check
    tools\\bench\\bench.bat run --dry-run
    tools\\bench\\bench.bat run --projects blank --toolchains msvc --unity on
    tools\\bench\\bench.bat compile-db --projects lyra --toolchains clang --unity off
    tools\\bench\\bench.bat quick --toolchains msvc,clang

`quick` (quick.py) replays a fixed sample of compile actions in a few minutes instead of
running the matrix. --dry-run works on any OS: it prints and records every command and file
touch without running anything. See docs/benchmark.md.

Standard library only, Python 3.9+ (the Python that ships with the engine works).
"""
from __future__ import annotations

import argparse
import csv
import datetime as _dt
import fnmatch
import json
import os
import platform
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path
from typing import Any, Dict, Iterable, List, Optional, Tuple

sys.path.insert(0, str(Path(__file__).resolve().parent))
import quick  # noqa: E402

BENCH_DIR = Path(__file__).resolve().parent
REPO_ROOT = BENCH_DIR.parents[1]
DEFAULT_CONFIG = BENCH_DIR / "bench.json"
LOCAL_CONFIG = BENCH_DIR / "bench.local.json"
ENGINE_LOCK = REPO_ROOT / "tools" / "engine" / "engine.lock.json"
PLACEHOLDER_COMMIT = "0" * 40

# Order matters: clean full build first, Core header last (it rebuilds nearly everything).
ALL_SCENARIOS = ["full", "noop", "touch_cpp", "touch_game_header", "touch_core_header"]
TOUCH_TARGET = {
    "touch_cpp": "game_cpp",
    "touch_game_header": "game_header",
    "touch_core_header": "core_header",
}

# Recorded as a touch step's exit code when UBT succeeded but rebuilt nothing.
NO_ACTIONS_EXIT_CODE = 100

SUMMARY_FIELDS = [
    "project", "toolchain", "unity", "scenario", "rep", "exit_code", "wall_s",
    "actions", "ubt_total_s", "msvc_frontend_s", "msvc_backend_s",
    "clang_frontend_s", "clang_backend_s", "time_traces", "files_collected", "dir",
]


# --------------------------------------------------------------------------- config

def deep_merge(base: Dict[str, Any], over: Dict[str, Any]) -> Dict[str, Any]:
    """Return base with over merged in. Dicts merge recursively; anything else replaces."""
    out = dict(base)
    for key, value in over.items():
        if isinstance(value, dict) and isinstance(out.get(key), dict):
            out[key] = deep_merge(out[key], value)
        else:
            out[key] = value
    return out


def strip_comments(obj: Any) -> Any:
    """Drop "_comment"-style keys so JSON configs can carry notes."""
    if isinstance(obj, dict):
        return {k: strip_comments(v) for k, v in obj.items() if not k.startswith("_")}
    if isinstance(obj, list):
        return [strip_comments(v) for v in obj]
    return obj


def load_config(path: Optional[Path]) -> Dict[str, Any]:
    cfg = json.loads(DEFAULT_CONFIG.read_text(encoding="utf-8"))
    for extra in ([LOCAL_CONFIG] if LOCAL_CONFIG.exists() else []) + ([path] if path else []):
        cfg = deep_merge(cfg, json.loads(Path(extra).read_text(encoding="utf-8")))
    return strip_comments(cfg)


class Vars:
    """Expands {repo}, {engine} and {project_dir} in config strings."""

    def __init__(self, engine: Path, project_dir: Optional[Path] = None):
        self.engine = engine
        self.project_dir = project_dir

    def expand(self, text: str) -> str:
        text = text.replace("{repo}", str(REPO_ROOT)).replace("{engine}", str(self.engine))
        if self.project_dir is not None:
            text = text.replace("{project_dir}", str(self.project_dir))
        return text

    def path(self, text: str) -> Path:
        return Path(os.path.normpath(self.expand(text)))


def resolve_engine_root(args: argparse.Namespace, cfg: Dict[str, Any]) -> Path:
    raw = args.engine or os.environ.get("UC_ENGINE_ROOT") or cfg["engine_root"]
    return Path(os.path.normpath(raw.replace("{repo}", str(REPO_ROOT))))


def project_dir(cfg_proj: Dict[str, Any], v: Vars) -> Path:
    """Where a project's sources and Intermediate live. The editor has no .uproject."""
    if cfg_proj.get("uproject"):
        return v.path(cfg_proj["uproject"]).parent
    return v.engine / "Engine"


# --------------------------------------------------------------------------- engine pin

def read_engine_lock() -> Dict[str, Any]:
    if not ENGINE_LOCK.exists():
        return {}
    return strip_comments(json.loads(ENGINE_LOCK.read_text(encoding="utf-8")))


def engine_head(engine: Path) -> Optional[str]:
    if not (engine / ".git").exists():
        return None
    try:
        res = subprocess.run(["git", "-C", str(engine), "rev-parse", "HEAD"],
                             capture_output=True, text=True, timeout=30)
        return res.stdout.strip() if res.returncode == 0 else None
    except (OSError, subprocess.SubprocessError):
        return None


def engine_pin_status(engine: Path) -> Tuple[str, str]:
    """(status, detail) where status is ok / unpinned / mismatch / missing."""
    lock = read_engine_lock()
    want = lock.get("commit", PLACEHOLDER_COMMIT)
    head = engine_head(engine)
    if want == PLACEHOLDER_COMMIT or "<" in lock.get("repo", "<"):
        return "unpinned", "tools/engine/engine.lock.json still has placeholders"
    if head is None:
        return "missing", f"no git checkout at {engine}"
    if head != want:
        return "mismatch", f"engine HEAD {head[:12]} != pinned {want[:12]}"
    return "ok", f"engine at pinned commit {want[:12]}"


# --------------------------------------------------------------------------- parsing

_ACTION_RE = re.compile(r"\[(\d+)/(\d+)\]")
_TOTAL_RE = re.compile(r"(Total [A-Za-z ]*?(?:time|execution time)[^:\n]*):\s*([0-9]+(?:\.[0-9]+)?)\s*s(?:econds)?\b")
_USING_RE = re.compile(r"(Using [^\n]*?(?:toolchain|SDK|compiler|Visual Studio|Clang)[^\n]*)")
_BT_RE = re.compile(r"time\([^)]*?\b(c1xx|c1|c2)\.dll\)=([0-9]+(?:\.[0-9]+)?)s")


def parse_ubt_log(text: str) -> Dict[str, Any]:
    """Pull the numbers we want out of a UBT log (works with or without -Timestamps)."""
    actions = 0
    for m in _ACTION_RE.finditer(text):
        actions = max(actions, int(m.group(2)))
    totals = [(m.group(1).strip(), float(m.group(2))) for m in _TOTAL_RE.finditer(text)]
    ubt_total = next((s for label, s in totals if label.lower().startswith("total execution time")), None)
    toolchain_lines = sorted({m.group(1).strip() for m in _USING_RE.finditer(text)})
    front = back = 0.0
    bt_hits = 0
    for m in _BT_RE.finditer(text):
        bt_hits += 1
        if m.group(1) == "c2":
            back += float(m.group(2))
        else:
            front += float(m.group(2))
    return {
        "actions": actions,
        "ubt_totals": totals,
        "ubt_total_s": ubt_total,
        "toolchain_lines": toolchain_lines,
        "msvc_bt_entries": bt_hits,
        "msvc_frontend_s": round(front, 3) if bt_hits else None,
        "msvc_backend_s": round(back, 3) if bt_hits else None,
    }


def sum_bt_files(paths: Iterable[Path]) -> Dict[str, Any]:
    """Sum MSVC /Bt+ frontend (c1xx) and backend (c2) seconds over .timing files."""
    front = back = 0.0
    hits = 0
    for p in paths:
        try:
            text = p.read_text(encoding="utf-8", errors="replace")
        except OSError:
            continue
        for m in _BT_RE.finditer(text):
            hits += 1
            if m.group(1) == "c2":
                back += float(m.group(2))
            else:
                front += float(m.group(2))
    if not hits:
        return {}
    return {"msvc_bt_entries": hits, "msvc_frontend_s": round(front, 3), "msvc_backend_s": round(back, 3)}


def time_trace_totals(path: Path) -> Dict[str, float]:
    """Sum every "Total ..." event in one clang -ftime-trace file, in seconds."""
    data = json.loads(path.read_text(encoding="utf-8", errors="replace"))
    events = data.get("traceEvents", []) if isinstance(data, dict) else data
    totals: Dict[str, float] = {}
    for ev in events:
        name = ev.get("name", "")
        if name.startswith("Total ") and "dur" in ev:
            totals[name] = totals.get(name, 0.0) + ev["dur"] / 1e6
    return totals


# --------------------------------------------------------------------------- runner

class Runner:
    def __init__(self, dry_run: bool, quiet: bool):
        self.dry_run = dry_run
        self.quiet = quiet

    def say(self, msg: str) -> None:
        print(msg, flush=True)

    def run(self, cmd: List[str], log_path: Path, cwd: Optional[Path] = None,
            env: Optional[Dict[str, str]] = None) -> Tuple[int, float]:
        """Run cmd, tee its output to log_path. `env` is added to this process's environment.
        Returns (exit code, wall seconds)."""
        shown = subprocess.list2cmdline(cmd)
        if env:
            shown = " ".join(f"{k}={v}" for k, v in env.items()) + " " + shown
        if self.dry_run:
            self.say(f"  [dry-run] {shown}")
            return 0, 0.0
        self.say(f"  $ {shown}")
        start = time.perf_counter()
        # UBT keeps its own executor even where UccBuildExecutor (ucc-build) is installed
        # (tools/engine/install-ucc.ps1), so toolchains are compared on equal terms.
        with open(log_path, "w", encoding="utf-8", errors="replace") as log:
            proc = subprocess.Popen(cmd, cwd=str(cwd) if cwd else None, stdout=subprocess.PIPE,
                                    stderr=subprocess.STDOUT, text=True, encoding="utf-8",
                                    errors="replace", bufsize=1,
                                    env={**os.environ, "UCC_BUILD_DISABLE": "1", **(env or {})})
            assert proc.stdout is not None
            for line in proc.stdout:
                log.write(line)
                if not self.quiet:
                    sys.stdout.write(line)
            code = proc.wait()
        return code, time.perf_counter() - start

    def touch(self, path: Path) -> None:
        if self.dry_run:
            self.say(f"  [dry-run] touch {path}")
            return
        if not path.exists():
            raise FileNotFoundError(f"touch target missing: {path}")
        os.utime(path, None)
        self.say(f"  touched {path}")


def iter_new_files(root: Path, pattern: str, recursive: bool, since: float) -> Iterable[Path]:
    if not root.is_dir():
        return
    if recursive:
        for dirpath, _dirs, files in os.walk(root):
            for name in files:
                if fnmatch.fnmatch(name, pattern):
                    p = Path(dirpath) / name
                    try:
                        if p.stat().st_mtime >= since:
                            yield p
                    except OSError:
                        pass
    else:
        for p in root.glob(pattern):
            try:
                if p.is_file() and p.stat().st_mtime >= since:
                    yield p
            except OSError:
                pass


def collect(cfg: Dict[str, Any], v: Vars, toolchain: str, since: float, dest: Path,
            runner: Runner) -> Dict[str, Any]:
    """Copy (or aggregate) files the build wrote since `since` into dest/artifacts."""
    result: Dict[str, Any] = {"files_collected": 0, "time_traces": 0,
                              "clang_frontend_s": None, "clang_backend_s": None}
    seen_roots = set()
    for c in cfg.get("collect", []):
        if c.get("toolchains") and toolchain_family(cfg, toolchain) not in c["toolchains"]:
            continue
        if "{project_dir}" in c["root"] and v.project_dir is None:
            continue
        root = v.path(c["root"])
        key = (str(root).lower(), c["pattern"])
        if key in seen_roots:  # editor: {project_dir} == {engine}/Engine
            continue
        seen_roots.add(key)
        mode = c.get("mode", "copy")
        if runner.dry_run:
            runner.say(f"  [dry-run] collect {c['name']}: {root}{os.sep}{'**' + os.sep if c.get('recursive') else ''}"
                       f"{c['pattern']} (newer than build start, mode={mode})")
            continue
        out = dest / "artifacts" / c["name"]
        files = list(iter_new_files(root, c["pattern"], bool(c.get("recursive")), since))
        if mode == "copy":
            for f in files:
                rel = f.relative_to(root)
                (out / rel).parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(f, out / rel)
            result["files_collected"] += len(files)
        elif mode == "time_trace":
            result.update(aggregate_time_traces(files, root, out, int(c.get("keep_slowest", 20))))
    return result


def aggregate_time_traces(files: List[Path], root: Path, out: Path, keep: int) -> Dict[str, Any]:
    """Full editor builds write tens of thousands of traces, too many to copy.
    Sum them in place, write one row per TU, and copy only the slowest `keep`."""
    rows = []
    grand: Dict[str, float] = {}
    for f in files:
        try:
            t = time_trace_totals(f)
        except (OSError, ValueError):
            continue
        for k, s in t.items():
            grand[k] = grand.get(k, 0.0) + s
        rows.append((str(f.relative_to(root)), t.get("Total Frontend", 0.0), t.get("Total Backend", 0.0), f))
    out.mkdir(parents=True, exist_ok=True)
    rows.sort(key=lambda r: r[1] + r[2], reverse=True)
    with open(out / "per_tu.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["tu", "frontend_s", "backend_s"])
        for rel, fe, be, _ in rows:
            w.writerow([rel, f"{fe:.3f}", f"{be:.3f}"])
    (out / "totals.json").write_text(json.dumps({k: round(s, 3) for k, s in sorted(grand.items())}, indent=2))
    for rel, _fe, _be, f in rows[:keep]:
        (out / "slowest" / rel).parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(f, out / "slowest" / rel)
    return {
        "time_traces": len(rows),
        "clang_frontend_s": round(grand.get("Total Frontend", 0.0), 3) if rows else None,
        "clang_backend_s": round(grand.get("Total Backend", 0.0), 3) if rows else None,
    }


# --------------------------------------------------------------------------- commands

def ubt_command(cfg: Dict[str, Any], v: Vars, proj: Dict[str, Any], toolchain: str, unity: str,
                *, timing: bool, extra: List[str]) -> List[str]:
    tc = cfg["toolchains"][toolchain]
    cmd = [str(v.path(cfg["ubt"])), proj["target"], cfg["platform"], cfg["configuration"]]
    if proj.get("uproject"):
        cmd.append(f"-Project={v.path(proj['uproject'])}")
    cmd += cfg.get("common_ubt_args", [])
    cmd += tc.get("compiler", [])
    cmd += cfg["unity"][unity]
    # A toolchain's own executor_args are added to the global ones, never instead of them, so the
    # flags that keep a build on this machine always apply.
    cmd += cfg.get("executor_args", [])
    cmd += tc.get("executor_args", [])
    if timing:
        cmd += tc.get("timing", [])
        if tc.get("compiler_args"):
            cmd.append(f"-CompilerArguments={tc['compiler_args']}")
    cmd += extra
    return cmd


def toolchain_env(cfg: Dict[str, Any], v: Vars, toolchain: str) -> Dict[str, str]:
    """Environment variables a toolchain needs UBT to see (e.g. LLVM_CUSTOM_PATH for ClangCustom)."""
    return {k: v.expand(val) for k, val in cfg["toolchains"][toolchain].get("env", {}).items()}


def toolchain_family(cfg: Dict[str, Any], toolchain: str) -> str:
    """Which collectors and checks apply: 'msvc' or 'clang'. Defaults to the toolchain's own name."""
    return cfg["toolchains"][toolchain].get("family", toolchain)


def forget_makefiles(cfg: Dict[str, Any], proj: Dict[str, Any], v: Vars, runner: Runner) -> None:
    """Delete the target's UBT makefiles (Makefile.bin) so the next UBT run builds its action graph
    from scratch. UBT reuses a makefile while the command line is unchanged and never looks at
    environment variables. clang-custom and ucc have the same command line and differ only in
    LLVM_CUSTOM_PATH, so without this the second one silently builds with the first one's compiler."""
    if runner.dry_run or v.project_dir is None:
        return
    root = v.project_dir / "Intermediate" / "Build" / cfg["platform"]
    pattern = f"{proj['target']}*/{cfg['configuration']}/Makefile.bin"
    for path in list(root.glob(pattern)) + list(root.glob(f"*/{pattern}")):
        path.unlink()


def capture_server_stats(cfg: Dict[str, Any], v: Vars, toolchain: str, step_dir: Path,
                         runner: Runner) -> Dict[str, Any]:
    """For toolchains that go through the compile server: save its counters after the step."""
    stats_cmd = cfg["toolchains"][toolchain].get("stats_command")
    if not stats_cmd or runner.dry_run:
        return {}
    try:
        res = subprocess.run([v.expand(a) for a in stats_cmd], capture_output=True, text=True, timeout=30)
    except (OSError, subprocess.SubprocessError) as exc:
        runner.say(f"  server stats unavailable: {exc}")
        return {}
    (step_dir / "server-stats.txt").write_text(res.stdout, encoding="utf-8")
    stats = dict(line.split("=", 1) for line in res.stdout.split() if "=" in line)
    return {"server_stats": stats} if stats else {}


class Summary:
    def __init__(self, out: Path):
        self.csv_path = out / "summary.csv"
        self.rows: List[Dict[str, Any]] = []
        with open(self.csv_path, "w", newline="", encoding="utf-8") as fh:
            csv.DictWriter(fh, SUMMARY_FIELDS).writeheader()

    def add(self, row: Dict[str, Any]) -> None:
        self.rows.append(row)
        with open(self.csv_path, "a", newline="", encoding="utf-8") as fh:
            csv.DictWriter(fh, SUMMARY_FIELDS, extrasaction="ignore").writerow(row)

    def write_markdown(self, out: Path, title: str) -> None:
        cols = ["project", "toolchain", "unity", "scenario", "rep", "exit_code", "wall_s", "actions",
                "msvc_frontend_s", "msvc_backend_s", "clang_frontend_s", "clang_backend_s"]
        lines = [f"# {title}", "", "| " + " | ".join(cols) + " |", "|" + "---|" * len(cols)]
        for r in self.rows:
            lines.append("| " + " | ".join("" if r.get(c) is None else str(r.get(c)) for c in cols) + " |")
        (out / "summary.md").write_text("\n".join(lines) + "\n", encoding="utf-8")


def run_step(cfg, v, runner, summary, combo, step_dir: Path, name: str, rep: int,
             cmd: List[str], touch: Optional[Path]) -> int:
    project, toolchain, unity = combo
    step_dir.mkdir(parents=True, exist_ok=True)
    runner.say(f"- {project} / {toolchain} / unity {unity} / {name}" + (f" #{rep}" if rep else ""))
    if touch is not None:
        runner.touch(touch)
    log = step_dir / "ubt.log"
    cmd = cmd + [f"-Log={log}"]
    env = toolchain_env(cfg, v, toolchain)
    (step_dir / "command.txt").write_text(
        "".join(f"set {k}={val}\n" for k, val in env.items()) + subprocess.list2cmdline(cmd) + "\n",
        encoding="utf-8")
    since = time.time() - 1.0  # mtime granularity slack
    started = _dt.datetime.now().astimezone().isoformat(timespec="seconds")
    code, wall = runner.run(cmd, step_dir / "stdout.log", env=env)
    parsed: Dict[str, Any] = {}
    for candidate in (log, step_dir / "stdout.log"):
        if candidate.exists():
            parsed = parse_ubt_log(candidate.read_text(encoding="utf-8", errors="replace"))
            if parsed["actions"] or parsed["ubt_totals"]:
                break
    collected = collect(cfg, v, toolchain, since, step_dir, runner)
    collected.update(capture_server_stats(cfg, v, toolchain, step_dir, runner))
    if not runner.dry_run and parsed.get("msvc_frontend_s") is None:
        # Only if someone turns UBT's -Timing back on for MSVC: it routes /Bt+ output into
        # per-TU .timing files instead of the log. The default config prints /Bt+ to the log.
        bt = sum_bt_files((step_dir / "artifacts").glob("timing-*/**/*.timing"))
        if bt:
            parsed.update(bt)
    if touch is not None and not runner.dry_run and code == 0 and not parsed.get("actions"):
        # A touched source file that rebuilds nothing means UBT lost its dependency information
        # (UBT's -Timing does this to MSVC builds under UBA). The timing would be meaningless.
        runner.say(f"  !! touching {touch} ran 0 actions: UBT did not see the change, so this is not a measurement")
        code = NO_ACTIONS_EXIT_CODE
    record = {
        "project": project, "toolchain": toolchain, "unity": unity, "scenario": name, "rep": rep,
        "touched": str(touch) if touch else None, "started": started, "exit_code": code,
        "wall_s": round(wall, 3), "dry_run": runner.dry_run, **parsed, **collected,
    }
    (step_dir / "timing.json").write_text(json.dumps(record, indent=2), encoding="utf-8")
    summary.add({**record, "dir": str(step_dir.relative_to(summary.csv_path.parent))})
    if code != 0:
        runner.say(f"  !! exit code {code}; skipping the rest of this combination")
    return code


def run_combo(cfg, v, runner, summary, combo, combo_dir: Path, scenarios: List[str],
              repeat: int, timing: bool) -> None:
    project, toolchain, unity = combo
    proj = cfg["projects"][project]

    def cmd(extra: List[str]) -> List[str]:
        return ubt_command(cfg, v, proj, toolchain, unity, timing=timing, extra=extra)

    steps: List[Tuple[str, int, List[str], Optional[Path]]] = []
    if "full" in scenarios:
        steps.append(("clean", 0, cmd(["-Clean"]), None))
        steps.append(("full", 0, cmd([]), None))
    else:
        # Incremental scenarios need an up-to-date tree; this build is setup, not a measurement.
        steps.append(("prime", 0, cmd([]), None))
    if "noop" in scenarios:
        steps.append(("noop", 0, cmd([]), None))
    for s in scenarios:
        if s in TOUCH_TARGET:
            target = v.path(proj["touch"][TOUCH_TARGET[s]])
            for r in range(1, repeat + 1):
                steps.append((s, r, cmd([]), target))

    # The first step (clean or prime) is not measured, so the makefile rebuild costs nothing.
    forget_makefiles(cfg, proj, v, runner)
    for name, rep, c, touch in steps:
        step_dir = combo_dir / name / (f"rep-{rep}" if rep and repeat > 1 else "")
        if run_step(cfg, v, runner, summary, combo, step_dir, name, rep, c, touch) != 0:
            return


def machine_info(runner: Runner) -> Dict[str, Any]:
    info: Dict[str, Any] = {
        "hostname": platform.node(), "platform": platform.platform(),
        "python": sys.version.split()[0], "cpu_count": os.cpu_count(),
    }
    if os.name != "nt" or runner.dry_run:
        return info
    ps = (
        "$cpu = Get-CimInstance Win32_Processor | Select-Object Name,NumberOfCores,NumberOfLogicalProcessors,MaxClockSpeed;"
        "$cs = Get-CimInstance Win32_ComputerSystem;"
        "$os = Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,BuildNumber;"
        "$disks = Get-PhysicalDisk | Select-Object FriendlyName,MediaType,BusType,Size;"
        "$power = (powercfg /getactivescheme) -join ' ';"
        "[pscustomobject]@{cpu=$cpu;memory_bytes=$cs.TotalPhysicalMemory;os=$os;disks=$disks;power_plan=$power}"
        " | ConvertTo-Json -Depth 4"
    )
    try:
        res = subprocess.run(["powershell", "-NoProfile", "-NonInteractive", "-Command", ps],
                             capture_output=True, text=True, timeout=120)
        if res.returncode == 0 and res.stdout.strip():
            info["windows"] = json.loads(res.stdout)
        else:
            info["windows_error"] = res.stderr.strip()[:2000]
    except (OSError, subprocess.SubprocessError, ValueError) as e:
        info["windows_error"] = str(e)
    return info


# --------------------------------------------------------------------------- CLI

def selection(args: argparse.Namespace, cfg: Dict[str, Any]) -> Dict[str, List[str]]:
    d = cfg["defaults"]

    def pick(name: str, valid: Iterable[str]) -> List[str]:
        raw = getattr(args, name)
        values = [x.strip() for x in raw.split(",") if x.strip()] if raw else list(d[name])
        bad = [x for x in values if x not in valid]
        if bad:
            raise SystemExit(f"unknown {name}: {', '.join(bad)} (valid: {', '.join(valid)})")
        return values

    sel = {
        "projects": pick("projects", list(cfg["projects"])),
        "toolchains": pick("toolchains", list(cfg["toolchains"])),
        "unity": pick("unity", list(cfg["unity"])),
    }
    if hasattr(args, "scenarios"):
        chosen = pick("scenarios", ALL_SCENARIOS)
        sel["scenarios"] = [s for s in ALL_SCENARIOS if s in chosen]
    return sel


def version_key(text: str) -> Tuple[int, ...]:
    return tuple(int(x) for x in re.findall(r"\d+", text))


def parse_range(text: str) -> Tuple[Tuple[int, ...], Tuple[int, ...]]:
    lo, hi = text.split("-")
    return version_key(lo), version_key(hi)


def in_range(ver: Tuple[int, ...], rng: Tuple[Tuple[int, ...], Tuple[int, ...]]) -> bool:
    return rng[0] <= tuple(ver) <= rng[1]


def cl_product_version(path: Path) -> Optional[Tuple[int, int, int]]:
    """Product version (major, minor, build) of a Windows binary, like .NET's FileVersionInfo."""
    if os.name != "nt":
        return None
    import ctypes
    from ctypes import wintypes
    try:
        ver = ctypes.WinDLL("version")
        ver.GetFileVersionInfoSizeW.argtypes = [wintypes.LPCWSTR, ctypes.POINTER(wintypes.DWORD)]
        ver.GetFileVersionInfoSizeW.restype = wintypes.DWORD
        ver.GetFileVersionInfoW.argtypes = [wintypes.LPCWSTR, wintypes.DWORD, wintypes.DWORD, ctypes.c_void_p]
        ver.GetFileVersionInfoW.restype = wintypes.BOOL
        ver.VerQueryValueW.argtypes = [ctypes.c_void_p, wintypes.LPCWSTR, ctypes.POINTER(ctypes.c_void_p),
                                       ctypes.POINTER(wintypes.UINT)]
        ver.VerQueryValueW.restype = wintypes.BOOL
        size = ver.GetFileVersionInfoSizeW(str(path), None)
        if not size:
            return None
        buf = ctypes.create_string_buffer(size)
        if not ver.GetFileVersionInfoW(str(path), 0, size, buf):
            return None
        ptr = ctypes.c_void_p()
        length = wintypes.UINT()
        if not ver.VerQueryValueW(buf, "\\", ctypes.byref(ptr), ctypes.byref(length)) or not ptr.value:
            return None
        # VS_FIXEDFILEINFO: signature, struc version, file MS, file LS, product MS, product LS, ...
        info = ctypes.cast(ptr, ctypes.POINTER(ctypes.c_uint32 * 6)).contents
        ms, ls = info[4], info[5]
        if (ms >> 16) == 0:
            return None
        return (ms >> 16, ms & 0xFFFF, ls >> 16)
    except (OSError, AttributeError):
        return None


def find_visual_studio() -> List[Path]:
    """Install roots of every Visual Studio (2022, 2026, ...) that has the C++ tools."""
    vswhere = Path(os.environ.get("ProgramFiles(x86)", r"C:\Program Files (x86)")) / \
        "Microsoft Visual Studio" / "Installer" / "vswhere.exe"
    if not vswhere.is_file():
        return []
    try:
        res = subprocess.run([str(vswhere), "-all", "-products", "*", "-requires",
                              "Microsoft.VisualStudio.Component.VC.Tools.x86.x64",
                              "-property", "installationPath"],
                             capture_output=True, text=True, timeout=60)
    except (OSError, subprocess.SubprocessError):
        return []
    return [Path(line.strip()) for line in res.stdout.splitlines() if line.strip()]


def toolchain_checks(cfg: Dict[str, Any], sel: Dict[str, List[str]]) -> List[Tuple[str, bool, str]]:
    """Check the MSVC toolset, clang-cl and Windows SDK that 5.8 needs (Windows only)."""
    req = cfg.get("requirements", {})
    checks: List[Tuple[str, bool, str]] = []
    vs_roots = find_visual_studio()
    checks.append(("Visual Studio C++ tools", bool(vs_roots),
                   ", ".join(map(str, vs_roots)) or "vswhere found no VS with the C++ workload"))

    # Mirror UBT's choice (MicrosoftPlatformSDK.SelectToolChain): toolsets whose cl.exe product version is
    # banned are out; of the rest, the earliest preferred family (by folder name) wins. A VS servicing
    # update can leave a folder at 14.50.35717 while its cl.exe moves to 14.50.357xx, so bans use cl.exe.
    preferred = [parse_range(r) for r in req.get("msvc_preferred", [])]
    banned = [parse_range(r) for r in req.get("msvc_banned", [])]
    seen = []
    candidates = []
    for folder in sorted({p for vs in vs_roots for p in (vs / "VC" / "Tools" / "MSVC").glob("*") if p.is_dir()},
                         key=lambda p: version_key(p.name)):
        cl = folder / "bin" / "Hostx64" / "x64" / "cl.exe"
        ver = cl_product_version(cl) if cl.is_file() else None
        actual = tuple(ver) if ver else version_key(folder.name)
        is_banned = any(in_range(actual, r) for r in banned)
        rank = next((i for i, r in enumerate(preferred) if in_range(version_key(folder.name), r)), None)
        note = "banned" if is_banned else ("preferred" if rank is not None else "not preferred")
        seen.append(f"{folder.name} (cl.exe {'.'.join(map(str, actual))}, {note})")
        if not is_banned and rank is not None:
            candidates.append((rank, folder.name))
    pick = min(candidates)[1] if candidates else None
    hint = (f"UBT will use {pick}" if pick else
            "no usable toolset: update VS 2026 in the Visual Studio Installer so the 14.50 cl.exe reaches "
            "14.50.35723 (the folder name can stay 14.50.35717)")
    checks.append(("MSVC toolset (UBT's pick)", pick is not None, f"{hint}; installed: {', '.join(seen) or 'none'}"))

    selected = sel.get("toolchains", [])
    if any(toolchain_family(cfg, t) == "clang" for t in selected if t in cfg["toolchains"]):
        want_clang = req.get("clang_version", "")
        candidates = [Path(os.environ.get("ProgramFiles", r"C:\Program Files")) / "LLVM" / "bin" / "clang-cl.exe"]
        candidates += [vs / "VC" / "Tools" / "Llvm" / "x64" / "bin" / "clang-cl.exe" for vs in vs_roots]
        found = []
        for exe in candidates:
            if exe.is_file():
                try:
                    out = subprocess.run([str(exe), "--version"], capture_output=True, text=True, timeout=30).stdout
                    m = re.search(r"clang version (\S+)", out)
                    found.append((m.group(1) if m else "?", exe))
                except (OSError, subprocess.SubprocessError):
                    found.append(("?", exe))
        ok = any(ver.startswith(want_clang) for ver, _ in found)
        checks.append((f"clang-cl {want_clang}", ok,
                       ("; ".join(f"{ver} at {exe}" for ver, exe in found) or "no clang-cl found")
                       + ("" if ok else f" (install LLVM {want_clang} to C:\\Program Files\\LLVM)")))

    for t in selected:
        folder = cfg["toolchains"].get(t, {}).get("requires_folder")
        if folder:
            path = Vars(Path(".")).path(folder)
            exe = path / "bin" / "clang-cl.exe"
            checks.append((f"{t} toolchain folder", exe.is_file(),
                           f"{path}" + ("" if exe.is_file() else
                                        " (build the repo, then run tools\\ubt\\install-toolchain.ps1)")))

    want_sdk = req.get("windows_sdk_min", "")
    kits = Path(os.environ.get("ProgramFiles(x86)", r"C:\Program Files (x86)")) / "Windows Kits" / "10" / "Include"
    sdks = sorted((p.name for p in kits.glob("10.*") if p.is_dir()), key=version_key)
    ok = any(version_key(s) >= version_key(want_sdk) for s in sdks)
    checks.append((f"Windows SDK >= {want_sdk}", ok, f"installed: {', '.join(sdks) or 'none'}"))
    return checks


_DISTRIBUTED_KEYS = re.compile(r"XGE|SNDBS|FASTBuild|UBA|Horde|Provider|Remote|Cache|Coordinator", re.I)


def build_configuration_files(engine: Path, project_dirs: Iterable[Path]) -> List[Path]:
    """Every BuildConfiguration.xml UBT reads (XmlConfig.cs in the pinned UBT)."""
    paths = [engine / "Engine" / "Restricted" / "NotForLicensees" / "Programs" / "UnrealBuildTool" / "BuildConfiguration.xml",
             engine / "Engine" / "Saved" / "UnrealBuildTool" / "BuildConfiguration.xml"]
    for env in ("ProgramData", "APPDATA", "LOCALAPPDATA"):
        if os.environ.get(env):
            paths.append(Path(os.environ[env]) / "Unreal Engine" / "UnrealBuildTool" / "BuildConfiguration.xml")
    if os.environ.get("USERPROFILE"):
        paths.append(Path(os.environ["USERPROFILE"]) / "Documents" / "Unreal Engine" / "UnrealBuildTool" / "BuildConfiguration.xml")
    paths += [d / "Saved" / "UnrealBuildTool" / "BuildConfiguration.xml" for d in project_dirs]
    return paths


def distributed_settings(engine: Path, project_dirs: Iterable[Path]) -> List[str]:
    """Distributed-build settings and tools present on this machine, as readable lines."""
    import xml.etree.ElementTree as ET
    found: List[str] = []
    for xml_path in build_configuration_files(engine, project_dirs):
        if not xml_path.is_file():
            continue
        try:
            root = ET.parse(xml_path).getroot()
        except (ET.ParseError, OSError) as e:
            found.append(f"{xml_path}: unreadable ({e})")
            continue
        for section in root:
            sec = section.tag.split("}")[-1]
            for item in section:
                key = item.tag.split("}")[-1]
                if _DISTRIBUTED_KEYS.search(sec) or _DISTRIBUTED_KEYS.search(key):
                    found.append(f"{xml_path}: {sec}.{key} = {(item.text or '').strip()}")
    if os.environ.get("ProgramData"):
        ini = Path(os.environ["ProgramData"]) / "Epic" / "Unreal Engine" / "Engine" / "Config" / "SystemEngine.ini"
        if ini.is_file():
            section = ""
            for line in ini.read_text(encoding="utf-8", errors="replace").splitlines():
                line = line.strip()
                if line.startswith("["):
                    section = line.strip("[]")
                elif "=" in line and re.search(r"Uba|Horde", section, re.I):
                    found.append(f"{ini}: [{section}] {line}")
    for exe, what in (("xgConsole", "Incredibuild (XGE)"), ("FBuild", "FASTBuild"), ("DBSBuild", "SN-DBS")):
        hit = shutil.which(exe)
        if hit:
            found.append(f"{what} installed: {hit}")
    for env, what in (("FASTBUILD_BROKERAGE_PATH", "FASTBuild"), ("SCE_ROOT_DIR", "SN-DBS")):
        if os.environ.get(env):
            found.append(f"{what} environment: {env}={os.environ[env]}")
    return found


def distributed_checks(cfg: Dict[str, Any], engine: Path, sel: Dict[str, List[str]]) -> List[Tuple[str, bool, str]]:
    v = Vars(engine)
    project_dirs = [project_dir(cfg["projects"][p], v) for p in sel.get("projects", [])
                    if cfg["projects"][p].get("uproject")]
    missing = [a for a in cfg.get("required_local_args", []) if a not in cfg.get("executor_args", [])]
    found = distributed_settings(engine, project_dirs)
    detail = ("all distributed executors off for benchmark runs" if not missing
              else f"executor_args is missing {' '.join(missing)}")
    detail += "; found on this machine: " + (" | ".join(found) if found else "nothing")
    return [("local-only builds", not missing, detail)]


def preflight(cfg: Dict[str, Any], engine: Path, sel: Dict[str, List[str]]) -> List[Tuple[str, bool, str]]:
    checks: List[Tuple[str, bool, str]] = []
    v = Vars(engine)
    checks.append(("windows host", os.name == "nt", platform.platform()))
    if os.name == "nt":
        checks += toolchain_checks(cfg, sel)
    checks += distributed_checks(cfg, engine, sel)
    checks.append(("engine root", engine.is_dir(), str(engine)))
    status, detail = engine_pin_status(engine)
    checks.append(("engine pin", status == "ok", detail))
    ubt = v.path(cfg["ubt"])
    checks.append(("UnrealBuildTool", ubt.is_file(), f"{ubt} (run GenerateProjectFiles.bat if missing)"))
    for name in sel["projects"]:
        proj = cfg["projects"][name]
        pv = Vars(engine, project_dir(proj, v))
        if proj.get("uproject"):
            up = pv.path(proj["uproject"])
            checks.append((f"{name}: uproject", up.is_file(), str(up)))
        for scen in sel.get("scenarios", []):
            if scen in TOUCH_TARGET:
                t = pv.path(proj["touch"][TOUCH_TARGET[scen]])
                checks.append((f"{name}: {TOUCH_TARGET[scen]}", t.is_file(), str(t)))
    return checks


def print_checks(checks: List[Tuple[str, bool, str]]) -> bool:
    for label, ok, detail in checks:
        print(f"  [{'ok' if ok else '!!'}] {label:<26} {detail}")
    return all(ok for _, ok, _ in checks)


def new_results_dir(args: argparse.Namespace, cfg: Dict[str, Any], kind: str) -> Path:
    root = Path(args.results or cfg.get("results_root", "{repo}/bench-results").replace("{repo}", str(REPO_ROOT)))
    stamp = _dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    parts = [stamp, kind] + ([args.label] if args.label else []) + (["dryrun"] if args.dry_run else [])
    out = root / "-".join(parts)
    out.mkdir(parents=True, exist_ok=False)
    return out


def cmd_check(args, cfg) -> int:
    engine = resolve_engine_root(args, cfg)
    sel = selection(args, cfg)
    print("Preflight:")
    return 0 if print_checks(preflight(cfg, engine, sel)) else 1


def cmd_run(args, cfg) -> int:
    engine = resolve_engine_root(args, cfg)
    sel = selection(args, cfg)
    runner = Runner(args.dry_run, args.quiet)
    print("Preflight:")
    ok = print_checks(preflight(cfg, engine, sel))
    if not ok and not args.dry_run and not args.force:
        print("Preflight failed. Fix the items marked !! (or pass --force), or use --dry-run.")
        return 1
    out = new_results_dir(args, cfg, "run")
    timing = not args.no_timing
    meta = {
        "kind": "run", "dry_run": args.dry_run, "label": args.label,
        "started": _dt.datetime.now().astimezone().isoformat(timespec="seconds"),
        "engine_root": str(engine), "engine_head": engine_head(engine),
        "engine_pin": dict(zip(("status", "detail"), engine_pin_status(engine))),
        "engine_lock": read_engine_lock(), "selection": sel, "repeat": args.repeat,
        "timing_captures": timing, "argv": sys.argv, "config": cfg,
        "machine": machine_info(runner),
    }
    (out / "run.json").write_text(json.dumps(meta, indent=2), encoding="utf-8")
    print(f"Results: {out}")
    summary = Summary(out)
    for project in sel["projects"]:
        proj = cfg["projects"][project]
        v = Vars(engine, project_dir(proj, Vars(engine)))
        for toolchain in sel["toolchains"]:
            for unity in sel["unity"]:
                combo_dir = out / project / f"{toolchain}-unity-{unity}"
                run_combo(cfg, v, runner, summary, (project, toolchain, unity), combo_dir,
                          sel["scenarios"], args.repeat, timing)
    summary.write_markdown(out, f"Benchmark {out.name}")
    meta["finished"] = _dt.datetime.now().astimezone().isoformat(timespec="seconds")
    (out / "run.json").write_text(json.dumps(meta, indent=2), encoding="utf-8")
    print(f"Done. Summary: {out / 'summary.md'}")
    failed = [r for r in summary.rows if r["exit_code"] != 0]
    return 1 if failed else 0


def cmd_compile_db(args, cfg) -> int:
    """Capture every TU's exact command line with UBT's GenerateClangDatabase mode."""
    engine = resolve_engine_root(args, cfg)
    sel = selection(args, cfg)
    runner = Runner(args.dry_run, args.quiet)
    out = new_results_dir(args, cfg, "compile-db")
    print(f"Results: {out}")
    code = 0
    for project in sel["projects"]:
        proj = cfg["projects"][project]
        v = Vars(engine, project_dir(proj, Vars(engine)))
        for toolchain in sel["toolchains"]:
            for unity in sel["unity"]:
                d = out / project / f"{toolchain}-unity-{unity}"
                d.mkdir(parents=True, exist_ok=True)
                print(f"- compile-db {project} / {toolchain} / unity {unity}")
                cmd = ubt_command(cfg, v, proj, toolchain, unity, timing=False,
                                  extra=["-mode=GenerateClangDatabase", f"-OutputDir={d}", f"-Log={d / 'ubt.log'}"])
                (d / "command.txt").write_text(subprocess.list2cmdline(cmd) + "\n", encoding="utf-8")
                rc, _ = runner.run(cmd, d / "stdout.log", env=toolchain_env(cfg, v, toolchain))
                code = code or rc
                if not args.dry_run and not (d / "compile_commands.json").exists():
                    # Older UBTs ignore -OutputDir and write to the engine root.
                    fallback = engine / "compile_commands.json"
                    if fallback.exists():
                        shutil.copy2(fallback, d / "compile_commands.json")
    return code


# --------------------------------------------------------------------------- quick

QUICK_FIELDS = ["toolchain", "kind", "rep", "exit_code", "wall_s", "cpu_s", "server_cpu_s", "machine_cpu_s",
                "other_cores", "noisy", "actions", "failed", "command_hash", "dir"]


def quick_capture(cfg: Dict[str, Any], v: Vars, runner: Runner, toolchain: str, cache: Path,
                  sample: List[str], force: bool) -> Optional[Dict[str, Any]]:
    """Load this toolchain's capture, or make it: ask UBT for its action graph and copy the
    sample's actions into the cache. Returns None in a dry run."""
    q = cfg["quick"]
    proj = cfg["projects"][q["project"]]
    actions_json = cache / "actions.json"
    cmd = ubt_command(cfg, v, proj, toolchain, "off", timing=False,
                      extra=[f"-WriteOutdatedActions={actions_json}", f"-Log={cache / 'ubt.log'}"])
    env = toolchain_env(cfg, v, toolchain)
    key = {"format": quick.CAPTURE_FORMAT, "engine_head": engine_head(v.engine), "sample": sample,
           "ubt_command": cmd, "env": env}
    capture_path = cache / "capture.json"
    if not force and capture_path.exists():
        capture = json.loads(capture_path.read_text(encoding="utf-8"))
        if capture.get("key") == key:
            return capture
        runner.say(f"  {toolchain}: capture is out of date (engine, sample or UBT flags changed)")
    runner.say(f"- capture {toolchain}: UBT writes its action graph, nothing is built")
    if runner.dry_run:
        runner.run(cmd, cache / "stdout.log", env=env)
        return None
    if cache.exists():
        shutil.rmtree(cache)
    cache.mkdir(parents=True)
    forget_makefiles(cfg, proj, v, runner)
    code, wall = runner.run(cmd, cache / "stdout.log", env=env)
    if code != 0 or not actions_json.exists():
        raise quick.QuickError(f"UBT could not export its actions for {toolchain} (exit code {code}); "
                               f"see {cache / 'stdout.log'}")
    exported = json.loads(actions_json.read_text(encoding="utf-8-sig"))
    capture = quick.build_capture(exported, [(s, str(v.path(s))) for s in sample], str(cache / "t"))
    actions_json.unlink()  # hundreds of megabytes, and everything we need is now in the cache
    expected = cfg["toolchains"][toolchain].get("compiler_exe")
    if expected:
        wrong = quick.unexpected_compilers(capture["sample"], str(v.path(expected)))
        if wrong:
            shutil.rmtree(cache)
            raise quick.QuickError(f"{toolchain}: UBT's commands run {', '.join(wrong)} instead of {v.path(expected)}")
    capture.update({"key": key, "toolchain": toolchain, "ubt_wall_s": round(wall, 1)})
    capture_path.write_text(json.dumps(capture, indent=1), encoding="utf-8")
    runner.say(f"  captured {len(capture['sample'])} sample actions and {len(capture['setup'])} "
               f"they depend on, commands {capture['command_hash']}")
    return capture


def server_commands(cfg: Dict[str, Any], v: Vars, toolchain: str) -> Optional[Dict[str, List[str]]]:
    """The run, ping and stop commands of a toolchain's compile server, or None if it has none."""
    srv = cfg["toolchains"][toolchain].get("server")
    if not srv:
        return None
    return {k: [v.expand(a) for a in srv[k]] for k in ("run", "ping", "stop")}


def quick_setup(capture: Dict[str, Any], env: Dict[str, str], jobs: int, cache: Path, runner: Runner,
                force: bool, server: Optional[quick.Server] = None) -> Optional[Dict[str, Any]]:
    """Build the PCHs and generated headers the sample needs, unless the cache has them."""
    stamp = cache / "setup.done"
    if not force and stamp.exists() and stamp.read_text(encoding="utf-8") == capture["command_hash"]:
        return None
    runner.say(f"- setup {capture['toolchain']}: {len(capture['setup'])} actions (PCHs, generated headers)")
    if stamp.exists():
        stamp.unlink()
    quick.delete_outputs(capture["setup"])
    res = quick.run_setup(capture, env, jobs, server)
    if not res["failed"]:
        stamp.write_text(capture["command_hash"], encoding="utf-8")
    return res


def cmd_quick(args, cfg) -> int:
    engine = resolve_engine_root(args, cfg)
    q = cfg["quick"]
    valid = list(cfg["toolchains"])
    toolchains = [x.strip() for x in args.toolchains.split(",") if x.strip()] if args.toolchains else list(q["toolchains"])
    bad = [t for t in toolchains if t not in valid]
    if bad:
        raise SystemExit(f"unknown toolchains: {', '.join(bad)} (valid: {', '.join(valid)})")
    repeat = args.repeat or int(q["repeat"])
    warmup = int(q["warmup"]) if args.warmup is None else args.warmup
    pin = bool(q.get("performance_cores_only", True)) and not args.all_cores
    core_count, affinity = quick.pick_cores(quick.processor_cores(), pin)
    jobs = args.jobs or int(q.get("jobs", 0)) or core_count
    runner = Runner(args.dry_run, args.quiet)
    sel = {"projects": [q["project"]], "toolchains": toolchains}
    print("Preflight:")
    ok = print_checks(preflight(cfg, engine, sel))
    if not ok and not args.dry_run and not args.force:
        print("Preflight failed. Fix the items marked !! (or pass --force), or use --dry-run.")
        return 1
    v = Vars(engine, project_dir(cfg["projects"][q["project"]], Vars(engine)))
    sample = quick.load_sample(v.path(q["sample"]))
    cache_root = v.path(q["cache_root"])
    out = new_results_dir(args, cfg, "quick")
    print(f"Results: {out}")
    info: Dict[str, Any] = {
        "kind": "quick", "dry_run": args.dry_run, "label": args.label,
        "started": _dt.datetime.now().astimezone().isoformat(timespec="seconds"),
        "engine_root": str(engine), "engine_head": engine_head(engine), "toolchains": toolchains,
        "repeat": repeat, "warmup": warmup, "jobs": jobs, "affinity": hex(affinity),
        "performance_cores_only": pin, "actions": len(sample),
        "sample_hash": quick.sample_hash(sample), "sample": sample, "command_hashes": {},
        "argv": sys.argv, "config": cfg, "machine": machine_info(runner),
    }
    rows: List[Dict[str, Any]] = []

    def record(toolchain: str, kind: str, rep: int, res: Dict[str, Any], actions: List[Dict[str, Any]]) -> None:
        step = out / toolchain / (kind if kind == "setup" else f"{kind}-{rep}")
        quick.write_action_rows(step, actions, res["results"])
        row = {"toolchain": toolchain, "kind": kind, "rep": rep, "exit_code": 1 if res["failed"] else 0,
               "command_hash": info["command_hashes"][toolchain], "dir": str(step.relative_to(out)),
               **{k: res.get(k) for k in ("wall_s", "cpu_s", "server_cpu_s", "machine_cpu_s", "actions", "failed")}}
        rows.append(row)
        runner.say(f"  {toolchain} {kind} {rep or ''}: wall {res['wall_s']} s, CPU {res['cpu_s']} s"
                   + (f", {res['failed']} FAILED (see {step})" if res["failed"] else ""))

    captures: Dict[str, Dict[str, Any]] = {}
    envs: Dict[str, Dict[str, str]] = {}
    try:
        for tc in toolchains:
            capture = quick_capture(cfg, v, runner, tc, cache_root / tc, sample, args.recapture)
            if capture is not None:
                captures[tc] = capture
                info["command_hashes"][tc] = capture["command_hash"]
                envs[tc] = {**os.environ, **toolchain_env(cfg, v, tc)}
    except quick.QuickError as exc:
        print(f"!! {exc}")
        return 1

    # UBT ran unrestricted above. From here every compiler inherits this process's affinity,
    # including the compile servers started below and the compilers they run.
    if quick.set_affinity(affinity):
        runner.say(f"Compiling {jobs} at a time on processors {hex(affinity)}"
                   + (" (performance cores only)" if pin else ""))
    servers: Dict[str, quick.Server] = {}
    try:
        for tc in list(captures):
            srv = server_commands(cfg, v, tc)
            if srv:
                runner.say(f"- {tc}: starting its compile server")
                servers[tc] = quick.start_server(srv["run"], srv["ping"], srv["stop"], envs[tc])
        for tc in list(captures):
            res = quick_setup(captures[tc], envs[tc], jobs, cache_root / tc, runner,
                              args.rebuild_setup or args.recapture, servers.get(tc))
            if res is not None:
                record(tc, "setup", 0, res, res["ran"])
                if res["failed"]:
                    del captures[tc]

        # Repetitions alternate between toolchains so slow drift (heat, background work) lands on
        # all of them alike instead of on whichever ran last.
        for rep in range(1 - warmup, repeat + 1):
            for tc, capture in captures.items():
                quick.delete_outputs(capture["sample"])
                res = quick.run_batch(capture["sample"], envs[tc], jobs, servers.get(tc))
                kind, number = ("measured", rep) if rep >= 1 else ("warmup", rep + warmup)
                record(tc, kind, number, res, capture["sample"])
                extra = capture_server_stats(cfg, v, tc, out / tc / f"{kind}-{number}", runner)
                rows[-1].update(extra)
    except quick.QuickError as exc:
        print(f"!! {exc}")
        return 1
    finally:
        for tc, server in servers.items():
            quick.stop_server(server, server_commands(cfg, v, tc)["stop"])

    quick.mark_noisy(rows, float(q.get("noisy_extra_cores", 2.0)))
    stats = quick.summarize(rows)
    info.update({"finished": _dt.datetime.now().astimezone().isoformat(timespec="seconds"),
                 "rows": rows, "stats": stats})
    (out / "quick.json").write_text(json.dumps(info, indent=2), encoding="utf-8")
    with open(out / "summary.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, QUICK_FIELDS, extrasaction="ignore")
        w.writeheader()
        w.writerows(rows)
    (out / "summary.md").write_text(quick.summary_markdown(f"Quick benchmark {out.name}", info, rows, stats),
                                    encoding="utf-8")
    for tc, s in stats.items():
        w, c = s.get("wall_s", {}), s.get("cpu_s", {})
        if w:
            print(f"{tc}: wall {w['mean']} s (cv {w['cv_pct']}%), CPU {c.get('mean')} s (cv {c.get('cv_pct')}%), "
                  f"{s['reps']} reps" + (f", {s['noisy']} noisy left out" if s["noisy"] else ""))
    print(f"Done. Summary: {out / 'summary.md'}")
    if args.dry_run:
        return 0
    complete = all(stats.get(tc, {}).get("reps", 0) + stats.get(tc, {}).get("noisy", 0) == repeat for tc in toolchains)
    return 0 if complete and not any(r["exit_code"] for r in rows) else 1


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(description=__doc__.split("\n\n")[0],
                                formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="command", required=True)

    def common(sp: argparse.ArgumentParser, scenarios: bool) -> None:
        sp.add_argument("--config", type=Path, help="extra JSON config merged over bench.json")
        sp.add_argument("--engine", help="engine root (overrides UC_ENGINE_ROOT and config)")
        sp.add_argument("--projects", help="comma list, e.g. editor,lyra,blank")
        sp.add_argument("--toolchains", help="comma list: msvc,clang")
        sp.add_argument("--unity", help="comma list: on,off")
        if scenarios:
            sp.add_argument("--scenarios", help="comma list of " + ",".join(ALL_SCENARIOS))

    def output(sp: argparse.ArgumentParser) -> None:
        sp.add_argument("--dry-run", action="store_true", help="print and record commands, run nothing")
        sp.add_argument("--label", help="suffix for the results folder name")
        sp.add_argument("--results", help="results root (default bench-results/)")
        sp.add_argument("--quiet", action="store_true", help="don't echo build output")

    sp = sub.add_parser("check", help="verify engine, UBT, projects and touch files exist")
    common(sp, True)
    sp.set_defaults(func=cmd_check)

    sp = sub.add_parser("run", help="run the benchmark matrix")
    common(sp, True)
    output(sp)
    sp.add_argument("--repeat", type=int, default=1, help="repetitions of each touch scenario")
    sp.add_argument("--no-timing", action="store_true",
                    help="drop -Timing and the extra compiler flags (smaller logs, less overhead)")
    sp.add_argument("--force", action="store_true", help="run even if preflight fails")
    sp.set_defaults(func=cmd_run)

    sp = sub.add_parser("compile-db", aliases=["corpus"], help="capture compile_commands.json via GenerateClangDatabase")
    common(sp, False)
    output(sp)
    sp.set_defaults(func=cmd_compile_db)

    sp = sub.add_parser("quick", help="replay a fixed sample of compile actions (minutes, repeatable)")
    sp.add_argument("--config", type=Path, help="extra JSON config merged over bench.json")
    sp.add_argument("--engine", help="engine root (overrides UC_ENGINE_ROOT and config)")
    sp.add_argument("--toolchains", help="comma list, e.g. msvc,clang,clang-custom,ucc")
    output(sp)
    sp.add_argument("--repeat", type=int, default=0, help="measured repetitions per toolchain (default 3)")
    sp.add_argument("--warmup", type=int, help="unmeasured repetitions first (default 1)")
    sp.add_argument("--jobs", type=int, default=0, help="compiles at a time (default: one per core in use)")
    sp.add_argument("--all-cores", action="store_true",
                    help="on a hybrid CPU, use the efficiency cores too (noisier; default is performance cores only)")
    sp.add_argument("--recapture", action="store_true", help="ask UBT for the actions again and rebuild the PCHs")
    sp.add_argument("--rebuild-setup", action="store_true", help="rebuild the PCHs the sample uses")
    sp.add_argument("--force", action="store_true", help="run even if preflight fails")
    sp.set_defaults(func=cmd_quick)
    return p


def main(argv: Optional[List[str]] = None) -> int:
    args = build_parser().parse_args(argv)
    if getattr(args, "repeat", 1) < (0 if args.command == "quick" else 1):
        raise SystemExit("--repeat must be >= 1")
    if args.command != "check" and os.name != "nt" and not args.dry_run:
        raise SystemExit("Real runs need Windows. Use --dry-run elsewhere.")
    cfg = load_config(args.config)
    return args.func(args, cfg)


if __name__ == "__main__":
    sys.exit(main())
