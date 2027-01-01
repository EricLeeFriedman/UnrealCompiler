#!/usr/bin/env python3
r"""The whole editor build with our frontend in place of clang-cl, linked, then run. Windows.

The end-to-end proof that the frontend works: every C++ file of a known-good build is compiled
by our frontend and LLVM, every module is linked with the build's own lld-link commands, and the
editor that comes out starts and runs tests.

  plan   From UBT's actions for the build (tools/sema/compile_suite.py export writes them: the non-unity
         BlankCpp editor build, clang-cl), a plan for jcc-build: each clang-cl compile of a .cpp
         or .c file becomes two actions, our frontend (jcc-frontend --ir, from a job file written as
         compile_suite.py jobs writes them) and LLVM (clang -c on the module, at the build's own
         optimisation level), writing the object UBT expects where it expects it. Everything else
         runs as UBT wrote it: the precompiled headers (their objects hold what the prefix
         exports), resources and every link. plan.json, and plan-summary.json with how many
         compiles are ours.
  build  jcc-build runs the plan. The engine's binaries are overwritten, as a build would. Writes
         build.json: jcc-build's exit code, the time, and the first error lines.
  check  Runs the editor that was built: it starts with no window and quits
         (-nullrhi -unattended -ExecCmds=QUIT_EDITOR: the editor has no "Quit" command, only
         UGameEngine does), then runs the automation tests named by --tests
         (default "System.Core"), each with a time limit. check.json.

    python tools/bench/full_build.py plan  [--work bench-results/full-build] [--share-inline] [--pch] [--stub-pch]
    python tools/bench/full_build.py build [--jobs N] [--fallback] [--incremental]
    python tools/bench/full_build.py check [--tests System.Core]

--share-inline (plan; off by default, being measured): each DLL or EXE compiles its shared inline
functions once. A share action per link, after its modules' frontends and before their LLVM steps,
picks one module to own each inline function more than one of them defines; the others keep it
only to inline it (share_inline.py). Modules of static libraries or of more than one link are left
as they are, and so are links with fewer than --share-min-modules of ours (default
SHARE_MIN_MODULES): there the owners' copies cost more than the others save.

--share-profile (plan; implies --share-inline): in each link, a fixed tenth of the modules (the
wave, share_inline.in_wave) go first and record what LLVM inlines (llvm_step.py); then a second
share action writes the link's profile (work/share/<link>.profile.json) and the other modules
only declare, outside its owner, each shared function the wave never inlined, so they neither
optimize nor generate it. A clean build needs no profile from an earlier one. A build that finds
the profile skips the wave and declares in every module. A profile only ever costs inlining when
stale, never a link (the owner defines every function); delete the profiles to make them again.
Under --incremental a link without a profile has no wave (its modules are compared first).

--pch (plan; off by default, being measured): the frontends start from shared images of their
PCH headers, as clang-cl's start from UBT's PCHs. Compiles whose first forced include (the PCH
header), predefined macros, packing, date and time match share an image key (as MSVC's /Yu checks
a PCH); for each key with at least PCH_MIN_JOBS of them, an image action (jcc-frontend --pch-out
--prefix-includes 1, from the key's first job) runs after that job's prerequisites, and those
frontends wait on it and read it (--pch). The rest of each compile's forced includes (its module's
Definitions.h) is read after the image, with the compile's own include directories. Images are
about 350 MB each, in pch/.

--stub-pch (plan; off by default, being measured): an empty object stands in for each PCH's
(pch_stub.py), in place of clang-cl's /Yc compile, and no .pch is made. Our compiles never read a
.pch, and what the PCH's object gives a link (the dllexport inline functions a /Yu compile leaves
to it) our objects of the same module define themselves: they are compiled without one. The plan
checks the PCH's object from an earlier build (or what it recorded of it, work/pch-stub/): it
fails if that object defines a symbol outside a COMDAT, or exports one where no compile of ours is
in the link; the stub action fails, before the link, if no module of ours in the link defines an
export. A create is kept where a compile that stays clang-cl waits on it (it may read the .pch),
and where there is no earlier object to check. The stub deletes the old .pch: clang-cl uses a
forced include's .pch when one is beside it, and a compile that goes back to clang-cl
(--fallback) must read the header itself.

--incremental, for rounds after a frontend change: the frontend still runs on every file, but the
LLVM step and the links run only where their inputs differ, byte for byte, from their last
successful run (incremental.py; docs/full-build.md).

A failed compile of ours leaves its object missing, so the links that need it are skipped:
build.json has the first error lines, build.log all of them. --fallback compiles a file with clang-cl
where our module is incomplete (has "; not generated" lines), so that the rest can still be
linked and run; it prints how many.

Rules for every UBT command (docs/setup.md section 5): no remote execution or caches, so nothing
leaves this machine (compile_suite.py export already runs UBT so).
"""
from __future__ import annotations

import argparse
import json
import ntpath
import os
import struct
import subprocess
import sys
import time
from pathlib import Path
from typing import Any, Dict, List, Optional

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
sys.path.insert(0, str(REPO / "tools" / "sema"))
sys.path.insert(0, str(REPO / "tools" / "pp"))
import clang_args  # noqa: E402
import compile_suite  # noqa: E402
import coff  # noqa: E402
import incremental  # noqa: E402
import share_inline  # noqa: E402

# How LLVM makes the object from our module (with section_flags, what the compile's /Gy and /Gw ask).
# -mno-incremental-linker-compatible leaves the COFF header's time stamp 0, so the same module
# always makes the same bytes (with it, 40 of 40 editor objects made twice were identical; without
# it, the stamp was their only difference). --incremental relies on that.
BACKEND_FLAGS = ["--target=x86_64-pc-windows-msvc", "-msse4.2", "-w", "-O2", "-mno-incremental-linker-compatible"]


# /arch levels as the processor clang-cl takes each for.
ARCH_CPUS = {"avx": "-march=sandybridge", "avx2": "-march=haswell", "avx512": "-march=skylake-avx512"}


def instruction_set_flags(args: List[str]) -> List[str]:
    """The instruction sets a compile asks for, for its LLVM step, as the shim's route passes them
    (src/server/cc_compile.cpp): its -m flags (UBT's -mwaitpkg, without which LLVM cannot select
    the tpause of WindowsPlatformMisc.cpp's _tpause) and /arch. Not what -Xclang or -mllvm pass on."""
    out: List[str] = []
    for i, arg in enumerate(args):
        if i and args[i - 1] in ("-Xclang", "-mllvm"):
            continue
        flag = None
        if arg.startswith("-m") and arg != "-mllvm":
            flag = arg
        elif arg[:1] in ("/", "-") and arg[1:6].lower() == "arch:":
            flag = ARCH_CPUS.get(arg[6:].lower())
        if flag and flag not in BACKEND_FLAGS and flag not in out:
            out.append(flag)
    return out


def section_flags(args: List[str]) -> List[str]:
    """The LLVM step's flags for /Gy and /Gw, as the shim's route reads them (src/server/cc_args.cpp):
    /O1 and /O2 have /Gy in them, /Od takes that back, and /Gy- takes it away."""
    small_or_fast = data = False
    functions = None
    for arg in args:
        if arg[:1] not in ("/", "-"):
            continue
        flag = arg[1:]
        if flag == "Od":
            small_or_fast = False
        elif flag in ("O1", "O2"):
            small_or_fast = True
        elif flag in ("Gy", "Gy-"):
            functions = flag == "Gy"
        elif flag in ("Gw", "Gw-"):
            data = flag == "Gw"
    out = ["-ffunction-sections"] if (small_or_fast if functions is None else functions) else []
    return out + (["-fdata-sections"] if data else [])


def is_our_compile(a: Dict[str, Any]) -> bool:
    """A clang-cl compile of one C++ or C file into an object, not a precompiled header's (/Yc)."""
    if a.get("Type") != "Compile" or "clang-cl" not in ntpath.basename(a.get("CommandPath", "")).lower():
        return False
    produced = a.get("ProducedItems", [])
    if not produced or not produced[0].lower().endswith(compile_suite.OUR_OBJECTS):
        return False
    flat = clang_args.flatten(a["CommandArguments"], a["WorkingDirectory"])
    return not any(arg.startswith(("/Yc", "-Yc")) for arg in flat)


def compile_arguments(a: Dict[str, Any]) -> List[str]:
    """A compile's arguments, response files read (UBT's ResponseFileContents, where it gave them)."""
    lines = a.get("ResponseFileContents")
    if lines:
        return ([arg for arg in clang_args.split_command_line(a.get("CommandArguments", "")) if not arg.startswith("@")]
                + [arg for line in lines for arg in clang_args.split_command_line(line)])
    try:
        return clang_args.expand_response_files(clang_args.split_command_line(a.get("CommandArguments", "")), a.get("WorkingDirectory") or "")
    except OSError:
        return []


def is_clang_cl_compile(a: Dict[str, Any]) -> bool:
    return a.get("Type") == "Compile" and "clang-cl" in ntpath.basename(a.get("CommandPath", "")).lower()


def is_pch_create(a: Dict[str, Any]) -> bool:
    """A clang-cl /Yc compile: a PCH and the object that goes with it."""
    return is_clang_cl_compile(a) and any(arg.startswith(("/Yc", "-Yc")) for arg in compile_arguments(a))


def norm_path(path: str, cwd: str = "") -> str:
    return ntpath.normcase(ntpath.normpath(ntpath.join(cwd, path)))


def link_objects(a: Dict[str, Any]) -> set:
    """The object files a link reads: its prerequisite items and the arguments of its response
    file (UBT's ResponseFileContents, or else the file itself), normalized."""
    cwd = a.get("WorkingDirectory") or ""
    lines = a.get("ResponseFileContents")
    if lines:
        args = [arg for line in lines for arg in clang_args.split_command_line(line)]
    else:
        try:
            args = clang_args.expand_response_files(clang_args.split_command_line(a.get("CommandArguments", "")), cwd)
        except OSError:
            args = []
    return {norm_path(item, cwd) for item in [*a.get("PrerequisiteItems", []), *args] if item.lower().endswith(".obj")}


# The fewest modules of ours a link shares inline functions among. An owner keeps its copy of each
# function it owns even where every call to it was inlined, which the others' savings only pay for
# in a bigger link. LLVM CPU on the cloud unity sample (2026-12-14, best of 2): 2 modules +0.4% to
# +3.3%, 3 modules +2.4%, 4 -4.5%, 6 -6.5%, 12 -8.2%.
SHARE_MIN_MODULES = 4


def share_groups(actions: List[Dict[str, Any]], ours: List[Dict[str, Any]], min_modules: int = SHARE_MIN_MODULES) -> List[Dict[str, Any]]:
    """For --share-inline: each DLL or EXE link's modules of ours that only it reads. A module
    also in a static library, or in another link, is left out: a library's object is only linked
    where something else needs it, so it cannot be the one that keeps a function. (A link that
    makes a DLL's import library from its objects, with an .exp, only reads their exports.)"""
    by_object = {norm_path(o["object"], o["original"].get("WorkingDirectory") or ""): o for o in ours}
    links_of: Dict[str, int] = {}
    finals = []
    for a in actions:
        if a.get("Type") != "Link":
            continue
        produced = [p.lower() for p in a.get("ProducedItems", [])]
        final = any(p.endswith((".dll", ".exe")) for p in produced)
        # (Nor does UBA's import-library step, "UbaObjTool.exe /LIB ... /DEF", which lists only
        # the .lib it makes: in a unity build, counting it left every module out.)
        import_library = "/DEF" in a.get("ResponseFileContents", []) or "ubaobjtool" in a.get("CommandPath", "").lower()
        if not final and (import_library or any(p.endswith(".exp") for p in produced)):
            continue
        objects = link_objects(a)
        for o in objects:
            links_of[o] = links_of.get(o, 0) + 1
        if final:
            finals.append((a, objects))
    groups = []
    for a, objects in finals:
        members = [by_object[o] for o in sorted(objects) if o in by_object and links_of[o] == 1]
        if len(members) >= max(2, min_modules):
            groups.append({"link": a["Id"], "name": ntpath.basename(a["ProducedItems"][0]), "modules": [m["name"] for m in members]})
    return groups


# A key's image is made when at least this many compiles share it: making one costs about as
# much as two compiles' headers.
PCH_MIN_JOBS = 8


def image_key(job_file: Path) -> Any:
    """What a shared image depends on (src/parse/pch.h pch_key with prefix_includes 1): the
    working directory, the predefines, the date and time, the packing and the first forced
    include. None for a job with no forced include."""
    fields: Dict[str, str] = {}
    first = None
    for line in job_file.read_text(encoding="utf-8").splitlines():
        name, _, value = line.partition(" ")
        if name == "FI" and first is None:
            first = value
        elif name in ("cwd", "predefines", "pack", "date", "time"):
            fields[name] = value
    if first is None:
        return None
    return (fields.get("cwd"), fields.get("predefines"), fields.get("pack"), fields.get("date"), fields.get("time"), first)


def plan_images(out: List[Dict[str, Any]], ours: List[Dict[str, Any]], work: Path, jcc_frontend: str, next_id: int) -> List[Dict[str, Any]]:
    """For --pch: an image action per key that at least PCH_MIN_JOBS of our compiles share, made
    from the key's first job after that job's prerequisites; those compiles' frontends wait on it
    and read it."""
    by_id = {a["Id"]: a for a in out}
    keys: Dict[Any, List[Dict[str, Any]]] = {}
    for o in ours:
        key = image_key(work / "jobs" / f"{o['name']}.job")
        if key is not None:
            keys.setdefault(key, []).append(o)
    (work / "pch").mkdir(parents=True, exist_ok=True)
    images = []
    for members in keys.values():
        if len(members) < PCH_MIN_JOBS:
            continue
        first = members[0]
        image = work / "pch" / f"{first['name']}.pch"
        listing = work / "pch" / f"{first['name']}.txt"
        listing.write_text(f"{work / 'jobs' / (first['name'] + '.job')}\t{work / 'pch' / first['name']}\n", encoding="utf-8", newline="\n")
        front = by_id[first["frontend"]]
        out.append({"Id": next_id, "Type": "PchImage", "CommandPath": jcc_frontend,
                    "CommandArguments": subprocess.list2cmdline(["--jobs", str(listing), "--pch-out", str(image), "--prefix-includes", "1"]),
                    "WorkingDirectory": front.get("WorkingDirectory", str(work)), "PrerequisiteActions": list(front.get("PrerequisiteActions", [])),
                    "PrerequisiteItems": list(front.get("PrerequisiteItems", [])), "ProducedItems": [str(image)],
                    "StatusDescription": f"{first['name']} (PCH image for {len(members)})"})
        for m in members:
            a = by_id[m["frontend"]]
            a["CommandArguments"] += " " + subprocess.list2cmdline(["--pch", str(image)])
            a["PrerequisiteActions"] = [*a.get("PrerequisiteActions", []), next_id]
            a["PrerequisiteItems"] = [*a.get("PrerequisiteItems", []), str(image)]
        images.append({"action": next_id, "image": str(image), "jobs": len(members)})
        next_id += 1
    return images


class PlanError(Exception):
    pass


def on_disk(path: str, cwd: str) -> str:
    """An action's path as this machine opens it (relative to the action's folder, on Windows)."""
    return ntpath.join(cwd, path) if os.name == "nt" else path


def pch_object_record(obj: str, cache: Dict[str, Any]) -> Optional[Dict[str, Any]]:
    """What a PCH's object from an earlier build holds that a stub would drop: its definitions
    outside a COMDAT ("strong") and its exports. Read from the object, or, where the object is a
    stub, from what was recorded when it was last read (`cache`). None when neither is there."""
    key = norm_path(obj)
    try:
        data = Path(obj).read_bytes()
    except OSError:
        return cache.get(key)
    if coff.is_empty(data):
        return cache.get(key)
    try:
        parsed = coff.read(data)
    except (ValueError, struct.error, IndexError):
        return None
    record = {"strong": sorted(n for n, comdat in coff.definitions(parsed).items() if not comdat), "exports": sorted(set(coff.exports(data, parsed)))}
    cache[key] = record
    return record


def stub_pchs(out: List[Dict[str, Any]], ours: List[Dict[str, Any]], work: Path) -> List[Dict[str, Any]]:
    """For --stub-pch: each PCH create that can go becomes a stub action (pch_stub.py) with the
    create's Id, which the links wait on as before; our actions stop waiting on it. Raises
    PlanError where the PCH's object from an earlier build has what a stub would lose."""
    our_ids = {o["frontend"] for o in ours} | {o["backend"] for o in ours}
    creates = {a["Id"]: a for a in out if a["Id"] not in our_ids and is_pch_create(a)}
    # A create stays where a compile that stays clang-cl waits on it (and so on up a chain of PCHs).
    stub = set(creates)
    changed = True
    while changed:
        changed = False
        for a in out:
            if a["Id"] in our_ids or a["Id"] in stub or not is_clang_cl_compile(a):
                continue
            for p in a.get("PrerequisiteActions", []):
                if p in stub:
                    stub.discard(p)
                    changed = True
    folder = work / "pch-stub"
    folder.mkdir(parents=True, exist_ok=True)
    cache_path = folder / "objects.json"
    cache = json.loads(cache_path.read_text(encoding="utf-8")) if cache_path.exists() else {}
    links = [(a, link_objects(a)) for a in out if a.get("Type") == "Link"]
    by_object = {norm_path(o["object"], o["original"].get("WorkingDirectory") or ""): o for o in ours}
    fronts = {o["name"]: o["frontend"] for o in ours}
    index = {a["Id"]: i for i, a in enumerate(out)}
    stubs = []
    problems = []
    for id_ in sorted(stub):
        a = creates[id_]
        cwd = a.get("WorkingDirectory") or ""
        objects = [p for p in a.get("ProducedItems", []) if p.lower().endswith(".obj")]
        pchs = [p for p in a.get("ProducedItems", []) if p.lower().endswith(".pch")]
        if len(objects) != 1:
            continue
        obj = objects[0]
        record = pch_object_record(on_disk(obj, cwd), cache)
        if record is None:
            print(f"--stub-pch: kept {ntpath.basename(obj)}: no earlier object to check")
            continue
        if record["strong"]:
            problems.append(f"{obj} defines {len(record['strong'])} symbols outside a COMDAT, e.g. {record['strong'][:3]}")
            continue
        groups = []
        for link, inputs in links:
            if norm_path(obj, cwd) not in inputs:
                continue
            members = [by_object[i] for i in sorted(inputs) if i in by_object]
            if record["exports"] and not members:
                problems.append(f"{obj} exports {len(record['exports'])} symbols into {link['ProducedItems'][0]}, which has no compile of ours to define them")
            groups.append({"link": link["ProducedItems"][0], "modules": [m["name"] for m in members],
                           "lls": [str(work / "ll" / f"{m['name']}.ll") for m in members]})
        spec = {"object": on_disk(obj, cwd), "pchs": [on_disk(p, cwd) for p in pchs],
                "exports": record["exports"] if groups else [], "links": groups if record["exports"] else []}
        spec_path = folder / f"{id_}.json"
        spec_path.write_text(json.dumps(spec, indent=1), encoding="utf-8")
        waits = sorted({fronts[n] for g in spec["links"] for n in g["modules"]})
        stubs.append({"action": id_, "object": obj, "pchs": pchs, "spec": str(spec_path), "modules": sorted({n for g in spec["links"] for n in g["modules"]})})
        out[index[id_]] = dict(a, Type="PchStub", CommandPath=sys.executable,
                               CommandArguments=subprocess.list2cmdline([str(HERE / "pch_stub.py"), str(spec_path)]),
                               PrerequisiteActions=waits, PrerequisiteItems=sorted({ll for g in spec["links"] for ll in g["lls"]}), ProducedItems=[obj],
                               StatusDescription=a.get("StatusDescription", ntpath.basename(obj)) + " (PCH stub)", bIsClangCompiler=False)
    cache_path.write_text(json.dumps(cache, indent=1), encoding="utf-8")
    if problems:
        raise PlanError("--stub-pch: a stub would lose what these PCH objects give their links:\n  " + "\n  ".join(problems))
    gone = {s["action"] for s in stubs}
    gone_items = {norm_path(p, creates[s["action"]].get("WorkingDirectory") or "") for s in stubs for p in s["pchs"]}
    by_id = {a["Id"]: a for a in out}
    for o in ours:
        o["original"] = dict(o["original"])
        for a in (by_id[o["frontend"]], by_id[o["backend"]], o["original"]):
            a["PrerequisiteItems"] = [p for p in a.get("PrerequisiteItems", []) if norm_path(p, a.get("WorkingDirectory") or "") not in gone_items]
            if a is not o["original"]:
                # (A compile that goes back to clang-cl still waits on the stub: it deletes the old .pch.)
                a["PrerequisiteActions"] = [p for p in a.get("PrerequisiteActions", []) if p not in gone]
    return stubs


def plan_actions(actions: List[Dict[str, Any]], work: Path, jcc_frontend: str, clang: str, clang_cl: str = r"C:\Program Files\LLVM\bin\clang-cl.exe",
                 debug_info: bool = False, write_job=compile_suite.write_job, share: bool = False,
                 share_declare_over: int = share_inline.DEFAULT_DECLARE_OVER, pch: bool = False, share_profile: bool = False,
                 share_min_modules: int = SHARE_MIN_MODULES, stub_pch: bool = False) -> Dict[str, Any]:
    """UBT's actions with each of our compiles split into frontend and LLVM. The LLVM action keeps
    the compile's Id, so the actions that wait on it (a link) wait on the object as before; the
    frontend action takes a new Id and the compile's prerequisites (a PCH it waited on is then
    waited on for nothing, which costs little and keeps the order UBT chose). `clang` runs the
    LLVM step; `clang_cl` lists the predefined macros for each compile's own clang-cl flags.
    Without `debug_info` the modules have none: with it they average about 32 MB of text a file
    (some 750 GB for the editor build's 23,080 files, all on disk at once under --fallback), without
    it about a sixth of that. With `share`, a share action per DLL or EXE link (share_groups)
    waits on its modules' frontends, and their LLVM actions wait on it (in links of at least
    `share_min_modules` of ours). With `pch`, shared
    images of the PCH headers (plan_images)."""
    jobs_dir = work / "jobs"
    jobs_dir.mkdir(parents=True, exist_ok=True)
    next_id = max((a["Id"] for a in actions), default=0) + 1
    predefines: Dict[Any, str] = {}
    out: List[Dict[str, Any]] = []
    ours: List[Dict[str, Any]] = []
    kept = 0
    for a in actions:
        if not is_our_compile(a):
            out.append(a)
            kept += a.get("Type") == "Compile"
            continue
        obj = a["ProducedItems"][0]
        name = f"{len(ours):05d}_{ntpath.basename(ntpath.dirname(obj))}_{ntpath.basename(obj)[:-len('.obj')]}"
        job_file = jobs_dir / f"{name}.job"
        if not write_job(clang_cl, a, str(job_file), str(jobs_dir), predefines):
            out.append(a)
            kept += 1
            continue
        ll = work / "ll" / f"{name}.ll"
        (work / "ll").mkdir(parents=True, exist_ok=True)
        listing = jobs_dir / f"{name}.txt"
        listing.write_text(f"{job_file}\t{str(ll)[:-3]}\n", encoding="utf-8", newline="\n")
        front = dict(a)
        front.update({"Id": next_id, "CommandPath": jcc_frontend, "CommandArguments": subprocess.list2cmdline(["--jobs", str(listing), "--ir", *([] if debug_info else ["--no-debug-info"]),
                                                                                                    *(["--share-index"] if share else [])]),
                      "ProducedItems": [str(ll)], "StatusDescription": a.get("StatusDescription", name) + " (frontend)",
                      "bIsClangCompiler": False, "bProducesImportLibrary": False})
        back = dict(a)
        original = clang_args.flatten(a["CommandArguments"], a["WorkingDirectory"])
        sets = section_flags(original) + instruction_set_flags(original)
        back.update({"CommandPath": clang, "CommandArguments": subprocess.list2cmdline([*BACKEND_FLAGS, *sets, "-c", "-x", "ir", str(ll), "-o", obj]),
                     "PrerequisiteActions": [next_id], "PrerequisiteItems": [str(ll)], "ProducedItems": [obj], "bIsClangCompiler": False})
        out += [front, back]
        ours.append({"name": name, "object": obj, "frontend": next_id, "backend": a["Id"], "original": a})
        next_id += 1
    stubs = stub_pchs(out, ours, work) if stub_pch else []
    images = plan_images(out, ours, work, jcc_frontend, next_id) if pch else []
    next_id += len(images)
    groups = share_groups(out, ours, share_min_modules) if share else []
    if groups:
        by_name = {o["name"]: o for o in ours}
        by_id = {a["Id"]: a for a in out}
        (work / "share").mkdir(parents=True, exist_ok=True)
        for g in groups:
            members = [by_name[n] for n in g["modules"]]
            lls = [str(work / "ll" / f"{m['name']}.ll") for m in members]
            listing = work / "share" / f"{g['link']}.txt"
            listing.write_text("".join(f"{ll}\n" for ll in lls), encoding="utf-8", newline="\n")
            summary = work / "share" / f"{g['link']}.json"
            # (With a profile: the one the last build wrote, if there is one; see finish_profiles.)
            profile = work / "share" / f"{g['link']}.profile.json"
            out.append({"Id": next_id, "Type": "ShareInline", "CommandPath": sys.executable,
                        "CommandArguments": subprocess.list2cmdline([str(HERE / "share_inline.py"), "--declare-over", str(share_declare_over),
                                                                     *(["--profile", str(profile)] if share_profile else []),
                                                                     "--out", str(summary), f"@{listing}"]),
                        "WorkingDirectory": str(work), "PrerequisiteActions": [m["frontend"] for m in members], "PrerequisiteItems": lls,
                        "ProducedItems": [str(summary)], "StatusDescription": f"{g['name']} (share inline)"})
            wave = [m for m in members if share_inline.in_wave(m["name"])] if share_profile else []
            after = next_id + 1 if wave and len(wave) < len(members) else None
            for m in members:
                back = by_id[m["backend"]]
                back["PrerequisiteActions"] = [*back["PrerequisiteActions"], next_id]
                if after is None:
                    continue
                if m in wave:
                    # (It records what it inlined, unless the profile is there already.)
                    ll = work / "ll" / f"{m['name']}.ll"
                    back["CommandArguments"] = subprocess.list2cmdline([str(HERE / "llvm_step.py"), "--inlined", str(ll.with_suffix(".inlined")),
                                                                        "--unless", str(profile), "--", back["CommandPath"]]) + " " + back["CommandArguments"]
                    back["CommandPath"] = sys.executable
                else:
                    back["PrerequisiteActions"] = [*back["PrerequisiteActions"], after]
            if after is not None:
                out.append({"Id": after, "Type": "ShareInline", "CommandPath": sys.executable,
                            "CommandArguments": subprocess.list2cmdline([str(HERE / "share_inline.py"), "--after-wave", "--profile", str(profile), f"@{listing}"]),
                            "WorkingDirectory": str(work), "PrerequisiteActions": [next_id, *(m["backend"] for m in wave)], "PrerequisiteItems": lls,
                            "ProducedItems": [str(profile)], "StatusDescription": f"{g['name']} (share inline, after the wave)"})
            g["action"] = next_id
            g["after_wave"] = after
            g["wave"] = [m["name"] for m in wave] if after is not None else []
            g["declare_over"] = share_declare_over
            g["profile"] = str(profile) if share_profile else None
            next_id += 2 if after is not None else 1
    if stubs and groups:
        # (A share action rewrites its modules' .ll files, which a stub reads.)
        by_id = {a["Id"]: a for a in out}
        for st in stubs:
            names = set(st["modules"])
            waits = [g["action"] for g in groups if names & set(g["modules"])]
            by_id[st["action"]]["PrerequisiteActions"] = sorted(set(by_id[st["action"]]["PrerequisiteActions"]) | set(waits))
    return {"actions": out, "ours": ours, "kept_compiles": kept - len(stubs), "share": groups, "pch": images, "stubs": stubs}


def plan_with_package(actions: List[Dict[str, Any]], package: Path) -> List[Dict[str, Any]]:
    """The build as the package makes it (docs/packaging.md): every clang-cl compile, PCHs too, is
    one jcc.exe with the same arguments. jcc.exe makes the object with the backend JCC_BACKEND names,
    and gives clang-cl what it cannot compile."""
    jcc = str(package / "Win64" / "toolchain" / "bin" / "jcc.exe")
    return [dict(a, CommandPath=jcc) if a.get("Type") == "Compile" and "clang-cl" in ntpath.basename(a.get("CommandPath", "")).lower() else a
            for a in actions]


def cmd_plan(args) -> int:
    work = Path(args.work)
    exported = json.loads(Path(args.actions).read_text(encoding="utf-8-sig"))
    if args.package:
        plan = dict(exported, Actions=plan_with_package(exported["Actions"], Path(args.package).resolve()))
        work.mkdir(parents=True, exist_ok=True)
        (work / "plan.json").write_text(json.dumps(plan, indent=1), encoding="utf-8")
        compiles = sum(1 for a, b in zip(exported["Actions"], plan["Actions"]) if a is not b)
        print(f"{compiles} compiles by the package's jcc.exe, {sum(1 for a in plan['Actions'] if a.get('Type') == 'Link')} links")
        return 0
    try:
        planned = plan_actions(exported["Actions"], work, str(Path(args.jcc_frontend).resolve()), args.clang, args.clang_cl, args.debug_info,
                               share=args.share_inline or args.share_profile, share_declare_over=args.share_declare_over, pch=args.pch,
                               share_profile=args.share_profile, share_min_modules=args.share_min_modules, stub_pch=args.stub_pch)
    except PlanError as e:
        print(e, file=sys.stderr)
        return 1
    plan = dict(exported)
    plan["Actions"] = planned["actions"]
    (work / "plan.json").write_text(json.dumps(plan, indent=1), encoding="utf-8")
    summary = {"compiles_ours": len(planned["ours"]), "compiles_kept": planned["kept_compiles"],
               "links": sum(1 for a in planned["actions"] if a.get("Type") == "Link"),
               "ours": [{k: v for k, v in o.items() if k != "original"} for o in planned["ours"]], "share": planned["share"],
               "pch": planned["pch"], "stubs": planned["stubs"]}
    (work / "plan-summary.json").write_text(json.dumps(summary, indent=1), encoding="utf-8")
    originals = {o["backend"]: o["original"] for o in planned["ours"]}
    (work / "originals.json").write_text(json.dumps(originals), encoding="utf-8")
    print(f"{summary['compiles_ours']} compiles ours, {summary['compiles_kept']} kept as UBT wrote them (PCHs), {summary['links']} links"
          + (f", {len(planned['share'])} links share inline functions" if args.share_inline else "")
          + (f", {len(planned['pch'])} PCH images for {sum(i['jobs'] for i in planned['pch'])} compiles" if args.pch else "")
          + (f", {len(planned['stubs'])} PCH creates stubbed" if args.stub_pch else ""))
    return 0


def incomplete(ll: Path) -> bool:
    if not ll.exists():
        return True
    with ll.open(encoding="utf-8", errors="replace") as f:
        return any(line.startswith("; not generated") for line in f)


def frontend_pass(actions: List[Dict[str, Any]], fronts: set) -> List[Dict[str, Any]]:
    """The frontend actions with what they read that the build makes first, apart from compiles:
    a header copied from an ISPC compile's output, a .tlh a batch file writes. Those run again
    in the build itself, which costs little. A PCH a frontend action waited on is left out: our
    frontend reads its prefix as text."""
    by_id = {a["Id"]: a for a in actions}
    needed = set()
    stack = [p for f in fronts for p in by_id[f].get("PrerequisiteActions", [])]
    while stack:
        p = stack.pop()
        a = by_id.get(p)
        if p in needed or a is None or (a.get("Type") == "Compile" and "clang-cl" in ntpath.basename(a.get("CommandPath", "")).lower()):
            continue
        needed.add(p)
        stack += a.get("PrerequisiteActions", [])
    keep = fronts | needed
    return [dict(a, PrerequisiteActions=[p for p in a.get("PrerequisiteActions", []) if p in needed]) for a in actions if a["Id"] in keep]


def stop_slow_frontends(process: subprocess.Popen, limit: int) -> List[str]:
    """Waits for the frontend pass, ending any jcc-frontend that has run longer than `limit` seconds
    (jcc-build has no time limit of its own): its compile goes back to clang-cl. The job lists of
    those ended."""
    killed: List[str] = []
    query = ("Get-CimInstance Win32_Process -Filter \"name='jcc-frontend.exe'\" | ForEach-Object { "
             "'{0} {1} {2}' -f $_.ProcessId, [int]((Get-Date) - $_.CreationDate).TotalSeconds, $_.CommandLine }")
    while process.poll() is None:
        time.sleep(30)
        if limit <= 0:
            continue
        listed = subprocess.run(["powershell", "-NoProfile", "-Command", query], capture_output=True, text=True, errors="replace").stdout
        for line in listed.splitlines():
            parts = line.split(" ", 2)
            if len(parts) == 3 and parts[1].isdigit() and int(parts[1]) > limit:
                subprocess.run(["taskkill", "/F", "/PID", parts[0]], capture_output=True)
                killed.append(parts[2].split("--jobs", 1)[-1].split()[0] if "--jobs" in parts[2] else parts[2])
    return killed


LLVM_REJECTED = "full_build: LLVM rejected our module; clang-cl compiles"


def backend_or_clang_cl(back: Dict[str, Any], original: Dict[str, Any]) -> Dict[str, Any]:
    """The LLVM action, and where it fails, the compile as UBT wrote it (with its prerequisites,
    a PCH), through cmd.exe. The log names each file that went back so."""
    def quoted(path: str) -> str:
        return f'"{path}"'
    chain = (f"{quoted(back['CommandPath'])} {back['CommandArguments']} || (echo {LLVM_REJECTED} {ntpath.basename(back['ProducedItems'][0])}"
             f" & {quoted(original['CommandPath'])} {original['CommandArguments']})")
    out = dict(back)
    out.update({"CommandPath": r"C:\Windows\System32\cmd.exe", "CommandArguments": f'/C "{chain}"',
                "PrerequisiteActions": sorted(set(back.get("PrerequisiteActions", [])) | set(original.get("PrerequisiteActions", [])))})
    return out


def history_args(args) -> list:
    """jcc-build's --history: schedule by the times of earlier runs and add this run's. Off by
    default, so a build is a first build. Both passes share one file; their actions differ."""
    return ["--history", str(Path(args.history))] if getattr(args, "history", None) else []


def cmd_build(args) -> int:
    work = Path(args.work)
    plan_path = work / "plan.json"
    if args.fallback or args.incremental:
        # Our frontend first, on its own, so that an incomplete module's compile can go back to
        # clang-cl before anything is linked, and so that --incremental can compare its modules.
        plan = json.loads(plan_path.read_text(encoding="utf-8"))
        summary = json.loads((work / "plan-summary.json").read_text(encoding="utf-8"))
        fronts = {o["frontend"] for o in summary["ours"]}
        by_id = {a["Id"]: i for i, a in enumerate(plan["Actions"])}
        front_report = work / "frontend-report.json"
        front_started = time.time()
        if not args.reuse_modules:  # else the last frontend pass's modules and report stand
            # A module left from the last round must not stand in for one this round failed to write.
            for o in summary["ours"]:
                incremental.remove(str(work / "ll" / f"{o['name']}.ll"))
            front_plan = dict(plan)
            front_plan["Actions"] = frontend_pass(plan["Actions"], fronts)
            (work / "plan-frontend.json").write_text(json.dumps(front_plan), encoding="utf-8")
            front = subprocess.Popen([args.jcc_build, "run", "--jobs", str(args.jobs), *history_args(args), "--report", str(front_report),
                                      str(work / "plan-frontend.json")])
            killed = stop_slow_frontends(front, args.frontend_timeout)
            if killed:
                print(f"stopped {len(killed)} frontend runs over {args.frontend_timeout} s: {killed}")
        front_wall = round(time.time() - front_started, 1)
        # A frontend that exited with errors may still have written a module, without the
        # functions it could not read: that compile goes back to clang-cl too.
        front_failed = {a["id"] for a in json.loads(front_report.read_text(encoding="utf-8"))["action_list"]
                        if a["id"] in fronts and (a.get("state") != "ok" or a.get("exit_code", 0) != 0)}
        originals = json.loads((work / "originals.json").read_text(encoding="utf-8"))
        swapped = 0
        backends = {}
        for o in summary["ours"]:
            ll = work / "ll" / f"{o['name']}.ll"
            if not args.fallback:
                backends[o["backend"]] = {"object": o["object"], "ll": str(ll)}
            elif o["frontend"] in front_failed or incomplete(ll):
                original = dict(originals[str(o["backend"])])
                original["PrerequisiteActions"] = [p for p in original.get("PrerequisiteActions", []) if p != o["frontend"]]
                plan["Actions"][by_id[o["backend"]]] = original
                swapped += 1
            else:
                backends[o["backend"]] = {"object": o["object"], "ll": str(ll)}
                # A module LLVM rejects goes to clang-cl too, when LLVM says so. (Under
                # --incremental as well: the step is skipped by its whole command, this one.)
                plan["Actions"][by_id[o["backend"]]] = backend_or_clang_cl(plan["Actions"][by_id[o["backend"]]], originals[str(o["backend"])])
        # Shared inline functions, here rather than as actions, among the modules that stay ours
        # (one that went back to clang-cl can't own a function), and before --incremental reads them.
        shares = {g["action"] for g in summary.get("share", [])}
        ours_ll = {o["name"] for o in summary["ours"] if o["backend"] in backends}
        for g in summary.get("share", []):
            names = share_inline.read_profile(Path(g["profile"]) if g.get("profile") else None)
            share_inline.share([work / "ll" / f"{n}.ll" for n in g["modules"] if n in ours_ll], declare_over=g["declare_over"], declare_names=names)
            if g.get("after_wave") is None:
                continue
            if names is not None or args.incremental:
                # (With a profile, share declared from it. Under --incremental the modules are
                # compared before a wave would change them: no wave, nor profile, this round.)
                shares.add(g["after_wave"])
            else:
                share_inline.forget_wave_records([work / "ll" / f"{n}.ll" for n in g["wave"]])
        if summary.get("share"):
            print(f"share inline: {len(summary['share'])} links")
        # (The PCH images were made, and read, in the frontend pass.)
        done = fronts | shares | {i["action"] for i in summary.get("pch", [])}
        plan["Actions"] = [a for a in plan["Actions"] if a["Id"] not in done]
        for a in plan["Actions"]:
            a["PrerequisiteActions"] = [p for p in a.get("PrerequisiteActions", []) if p not in done]
        prepared = None
        if args.incremental:
            prepared = incremental.prepare(plan["Actions"], backends, work, str(Path(__file__).resolve()))
            plan["Actions"] = prepared.actions
            print(f"incremental: LLVM step skipped for {len(prepared.backend_skipped)} of {len(backends)} modules "
                  f"(byte-identical to the last round's); {prepared.links} links check their inputs before running")
        plan_path = work / ("plan-incremental.json" if args.incremental else "plan-fallback.json")
        plan_path.write_text(json.dumps(plan), encoding="utf-8")
        if args.fallback:
            print(f"frontend pass {front_wall} s; {swapped} of {len(summary['ours'])} compiles go back to clang-cl "
                  f"(our module is incomplete, or the frontend failed: {len(front_failed)})")
    report = work / "build-report.json"
    started = time.time()
    r = subprocess.run([args.jcc_build, "run", "--jobs", str(args.jobs), *history_args(args), "--report", str(report), str(plan_path)],
                       capture_output=True, text=True, errors="replace")
    (work / "build.log").write_text(r.stdout + r.stderr, encoding="utf-8")
    # (Not the progress lines of files named "...Error...".)
    failed = [line for line in (r.stdout + r.stderr).splitlines() if "error:" in line.lower() or "failed with exit code" in line]
    result = {"exit_code": r.returncode, "wall_s": round(time.time() - started, 1), "first_errors": failed[:50], "fallback": args.fallback,
              "incremental": args.incremental}
    if args.fallback or args.incremental:
        result.update({"frontend_pass_wall_s": front_wall, "frontend_failed": len(front_failed)})
    if args.fallback:
        rejected = [line.split(LLVM_REJECTED, 1)[1].strip() for line in (r.stdout + r.stderr).splitlines() if LLVM_REJECTED in line]
        result.update({"back_to_clang_cl": swapped, "llvm_rejected": rejected})
    if args.incremental:
        built = json.loads(report.read_text(encoding="utf-8")) if report.exists() else None
        result["skipped"] = incremental.finish(prepared, built, work)
        print("incremental: " + ", ".join(f"{k} {v}" for k, v in result["skipped"].items()))
    (work / "build.json").write_text(json.dumps(result, indent=1), encoding="utf-8")
    print(f"jcc-build exit code {r.returncode} in {result['wall_s']} s; {len(failed)} error lines (build.log)")
    return 0 if r.returncode == 0 else 1


def cmd_check(args) -> int:
    work = Path(args.work)
    editor = Path(args.engine) / "Engine" / "Binaries" / "Win64" / "UnrealEditor-Cmd.exe"
    common = [str(editor), args.project, "-nullrhi", "-unattended", "-nosplash", "-nosound", "-stdout", "-NoXGE", "-nop4", "-ddc=NoShared"]
    runs = [("start and quit", common + ["-ExecCmds=QUIT_EDITOR"])]
    for test in args.tests:
        runs.append((f"tests {test}", common + [f"-ExecCmds=Automation RunTests {test};QUIT_EDITOR", "-TestExit=Automation Test Queue Empty"]))
    for f in args.filters:
        runs.append((f"filter {f}", common + [f"-ExecCmds=Automation RunFilter {f};QUIT_EDITOR", "-TestExit=Automation Test Queue Empty"]))
    results = []
    for label, command in runs:
        started = time.time()
        try:
            r = subprocess.run(command, capture_output=True, text=True, errors="replace", timeout=args.timeout)
            code, output = r.returncode, r.stdout + r.stderr
        except subprocess.TimeoutExpired as e:
            code, output = None, (e.stdout or b"").decode(errors="replace") if isinstance(e.stdout, bytes) else (e.stdout or "")
        log = work / f"check-{label.replace(' ', '-').replace('.', '-')}.log"
        log.write_text(output, encoding="utf-8")
        passed = [line for line in output.splitlines() if "Test Completed. Result={Success}" in line or "Result={Passed}" in line]
        failed = [line for line in output.splitlines() if "Result={Fail" in line]
        results.append({"run": label, "exit_code": code, "wall_s": round(time.time() - started, 1), "tests_passed": len(passed),
                        "tests_failed": len(failed), "log": str(log)})
        print(f"{label}: exit code {code}, {len(passed)} tests passed, {len(failed)} failed ({log})")
    (work / "check.json").write_text(json.dumps(results, indent=1), encoding="utf-8")
    return 0 if all(r["exit_code"] == 0 and r["tests_failed"] == 0 for r in results) else 1


def main() -> int:
    compile_suite.move_old_work_dir()
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--work", default=str(REPO / "bench-results" / "full-build"))
    sub = parser.add_subparsers(dest="command", required=True)
    p = sub.add_parser("plan")
    p.add_argument("--actions", default=str(REPO / "bench-results" / "compile-suite" / "actions.json"), help="UBT's actions (compile_suite.py export)")
    p.add_argument("--jcc-frontend", "--sema-dump", default=str(REPO / "build" / "release" / "bin" / ("jcc-frontend.exe" if os.name == "nt" else "jcc-frontend")))
    p.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang.exe", help="the LLVM step (our module to an object)")
    p.add_argument("--clang-cl", default=r"C:\Program Files\LLVM\bin\clang-cl.exe", help="lists each compile's predefined macros")
    p.add_argument("--package", metavar="DIR", help="every compile is one run of this package's jcc.exe (plan_with_package); the options below do not apply")
    p.add_argument("--debug-info", action="store_true", help="modules with debug info (six times the disk)")
    p.add_argument("--share-inline", action="store_true", help="each DLL compiles its shared inline functions once (share_inline.py)")
    p.add_argument("--share-profile", action="store_true",
                   help="--share-inline, and in each link a tenth of the modules record what LLVM inlines first; the others declare, "
                        "outside their owners, the shared functions those never inlined (and a later build, from the profile, all of them)")
    p.add_argument("--pch", action="store_true", help="the frontends start from shared images of their PCH headers (plan_images)")
    p.add_argument("--stub-pch", action="store_true", help="an empty object in place of each PCH's, no .pch (stub_pchs)")
    p.add_argument("--share-min-modules", type=int, default=SHARE_MIN_MODULES, metavar="N",
                   help="with --share-inline: only links with at least N modules of ours share (smaller ones got slower)")
    p.add_argument("--share-declare-over", type=int, default=share_inline.DEFAULT_DECLARE_OVER, metavar="N",
                   help="with --share-inline: outside its owner, a shared function of N or more lines is only declared (0: never)")
    b = sub.add_parser("build")
    b.add_argument("--jcc-build", default=str(REPO / "build" / "default" / "src" / "exec" / "Release" / "jcc-build.exe"))
    b.add_argument("--jobs", type=int, default=os.cpu_count() or 8)
    b.add_argument("--fallback", action="store_true", help="clang-cl compiles a file where our module is incomplete")
    b.add_argument("--frontend-timeout", type=int, default=600, help="--fallback: seconds before a frontend run is stopped (0: never)")
    b.add_argument("--history", metavar="FILE",
                   help="jcc-build schedules by the action times in FILE and adds this run's (default: none, a first build)")
    b.add_argument("--reuse-modules", action="store_true",
                   help="with --incremental or --fallback: keep the last frontend pass's modules (the frontend did not change)")
    b.add_argument("--incremental", action="store_true",
                   help="skip the LLVM steps and links whose inputs are byte-identical to the last round's (incremental.py)")
    s_ = sub.add_parser("link-step", help="(run by jcc-build in a link's place under --incremental)")
    s_.add_argument("name")
    c = sub.add_parser("check")
    c.add_argument("--engine", required=True, help="the engine checkout that was built")
    c.add_argument("--project", required=True, help="the .uproject the editor opens (BlankCpp)")
    c.add_argument("--tests", nargs="*", default=["System.Core"])
    c.add_argument("--filters", nargs="*", default=[], help="test filters to run too (Automation RunFilter), e.g. Smoke")
    c.add_argument("--timeout", type=int, default=1800)
    args = parser.parse_args()
    args.work = os.path.abspath(args.work)  # (the job files name it to clang-cl, run elsewhere)
    if args.command == "link-step":
        return incremental.link_step(Path(args.work), args.name)
    return {"plan": cmd_plan, "build": cmd_build, "check": cmd_check}[args.command](args)


if __name__ == "__main__":
    sys.exit(main())
