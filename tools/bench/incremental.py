r"""Incremental rounds of the full build (full_build.py build --incremental), by content.

A round after a frontend change used to run every action again. Most of that work gives the
same bytes as the round before: a fix changes some modules, and a link whose objects did not
change makes the same DLL. This skips that work without ever trusting a file it has not checked:

- Our frontend runs on every file, every round. Failures and incomplete modules are always seen.
- The LLVM step of a compile is skipped only when its module (.ll) is byte for byte the one the
  last successful LLVM step read, with the same command and the same clang executable, and the
  object it made is still there with the same content. LLVM is deterministic (with
  -mno-incremental-linker-compatible, full_build.BACKEND_FLAGS), so it would make that object again.
- A link is skipped only when every input (its response file and every file it names, the items UBT
  lists, libraries found on /LIBPATH) has the content it had at its last successful run, with the
  same command, and its outputs are the ones that run made. Before the round, every link's
  outputs are moved aside; the link's own step (`link-step`, run by ucc-build in the link's place)
  puts them back only after that check. So a link that never runs (an object it needs failed)
  leaves no DLL from an earlier round behind.
- Every other action that runs has its outputs deleted first, so a compile that fails cannot
  leave last round's object for a link to pick up.

In COFF objects the header's time stamp is left out of the hash (clang-cl's PCH objects have one;
the linker does not read it). Everything else is compared whole: a difference that does not
matter costs a rerun, never a wrong skip.

State lives in <work>/incremental: objects.json (each object's last LLVM step), links/ (each link's
last successful run), stash/ (outputs moved aside during a round), round/ (what each link did).
"""
from __future__ import annotations

import hashlib
import json
import ntpath
import os
import shutil
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from typing import Any, Dict, Iterable, List, Optional

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "pp"))
import clang_args  # noqa: E402

COFF_MACHINES = {0x8664, 0x14C, 0xAA64}
# Options whose value is something the link writes, not reads.
LINK_OUTPUT_OPTIONS = ("/out:", "/implib:", "/pdb:", "/map:", "/pgd:", "/ilk:", "/pdbaltpath:", "/manifestfile:",
                       "/pdbstripped:", "/lldmap:", "-out:", "-implib:", "-pdb:", "-map:")


def content_hash(path: str) -> Optional[str]:
    """sha256 of the file, or None if it is not there. For a COFF object (.obj), the header's time
    stamp counts as 0 (regular and /bigobj headers)."""
    try:
        f = open(path, "rb")
    except OSError:
        return None
    h = hashlib.sha256()
    with f:
        head = f.read(1 << 20)
        if path.lower().endswith(".obj") and len(head) >= 12:
            machine = int.from_bytes(head[0:2], "little")
            if machine in COFF_MACHINES:
                head = head[:4] + b"\0\0\0\0" + head[8:]
            elif head[0:4] == b"\0\0\xff\xff" and int.from_bytes(head[6:8], "little") in COFF_MACHINES:
                head = head[:8] + b"\0\0\0\0" + head[12:]
        h.update(head)
        while True:
            block = f.read(1 << 20)
            if not block:
                break
            h.update(block)
    return h.hexdigest()


def hash_many(paths: Iterable[str]) -> Dict[str, Optional[str]]:
    paths = sorted(set(paths))
    with ThreadPoolExecutor(max_workers=min(32, (os.cpu_count() or 4) * 2)) as pool:
        return dict(zip(paths, pool.map(content_hash, paths)))


def key_name(output: str) -> str:
    return hashlib.sha1(os.path.normcase(os.path.abspath(output)).encode("utf-8")).hexdigest()


def command_line(a: Dict[str, Any]) -> str:
    return subprocess.list2cmdline([a["CommandPath"]]) + " " + a.get("CommandArguments", "")


def remove(path: str) -> None:
    try:
        os.remove(path)
    except FileNotFoundError:
        pass


def link_inputs(a: Dict[str, Any]) -> List[str]:
    """Every file the link reads that exists now: UBT's PrerequisiteItems, its response files, and
    each argument that names a file (after an option's colon too), bare .lib names looked up on
    /LIBPATH as the linker would. Outputs are left out."""
    cwd = a.get("WorkingDirectory") or "."
    found = set()

    def add(p: str) -> bool:
        full = p if os.path.isabs(p) else os.path.join(cwd, p)
        if os.path.isfile(full):
            found.add(os.path.normpath(full))
            return True
        return False

    for item in a.get("PrerequisiteItems", []):
        add(item)
    raw = clang_args.split_command_line(a.get("CommandArguments", ""))
    for arg in raw:
        if arg.startswith("@"):
            add(arg[1:])
    args = clang_args.expand_response_files(raw, cwd)
    libpaths = [arg.split(":", 1)[1] for arg in args if arg.lower().startswith(("/libpath:", "-libpath:"))]
    for arg in args:
        low = arg.lower()
        if low.startswith(LINK_OUTPUT_OPTIONS):
            continue
        if arg.startswith(("/", "-")) and ":" in arg[1:]:
            value = arg.split(":", 1)[1]
            if value and not low.startswith(("/libpath:", "-libpath:")):
                add(value)
            continue
        if arg.startswith(("/", "-")) and not os.path.isabs(arg):
            continue
        if not add(arg) and low.endswith(".lib") and not os.path.isabs(arg):
            for d in libpaths:
                if add(os.path.join(d, arg)):
                    break
    return sorted(found)


class Prepared:
    def __init__(self) -> None:
        self.actions: List[Dict[str, Any]] = []
        self.backend_skipped: List[str] = []
        self.backend_run: Dict[int, Dict[str, Any]] = {}  # action id: {"object", "key"}
        self.links: int = 0


def file_id(path: str) -> Optional[str]:
    """The clang executable's identity, for the LLVM step's key."""
    return content_hash(path)


def is_coff_object(path: str) -> bool:
    """Whether `path` begins as an x64 COFF object does: a plain header (machine 0x8664) or a
    /bigobj one (0x0000, 0xFFFF, then the machine)."""
    try:
        with open(path, "rb") as f:
            head = f.read(8)
    except OSError:
        return False
    if len(head) < 8:
        return False
    if head[0:2] == bytes.fromhex("6486"):
        return True
    return head[0:4] == bytes.fromhex("0000ffff") and head[6:8] == bytes.fromhex("6486")


def prepare(actions: List[Dict[str, Any]], backends: Dict[int, Dict[str, Any]], work: Path, script: str) -> Prepared:
    """The round's plan from the full plan. `backends`: the LLVM step of each of our compiles that
    goes ahead (action id: {"object", "ll"}). Skips the LLVM steps whose result is known, deletes
    the outputs of everything else that runs, and puts every link behind link-step."""
    state = work / "incremental"
    for d in ("stash", "round"):
        shutil.rmtree(state / d, ignore_errors=True)
        (state / d).mkdir(parents=True, exist_ok=True)
    (state / "links").mkdir(parents=True, exist_ok=True)
    objects_path = state / "objects.json"
    objects = json.loads(objects_path.read_text(encoding="utf-8")) if objects_path.exists() else {}
    by_id = {a["Id"]: a for a in actions}

    lls = hash_many(b["ll"] for b in backends.values())
    clang_ids = {}
    keys = {}
    candidates = []
    for id_, b in backends.items():
        a = by_id[id_]
        exe = a["CommandPath"]
        if exe not in clang_ids:
            clang_ids[exe] = file_id(exe)
        ll_hash = lls.get(b["ll"])
        key = None if ll_hash is None or clang_ids[exe] is None else {"ll": ll_hash, "command": command_line(a), "clang": clang_ids[exe]}
        keys[id_] = key
        old = objects.get(key_name(b["object"]))
        if key is not None and old is not None and old.get("key") == key:
            candidates.append(id_)
    objs_now = hash_many(backends[i]["object"] for i in candidates)
    skip = set()
    for id_ in candidates:
        obj = backends[id_]["object"]
        # (Only an object that is whole: a stopped build left 14 half-written objects that were
        # linked, "unknown file type", on a Ryzen 9 5900X desktop (12 cores, 64 GB), 2026-12-13.)
        if objs_now.get(obj) is not None and objs_now[obj] == objects[key_name(obj)].get("object") and is_coff_object(obj):
            skip.add(id_)

    out = Prepared()
    for a in actions:
        if a["Id"] in skip:
            out.backend_skipped.append(backends[a["Id"]]["object"])
            continue
        a = dict(a, PrerequisiteActions=[p for p in a.get("PrerequisiteActions", []) if p not in skip])
        if a["Id"] in backends:
            out.backend_run[a["Id"]] = {"object": backends[a["Id"]]["object"], "key": keys[a["Id"]]}
        if a.get("Type") == "Link" and a.get("ProducedItems"):
            name = key_name(a["ProducedItems"][0])
            stash = state / "stash" / name
            stash.mkdir()
            moved = []
            for i, p in enumerate(a["ProducedItems"]):
                if os.path.isfile(p):
                    shutil.move(p, stash / str(i))
                    moved.append(i)
            spec = {"command_path": a["CommandPath"], "command_arguments": a.get("CommandArguments", ""),
                    "cwd": a.get("WorkingDirectory") or ".", "produced": a["ProducedItems"],
                    "prerequisite_items": a.get("PrerequisiteItems", []), "stashed": moved}
            (state / "links" / f"{name}.spec.json").write_text(json.dumps(spec), encoding="utf-8")
            a["CommandPath"] = sys.executable
            a["CommandArguments"] = subprocess.list2cmdline([script, "--work", str(work), "link-step", name])
            out.links += 1
        else:
            for p in a.get("ProducedItems", []):
                remove(p)
        out.actions.append(a)
    return out


def finish(prepared: Prepared, report: Optional[Dict[str, Any]], work: Path) -> Dict[str, Any]:
    """Records the LLVM steps that succeeded this round and says what was skipped."""
    state = work / "incremental"
    objects_path = state / "objects.json"
    objects = json.loads(objects_path.read_text(encoding="utf-8")) if objects_path.exists() else {}
    ok_ids = set()
    if report is not None:
        ok_ids = {a["id"] for a in report.get("action_list", []) if a.get("state") == "ok" and a.get("exit_code", 0) == 0}
    ran = prepared.backend_run
    made = hash_many(r["object"] for i, r in ran.items() if i in ok_ids)
    for id_, r in ran.items():
        name = key_name(r["object"])
        if id_ in ok_ids and r["key"] is not None and made.get(r["object"]) is not None:
            objects[name] = {"key": r["key"], "object": made[r["object"]]}
        else:
            objects.pop(name, None)
    objects_path.write_text(json.dumps(objects), encoding="utf-8")
    did = [p.read_text(encoding="utf-8").strip() for p in (state / "round").iterdir()]
    return {"backend_skipped": len(prepared.backend_skipped), "backend_run": len(ran),
            "links_skipped": did.count("skipped"), "links_run": did.count("ran"), "links_failed": did.count("failed"),
            "links_not_started": prepared.links - len(did)}


def run_command(command_path: str, command_arguments: str, cwd: str) -> int:
    if os.name == "nt":
        return subprocess.run(subprocess.list2cmdline([command_path]) + " " + command_arguments, cwd=cwd).returncode
    return subprocess.run([command_path, *clang_args.split_command_line(command_arguments)], cwd=cwd).returncode


def link_step(work: Path, name: str) -> int:
    """In a link's place: puts back its outputs from the last round if nothing it reads changed,
    otherwise runs it (and records it if it succeeds)."""
    state = work / "incremental"
    spec = json.loads((state / "links" / f"{name}.spec.json").read_text(encoding="utf-8"))
    record_path = state / "links" / f"{name}.json"
    stash = state / "stash" / name
    action = {"CommandArguments": spec["command_arguments"], "WorkingDirectory": spec["cwd"],
              "PrerequisiteItems": spec["prerequisite_items"]}
    command = subprocess.list2cmdline([spec["command_path"]]) + " " + spec["command_arguments"]
    inputs = hash_many(link_inputs(action))
    exe = spec["command_path"] if os.path.isabs(spec["command_path"]) else shutil.which(spec["command_path"])
    linker = content_hash(exe) if exe else None
    record = json.loads(record_path.read_text(encoding="utf-8")) if record_path.exists() else None
    produced = spec["produced"]
    if (record is not None and linker is not None and record.get("command") == command and record.get("linker") == linker
            and record.get("inputs") == inputs and sorted(spec["stashed"]) == list(range(len(produced)))):
        stashed = {i: content_hash(str(stash / str(i))) for i in range(len(produced))}
        if [stashed[i] for i in range(len(produced))] == record.get("outputs"):
            for i, p in enumerate(produced):
                shutil.move(str(stash / str(i)), p)
            (state / "round" / name).write_text("skipped", encoding="utf-8")
            print(f"up to date (inputs unchanged): {ntpath.basename(produced[0])}")
            return 0
    shutil.rmtree(stash, ignore_errors=True)
    record_path.unlink(missing_ok=True)
    code = run_command(spec["command_path"], spec["command_arguments"], spec["cwd"])
    outputs = [content_hash(p) for p in produced]
    if code == 0 and linker is not None and all(o is not None for o in outputs):
        record_path.write_text(json.dumps({"command": command, "linker": linker, "inputs": inputs, "outputs": outputs}), encoding="utf-8")
        (state / "round" / name).write_text("ran", encoding="utf-8")
    else:
        (state / "round" / name).write_text("failed", encoding="utf-8")
    return code
