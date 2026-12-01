"""Quick benchmark: replay one fixed sample of compile actions per toolchain.

A full build takes hours and its first minutes are PCH builds and small modules, so a
time-boxed slice of it is not a fair or repeatable signal. This instead takes a fixed list
of source files (quick-sample.json), asks UBT for the exact compile action of each one
(-WriteOutdatedActions exports the action graph without building), and runs those actions
directly, with the same command lines UBT would use, in the same order, at a fixed job count.

Two stages per toolchain:

  capture  UBT writes its action graph. The sample's actions and everything they depend on
           (PCH builds, ISPC headers) are copied into a cache folder with their outputs
           redirected there, so replays never touch the engine's Intermediate build products
           and both toolchains' PCHs can exist side by side. Done once per toolchain.
  replay   The dependencies are built once (setup, timed but not part of the result), then
           the sample is compiled `repeat` times. Each repetition reports wall seconds and
           CPU seconds.

bench.py drives this (the `quick` command). Standard library only. Capture and replay need
Windows; the path and statistics helpers run anywhere.
"""
from __future__ import annotations

import csv
import hashlib
import json
import ntpath
import os
import re
import statistics
import subprocess
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from typing import Any, Callable, Dict, Iterable, List, Optional, Tuple

CAPTURE_FORMAT = 2  # 2: captures made before UBT makefiles were deleted may run the wrong compiler

# <owner>/Intermediate/Build/<platform>/x64/<target>/<configuration>/<module>/<file>: where UBT
# puts a target's response files, generated definitions, PCHs and objects. Only this subtree is
# redirected. UHT output (Intermediate/Build/<platform>/<target>/Inc) is compiler independent
# and is read from the engine tree.
_SPLIT_RE = re.compile(r"^(.*)[\\/]Intermediate[\\/]Build[\\/]([^\\/]+)[\\/]x64[\\/](.+)$", re.I)
_QUOTED_BUILD_PATH_RE = re.compile(
    r'"([^"\r\n]*[\\/]Intermediate[\\/]Build[\\/][^\\/"\r\n]+[\\/]x64[\\/][^"\r\n]*)"', re.I)
_MARKER_RE = re.compile(r"[\\/]Intermediate[\\/]Build[\\/][^\\/\"\r\n]+[\\/]x64[\\/]", re.I)


class QuickError(Exception):
    """A problem the user can act on; bench.py prints it and exits non-zero."""


# --------------------------------------------------------------------------- sample

def load_sample(path: Path) -> List[str]:
    """The ordered list of source files, as written in the manifest ({engine}/{repo} unexpanded)."""
    data = json.loads(path.read_text(encoding="utf-8"))
    files = list(data["files"])
    if len(set(f.lower() for f in files)) != len(files):
        raise QuickError(f"{path} lists a file twice")
    return files


def sample_hash(files: Iterable[str]) -> str:
    """Identity of the action set: the same on every machine and for every toolchain."""
    return hashlib.sha256("\n".join(files).encode("utf-8")).hexdigest()[:16]


def source_key(path: str) -> str:
    return ntpath.normcase(ntpath.normpath(path))


def action_source(action: Dict[str, Any]) -> Optional[str]:
    """The source file a compile action builds: the first line of its response file."""
    lines = action.get("ResponseFileContents") or []
    if action.get("Type") != "Compile" or not lines:
        return None
    first = lines[0].strip().strip('"')
    if not first or first.startswith(("/", "-", "@")):
        return None
    return source_key(ntpath.join(action["WorkingDirectory"], first))


# --------------------------------------------------------------------------- path redirection

class PathMap:
    """Maps a path under some <owner>/Intermediate/Build/<platform>/x64 to the cache folder."""

    def __init__(self, scratch: str):
        if _MARKER_RE.search(scratch + "\\"):
            raise QuickError(f"the quick cache cannot live inside a build folder: {scratch}")
        self.scratch = scratch
        self.owners: Dict[str, str] = {}

    def map(self, full: str) -> Optional[str]:
        m = _SPLIT_RE.match(full)
        if not m:
            return None
        owner = ntpath.normcase(m.group(1))
        tag = ntpath.basename(m.group(1))
        known = self.owners.setdefault(tag.lower(), owner)
        if known != owner:
            raise QuickError(f"two build folders are both called {tag}: {known} and {owner}")
        return ntpath.join(self.scratch, tag, ntpath.normpath(m.group(3)))


def rewrite_text(text: str, cwd: str, pmap: PathMap, refs: List[Tuple[str, str]]) -> str:
    """Point every quoted build path in `text` at the cache. Appends (original, mapped) to refs.
    Relative paths are resolved against cwd; the slash style of each path is kept."""
    def sub(m: "re.Match[str]") -> str:
        token = m.group(1)
        full = ntpath.normpath(ntpath.join(cwd, token))
        mapped = pmap.map(full)
        if mapped is None:
            return m.group(0)
        refs.append((full, mapped))
        return '"' + (mapped if "\\" in token else mapped.replace("\\", "/")) + '"'

    out = _QUOTED_BUILD_PATH_RE.sub(sub, text)
    left = _MARKER_RE.search(out)
    if left:
        # A build path we did not understand (unquoted, say). Replaying it would write into
        # the engine tree, so stop here.
        line = out[out.rfind("\n", 0, left.start()) + 1:left.end() + 80]
        raise QuickError(f"could not redirect a build path in: {line.strip()[:300]}")
    return out


# --------------------------------------------------------------------------- capture

def closure(actions: Dict[int, Dict[str, Any]], roots: Iterable[int]) -> Dict[int, int]:
    """Every action the roots need, mapped to its depth (0 = no prerequisites)."""
    depth: Dict[int, int] = {}
    stack: List[Tuple[int, bool]] = [(r, False) for r in roots]
    while stack:
        aid, expanded = stack.pop()
        if aid in depth:
            continue
        pre = actions[aid].get("PrerequisiteActions", [])
        if expanded:
            depth[aid] = 1 + max((depth[p] for p in pre), default=-1)
        else:
            stack.append((aid, True))
            stack.extend((p, False) for p in pre if p not in depth)
    return depth


def select_actions(exported: Dict[str, Any], sample: List[Tuple[str, str]]) -> Tuple[List[Dict[str, Any]], List[Dict[str, Any]]]:
    """sample: (manifest entry, absolute path) in order. Returns (setup actions in dependency
    order, sample actions in manifest order). Each action gains "Source" and "Level"."""
    actions = {a["Id"]: a for a in exported["Actions"]}
    by_source: Dict[str, Dict[str, Any]] = {}
    for a in actions.values():
        src = action_source(a)
        if src is not None:
            by_source.setdefault(src, a)
    picked: List[Dict[str, Any]] = []
    missing: List[str] = []
    for entry, full in sample:
        a = by_source.get(source_key(full))
        if a is None:
            missing.append(entry)
        else:
            picked.append({**a, "Source": entry})
    if missing:
        raise QuickError(
            f"UBT exported no compile action for {len(missing)} of {len(sample)} sample files "
            f"(first: {missing[0]}). UBT only exports actions that are out of date, so this happens "
            "when the non-unity build already exists for this toolchain, or when the sample no "
            "longer matches the engine.")
    sample_ids = {a["Id"] for a in picked}
    depth = closure(actions, sample_ids)
    setup = []
    for aid in sorted((i for i in depth if i not in sample_ids), key=lambda i: (depth[i], i)):
        a = actions[aid]
        if a["Type"] not in ("Compile", "BuildProject"):
            raise QuickError(f"sample depends on a {a['Type']} action ({a.get('StatusDescription')}); "
                             "pick files that only need compiles")
        setup.append({**a, "Source": None, "Level": depth[aid]})
    for a in picked:
        if any(p in sample_ids for p in a.get("PrerequisiteActions", [])):
            raise QuickError(f"sample file {a['Source']} is a prerequisite of another sample file")
        a["Level"] = depth[a["Id"]]
    return setup, picked


def _read_text(path: str) -> Optional[Tuple[str, bool]]:
    """(text, had a UTF-8 BOM), or None for a file that is not text."""
    raw = Path(path).read_bytes()
    try:
        return raw.decode("utf-8-sig"), raw.startswith(b"\xef\xbb\xbf")
    except UnicodeDecodeError:
        return None


class Materializer:
    """Copies the files the actions read from the build folders into the cache, rewritten."""

    def __init__(self, pmap: PathMap, produced: Iterable[str]):
        self.pmap = pmap
        self.produced = {ntpath.normcase(p) for p in produced}
        self.done: Dict[str, str] = {}
        self.texts: Dict[str, str] = {}  # mapped path -> rewritten text, for the command hash

    def handle(self, refs: List[Tuple[str, str]], cwd: str) -> None:
        pending = list(refs)
        while pending:
            full, mapped = pending.pop()
            key = ntpath.normcase(full)
            if key in self.done:
                continue
            self.done[key] = mapped
            if key in self.produced:
                os.makedirs(ntpath.dirname(mapped), exist_ok=True)
            elif os.path.isfile(full):
                pending += self._copy(full, mapped, cwd)
            elif os.path.isdir(full):
                # An include directory. Take the headers UBT generated there, not the thousands
                # of response files beside them.
                os.makedirs(mapped, exist_ok=True)
                for name in sorted(os.listdir(full)):
                    child = ntpath.join(full, name)
                    if os.path.isfile(child) and name.lower().endswith((".h", ".hpp", ".inl")):
                        pending.append((child, ntpath.join(mapped, name)))
            else:
                os.makedirs(ntpath.dirname(mapped), exist_ok=True)

    def _copy(self, full: str, mapped: str, cwd: str) -> List[Tuple[str, str]]:
        os.makedirs(ntpath.dirname(mapped), exist_ok=True)
        refs: List[Tuple[str, str]] = []
        read = _read_text(full)
        if read is None:
            Path(mapped).write_bytes(Path(full).read_bytes())
            return refs
        text, bom = read
        out = rewrite_text(text, cwd, self.pmap, refs)
        Path(mapped).write_text(out, encoding="utf-8-sig" if bom else "utf-8", newline="")
        self.texts[mapped] = out
        return refs


def build_capture(exported: Dict[str, Any], sample: List[Tuple[str, str]], scratch: str) -> Dict[str, Any]:
    """Turn UBT's exported action graph into a replayable capture under `scratch`."""
    setup, picked = select_actions(exported, sample)
    pmap = PathMap(scratch)
    mat = Materializer(pmap, (p for a in setup + picked for p in a.get("ProducedItems", [])))
    records = []
    digest = hashlib.sha256()
    for a in setup + picked:
        cwd = a["WorkingDirectory"]
        refs: List[Tuple[str, str]] = []
        args = rewrite_text(a["CommandArguments"], cwd, pmap, refs)
        mat.handle(refs, cwd)
        outputs = []
        for p in a.get("ProducedItems", []):
            mapped = pmap.map(ntpath.normpath(p))
            if mapped is None:
                raise QuickError(f"{a.get('StatusDescription')} writes outside the build folders: {p}")
            os.makedirs(ntpath.dirname(mapped), exist_ok=True)
            outputs.append(mapped)
        records.append({
            "id": a["Id"], "type": a["Type"], "desc": a.get("StatusDescription", ""),
            "source": a["Source"], "level": a["Level"], "exe": a["CommandPath"], "args": args,
            "cwd": cwd, "outputs": outputs,
        })
        if a["Source"] is not None:
            digest.update(f"{a['Source']}\0{a['CommandPath']}\0{args}\0".encode("utf-8"))
            for _full, mapped in refs:
                digest.update(mat.texts.get(mapped, "").encode("utf-8"))
    return {
        "format": CAPTURE_FORMAT,
        "setup": [r for r in records if r["source"] is None],
        "sample": [r for r in records if r["source"] is not None],
        "command_hash": digest.hexdigest()[:16],
        "files_copied": len(mat.texts),
    }


def unexpected_compilers(sample: List[Dict[str, Any]], expected: str) -> List[str]:
    """The programs the sample's actions run other than `expected`, compared as Windows paths."""
    want = ntpath.normcase(ntpath.normpath(expected))
    return sorted({a["exe"] for a in sample if ntpath.normcase(ntpath.normpath(a["exe"])) != want})


# --------------------------------------------------------------------------- CPU time (Windows)

def processor_cores() -> List[Tuple[int, int]]:
    """One (efficiency class, affinity mask) per physical core. On a hybrid CPU the performance
    cores have the highest class; elsewhere every core has the same one. Empty if unknown."""
    if os.name != "nt":
        return []
    import ctypes
    import struct
    from ctypes import wintypes
    k32 = ctypes.WinDLL("kernel32")
    size = wintypes.DWORD(0)
    k32.GetLogicalProcessorInformationEx(0, None, ctypes.byref(size))  # 0 = RelationProcessorCore
    buf = ctypes.create_string_buffer(size.value)
    if not size.value or not k32.GetLogicalProcessorInformationEx(0, buf, ctypes.byref(size)):
        return []
    cores = []
    pos = 0
    while pos < size.value:
        # SYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX holding a PROCESSOR_RELATIONSHIP: relationship,
        # size, flags, efficiency class, 20 reserved bytes, group count, then GROUP_AFFINITY[].
        _rel, length, _flags, eff = struct.unpack_from("<IIBB", buf, pos)
        mask, group = struct.unpack_from("<QH", buf, pos + 32)
        if group == 0:  # machines with more than 64 logical processors: first group only
            cores.append((eff, mask))
        pos += length
    return cores


def pick_cores(cores: List[Tuple[int, int]], performance_only: bool) -> Tuple[int, int]:
    """(job count, affinity mask). The job count is one per physical core, which is UBT's own
    limit. With performance_only, the efficiency cores of a hybrid CPU are left out: a compile
    costs about twice the CPU time there, so which file lands on which kind of core would
    otherwise decide the result. A mask of 0 means leave the affinity alone."""
    if not cores:
        return os.cpu_count() or 1, 0
    if performance_only:
        best = max(eff for eff, _ in cores)
        cores = [c for c in cores if c[0] == best]
    mask = 0
    for _eff, m in cores:
        mask |= m
    return len(cores), mask


def set_affinity(mask: int) -> bool:
    """Restrict this process, and so every compiler it starts, to the processors in mask."""
    if os.name != "nt" or not mask:
        return False
    import ctypes
    from ctypes import wintypes
    k32 = ctypes.WinDLL("kernel32")
    k32.GetCurrentProcess.restype = wintypes.HANDLE
    k32.SetProcessAffinityMask.argtypes = [wintypes.HANDLE, ctypes.c_size_t]
    return bool(k32.SetProcessAffinityMask(k32.GetCurrentProcess(), mask))


def _filetimes(call: Callable[..., int], *head: Any, count: int) -> Optional[List[float]]:
    import ctypes
    from ctypes import wintypes
    times = [wintypes.FILETIME() for _ in range(count)]
    if not call(*head, *[ctypes.byref(t) for t in times]):
        return None
    return [((t.dwHighDateTime << 32) | t.dwLowDateTime) / 1e7 for t in times]


CREATE_SUSPENDED = 0x4


def start_in_job(command: str, cwd: Optional[str], env: Dict[str, str],
                 output: int = subprocess.PIPE) -> Tuple["subprocess.Popen[Any]", Optional[int]]:
    """Start a process inside its own job object so the CPU time of the processes it starts is
    counted too. clang-cl compiles a PCH in a child process, and a wrapper may run the compiler.
    The process starts suspended and is resumed once it is in the job, so no child escapes.
    stdout and stderr both go to `output`."""
    err = subprocess.STDOUT if output == subprocess.PIPE else output
    if os.name != "nt":
        return subprocess.Popen(command, cwd=cwd, env=env, stdout=output, stderr=err), None
    import ctypes
    from ctypes import wintypes
    k32 = ctypes.WinDLL("kernel32")
    k32.CreateJobObjectW.restype = wintypes.HANDLE
    k32.CreateJobObjectW.argtypes = [ctypes.c_void_p, wintypes.LPCWSTR]
    k32.AssignProcessToJobObject.argtypes = [wintypes.HANDLE, wintypes.HANDLE]
    ntdll = ctypes.WinDLL("ntdll")
    ntdll.NtResumeProcess.argtypes = [wintypes.HANDLE]
    proc = subprocess.Popen(command, cwd=cwd, env=env, stdout=output, stderr=err,
                            creationflags=CREATE_SUSPENDED)
    handle = int(proc._handle)  # type: ignore[attr-defined]
    job = k32.CreateJobObjectW(None, None)
    if job and not k32.AssignProcessToJobObject(job, handle):
        close_job(job)
        job = None
    ntdll.NtResumeProcess(handle)
    return proc, job


def close_job(job: Optional[int]) -> None:
    if job is None:
        return
    import ctypes
    from ctypes import wintypes
    k32 = ctypes.WinDLL("kernel32")
    k32.CloseHandle.argtypes = [wintypes.HANDLE]
    k32.CloseHandle(job)


def job_cpu_seconds(job: Optional[int]) -> Optional[float]:
    """User + kernel CPU seconds of every process that ran in the job, then closes the job."""
    total = job_cpu_total(job)
    close_job(job)
    return total


def job_cpu_total(job: Optional[int]) -> Optional[float]:
    """User + kernel CPU seconds of every process that has run in the job so far."""
    if job is None:
        return None
    import ctypes
    from ctypes import wintypes

    class Accounting(ctypes.Structure):  # JOBOBJECT_BASIC_ACCOUNTING_INFORMATION
        _fields_ = [("user", ctypes.c_longlong), ("kernel", ctypes.c_longlong),
                    ("this_period_user", ctypes.c_longlong), ("this_period_kernel", ctypes.c_longlong),
                    ("page_faults", wintypes.DWORD), ("processes", wintypes.DWORD),
                    ("active", wintypes.DWORD), ("terminated", wintypes.DWORD)]

    k32 = ctypes.WinDLL("kernel32")
    k32.QueryInformationJobObject.argtypes = [wintypes.HANDLE, ctypes.c_int, ctypes.c_void_p,
                                              wintypes.DWORD, ctypes.c_void_p]
    info = Accounting()
    ok = k32.QueryInformationJobObject(job, 1, ctypes.byref(info), ctypes.sizeof(info), None)
    return (info.user + info.kernel) / 1e7 if ok else None


# --------------------------------------------------------------------------- compile server

Server = Tuple["subprocess.Popen[Any]", Optional[int]]


def _wait_until(done: Callable[[], bool], seconds: float) -> bool:
    deadline = time.monotonic() + seconds
    while not done():
        if time.monotonic() > deadline:
            return False
        time.sleep(0.1)
    return True


def _answers(command: List[str]) -> bool:
    return subprocess.run(command, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=30).returncode == 0


def start_server(run: List[str], ping: List[str], stop: List[str], env: Dict[str, str]) -> Server:
    """Start a compile server inside a job object of its own. The compilers it runs are its
    children, outside the job of the driver process started for each action, so their CPU time
    is read from this job instead. A server that is already running is stopped first: it would
    be outside the job and may not have this process's processor affinity."""
    if _answers(ping):
        subprocess.run(stop, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=30)
        if not _wait_until(lambda: not _answers(ping), 30):
            raise QuickError(f"a compile server is running and did not stop: {subprocess.list2cmdline(stop)}")
    proc, job = start_in_job(subprocess.list2cmdline(run), None, env, output=subprocess.DEVNULL)
    if not _wait_until(lambda: proc.poll() is not None or _answers(ping), 30) or proc.poll() is not None:
        proc.kill()
        close_job(job)
        raise QuickError(f"the compile server did not start: {subprocess.list2cmdline(run)}")
    return proc, job


def stop_server(server: Server, stop: List[str]) -> None:
    proc, job = server
    subprocess.run(stop, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=30)
    try:
        proc.wait(timeout=30)
    except subprocess.TimeoutExpired:
        proc.kill()
    close_job(job)


def machine_busy_seconds() -> Optional[float]:
    """CPU seconds the whole machine has spent not idle. The difference across a run includes
    work done outside the processes we started (a compile server, or background noise)."""
    if os.name != "nt":
        return None
    import ctypes
    from ctypes import wintypes
    k32 = ctypes.WinDLL("kernel32")
    k32.GetSystemTimes.argtypes = [ctypes.POINTER(wintypes.FILETIME)] * 3
    t = _filetimes(k32.GetSystemTimes, count=3)
    return None if t is None else t[1] - t[0] + t[2]  # kernel time includes idle time


# --------------------------------------------------------------------------- replay

def run_action(action: Dict[str, Any], env: Dict[str, str]) -> Dict[str, Any]:
    start = time.perf_counter()
    try:
        proc, job = start_in_job(f'"{action["exe"]}" {action["args"]}', action["cwd"], env)
    except OSError as exc:
        return {"exit_code": -1, "wall_s": 0.0, "cpu_s": None, "output": str(exc)}
    out, _ = proc.communicate()
    wall = time.perf_counter() - start
    return {"exit_code": proc.returncode, "wall_s": wall, "cpu_s": job_cpu_seconds(job),
            "output": out.decode("utf-8", errors="replace")}


def run_batch(actions: List[Dict[str, Any]], env: Dict[str, str], jobs: int,
              server: Optional[Server] = None) -> Dict[str, Any]:
    """Run actions `jobs` at a time, started in list order. Returns totals and per-action rows.
    With a compile server (from start_server), its CPU time during the batch is part of cpu_s."""
    busy0 = machine_busy_seconds()
    server0 = job_cpu_total(server[1]) if server else None
    start = time.perf_counter()
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        results = list(pool.map(lambda a: run_action(a, env), actions))
    wall = time.perf_counter() - start
    server1 = job_cpu_total(server[1]) if server else None
    busy1 = machine_busy_seconds()
    cpus = [r["cpu_s"] for r in results]
    server_cpu = None if server0 is None or server1 is None else server1 - server0
    if server:
        cpus.append(server_cpu)
    return {
        "wall_s": round(wall, 3),
        "cpu_s": None if any(c is None for c in cpus) else round(sum(cpus), 3),
        "server_cpu_s": None if server_cpu is None else round(server_cpu, 3),
        "machine_cpu_s": None if busy0 is None or busy1 is None else round(busy1 - busy0, 3),
        "actions": len(actions),
        "failed": sum(1 for r in results if r["exit_code"] != 0),
        "results": results,
    }


def run_setup(capture: Dict[str, Any], env: Dict[str, str], jobs: int,
              server: Optional[Server] = None) -> Dict[str, Any]:
    """Build what the sample depends on, one dependency level at a time."""
    total: Dict[str, Any] = {"wall_s": 0.0, "cpu_s": 0.0, "machine_cpu_s": 0.0, "actions": 0,
                             "failed": 0, "results": [], "ran": []}
    levels = sorted({a["level"] for a in capture["setup"]})
    for level in levels:
        batch = [a for a in capture["setup"] if a["level"] == level]
        res = run_batch(batch, env, jobs, server)
        for key in ("wall_s", "cpu_s", "machine_cpu_s"):
            total[key] = None if total[key] is None or res[key] is None else round(total[key] + res[key], 3)
        total["actions"] += res["actions"]
        total["failed"] += res["failed"]
        total["results"] += res["results"]
        total["ran"] += batch
        if res["failed"]:
            break
    return total


def delete_outputs(actions: Iterable[Dict[str, Any]]) -> None:
    for a in actions:
        for out in a["outputs"]:
            try:
                os.remove(out)
            except FileNotFoundError:
                pass


def write_action_rows(dest: Path, actions: List[Dict[str, Any]], results: List[Dict[str, Any]]) -> None:
    """actions.csv, plus the compiler output of every action that failed."""
    dest.mkdir(parents=True, exist_ok=True)
    with open(dest / "actions.csv", "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["action", "exit_code", "wall_s", "cpu_s"])
        for a, r in zip(actions, results):
            w.writerow([a["source"] or a["desc"], r["exit_code"], f"{r['wall_s']:.3f}",
                        "" if r["cpu_s"] is None else f"{r['cpu_s']:.3f}"])
    for i, (a, r) in enumerate(zip(actions, results)):
        if r["exit_code"] != 0:
            (dest / f"failed-{i:03d}.log").write_text(
                f"{a['source'] or a['desc']}\n\"{a['exe']}\" {a['args']}\nexit code {r['exit_code']}\n\n{r['output']}",
                encoding="utf-8")


# --------------------------------------------------------------------------- statistics

def spread(values: List[float]) -> Dict[str, Any]:
    """Mean and run-to-run variation of one measurement. cv_pct is the standard deviation as a
    percentage of the mean; range_pct is (max - min) / mean."""
    n = len(values)
    if n == 0:
        return {"n": 0}
    mean = statistics.fmean(values)
    sd = statistics.stdev(values) if n > 1 else 0.0
    return {
        "n": n, "mean": round(mean, 3), "min": round(min(values), 3), "max": round(max(values), 3),
        "stdev": round(sd, 3),
        "cv_pct": round(100 * sd / mean, 2) if mean else 0.0,
        "range_pct": round(100 * (max(values) - min(values)) / mean, 2) if mean else 0.0,
    }


def mark_noisy(rows: List[Dict[str, Any]], extra_cores: float) -> None:
    """Set other_cores and noisy on every row. other_cores is how many cores' worth of work the
    machine did outside the compilers we started: its normal background, a compile server, or
    someone else's build. A measured repetition is noisy when that is more than extra_cores above
    the quietest repetition of the same toolchain, which means something else was competing."""
    for r in rows:
        known = r.get("machine_cpu_s") is not None and r.get("cpu_s") is not None and r.get("wall_s")
        r["other_cores"] = round((r["machine_cpu_s"] - r["cpu_s"]) / r["wall_s"], 2) if known else None
        r["noisy"] = False
    for tc in dict.fromkeys(r["toolchain"] for r in rows):
        reps = [r for r in rows if r["toolchain"] == tc and r["kind"] == "measured" and r["other_cores"] is not None]
        if reps:
            floor = min(r["other_cores"] for r in reps)
            for r in reps:
                r["noisy"] = r["other_cores"] > floor + extra_cores


def summarize(rows: List[Dict[str, Any]]) -> Dict[str, Dict[str, Any]]:
    """Per toolchain statistics over the measured repetitions that succeeded and were not noisy."""
    out: Dict[str, Dict[str, Any]] = {}
    for tc in dict.fromkeys(r["toolchain"] for r in rows):
        good = [r for r in rows if r["toolchain"] == tc and r["kind"] == "measured" and r["exit_code"] == 0]
        quiet = [r for r in good if not r.get("noisy")]
        stats: Dict[str, Any] = {"reps": len(quiet), "noisy": len(good) - len(quiet)}
        for field in ("wall_s", "cpu_s", "machine_cpu_s"):
            vals = [r[field] for r in quiet if r.get(field) is not None]
            if vals:
                stats[field] = spread(vals)
        out[tc] = stats
    return out


def summary_markdown(title: str, info: Dict[str, Any], rows: List[Dict[str, Any]],
                     stats: Dict[str, Dict[str, Any]]) -> str:
    lines = [f"# {title}", "",
             f"{info['actions']} compile actions, {info['jobs']} at a time"
             + (f" on processors {info['affinity']}" if info.get("affinity", "0x0") != "0x0" else "")
             + f", sample `{info['sample_hash']}`.",
             "", "| toolchain | reps | noisy reps left out | wall s (mean) | wall cv % | wall range % | CPU s (mean) | CPU cv % | CPU range % | commands |",
             "|---|---|---|---|---|---|---|---|---|---|"]
    for tc, s in stats.items():
        w, c = s.get("wall_s", {}), s.get("cpu_s", {})
        lines.append("| " + " | ".join(str(x) for x in (
            tc, s["reps"], s.get("noisy", 0), w.get("mean", ""), w.get("cv_pct", ""), w.get("range_pct", ""),
            c.get("mean", ""), c.get("cv_pct", ""), c.get("range_pct", ""),
            f"`{info['command_hashes'].get(tc, '')}`")) + " |")
    lines += ["", "| toolchain | step | rep | exit | wall s | CPU s | machine CPU s | other cores | noisy | actions | failed |",
              "|---|---|---|---|---|---|---|---|---|---|---|"]
    for r in rows:
        r = {**r, "noisy_mark": "yes" if r.get("noisy") else ""}
        lines.append("| " + " | ".join("" if r.get(k) is None else str(r.get(k)) for k in (
            "toolchain", "kind", "rep", "exit_code", "wall_s", "cpu_s", "machine_cpu_s", "other_cores", "noisy_mark",
            "actions", "failed")) + " |")
    return "\n".join(lines) + "\n"
