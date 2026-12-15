#!/usr/bin/env python3
r"""Our frontend + LLVM against clang-cl and MSVC on the quick benchmark's 72 compiles.

Four steps, each its own command, each writing JSON into --work (bench-results/frontend-vs-compilers):

  objects  Our frontend (ucc-frontend --ir) writes each job's LLVM module, and clang turns it into an
           object file at the real build's optimisation level (/Ox /Gy /Gw, so -O2
           -ffunction-sections -fdata-sections). It reports which modules are complete: those with
           no "; not generated" line, where every function the translation unit needs was written.
           Run once with -ftime-report, it also says how LLVM's time splits into reading the module,
           optimising and making machine code.
  link     Our objects take the place of clang-cl's in the module DLLs of the non-unity editor
           build and each module is linked again with the build's own lld-link command, into
           --work so the engine's binaries are not touched. Reports which modules link and the
           first error of the ones that do not. Where ours fail, the original objects are linked
           too, to tell our errors from a broken build tree.
  time     The 72 compiles, three ways: our frontend + LLVM, clang-cl and MSVC cl, each with the
           command line UBT wrote (the quick benchmark's captures).
             * Per file: each toolchain's actions are run --jobs at a time by this script, which
               reads the wall and CPU time of every process. Our frontend also reports its own
               split into preprocessing, parsing, and sema + IR (sema is lazy, so most of it runs
               while the module is written).
             * Whole set, through a runner: stock UBT (-Mode=Execute, its default local
               executor, remote execution and caches off) runs the clang-cl and MSVC actions, and
               ucc-build runs ours (frontend action, then the LLVM action that waits on it), so the
               headline is our whole stack against stock UBT with each compiler. ucc-build also runs
               the clang-cl and MSVC actions, for numbers that differ only in the compiler.
           Every set is run once to warm the file cache, not counted, and then --repeats times,
           the toolchains taking turns so drift in the machine's load hits all of them.
  report   Writes report.md from the JSON of the steps above.

By default the clang-cl and MSVC numbers are for the compiles alone: their precompiled headers are
built before (bench.py quick's setup step) and not counted. All three write CodeView debug
information (/Z7; ours by default). Ours read every header as text each time. For a comparison of like with
like, time takes:
  --with-pch   the precompiled headers the 72 compiles use are built in every run, before the
               compiles that use them, and counted: clang-cl's and MSVC's from UBT's actions, and
               ours with ucc-frontend --pch-out, one for each set of compiles that share every option
               but the main file;
  --no-debug   no toolchain writes debug information: ours is given --no-debug-info, and /Z7 and
               the other debug flags are taken out of copies of clang-cl's and MSVC's response
               files (implies --with-pch, as a
               precompiled header must be built as its users are).

Rules for every UBT command (docs/setup.md section 5): -NoXGE -NoSNDBS -NoFASTBuild
-UBADisableRemote -UBADisableHorde -nocache, so nothing leaves this machine.

    python tools/bench/frontend_vs_compilers.py objects
    python tools/bench/frontend_vs_compilers.py link [--complete-only]
    python tools/bench/frontend_vs_compilers.py time [--repeats 3] [--complete-only] [--with-pch] [--no-debug]
    python tools/bench/frontend_vs_compilers.py report

Needs: the quick benchmark's captures for clang and msvc with their setup done (bench.py quick),
the jobs compare_layouts.py writes into bench-results/sema-compare, the non-unity editor build's
action file and objects for the link step, and Release builds of ucc-frontend and ucc-build.
"""
from __future__ import annotations

import argparse
import json
import ntpath
import os
import re
import statistics
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(REPO / "tools" / "pp"))
import quick  # noqa: E402
import clang_args  # noqa: E402

TOOLCHAINS = ("ours", "clang", "msvc")
UBT_LOCAL_ONLY = ["-NoXGE", "-NoSNDBS", "-NoFASTBuild", "-UBADisableRemote", "-UBADisableHorde", "-nocache", "-WaitMutex"]
# /Ox /Ob2 /Ot /Oi /Gy /Gw in the build's shared response files.
BACKEND_FLAGS = ["--target=x86_64-pc-windows-msvc", "-msse4.2", "-w", "-O2", "-ffunction-sections", "-fdata-sections"]
JOB_LINE_RE = re.compile(r"^job (\S+) parse ([\d.]+) sema ([\d.]+) .*?functions (\d+) generated (\d+) pp ([\d.]+) begin ([\d.]+) errors (\d+)")
# What makes clang-cl or cl write debug information, a response file's line as a whole.
DEBUG_LINES = {"/Z7", "/Zi", "/ZI", "-Z7", "-Zi", "-ZI", "-fstandalone-debug", "-fno-eliminate-unused-debug-types", "-Xclang -gcodeview-ghash", "-gcodeview"}
RSP_REF_RE = re.compile(r'(^|\s)@"([^"]+)"')
TIME_REPORT_ROWS = {"Front end": "read_s", "Optimizer": "optimize_s", "Machine code generation": "codegen_s"}


# --------------------------------------------------------------------------- jobs

def windows_path(path: Path) -> str:
    return str(path).replace("\\", "/")


def load_jobs(args) -> List[Dict[str, Any]]:
    """The jobs compare_layouts.py wrote, matched to the clang and MSVC actions of the same file.
    Job NNN_<file>.cpp.job is entry NNN of the quick sample, in both captures."""
    jobs_dir = Path(args.jobs_dir)
    files = sorted(jobs_dir.glob("*.job"))
    if not files:
        raise SystemExit(f"no jobs in {jobs_dir}: run tools/sema/compare_layouts.py first")
    captures = {t: json.loads((Path(args.quick_cache) / t / "capture.json").read_text(encoding="utf-8")) for t in ("clang", "msvc")}
    for t, capture in captures.items():
        if not (Path(args.quick_cache) / t / "setup.done").exists():
            raise SystemExit(f"{t}: its precompiled headers are not built; run bench.py quick for {t} first")
    jobs = []
    for f in files:
        name = f.name[:-len(".cpp.job")] if f.name.endswith(".cpp.job") else f.stem
        index = int(name.split("_", 1)[0])
        entry = {"name": name, "index": index, "job_file": windows_path(f.resolve())}
        main = None
        for line in f.read_text(encoding="utf-8").splitlines():
            if line.startswith("main "):
                main = line[5:]
        for t, capture in captures.items():
            action = capture["sample"][index]
            if main is None or ntpath.basename(action["source"]).lower() != ntpath.basename(main).lower():
                raise SystemExit(f"{f.name} does not match entry {index} of the {t} capture ({action['source']})")
            entry[t] = action
        jobs.append(entry)
    return jobs


def our_paths(work: Path, job: Dict[str, Any]) -> Dict[str, Path]:
    return {"list": work / "jobs" / f"{job['name']}.txt", "ll": work / "ll" / f"{job['name']}.ll",
            "obj": work / "obj" / f"{job['name']}.obj"}


def write_job_lists(work: Path, jobs: List[Dict[str, Any]]) -> None:
    (work / "jobs").mkdir(parents=True, exist_ok=True)
    (work / "ll").mkdir(parents=True, exist_ok=True)
    (work / "obj").mkdir(parents=True, exist_ok=True)
    for job in jobs:
        p = our_paths(work, job)
        stem = windows_path(p["ll"])[:-3]  # ucc-frontend adds .ll
        p["list"].write_text(f"{job['job_file']}\t{stem}\n", encoding="utf-8", newline="\n")


def frontend_command(args, work: Path, job: Dict[str, Any]) -> List[str]:
    command = [str(Path(args.ucc_frontend).resolve()), "--jobs", windows_path(our_paths(work, job)["list"]), "--ir"]
    if job.get("our_pch"):
        command += ["--pch", windows_path(job["our_pch"]), "--pch-obj"]
    if getattr(args, "no_debug", False):
        command.append("--no-debug-info")  # (ours writes CodeView like /Z7 unless told not to)
    return command


def backend_command(args, work: Path, job: Dict[str, Any], extra: Optional[List[str]] = None) -> List[str]:
    p = our_paths(work, job)
    return [args.clang, *BACKEND_FLAGS, *(extra or []), "-c", "-x", "ir", windows_path(p["ll"]), "-o", windows_path(p["obj"])]


def parse_job_line(text: str) -> Optional[Dict[str, Any]]:
    for line in text.splitlines():
        m = JOB_LINE_RE.match(line)
        if m:
            parse_s, sema_s, pp_s = float(m.group(2)), float(m.group(3)), float(m.group(6))
            return {"pp_s": pp_s, "parse_s": round(parse_s - pp_s, 4), "sema_ir_s": sema_s,
                    "functions": int(m.group(4)), "generated": int(m.group(5)), "errors": int(m.group(8))}
    return None


def parse_time_report(text: str) -> Dict[str, float]:
    """The wall seconds of clang's own time report: reading the module, optimising, code generation."""
    out: Dict[str, float] = {}
    in_clang = False
    for line in text.splitlines():
        if "Clang time report" in line:
            in_clang = True
            continue
        if not in_clang:
            continue
        for label, key in TIME_REPORT_ROWS.items():
            if line.rstrip().endswith(label):
                # four "seconds (percent)" columns: user, system, user+system, wall
                numbers = re.findall(r"([\d.]+) \(", line)
                if len(numbers) >= 4:
                    out[key] = float(numbers[3])
        if line.rstrip().endswith("Total") and out:
            break
    return out


def not_generated(ll: Path) -> int:
    if not ll.exists():
        return -1
    count = 0
    with open(ll, "rb") as f:
        for line in f:
            if line.startswith(b"; not generated"):
                count += 1
    return count


def run_process(command: List[str], cwd: Optional[str] = None) -> Dict[str, Any]:
    """Wall and CPU seconds of one process and the processes it starts, and its output."""
    start = time.perf_counter()
    proc, job = quick.start_in_job(subprocess.list2cmdline(command), cwd, dict(os.environ))
    out, _ = proc.communicate()
    return {"exit_code": proc.returncode, "wall_s": round(time.perf_counter() - start, 4), "cpu_s": quick.job_cpu_seconds(job),
            "output": out.decode("utf-8", errors="replace")}


def run_captured(action: Dict[str, Any]) -> Dict[str, Any]:
    """A clang-cl or cl action as the quick capture holds it (exe, args, cwd)."""
    start = time.perf_counter()
    proc, job = quick.start_in_job(f'"{action["exe"]}" {action["args"]}', action["cwd"], dict(os.environ))
    out, _ = proc.communicate()
    return {"exit_code": proc.returncode, "wall_s": round(time.perf_counter() - start, 4), "cpu_s": quick.job_cpu_seconds(job),
            "output": out.decode("utf-8", errors="replace")}


def save(work: Path, name: str, data: Any) -> Path:
    path = work / name
    path.write_text(json.dumps(data, indent=1), encoding="utf-8")
    return path


def load(work: Path, name: str) -> Any:
    path = work / name
    if not path.exists():
        raise SystemExit(f"{path} is missing: run the step that writes it first")
    return json.loads(path.read_text(encoding="utf-8"))


def complete_names(work: Path) -> List[str]:
    return [o["name"] for o in load(work, "objects.json")["files"] if o["complete"] and o["obj_ok"]]


# --------------------------------------------------------------------------- objects

def cmd_objects(args) -> int:
    work = Path(args.work)
    jobs = load_jobs(args)
    write_job_lists(work, jobs)
    print(f"{len(jobs)} jobs; our frontend, then LLVM, {args.jobs} at a time")
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        front = list(pool.map(lambda j: run_process(frontend_command(args, work, j)), jobs))
        back = list(pool.map(lambda j: run_process(backend_command(args, work, j, ["-ftime-report"])), jobs))
    files = []
    for job, f, b in zip(jobs, front, back):
        p = our_paths(work, job)
        row = {"name": job["name"], "source": job["clang"]["source"], "ll": windows_path(p["ll"]), "obj": windows_path(p["obj"]),
               "frontend_exit": f["exit_code"], "obj_ok": b["exit_code"] == 0 and p["obj"].exists(),
               "frontend_wall_s": f["wall_s"], "frontend_cpu_s": f["cpu_s"], "backend_wall_s": b["wall_s"], "backend_cpu_s": b["cpu_s"],
               "ll_bytes": p["ll"].stat().st_size if p["ll"].exists() else 0, "obj_bytes": p["obj"].stat().st_size if p["obj"].exists() else 0}
        row.update(parse_job_line(f["output"]) or {})
        row.update(parse_time_report(b["output"]))
        row["not_generated"] = not_generated(p["ll"])
        row["complete"] = row["not_generated"] == 0
        if b["exit_code"] != 0:
            row["backend_error"] = next((l for l in b["output"].splitlines() if "error" in l), b["output"][:300])
        files.append(row)
    complete = [r for r in files if r["complete"] and r["obj_ok"]]
    summary = {"files": len(files), "objects": sum(1 for r in files if r["obj_ok"]), "complete": len(complete),
               "functions": sum(r.get("functions", 0) for r in files), "generated": sum(r.get("generated", 0) for r in files),
               "not_generated_lines": sum(max(r["not_generated"], 0) for r in files)}
    save(work, "objects.json", {"summary": summary, "files": files})
    print(f"{summary['objects']}/{summary['files']} objects written, {summary['complete']} from complete modules "
          f"({summary['generated']}/{summary['functions']} functions generated)")
    for r in files:
        if not r["complete"] or not r["obj_ok"]:
            what = f"{r['not_generated']} not generated" if r["obj_ok"] else f"no object: {r.get('backend_error', '')}"
            print(f"  incomplete {r['name']}: {what}")
    return 0 if summary["objects"] == summary["files"] else 1


# --------------------------------------------------------------------------- link

def obj_key(path: str) -> str:
    """<target>/<configuration>/<module>/<file>.obj, lower case: the same in the quick cache and the engine tree."""
    parts = re.split(r"[\\/]+", path.strip().strip('"'))
    return "/".join(parts[-4:]).lower()


def cmd_link(args) -> int:
    work = Path(args.work)
    objects = {o["name"]: o for o in load(work, "objects.json")["files"]}
    jobs = load_jobs(args)
    use = set(complete_names(work)) if args.complete_only else {n for n, o in objects.items() if o["obj_ok"]}
    plan = json.loads(Path(args.link_plan).read_text(encoding="utf-8-sig"))
    by_obj: Dict[str, Dict[str, Any]] = {}
    for action in plan["Actions"]:
        rsp = action.get("ResponseFileContents") or []
        if action.get("Type") != "Link" or "/DLL" not in rsp:
            continue
        for arg in rsp:
            if arg.strip('"').lower().endswith(".obj"):
                by_obj[obj_key(arg)] = action
    modules: Dict[str, Dict[str, Any]] = {}
    unlinked = []
    for job in jobs:
        if job["name"] not in use:
            continue
        key = obj_key(job["clang"]["outputs"][0])
        action = by_obj.get(key)
        if action is None:
            unlinked.append(job["name"])
            continue
        m = modules.setdefault(action["StatusDescription"], {"action": action, "swap": {}})
        m["swap"][key] = objects[job["name"]]["obj"]
    if unlinked:
        print(f"no DLL link in {args.link_plan} takes the objects of: {', '.join(unlinked)}")
    out_root = work / "link"
    libs = import_libs(plan, [m["action"] for m in modules.values()], out_root / "libs")
    symbols = compare_symbols(args, jobs, objects, use)
    results = []
    for dll, m in sorted(modules.items()):
        action = m["action"]
        out_dir = out_root / dll.rsplit(".", 1)[0]
        out_dir.mkdir(parents=True, exist_ok=True)
        cwd = action["WorkingDirectory"]
        ours, theirs, missing = [], [], []
        for arg in action["ResponseFileContents"]:
            bare = arg.strip('"')
            upper = bare.upper()
            made = libs.get(ntpath.normcase(ntpath.normpath(os.path.join(cwd, bare)))) if bare.lower().endswith(".lib") else None
            if made:
                arg = f'"{made}"'
            if bare.lower().endswith(".obj"):
                swapped = m["swap"].get(obj_key(bare))
                if not os.path.exists(os.path.join(cwd, bare)) and swapped is None:
                    missing.append(bare)
                ours.append(f'"{swapped}"' if swapped else arg)
                theirs.append(arg)
                continue
            for flag, suffix in (("/OUT:", ""), ("/PDB:", ""), ("/IMPLIB:", ""), ("/ILK:", ""), ("/MAP:", "")):
                if upper.startswith(flag):
                    target = ntpath.basename(bare[len(flag):].strip('"'))
                    arg = f'{flag}"{windows_path(out_dir / target)}"'
            ours.append(arg)
            theirs.append(arg)
        row = {"dll": dll, "objects_swapped": len(m["swap"]), "objects": sum(1 for a in theirs if a.strip('"').lower().endswith(".obj"))}
        if missing:
            row.update({"ok": False, "error": f"{len(missing)} of the build's own objects are missing, first {missing[0]}"})
            results.append(row)
            print(f"  {dll}: not linked, {row['error']}")
            continue
        (out_dir / "ours.rsp").write_text("\n".join(ours) + "\n", encoding="utf-8")
        r = run_process([action["CommandPath"], f"@{windows_path(out_dir / 'ours.rsp')}"], cwd)
        (out_dir / "ours.log").write_text(r["output"], encoding="utf-8")
        row.update({"ok": r["exit_code"] == 0, "wall_s": r["wall_s"]})
        if r["exit_code"] != 0:
            errors = [l for l in r["output"].splitlines() if "error" in l.lower()]
            row["error"] = errors[0] if errors else r["output"][:300]
            row["errors"] = len(errors)
            (out_dir / "theirs.rsp").write_text("\n".join(theirs) + "\n", encoding="utf-8")
            base = run_process([action["CommandPath"], f"@{windows_path(out_dir / 'theirs.rsp')}"], cwd)
            (out_dir / "theirs.log").write_text(base["output"], encoding="utf-8")
            row["original_links"] = base["exit_code"] == 0
        results.append(row)
        status = "links" if row["ok"] else f"fails ({row.get('errors', 0)} errors; the original objects {'link' if row.get('original_links') else 'fail too'}): {row['error']}"
        print(f"  {dll}: {row['objects_swapped']} of {row['objects']} objects ours, {status}")
    save(work, "link.json", {"complete_only": args.complete_only, "modules": results, "no_link": unlinked, "symbols": symbols})
    ok = sum(1 for r in results if r["ok"])
    print(f"{ok}/{len(results)} module DLLs link with our objects")
    exports = [s for s in symbols if s["clang_exports"] != s["our_exports"]]
    missing = [s for s in symbols if s["missing"]]
    print(f"symbols: {len(exports)} of {len(symbols)} objects export a different number of symbols than clang-cl's, "
          f"{len(missing)} lack a symbol clang-cl's defines")
    for s in symbols:
        if s["missing"] or s["clang_exports"] != s["our_exports"]:
            print(f"  {s['name']}: exports {s['our_exports']} (clang-cl {s['clang_exports']}), {len(s['missing'])} missing"
                  f"{', first ' + s['missing'][0] if s['missing'] else ''}")
    return 0 if ok == len(results) else 1


def import_libs(plan: Dict[str, Any], links: List[Dict[str, Any]], out_dir: Path) -> Dict[str, str]:
    """The import libraries the DLL links read that the build tree lacks, made again into out_dir
    with the build's own command from the build's own objects. Returns {normcased path: made path}."""
    producers = {}
    for action in plan["Actions"]:
        for item in action.get("ProducedItems") or []:
            if item.lower().endswith(".lib"):
                producers[ntpath.normcase(ntpath.normpath(item))] = action
    wanted = {}
    for link in links:
        cwd = link["WorkingDirectory"]
        for arg in link["ResponseFileContents"]:
            bare = arg.strip('"')
            if bare.lower().endswith(".lib"):
                path = ntpath.normcase(ntpath.normpath(os.path.join(cwd, bare)))
                if not os.path.exists(path) and path in producers:
                    wanted[path] = producers[path]
    made = {}
    out_dir.mkdir(parents=True, exist_ok=True)
    borrowed = 0
    for path, action in sorted(wanted.items()):
        # The unity editor target names the same DLLs and exports the same functions: its import
        # library is as good, and is there when the non-unity build never compiled that module.
        unity = re.sub(r"([\\/])unrealeditornu([\\/])", r"\1unrealeditor\2", path)
        if unity != path and os.path.exists(unity):
            made[path] = unity
            borrowed += 1
            continue
        target = out_dir / ntpath.basename(path)
        rsp = []
        for arg in action["ResponseFileContents"]:
            if arg.upper().startswith("/OUT:"):
                arg = f'/OUT:"{windows_path(target)}"'
            rsp.append(arg)
        rsp_path = out_dir / (target.name + ".rsp")
        rsp_path.write_text("\n".join(rsp) + "\n", encoding="utf-8")
        verb = action["CommandArguments"].split("@", 1)[0].strip()  # UbaObjTool's "/LIB"
        r = run_process([action["CommandPath"], *verb.split(), f"@{windows_path(rsp_path)}"], action["WorkingDirectory"])
        if r["exit_code"] == 0 and target.exists():
            made[path] = windows_path(target)
        else:
            print(f"  could not make {ntpath.basename(path)}: {r['output'][:200]}")
    if wanted:
        print(f"{len(wanted)} import libraries the build tree lacks: {borrowed} taken from the unity editor target, "
              f"{len(made) - borrowed} made again, {len(wanted) - len(made)} not to be had")
    return made




def object_symbols(readobj: str, obj: str) -> Tuple[set, int]:
    """(external symbols the object alone may define, how many it exports). A symbol in a COMDAT
    section that the linker keeps one of (selection Any, SameSize, ...) is left out: every object
    that uses it brings a copy, so one that is missing here is not missed."""
    text = subprocess.run([readobj, "--symbols", obj], capture_output=True, text=True).stdout
    shared_sections, externals = set(), []
    for block in text.split("  Symbol {")[1:]:
        name = re.search(r"Name: (.*)", block)
        section = re.search(r"Section: .*\((\d+)\)", block)
        storage = re.search(r"StorageClass: (\w+)", block)
        selection = re.search(r"Selection: (\w+)", block)
        if not name or not section or not storage or section.group(1) == "0":
            continue
        if selection and selection.group(1) not in ("0x0", "NoDuplicates"):
            shared_sections.add(section.group(1))
        if storage.group(1) == "External":
            externals.append((name.group(1).strip(), section.group(1)))
    directives = subprocess.run([readobj, "--coff-directives", obj], capture_output=True, text=True).stdout
    return {n for n, s in externals if s not in shared_sections}, len(re.findall(r"/EXPORT:", directives, re.I))


def compare_symbols(args, jobs: List[Dict[str, Any]], objects: Dict[str, Any], use: set) -> List[Dict[str, Any]]:
    """For each of our objects against clang-cl's of the same file (the quick capture's output):
    how many symbols each exports from the DLL, and which external symbols clang-cl's defines
    that ours does not (another object or module that wants one would not link)."""
    bin_dir = Path(args.clang).parent
    readobj = str(bin_dir / "llvm-readobj.exe")

    def one(job):
        theirs_path = job["clang"]["outputs"][0]
        if not os.path.exists(theirs_path):
            return None
        theirs, their_exports = object_symbols(readobj, theirs_path)
        ours, our_exports = object_symbols(readobj, objects[job["name"]]["obj"])
        return {"name": job["name"], "clang_exports": their_exports, "our_exports": our_exports, "missing": sorted(theirs - ours)[:50],
                "missing_count": len(theirs - ours)}

    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        rows = list(pool.map(one, [j for j in jobs if j["name"] in use]))
    return [r for r in rows if r is not None]


# --------------------------------------------------------------------------- time

def without_debug(text: str, out_dir: Path, done: Dict[str, Path]) -> str:
    """A command line or response-file line with each response file it names (@"path") replaced by
    a copy without the lines that ask for debug information, and those copies' own references too."""
    def one(m: "re.Match[str]") -> str:
        return f'{m.group(1)}@"{windows_path(stripped_rsp(m.group(2), out_dir, done))}"'
    return RSP_REF_RE.sub(one, text)


def stripped_rsp(path: str, out_dir: Path, done: Dict[str, Path]) -> Path:
    key = path.replace("\\", "/").lower()
    if key in done:
        return done[key]
    target = out_dir / f"{len(done):04d}_{ntpath.basename(path)}"
    done[key] = target
    lines = Path(path).read_text(encoding="utf-8-sig", errors="replace").splitlines()
    kept = [without_debug(line, out_dir, done) for line in lines if line.strip() not in DEBUG_LINES]
    out_dir.mkdir(parents=True, exist_ok=True)
    target.write_text("\n".join(kept) + "\n", encoding="utf-8")
    return target


def pch_actions(args, toolchain: str) -> List[Dict[str, Any]]:
    """The setup actions of a capture that build precompiled headers."""
    capture = json.loads((Path(args.quick_cache) / toolchain / "capture.json").read_text(encoding="utf-8"))
    return [dict(a) for a in capture["setup"] if a.get("type") == "Compile" and "PCH" in a.get("desc", "")]


def rsp_text(action: Dict[str, Any]) -> str:
    """The text of the response files an action's command line names, lower case with forward slashes."""
    texts = []
    for m in RSP_REF_RE.finditer(action["args"]):
        try:
            texts.append(Path(m.group(2)).read_text(encoding="utf-8-sig", errors="replace"))
        except OSError:
            pass
    return "\n".join(texts).replace("\\", "/").lower()


def uses_pch(action: Dict[str, Any], pch: Dict[str, Any]) -> bool:
    """Whether a compile includes the header the precompiled-header action builds (X.h for its X.h.obj)."""
    text = action.get("_rsp_text")
    if text is None:
        text = action["_rsp_text"] = rsp_text(action)
    for out in pch["outputs"]:
        if out.lower().endswith(".h.obj"):
            header = out[:-4].replace("\\", "/").lower()
            if f'"{header}"' in text:
                return True
    return False


def prepare_like_for_like(args, work: Path, jobs: List[Dict[str, Any]]) -> Dict[str, List[Dict[str, Any]]]:
    """With --with-pch, each toolchain's precompiled-header actions; with --no-debug, every action's
    command line (theirs and the jobs') rewritten to response files without debug information."""
    pchs: Dict[str, List[Dict[str, Any]]] = {"clang": [], "msvc": []}
    if not (args.with_pch or args.no_debug):
        return pchs
    for t in ("clang", "msvc"):
        pchs[t] = pch_actions(args, t)
        if args.no_debug:
            done: Dict[str, Path] = {}
            out_dir = work / "no-debug" / t
            for a in pchs[t] + [job[t] for job in jobs]:
                a["args"] = without_debug(a["args"], out_dir, done)
    return pchs


def our_pch_groups(jobs: List[Dict[str, Any]]) -> List[List[Dict[str, Any]]]:
    """The jobs that share every option but their main file, in order: each set shares one of our
    precompiled headers (ucc-frontend --pch-out makes it from any one job of the set)."""
    groups: Dict[Tuple[str, ...], List[Dict[str, Any]]] = {}
    for job in jobs:
        lines = Path(job["job_file"]).read_text(encoding="utf-8").splitlines()
        groups.setdefault(tuple(l for l in lines if not l.startswith("main ")), []).append(job)
    return list(groups.values())


def prepare_our_pch(args, work: Path, jobs: List[Dict[str, Any]]) -> List[Dict[str, Any]]:
    """With --with-pch, one precompile action of ours per set of jobs; each job of the set is given
    the image (job["our_pch"]), which its frontend command then starts from."""
    if not (args.with_pch or args.no_debug):
        return []
    (work / "pch").mkdir(parents=True, exist_ok=True)
    pchs = []
    for k, group in enumerate(our_pch_groups(jobs)):
        image = work / "pch" / f"{k:02d}.pch"
        for job in group:
            job["our_pch"] = image
        # (--ir --pch-obj: the prefix's exported functions go once into <image>.ll, compiled and
        # linked like any other module, and not into each compile that starts from it.)
        command = [str(Path(args.ucc_frontend).resolve()), "--jobs", windows_path(our_paths(work, group[0])["list"]),
                   "--pch-out", windows_path(image), "--ir", "--pch-obj"]
        if getattr(args, "no_debug", False):
            command.append("--no-debug-info")
        ll = Path(str(image) + ".ll")
        obj = Path(str(image) + ".obj")
        backend = [args.clang, *BACKEND_FLAGS, "-c", "-x", "ir", windows_path(ll), "-o", windows_path(obj)]
        pchs.append({"command": command, "backend": backend, "output": str(image), "ll": str(ll), "obj": str(obj),
                     "users": [j["name"] for j in group]})
    return pchs


def plan_action(id_: int, command: List[str], cwd: str, status: str, outputs: List[str], prereqs: List[int]) -> Dict[str, Any]:
    """One action in the format UBT's -WriteOutdatedActions writes and -Mode=Execute and ucc-build read."""
    return {"Id": id_, "Type": "Compile", "ArtifactMode": "None", "WorkingDirectory": cwd, "CommandPath": command[0],
            "CommandArguments": subprocess.list2cmdline(command[1:]), "CommandVersion": "", "CommandDescription": "Compile [x64]",
            "StatusDescription": status, "bCanExecuteRemotely": False, "bCanExecuteRemotelyWithSNDBS": False,
            "bCanExecuteRemotelyWithXGE": False, "bCanExecuteInUBA": True, "bCanExecuteInUBACrossArchitecture": False,
            "bIsClangCompiler": False, "bDeleteProducedItemsOnError": True, "bForceWarningsAsError": False,
            "bShouldOutputStatusDescription": True, "bShouldOutputLog": True, "bProducesImportLibrary": False, "Weight": 1.0,
            "PrerequisiteActions": prereqs, "ProducedItems": outputs, "PrerequisiteItems": []}


def write_plans(args, work: Path, jobs: List[Dict[str, Any]], pchs: Optional[Dict[str, List[Dict[str, Any]]]] = None,
                our_pchs: Optional[List[Dict[str, Any]]] = None) -> Dict[str, Path]:
    plans = {}
    (work / "plans").mkdir(parents=True, exist_ok=True)
    for t in ("clang", "msvc"):
        actions = []
        own_pchs = (pchs or {}).get(t, [])
        for k, a in enumerate(own_pchs):
            command = [a["exe"], *clang_args.split_command_line(a["args"])]
            actions.append(plan_action(len(jobs) + k, command, a["cwd"], a["desc"], list(a["outputs"]), []))
        for i, job in enumerate(jobs):
            a = job[t]
            command = [a["exe"], *clang_args.split_command_line(a["args"])]
            prereqs = [len(jobs) + k for k, pch in enumerate(own_pchs) if uses_pch(a, pch)]
            actions.append(plan_action(i, command, a["cwd"], ntpath.basename(a["source"]), list(a["outputs"]), prereqs))
        plans[t] = save(work, f"plans/{t}.json", {"Environment": {}, "Actions": actions})
    actions = []
    first_pch = 2 * len(jobs)
    for k, pch in enumerate(our_pchs or []):
        actions.append(plan_action(first_pch + 2 * k, pch["command"], str(REPO), f"PCH {k:02d}", [pch["output"], pch["ll"]], []))
        b = plan_action(first_pch + 2 * k + 1, pch["backend"], str(REPO), f"PCH {k:02d}.ll", [pch["obj"]], [first_pch + 2 * k])
        b["PrerequisiteItems"] = [pch["ll"]]
        actions.append(b)
    for i, job in enumerate(jobs):
        p = our_paths(work, job)
        status = ntpath.basename(job["clang"]["source"])
        prereqs = [first_pch + 2 * k for k, pch in enumerate(our_pchs or []) if job["name"] in pch["users"]]
        f = plan_action(2 * i, frontend_command(args, work, job), str(REPO), status, [str(p["ll"])], prereqs)
        f["PrerequisiteItems"] = [pch["output"] for pch in (our_pchs or []) if job["name"] in pch["users"]]
        actions.append(f)
        b = plan_action(2 * i + 1, backend_command(args, work, job), str(REPO), status + ".ll", [str(p["obj"])], [2 * i])
        b["PrerequisiteItems"] = [str(p["ll"])]
        actions.append(b)
    plans["ours"] = save(work, "plans/ours.json", {"Environment": {}, "Actions": actions})
    return plans


def plan_outputs(plan: Path) -> List[str]:
    return [o for a in json.loads(plan.read_text(encoding="utf-8"))["Actions"] for o in a["ProducedItems"]]


def run_set(label: str, command: List[str], outputs: List[str], log: Path) -> Dict[str, Any]:
    """One whole run of a runner (UBT or ucc-build): outputs deleted before, all present after."""
    for name in outputs:
        try:
            os.remove(name)
        except FileNotFoundError:
            pass
    busy0 = quick.machine_busy_seconds()
    start = time.perf_counter()
    with open(log, "wb") as out:
        proc, job = quick.start_in_job(subprocess.list2cmdline(command), str(REPO), {**os.environ, "UCC_BUILD_DISABLE": "1"}, output=out)
        proc.wait()
    wall = time.perf_counter() - start
    busy1 = quick.machine_busy_seconds()
    missing = [o for o in outputs if not os.path.exists(o)]
    return {"run": label, "exit_code": proc.returncode, "wall_s": round(wall, 3), "cpu_s": quick.job_cpu_seconds(job),
            "machine_cpu_s": None if busy0 is None else round(busy1 - busy0, 3), "missing": len(missing), "log": str(log)}


def per_file_round(args, work: Path, jobs: List[Dict[str, Any]], toolchain: str) -> Dict[str, Any]:
    start = time.perf_counter()
    rows: List[Dict[str, Any]] = []
    if toolchain == "ours":
        def one(job):
            f = run_process(frontend_command(args, work, job))
            b = run_process(backend_command(args, work, job))
            row = {"name": job["name"], "exit_code": f["exit_code"] or b["exit_code"], "wall_s": round(f["wall_s"] + b["wall_s"], 4),
                   "cpu_s": None if f["cpu_s"] is None or b["cpu_s"] is None else round(f["cpu_s"] + b["cpu_s"], 4),
                   "frontend_wall_s": f["wall_s"], "backend_wall_s": b["wall_s"]}
            row.update(parse_job_line(f["output"]) or {})
            return row
    else:
        def one(job):
            r = run_captured(job[toolchain])
            return {"name": job["name"], "exit_code": r["exit_code"], "wall_s": r["wall_s"], "cpu_s": r["cpu_s"]}
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        rows = list(pool.map(one, jobs))
    return {"wall_s": round(time.perf_counter() - start, 3), "cpu_s": round(sum(r["cpu_s"] or 0 for r in rows), 3),
            "failed": sum(1 for r in rows if r["exit_code"] != 0), "files": rows}


def cmd_time(args) -> int:
    work = Path(args.work)
    quick.set_affinity(0)
    jobs = load_jobs(args)
    if args.complete_only:
        keep = set(complete_names(work))
        jobs = [j for j in jobs if j["name"] in keep]
    write_job_lists(work, jobs)
    pchs = prepare_like_for_like(args, work, jobs)
    our_pchs = prepare_our_pch(args, work, jobs)
    plans = write_plans(args, work, jobs, pchs, our_pchs)
    for pch in our_pchs:
        # (The per-file runs use them, built once now; the whole-set runs build them again, counted.)
        for command in (pch["command"], pch["backend"]):
            r = run_process(command)
            if r["exit_code"] != 0:
                raise SystemExit(f"ours: {pch['output']} did not build:\n{r['output'][-2000:]}")
    for t, actions in pchs.items():
        if actions and args.no_debug:
            # (The per-file runs use them: built once now as their users will be.)
            for a in actions:
                r = run_captured(a)
                if r["exit_code"] != 0:
                    raise SystemExit(f"{t}: {a['desc']} did not build without debug information:\n{r['output'][-2000:]}")
    logs = work / "logs"
    logs.mkdir(parents=True, exist_ok=True)
    stay_awake()
    print(f"{len(jobs)} compiles per toolchain; {args.repeats} counted runs after one warm-up")

    runs = []
    ubt = [args.ubt, "-Mode=Execute"]
    ubt_tail = ["UnrealEditor", "Win64", "Development", *UBT_LOCAL_ONLY]
    for spec in args.runs.split(","):
        runner, toolchain = spec.split(":")
        if runner == "ubt":
            for_ubt = work / "plans" / f"{toolchain}-for-ubt.json"
            doc = json.loads(plans[toolchain].read_text(encoding="utf-8"))
            produced = {a["Id"]: a["ProducedItems"] for a in doc["Actions"]}
            for a in doc["Actions"]:
                a["PrerequisiteItems"] = [o for b in a["PrerequisiteActions"] for o in produced[b]]
            for_ubt.write_text(json.dumps(doc), encoding="utf-8")
            command = [*ubt, f"-Actions={for_ubt}", *ubt_tail]
        else:
            command = [args.ucc_build, "run", str(plans[toolchain]), "--quiet", "--history", str(work / f"history-{toolchain}.txt")]
            if args.server and toolchain != "ours":
                command += ["--server", args.server]
        runs.append((spec, command, plan_outputs(plans[toolchain])))

    results: Dict[str, Any] = {"jobs": args.jobs, "repeats": args.repeats, "files": [j["name"] for j in jobs],
                               "with_pch": bool(args.with_pch or args.no_debug), "no_debug": bool(args.no_debug),
                               "pch_actions": {**{t: len(a) for t, a in pchs.items()}, "ours": len(our_pchs)},
                               "complete_only": args.complete_only, "sets": {s: [] for s, _, _ in runs},
                               "per_file": {t: [] for t in TOOLCHAINS}}
    if not args.no_sets:
        for rep in range(args.repeats + 1):
            order = runs if rep % 2 == 0 else list(reversed(runs))
            for spec, command, outputs in order:
                r = run_set(spec, command, outputs, logs / f"{spec.replace(':', '-')}-{rep}.log")
                r["warmup"] = rep == 0
                note = "" if r["exit_code"] == 0 and not r["missing"] else f"  FAILED exit {r['exit_code']}, {r['missing']} outputs missing"
                what = "warm-up" if rep == 0 else f"run {rep}"
                print(f"  {what} {spec:16s} wall {r['wall_s']:8.2f} s  CPU {r['cpu_s'] or 0:8.1f} s{note}")
                results["sets"][spec].append(r)
                save(work, "time.json", results)
    if not args.no_per_file:
        for rep in range(args.repeats + 1):
            order = TOOLCHAINS if rep % 2 == 0 else tuple(reversed(TOOLCHAINS))
            for t in order:
                r = per_file_round(args, work, jobs, t)
                r["warmup"] = rep == 0
                print(f"  {'warm-up' if rep == 0 else f'run {rep}'} per file {t:6s} wall {r['wall_s']:8.2f} s  CPU {r['cpu_s']:8.1f} s  failed {r['failed']}")
                results["per_file"][t].append(r)
                save(work, "time.json", results)
    return 0


def stay_awake() -> None:
    if os.name == "nt":
        import ctypes
        ctypes.windll.kernel32.SetThreadExecutionState(0x80000000 | 0x00000001)


# --------------------------------------------------------------------------- report

def median(values: List[float]) -> Optional[float]:
    values = [v for v in values if v is not None]
    return round(statistics.median(values), 3) if values else None


def counted(runs: List[Dict[str, Any]]) -> List[Dict[str, Any]]:
    return [r for r in runs if not r.get("warmup") and r.get("exit_code", 0) == 0 and not r.get("missing") and not r.get("failed")]


def fmt(v: Optional[float], digits: int = 1) -> str:
    return "" if v is None else f"{v:.{digits}f}"


def cmd_report(args) -> int:
    work = Path(args.work)
    lines = ["# Our frontend + LLVM against clang-cl and MSVC", ""]
    objects = load(work, "objects.json") if (work / "objects.json").exists() else None
    if objects:
        s = objects["summary"]
        lines += ["## Objects", "",
                  f"{s['objects']} of {s['files']} translation units became object files; {s['complete']} of them from complete modules "
                  f"(no function left out). {s['generated']} of {s['functions']} functions generated.", ""]
        incomplete = [r for r in objects["files"] if not r["complete"]]
        if incomplete:
            lines += ["Not complete: " + ", ".join(f"{r['name']} ({r['not_generated']})" for r in incomplete), ""]
    link = load(work, "link.json") if (work / "link.json").exists() else None
    if link:
        mods = link["modules"]
        lines += ["## Link check", "", f"{sum(1 for m in mods if m['ok'])} of {len(mods)} module DLLs link with our objects in place of clang-cl's"
                  f"{' (complete modules only)' if link['complete_only'] else ''}.", "",
                  "| DLL | our objects | of | links | first error |", "|---|---|---|---|---|"]
        for m in mods:
            lines.append(f"| {m['dll']} | {m['objects_swapped']} | {m['objects']} | {'yes' if m['ok'] else 'no'} | {m.get('error', '')} |")
        lines.append("")
    timing = load(work, "time.json") if (work / "time.json").exists() else None
    if timing:
        lines += ["## Whole set through UBT or ucc-build", "",
                  f"{len(timing['files'])} compiles; median of {timing['repeats']} runs after one warm-up run that is not counted. "
                  "CPU is every process the runner started.", "",
                  "| runner : compiler | wall s | CPU s | runs |", "|---|---|---|---|"]
        for spec, runs in timing["sets"].items():
            c = counted(runs)
            lines.append(f"| {spec} | {fmt(median([r['wall_s'] for r in c]), 2)} | {fmt(median([r['cpu_s'] for r in c]))} | {len(c)} of {sum(1 for r in runs if not r.get('warmup'))} |")
        lines += ["", f"## Per file ({timing['jobs']} at a time)", ""]
        per = {t: counted(timing["per_file"].get(t, [])) for t in TOOLCHAINS}
        lines += ["| compiler | wall s | CPU s (sum over files) |", "|---|---|---|"]
        for t in TOOLCHAINS:
            lines.append(f"| {t} | {fmt(median([r['wall_s'] for r in per[t]]), 2)} | {fmt(median([r['cpu_s'] for r in per[t]]))} |")
        ours = per["ours"]
        if ours:
            parts = {k: median([sum(f.get(k, 0) for f in r["files"]) for r in ours]) for k in ("pp_s", "parse_s", "sema_ir_s", "backend_wall_s")}
            lines += ["", "Where our time goes (seconds summed over files, median run):", "",
                      f"preprocess {fmt(parts['pp_s'])}, parse {fmt(parts['parse_s'])}, sema + IR {fmt(parts['sema_ir_s'])}, "
                      f"LLVM {fmt(parts['backend_wall_s'])}."]
            if objects:
                b = {k: sum(r.get(k, 0) for r in objects["files"]) for k in TIME_REPORT_ROWS.values()}
                lines.append(f"Inside LLVM (one -ftime-report run): reading the module {fmt(b['read_s'])}, optimising {fmt(b['optimize_s'])}, "
                             f"machine code {fmt(b['codegen_s'])}.")
        lines += ["", "| file | ours wall | ours CPU | clang-cl wall | clang-cl CPU | MSVC wall | MSVC CPU |", "|---|---|---|---|---|---|---|"]
        for name in timing["files"]:
            cells = []
            for t in TOOLCHAINS:
                rows = [f for r in per[t] for f in r["files"] if f["name"] == name]
                cells += [fmt(median([f["wall_s"] for f in rows]), 2), fmt(median([f["cpu_s"] for f in rows]), 2)]
            lines.append(f"| {name} | " + " | ".join(cells) + " |")
    with_pch = bool(timing and timing.get("with_pch"))
    no_debug = bool(timing and timing.get("no_debug"))
    pchs = (timing or {}).get("pch_actions") or {}
    pch_rule = ("- All three build the precompiled headers the compiles use in every whole-set run, and that time is counted "
                f"(ours {pchs.get('ours', 0)}, clang-cl {pchs.get('clang', 0)}, MSVC {pchs.get('msvc', 0)}); the per-file rows are the compiles alone, "
                "the precompiled headers built before. "
                if with_pch else "- clang-cl and MSVC run the command lines UBT wrote, with their precompiled headers already built (not counted). ")
    lines += ["", "## Rules", "",
              pch_rule + ("Ours is ucc-frontend --pch-out, one for each set of compiles that share every option but the main file."
                          if with_pch and pchs.get("ours") else "Our frontend reads every header as text, every time."),
              "- No toolchain writes debug information (ours runs with --no-debug-info; clang-cl and MSVC run copies of their response files without /Z7)."
              if no_debug else "- All three write CodeView debug information (/Z7).",
              "- Every set runs once to warm the file cache, uncounted; then the toolchains take turns.",
              "- UBT runs with -NoXGE -NoSNDBS -NoFASTBuild -UBADisableRemote -UBADisableHorde -nocache: nothing leaves this machine.",
              "- ucc-build keeps a history file, so its counted runs start the longest actions first.", ""]
    path = work / "report.md"
    path.write_text("\n".join(lines), encoding="utf-8")
    print(path)
    return 0


# --------------------------------------------------------------------------- main

def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("command", choices=["objects", "link", "time", "report"])
    parser.add_argument("--work", default=str(REPO / "bench-results" / "frontend-vs-compilers"))
    parser.add_argument("--jobs-dir", default=str(REPO / "bench-results" / "sema-compare"))
    parser.add_argument("--quick-cache", default=str(REPO / "bench-results" / "quick-cache"))
    parser.add_argument("--ucc-frontend", "--sema-dump", default=str(REPO / "build" / "release" / "bin" / ("ucc-frontend.exe" if os.name == "nt" else "ucc-frontend")))
    parser.add_argument("--ucc-build", default=str(REPO / "build" / "default" / "src" / "exec" / "Release" / "ucc-build.exe"))
    parser.add_argument("--server", default=None, help="ucc-build sends the clang-cl and cl compiles to this compile server")
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang++.exe", help="the LLVM backend for our modules")
    parser.add_argument("--ubt", default=str(REPO / "engine" / "Engine" / "Binaries" / "DotNET" / "UnrealBuildTool" / "UnrealBuildTool.exe"))
    parser.add_argument("--link-plan", default=str(REPO / "bench-results" / "executor-dev" / "clang-nonunity" / "actions.json"),
                        help="the non-unity editor build's action file (-WriteOutdatedActions), whose link commands are rerun")
    parser.add_argument("--jobs", type=int, default=len(quick.processor_cores()) or os.cpu_count() or 1,
                        help="processes at once for objects and per-file runs (default: one per physical core)")
    parser.add_argument("--repeats", type=int, default=3)
    parser.add_argument("--runs", default="ubt:msvc,ubt:clang,ucc-build:ours,ucc-build:msvc,ucc-build:clang",
                        help="whole-set runs, runner:compiler (runner is ubt or ucc-build), comma separated")
    parser.add_argument("--complete-only", action="store_true", help="only the files whose module is complete")
    parser.add_argument("--no-sets", action="store_true", help="time: skip the whole-set runs")
    parser.add_argument("--no-per-file", action="store_true", help="time: skip the per-file runs")
    parser.add_argument("--with-pch", action="store_true", help="time: build and count every toolchain's precompiled headers in every run, ours included")
    parser.add_argument("--no-debug", action="store_true", help="time: no toolchain writes debug information (implies --with-pch)")
    args = parser.parse_args()
    args.work = str(Path(args.work).resolve())
    Path(args.work).mkdir(parents=True, exist_ok=True)
    return {"objects": cmd_objects, "link": cmd_link, "time": cmd_time, "report": cmd_report}[args.command](args)


if __name__ == "__main__":
    sys.exit(main())
