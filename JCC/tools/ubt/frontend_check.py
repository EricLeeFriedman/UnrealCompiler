#!/usr/bin/env python3
r"""Check that the clang-cl drop-in makes the objects tools/bench/full_build.py makes.

The drop-in is our shim installed as clang-cl.exe with `frontend = 1` (install-toolchain.ps1
-Frontend): stock UBT runs it, and it compiles each .cpp file with our frontend and LLVM
(src/server/cc_compile.h). full_build.py makes the same objects by planning the build itself. For
each compile of UBT's action file this runs both:

  full_build  compile_suite.write_job, jcc-frontend --ir --no-debug-info, then clang with full_build's
              BACKEND_FLAGS, as full_build.py plans them
  drop-in     the toolchain's clang-cl.exe on the action's own arguments, with /Fo and
              /clang:-MF moved into --work, as UBT would run it

and compares the two objects byte for byte. Both use __DATE__ "Jan  1 2026" (SOURCE_DATE_EPOCH),
as compile suite jobs do. Results:

  identical       both made an object of ours, and they are the same bytes
  different       both made one, and they differ: a bug
  both-clang-cl   full_build's module is incomplete or failed, and the drop-in fell back to clang-cl
  fell-back       full_build made an object of ours but the drop-in gave the compile to clang-cl
  only-drop-in    the drop-in made one where full_build's module was incomplete

`fell-back`, `only-drop-in` and `different` are mismatches; the exit code is 1 if there is any.
With --include-others, the compiles full_build.py leaves to clang-cl (PCH creation) are run
through the drop-in too and must go to clang-cl (`both-clang-cl`).

    python tools\ubt\frontend_check.py --actions bench-results\compile-suite\actions.json ^
        --toolchain jcc-toolchain --jcc-frontend build\release\bin\jcc-frontend.exe --sample 50

The drop-in's dependency file (/clang:-MF) must exist and name the source; that is checked too.
"""
from __future__ import annotations

import argparse
import json
import ntpath
import os
import random
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Any, Dict, List

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
sys.path.insert(0, str(REPO / "tools" / "sema"))
sys.path.insert(0, str(REPO / "tools" / "pp"))
sys.path.insert(0, str(REPO / "tools" / "bench"))
import clang_args  # noqa: E402
import compile_suite  # noqa: E402
from compare_with_clang import SOURCE_DATE_EPOCH  # noqa: E402
from full_build import BACKEND_FLAGS, is_our_compile, section_flags  # noqa: E402

WINDOWS = os.name == "nt"
EXE = ".exe" if WINDOWS else ""
MISMATCHES = ("different", "fell-back", "only-drop-in")


def is_clang_cl_compile(a: Dict[str, Any]) -> bool:
    return a.get("Type") == "Compile" and "clang-cl" in ntpath.basename(a.get("CommandPath", "")).lower()


def redirect_outputs(args: List[str], obj: str, dep: str) -> List[str]:
    """The compile's arguments with its object and dependency file moved: /Fo and /clang:-MF."""
    out = []
    for arg in args:
        if arg.startswith(("/Fo", "-Fo")):
            out.append("/Fo" + obj)
        elif arg.startswith("/clang:-MF"):
            out.append("/clang:-MF" + dep)
        else:
            out.append(arg)
    return out


def classify(full_build_object: bool, drop_in_object: bool, same: bool) -> str:
    if full_build_object and drop_in_object:
        return "identical" if same else "different"
    if full_build_object:
        return "fell-back"
    if drop_in_object:
        return "only-drop-in"
    return "both-clang-cl"


def run_full_build(a: Dict[str, Any], name: str, work: Path, jcc_frontend: str, clang: str, clang_cl: str, predefines: Dict) -> Dict[str, Any]:
    """full_build.py's two actions for one compile. The object, or why there is none."""
    jobs = work / "jobs"
    jobs.mkdir(parents=True, exist_ok=True)
    job = jobs / f"{name}.job"
    if not is_our_compile(a):
        return {"object": None, "why": "full_build.py leaves it to clang-cl"}
    if not compile_suite.write_job(clang_cl, a, str(job), str(jobs), predefines):
        return {"object": None, "why": "no job"}
    out = work / "full_build" / name
    out.parent.mkdir(parents=True, exist_ok=True)
    listing = jobs / f"{name}.txt"
    listing.write_text(f"{job}\t{out}\n", encoding="utf-8", newline="\n")
    r = subprocess.run([jcc_frontend, "--jobs", str(listing), "--ir", "--no-debug-info"], capture_output=True, text=True, errors="replace")
    ll = Path(f"{out}.ll")
    if r.returncode != 0 or not ll.exists():
        return {"object": None, "why": f"jcc-frontend exit code {r.returncode}"}
    if any(line.startswith("; not generated") for line in ll.read_text(encoding="utf-8", errors="replace").splitlines()):
        return {"object": None, "why": "incomplete module"}
    # The object keeps the module file's name (its .file symbol), so the module gets the name the
    # drop-in gives its own: <object>.jcc.ll.
    obj = Path(f"{out}.obj")
    named = Path(f"{obj}.jcc.ll")
    ll.replace(named)
    sections = section_flags(clang_args.flatten(a["CommandArguments"], a["WorkingDirectory"]))
    r = subprocess.run([clang, *BACKEND_FLAGS, *sections, "-c", "-x", "ir", str(named), "-o", str(obj)], capture_output=True, text=True, errors="replace")
    if r.returncode != 0:
        return {"object": None, "why": "LLVM rejected the module: " + r.stderr[-300:]}
    return {"object": str(obj)}


def run_drop_in(a: Dict[str, Any], name: str, work: Path, shim: str) -> Dict[str, Any]:
    """The toolchain's clang-cl.exe on the compile, its outputs moved into `work`."""
    cwd = a["WorkingDirectory"]
    args = clang_args.expand_response_files(clang_args.split_command_line(a["CommandArguments"]), cwd)
    out = work / "drop_in"
    out.mkdir(parents=True, exist_ok=True)
    obj, dep = out / f"{name}.obj", out / f"{name}.d"
    for stale in (obj, dep):
        if stale.exists():
            stale.unlink()
    rsp = out / f"{name}.rsp"
    rsp.write_text(subprocess.list2cmdline(redirect_outputs(args, str(obj), str(dep))), encoding="utf-8")
    env = dict(os.environ, SOURCE_DATE_EPOCH=SOURCE_DATE_EPOCH, JCC_VERBOSE="1")
    env.pop("JCC_FRONTEND", None)
    r = subprocess.run([shim, f"@{rsp}"], cwd=cwd, capture_output=True, text=True, errors="replace", env=env)
    ours = "compiled by our frontend" in r.stderr
    result = {"exit_code": r.returncode, "ours": ours, "object": str(obj) if ours and obj.exists() else None,
              "stderr": r.stderr[-2000:]}
    if any(arg.startswith("/clang:-MF") for arg in args):
        text = dep.read_text(encoding="utf-8", errors="replace") if dep.exists() else ""
        source = compile_suite.action_source(a) or ""
        result["depfile_ok"] = bool(text) and ntpath.basename(source).replace(" ", "\\ ").lower() in text.lower()
    return result


def check(actions: List[Dict[str, Any]], work: Path, shim: str, jcc_frontend: str, clang: str, clang_cl: str) -> List[Dict[str, Any]]:
    predefines: Dict = {}
    rows = []
    for index, a in enumerate(actions):
        name = f"{index:04d}_{ntpath.basename(a['ProducedItems'][0]) if a.get('ProducedItems') else 'compile'}"
        fb = run_full_build(a, name, work, jcc_frontend, clang, clang_cl, predefines)
        di = run_drop_in(a, name, work, shim)
        same = bool(fb["object"] and di["object"]) and Path(fb["object"]).read_bytes() == Path(di["object"]).read_bytes()
        result = classify(fb["object"] is not None, di["object"] is not None, same)
        row = {"name": name, "result": result, "full_build": fb.get("why", "ours"), "drop_in_exit_code": di["exit_code"]}
        if "depfile_ok" in di:
            row["depfile_ok"] = di["depfile_ok"]
            if not di["depfile_ok"] and di["exit_code"] == 0:
                row["result"] = result = "bad-depfile"
        if result != "identical":
            row["drop_in_stderr"] = di["stderr"]
        rows.append(row)
        print(f"{name}: {result} (full_build: {row['full_build']}; drop-in exit code {di['exit_code']})", flush=True)
    return rows


def main(argv=None) -> int:
    compile_suite.move_old_work_dir()
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--actions", required=True, help="UBT's actions (tools/sema/compile_suite.py export)")
    parser.add_argument("--toolchain", required=True, help="the folder install-toolchain.ps1 -Frontend made (bin\\clang-cl.exe)")
    parser.add_argument("--jcc-frontend", "--sema-dump", required=True)
    parser.add_argument("--clang", default=None, help="the LLVM step; default: jcc.cfg's clang, else clang beside the real clang-cl")
    parser.add_argument("--clang-cl", default=None, help="lists the predefined macros; default: jcc.cfg's real_compiler")
    parser.add_argument("--work", default=str(REPO / "bench-results" / "frontend-check"))
    parser.add_argument("--sample", type=int, default=50, help="how many compiles (0: all)")
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--only", action="append", default=[], help="only compiles whose object path has this text")
    parser.add_argument("--include-others", action="store_true", help="also the clang-cl compiles full_build.py leaves to clang-cl")
    args = parser.parse_args(argv)

    shim = str(Path(args.toolchain) / "bin" / f"clang-cl{EXE}")
    config = {}
    for line in (Path(args.toolchain) / "bin" / "jcc.cfg").read_text(encoding="utf-8-sig").splitlines():
        key, eq, value = line.partition("=")
        if eq and not key.strip().startswith("#"):
            config[key.strip()] = value.strip()
    if config.get("frontend", "0") == "0":
        print(f"{args.toolchain} has no frontend = 1 in its jcc.cfg: run install-toolchain.ps1 -Frontend")
        return 2
    clang_cl = args.clang_cl or config["real_compiler"]
    clang = args.clang or config.get("clang") or str(Path(clang_cl).with_name(f"clang{EXE}"))

    exported = json.loads(Path(args.actions).read_text(encoding="utf-8-sig"))
    picked = [a for a in exported["Actions"] if (is_our_compile(a) or (args.include_others and is_clang_cl_compile(a)))
              and (not args.only or any(o.lower() in (a.get("ProducedItems") or [""])[0].lower() for o in args.only))]
    if args.sample and len(picked) > args.sample:
        picked = random.Random(args.seed).sample(picked, args.sample)
    work = Path(args.work).resolve()
    if work.exists():
        shutil.rmtree(work)
    rows = check(picked, work, shim, str(Path(args.jcc_frontend).resolve()), clang, clang_cl)
    counts: Dict[str, int] = {}
    for row in rows:
        counts[row["result"]] = counts.get(row["result"], 0) + 1
    bad = [r for r in rows if r["result"] in MISMATCHES or r["result"] == "bad-depfile"]
    (work / "results.json").write_text(json.dumps({"counts": counts, "rows": rows}, indent=1), encoding="utf-8")
    print(f"{len(rows)} compiles: " + ", ".join(f"{k} {v}" for k, v in sorted(counts.items())) + f" ({work / 'results.json'})")
    print("RESULT: " + ("the drop-in makes full_build.py's objects" if not bad else f"{len(bad)} mismatches"))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
