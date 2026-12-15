#!/usr/bin/env python3
r"""Our frontend on many more of the editor build's compiles than the quick benchmark's 72.

Three steps, each its own command, each writing into --work (bench-results/compile-suite):

  export  UBT writes the action graph of the quick benchmark's target (the non-unity BlankCpp
          editor build, clang-cl), building nothing: actions.json.
  jobs    A sample of its C++ compiles is turned into ucc-frontend job files, as
          tools/sema/compare_layouts.py does for the 72: per module, the files ordered by the
          SHA-1 of their name and the first --per-module taken (0: all of them).
  run     ucc-frontend --ir runs on each job (--jobs at a time, each with a time limit) and the
          report says which compiles are complete (every function and every variable's initializer
          generated, no errors: an object file that would link), which
          are not and why, and which crash or time out: report.md and results.json.

    python tools/sema/compile_suite.py export
    python tools/sema/compile_suite.py jobs [--per-module 10]
    python tools/sema/compile_suite.py run [--jobs 8] [--timeout 120]

Two more carry the compile suite to a machine without the engine build, MSVC or the Windows SDK
(a Linux machine; docs/developing-on-linux.md):

  pack    (Windows, after jobs and run) ucc-frontend --deps lists every file each job reads; those
          files, except the engine's own files that git tracks at the pinned commit, go into
          compile-suite-inputs-<engine sha>.tar.gz (split into parts under 1.9 GB) with the job files,
          predefines, results.json and manifest.json, under --work/pack.
  unpack  (anywhere) rebuilds a work folder from the archive and an engine clone at the same
          commit. Files keep their Windows paths, drive X: under <work>/root/X, so
          run --windows-root <work>/root reads the job files as they are.
  diff    compares two results.json, job by job.

    python tools/sema/compile_suite.py pack
    python3 tools/sema/compile_suite.py --work /tmp/compile-suite unpack *inputs-*.tar.gz* --engine ~/UnrealEngine
    python3 tools/sema/compile_suite.py --work /tmp/compile-suite run --ucc-frontend build/release/bin/ucc-frontend --windows-root /tmp/compile-suite/root
    python3 tools/sema/compile_suite.py diff /tmp/compile-suite/expected-results.json /tmp/compile-suite/results.json

The compiles read the engine's own Intermediate folder (generated headers, response files), so
UBT's makefile and the headers it writes must be there: export writes them. Nothing is built.
"""
from __future__ import annotations

import argparse
import collections
import concurrent.futures
import hashlib
import json
import os
import re
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, os.path.join(REPO, "tools", "pp"))
sys.path.insert(0, os.path.join(REPO, "tools", "bench"))
import clang_args  # noqa: E402
from compare_with_clang import DATE, SOURCE_DATE_EPOCH, TIME, split_job  # noqa: E402

# The objects of the compiles our frontend takes: of a C++ file by any extension clang-cl reads as
# C++, or of a C file (UBT names an object <file>.<extension>.obj).
OUR_OBJECTS = (".cpp.obj", ".cc.obj", ".cxx.obj", ".cp.obj", ".c++.obj", ".c.obj")


def cmd_export(args) -> int:
    import bench  # (Windows: runs UBT)
    cfg = bench.load_config(None)
    engine = bench.resolve_engine_root(argparse.Namespace(engine=None), cfg)
    q = cfg["quick"]
    proj = cfg["projects"][q["project"]]
    v = bench.Vars(engine, bench.project_dir(proj, bench.Vars(engine)))
    runner = bench.Runner(False, False)
    os.makedirs(args.work, exist_ok=True)
    actions = os.path.join(args.work, "actions.json")
    cmd = bench.ubt_command(cfg, v, proj, "clang", "off", timing=False,
                            extra=[f"-WriteOutdatedActions={actions}", f"-Log={os.path.join(args.work, 'ubt.log')}"])
    bench.forget_makefiles(cfg, proj, v, runner)
    code, wall = runner.run(cmd, bench.Path(args.work) / "stdout.log", env=bench.toolchain_env(cfg, v, "clang"))
    if code != 0 or not os.path.exists(actions):
        print(f"UBT could not export its actions (exit code {code}); see {os.path.join(args.work, 'stdout.log')}")
        return 1
    print(f"actions.json written in {wall:.0f} s")
    return 0


def action_source(a) -> str | None:
    """The source file a compile action of UBT's compiles."""
    return split_job(clang_args.flatten(a["CommandArguments"], a["WorkingDirectory"]))[0]


def write_job(clang: str, a, job_file: str, predefines_dir: str, predefines: dict) -> bool:
    """A ucc-frontend job file for UBT's compile action `a` (clang-cl): its folder, source, search
    directories, forced includes, packing, and clang's own predefined macros for its flags, written
    once for each set of flags into predefines_dir (`predefines` remembers them). False, with a
    message, where clang cannot list those."""
    cwd = a["WorkingDirectory"]
    flat = clang_args.flatten(a["CommandArguments"], cwd)
    source, includes, systems, forced, rest = split_job(flat)
    if source is None:
        return False
    for arg in rest:
        if arg.startswith("-resource-dir="):
            systems.insert(0, arg[len("-resource-dir="):] + "\\include")
    pack = 0
    for arg in flat:
        if arg.startswith(("/Zp", "-Zp")):
            pack = int(arg[3:]) if arg[3:].isdigit() else 1
    deplibs = runtime_libraries(flat)
    lang_c = is_c_compile(flat, source)
    key = (cwd, tuple(rest), lang_c)
    if key not in predefines:
        # (C's macros from an empty .c file: C has its own.)
        empty = os.path.join(predefines_dir, "empty.c" if lang_c else "empty.cpp")
        if not os.path.exists(empty):
            open(empty, "w").close()
        path = os.path.join(predefines_dir, f"predefines_{len(predefines)}.h")
        env = dict(os.environ, SOURCE_DATE_EPOCH=SOURCE_DATE_EPOCH)
        result = subprocess.run([clang, empty, *rest, "-E", "-Xclang", "-dM"], cwd=cwd, capture_output=True, env=env)
        if result.returncode != 0:
            print(f"clang could not list its predefined macros for {source}:\n{result.stderr.decode(errors='replace')[:500]}")
            return False
        open(path, "wb").write(result.stdout.replace(b"\r\n", b"\n"))
        predefines[key] = path
    with open(job_file, "w", encoding="utf-8", newline="\n") as f:
        f.write(f"cwd {cwd}\nmain {source}\npredefines {predefines[key]}\ndate {DATE}\ntime {TIME}\npack {pack}\n")
        f.writelines(f"I {d}\n" for d in includes)
        f.writelines(f"S {d}\n" for d in systems)
        f.writelines(f"FI {d}\n" for d in forced)
        f.writelines(f"deplib {d}\n" for d in deplibs)
        f.write(f"lang {'c' if lang_c else 'c++'}\n")
    return True


def is_c_compile(flat, source: str) -> bool:
    """Whether clang-cl compiles `source` as C: /TC, or a .c file without /TP (the last of the two
    counts), as src/server/cc_args.cpp reads it."""
    lang_c = source.lower().endswith(".c")
    for arg in flat:
        if arg in ("/TC", "-TC"):
            lang_c = True
        elif arg in ("/TP", "-TP"):
            lang_c = False
    return lang_c


def runtime_libraries(flat) -> list:
    """The libraries clang-cl's object names for the linker for its runtime flags, in its order:
    /MD msvcrt, /MDd msvcrtd, /MT (the default) libcmt, /MTd libcmtd, then oldnames; none with /Zl."""
    runtime = "libcmt"
    for arg in flat:
        flag = arg[1:] if arg[:1] in ("/", "-") else ""
        if flag == "Zl":
            return []
        runtime = {"MD": "msvcrt", "MDd": "msvcrtd", "MT": "libcmt", "MTd": "libcmtd"}.get(flag, runtime)
    return [runtime, "oldnames"]


def cmd_jobs(args) -> int:
    exported = json.load(open(os.path.join(args.work, "actions.json"), encoding="utf-8-sig"))
    # A C++ or C compile: its object is <module folder>/<file>.cpp.obj (or .cc.obj, .c.obj...), and its source
    # is named in its response file.
    compiles = [a for a in exported["Actions"] if a.get("Type") == "Compile" and "clang-cl" in os.path.basename(a.get("CommandPath", "")).lower()
                and len(a.get("ProducedItems", [])) != 0 and a["ProducedItems"][0].lower().endswith(OUR_OBJECTS)]
    by_module = collections.defaultdict(list)
    for a in compiles:
        by_module[os.path.basename(os.path.dirname(a["ProducedItems"][0]))].append(a)
    picked = []
    for module in sorted(by_module):
        group = sorted(by_module[module], key=lambda a: hashlib.sha1(os.path.basename(a["ProducedItems"][0]).lower().encode()).hexdigest())
        picked += group if args.per_module == 0 else group[:args.per_module]
    jobs_dir = os.path.join(args.work, "jobs")
    os.makedirs(jobs_dir, exist_ok=True)
    predefines = {}
    written = []
    for index, a in enumerate(picked):
        source = action_source(a)
        if source is None:
            continue
        name = f"{index:04d}_{os.path.basename(os.path.dirname(a['ProducedItems'][0]))}_{os.path.basename(source)}"
        if write_job(args.clang, a, os.path.join(jobs_dir, name + ".job"), jobs_dir, predefines):
            written.append(name)
    json.dump({"modules": len(by_module), "compiles": len(compiles), "jobs": written}, open(os.path.join(args.work, "jobs.json"), "w"), indent=1)
    print(f"{len(compiles)} compiles in {len(by_module)} modules; {len(written)} jobs written to {jobs_dir}")
    return 0


NOT_GENERATED = re.compile(r"^; not generated: (\S+): (.*)$", re.M)
WHERE = re.compile(r"^; not generated: \S+: (.*)\n;   at (.*)$", re.M)
# A namespace variable whose initializer was not generated: "the initializer of NAME: why".
INITIALIZER = re.compile(r"^; not generated: the initializer of (\S+?)(?:: (.*))?$", re.M)


def verify_module(clang: str, ll: str) -> str:
    """LLVM's own check of the module (parsed and verified, nothing generated): "" if it takes
    it, else its first error."""
    r = subprocess.run([clang, "-Wno-override-module", "--target=x86_64-pc-windows-msvc", "-x", "ir", "-S", "-emit-llvm", "-o", os.devnull, ll],
                       capture_output=True, text=True, errors="replace")
    if r.returncode == 0:
        return ""
    errors = [line for line in r.stderr.splitlines() if "error" in line]
    return (errors[0] if errors else r.stderr.strip()[-300:] or "rejected")[:300]


def run_one(ucc_frontend: str, work: str, name: str, timeout: int, extra=(), verify_clang: str = ""):
    jobs_dir = os.path.join(work, "jobs")
    out_dir = os.path.join(work, "out")
    listing = os.path.join(out_dir, name + ".list")
    with open(listing, "w", encoding="utf-8") as f:
        f.write(os.path.join(jobs_dir, name + ".job") + "\t" + os.path.join(out_dir, name) + "\n")
    start = time.time()
    try:
        r = subprocess.run([ucc_frontend, "--jobs", listing, "--ir", "--no-debug-info", *extra], capture_output=True, text=True, timeout=timeout, errors="replace")
    except subprocess.TimeoutExpired:
        return {"name": name, "status": "timeout", "seconds": timeout}
    seconds = time.time() - start
    result = {"name": name, "seconds": round(seconds, 2), "code": r.returncode}
    m = re.search(r" errors (\d+)", r.stdout)
    result["errors"] = int(m.group(1)) if m else -1
    m = re.search(r" functions (\d+) generated (\d+)", r.stdout)
    result["functions"], result["generated"] = (int(m.group(1)), int(m.group(2))) if m else (0, 0)
    ll = os.path.join(out_dir, name + ".ll")
    reasons = []
    if os.path.exists(ll):
        text = open(ll, encoding="utf-8", errors="replace").read()
        reasons = [why for _name, why in NOT_GENERATED.findall(text)]
        result["not_generated_names"] = [name for name, _why in NOT_GENERATED.findall(text)]
        result["not_generated_at"] = [f"{where} {why}" for why, where in WHERE.findall(text)]
        result["initializers_not_generated"] = [f"{var}: {why or 'not a constant'}" for var, why in INITIALIZER.findall(text)]
        if verify_clang and not reasons and not result["initializers_not_generated"]:
            invalid = verify_module(verify_clang, ll)
            if invalid:
                result["invalid_ir"] = invalid.replace(ll, name + ".ll")
        os.remove(ll)  # (hundreds of them: only what is said of them is kept)
    result["not_generated"] = reasons
    if r.returncode not in (0, 1) or not m:
        result["status"] = "crash"
        result["stderr"] = (r.stderr or r.stdout)[-400:]
    elif result["errors"] != 0:
        result["status"] = "errors"
    elif reasons or result.get("initializers_not_generated") or result["generated"] != result["functions"]:
        # (A variable whose initializer was not generated is left undefined: the object file
        # would not link.)
        result["status"] = "incomplete"
    elif result.get("invalid_ir"):
        # (Every function generated, in a module LLVM does not take.)
        result["status"] = "invalid"
    else:
        result["status"] = "complete"
    return result


def cmd_run(args) -> int:
    names = json.load(open(os.path.join(args.work, "jobs.json")))["jobs"]
    if args.only:
        names = [n for n in names if any(o in n for o in args.only)]
    os.makedirs(os.path.join(args.work, "out"), exist_ok=True)
    ucc_frontend = os.path.abspath(args.ucc_frontend)
    start = time.time()
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
        extra = ["--windows-root", os.path.abspath(args.windows_root)] if args.windows_root else []
        results = list(pool.map(lambda n: run_one(ucc_frontend, args.work, n, args.timeout, extra, args.verify_with or ""), names))
    wall = time.time() - start
    counts = collections.Counter(r["status"] for r in results)
    reasons = collections.Counter(why for r in results for why in r.get("not_generated", []))
    json.dump({"wall_s": wall, "counts": counts, "results": results}, open(os.path.join(args.work, "results.json"), "w"), indent=1)
    lines = [f"# UE compile suite: {len(results)} compiles", "",
             f"{counts['complete']} complete, {counts['incomplete']} with functions or initializers not generated, {counts['errors']} with errors, "
             + (f"{counts['invalid']} complete but rejected by LLVM, " if args.verify_with else "") +
             f"{counts['crash']} crashed, {counts['timeout']} timed out ({args.timeout} s). Wall {wall:.0f} s at {args.jobs} at a time.", "",
             "## Why functions were not generated", ""]
    lines += [f"- {n} × {why}" for why, n in reasons.most_common(40)]
    places = collections.Counter(at for r in results for at in set(r.get("not_generated_at", [])))
    initializers = collections.Counter(i.split(": ", 1)[1] for r in results for i in r.get("initializers_not_generated", []))
    lines += ["", "## Where (the compiles each place stops a function in)", ""]
    lines += [f"- {n} × {at}" for at, n in places.most_common(40)]
    lines += ["", f"## Initializers of namespace variables not generated ({sum(initializers.values())})", ""]
    lines += [f"- {n} × {why}" for why, n in initializers.most_common(40)]
    for status in ("crash", "timeout", "errors", "invalid"):
        bad = [r for r in results if r["status"] == status]
        if bad:
            lines += ["", f"## {status} ({len(bad)})", ""]
            lines += [f"- {r['name']}" + (f": {r.get('stderr', '').strip().splitlines()[-1] if r.get('stderr', '').strip() else ''}" if status == "crash" else "")
                      + (f": {r['invalid_ir']}" if status == "invalid" else "")
                      for r in bad[:60]]
    open(os.path.join(args.work, "report.md"), "w", encoding="utf-8").write("\n".join(lines) + "\n")
    print("\n".join(lines[:4]))
    return 0 if counts["crash"] == 0 else 1


PART_SIZE = 1900 * 1024 * 1024  # under GitHub's 2 GB limit for a release asset
PREDEFINES = re.compile(r"^predefines (.*)$", re.M)


def drive_path(path: str) -> str:
    """A Windows path as the archive keeps it: "D:\\a\\b" is "D/a/b"."""
    path = os.path.normpath(path).replace("\\", "/")
    if len(path) < 3 or path[1] != ":":
        raise ValueError(f"not a drive path: {path}")
    return path[0].upper() + path[2:]


def cmd_pack(args) -> int:
    import tarfile
    work = os.path.abspath(args.work)
    names = json.load(open(os.path.join(work, "jobs.json")))["jobs"]
    if args.engine:
        engine = os.path.abspath(args.engine)
    else:
        import bench
        engine = str(bench.resolve_engine_root(argparse.Namespace(engine=None), bench.load_config(None)))
    commit = subprocess.run(["git", "-C", engine, "rev-parse", "HEAD"], capture_output=True, text=True, check=True).stdout.strip()
    # What git tracks, unchanged, comes from the receiver's own clone; the rest is shipped.
    tracked = set(subprocess.run(["git", "-C", engine, "ls-files", "-z"], capture_output=True, check=True).stdout.decode("utf-8").split("\0"))
    changed = subprocess.run(["git", "-C", engine, "diff", "--name-only", "-z", "HEAD"], capture_output=True, check=True).stdout.decode("utf-8").split("\0")
    tracked.difference_update(changed)
    tracked.discard("")
    tracked_lower = {t.lower(): t for t in tracked}

    out = os.path.join(work, "pack")
    deps_dir = os.path.join(out, "deps")
    os.makedirs(deps_dir, exist_ok=True)
    ucc_frontend = os.path.abspath(args.ucc_frontend)

    def deps_of(name):
        listing = os.path.join(deps_dir, name + ".list")
        deps = os.path.join(deps_dir, name + ".deps")
        with open(listing, "w", encoding="utf-8") as f:
            f.write(os.path.join(work, "jobs", name + ".job") + "\t" + os.path.join(deps_dir, name) + "\n")
        try:
            subprocess.run([ucc_frontend, "--jobs", listing, "--deps", deps], capture_output=True, timeout=args.timeout)
        except subprocess.TimeoutExpired:
            pass  # what it read before the limit is listed only if it finished: say so below
        if not os.path.exists(deps):
            return name, None
        return name, open(deps, encoding="utf-8").read().split("\n")

    files = set()
    missing = []
    start = time.time()
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
        for name, deps in pool.map(deps_of, names):
            if deps is None:
                missing.append(name)
                continue
            files.update(d for d in deps if d)
    if missing:
        print(f"{len(missing)} jobs wrote no list of files (crashed or timed out): {missing[:5]}")
        return 1
    print(f"{len(files)} files read by {len(names)} jobs ({time.time() - start:.0f} s)")

    engine_key = drive_path(engine).lower() + "/"
    from_clone, shipped = [], []
    for path in sorted(files):
        key = drive_path(path)
        rel = key[len(engine_key):] if key.lower().startswith(engine_key) else None
        if rel is not None and rel.lower() in tracked_lower:
            from_clone.append(tracked_lower[rel.lower()])
        else:
            shipped.append((path, key))

    archive = os.path.join(out, f"compile-suite-inputs-{commit[:10]}.tar.gz")
    size = 0
    with tarfile.open(archive, "w:gz", compresslevel=6) as tar:
        for path, key in shipped:
            tar.add(path, arcname="root/" + key, recursive=False)
            size += os.path.getsize(path)
        predefines_added = set()
        for name in names:
            text = open(os.path.join(work, "jobs", name + ".job"), encoding="utf-8").read()
            predefines = PREDEFINES.search(text).group(1)
            if predefines not in predefines_added:
                predefines_added.add(predefines)
                tar.add(predefines, arcname="predefines/" + os.path.basename(predefines))
            tar.add(os.path.join(work, "jobs", name + ".job"), arcname="jobs/" + name + ".job")
        for extra in ("jobs.json", "results.json", "report.md"):
            if os.path.exists(os.path.join(work, extra)):
                tar.add(os.path.join(work, extra), arcname=extra)
        frontend = subprocess.run(["git", "-C", REPO, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
        # (results.json is frontend_commit's.)
        manifest = {"engine_commit": commit, "frontend_commit": frontend, "engine_root": engine, "engine_root_in_archive": drive_path(engine),
                    "jobs": len(names), "shipped_files": len(shipped), "shipped_bytes": size, "engine_files": len(from_clone),
                    "made": time.strftime("%Y-%m-%d %H:%M:%S")}
        for name, text in (("manifest.json", json.dumps(manifest, indent=1)), ("engine-files.txt", "\n".join(from_clone) + "\n")):
            path = os.path.join(out, name)
            open(path, "w", encoding="utf-8", newline="\n").write(text)
            tar.add(path, arcname=name)
    total = os.path.getsize(archive)
    parts = [archive]
    if total > PART_SIZE:
        parts = []
        with open(archive, "rb") as f:
            while chunk := f.read(PART_SIZE):
                parts.append(f"{archive}.part{len(parts):02d}")
                open(parts[-1], "wb").write(chunk)
        os.remove(archive)
    print(f"{len(shipped)} files shipped ({size / 2**20:.0f} MB before compression), {len(from_clone)} taken from the engine clone")
    print(f"archive: {total / 2**20:.0f} MB in {len(parts)} file(s):")
    for p in parts:
        print("  " + p)
    return 0


def cmd_unpack(args) -> int:
    import shutil
    import tarfile
    work = os.path.abspath(args.work)
    os.makedirs(work, exist_ok=True)
    parts = sorted(args.archive)
    if len(parts) > 1 or parts[0].endswith(".part00"):
        joined = os.path.join(work, "archive.tar.gz")
        with open(joined, "wb") as out:
            for p in parts:
                with open(p, "rb") as f:
                    shutil.copyfileobj(f, out)
        parts = [joined]
    with tarfile.open(parts[0], "r:gz") as tar:
        tar.extractall(work, filter="data")
    manifest = json.load(open(os.path.join(work, "manifest.json")))
    engine = os.path.abspath(args.engine)
    commit = subprocess.run(["git", "-C", engine, "rev-parse", "HEAD"], capture_output=True, text=True, check=True).stdout.strip()
    if commit != manifest["engine_commit"]:
        print(f"the engine clone is at {commit}, the compile suite was made at {manifest['engine_commit']}")
        return 1
    root = os.path.join(work, "root")
    if "engine_root_in_archive" not in manifest:  # (the first archive, 2026-12-07, left it out)
        # A job's folder is the engine's Engine/Source.
        cwd = re.search(r"^cwd (.*)$", open(os.path.join(work, "jobs", sorted(os.listdir(os.path.join(work, "jobs")))[0]), encoding="utf-8").read(), re.M).group(1)
        manifest["engine_root_in_archive"] = re.sub(r"/Engine/Source/?$", "", drive_path(cwd), flags=re.I)
    engine_dest = os.path.join(root, *manifest["engine_root_in_archive"].split("/"))
    copied = 0
    for rel in open(os.path.join(work, "engine-files.txt"), encoding="utf-8").read().split("\n"):
        if not rel:
            continue
        dest = os.path.join(engine_dest, *rel.split("/"))
        if not os.path.exists(dest):
            os.makedirs(os.path.dirname(dest), exist_ok=True)
            shutil.copy2(os.path.join(engine, *rel.split("/")), dest)
            copied += 1
    # The predefines are read by the host, not through the file tree: point at them here.
    jobs_dir = os.path.join(work, "jobs")
    for name in os.listdir(jobs_dir):
        path = os.path.join(jobs_dir, name)
        text = open(path, encoding="utf-8").read()
        text = PREDEFINES.sub(lambda m: "predefines " + os.path.join(work, "predefines", m.group(1).replace("\\", "/").split("/")[-1]), text)
        open(path, "w", encoding="utf-8", newline="\n").write(text)
    if os.path.exists(os.path.join(work, "results.json")):
        os.replace(os.path.join(work, "results.json"), os.path.join(work, "expected-results.json"))
    print(f"unpacked {manifest['jobs']} jobs into {work}: {manifest['shipped_files']} files from the archive, {copied} from the engine clone")
    print(f"run with: --work {work} run --windows-root {root}")
    return 0


def cmd_diff(args) -> int:
    before = {r["name"]: r for r in json.load(open(args.before))["results"]}
    after = {r["name"]: r for r in json.load(open(args.after))["results"]}
    changed = collections.Counter()
    for name in sorted(before.keys() & after.keys()):
        a, b = before[name], after[name]
        if a["status"] != b["status"] or sorted(a.get("not_generated", [])) != sorted(b.get("not_generated", [])) or \
                sorted(a.get("initializers_not_generated", [])) != sorted(b.get("initializers_not_generated", [])):
            changed[(a["status"], b["status"])] += 1
            if a["status"] != b["status"]:
                print(f"{name}: {a['status']} -> {b['status']}")
    counts = lambda rs: collections.Counter(r["status"] for r in rs.values())
    print(f"before: {dict(counts(before))}")
    print(f"after:  {dict(counts(after))}")
    print(f"{sum(changed.values())} of {len(before.keys() & after.keys())} jobs differ"
          + (f"; only in one: {len(before.keys() ^ after.keys())}" if before.keys() ^ after.keys() else ""))
    return 0


def move_old_work_dir() -> None:
    """bench-results/corpus was this folder's name before; move it once to the new one."""
    old = os.path.join(REPO, "bench-results", "corpus")
    new = os.path.join(REPO, "bench-results", "compile-suite")
    if os.path.isdir(old) and not os.path.exists(new):
        os.rename(old, new)
        print(f"moved {old} to {new}")


def main() -> int:
    move_old_work_dir()
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--work", default=os.path.join(REPO, "bench-results", "compile-suite"))
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("export").set_defaults(func=cmd_export)
    sp = sub.add_parser("jobs")
    sp.add_argument("--per-module", type=int, default=10)
    sp.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    sp.set_defaults(func=cmd_jobs)
    sp = sub.add_parser("run")
    sp.add_argument("--ucc-frontend", "--sema-dump", default=os.path.join(REPO, "build", "release", "bin", "ucc-frontend.exe" if os.name == "nt" else "ucc-frontend"))
    sp.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 4) // 2))
    sp.add_argument("--timeout", type=int, default=120)
    sp.add_argument("--only", action="append", default=[])
    sp.add_argument("--windows-root", help="where an unpacked compile suite keeps its drives (off Windows)")
    sp.add_argument("--verify-with", help="a clang to check each complete module with: one LLVM does not take is \"invalid\"")
    sp.set_defaults(func=cmd_run)
    sp = sub.add_parser("pack")
    sp.add_argument("--ucc-frontend", "--sema-dump", default=os.path.join(REPO, "build", "release", "bin", "ucc-frontend.exe" if os.name == "nt" else "ucc-frontend"))
    sp.add_argument("--engine", help="the engine checkout the jobs read (default: bench.json's)")
    sp.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 4) // 2))
    sp.add_argument("--timeout", type=int, default=300)
    sp.set_defaults(func=cmd_pack)
    sp = sub.add_parser("unpack")
    sp.add_argument("archive", nargs="+", help="the archive, or all its parts")
    sp.add_argument("--engine", required=True, help="an engine clone at the manifest's commit")
    sp.set_defaults(func=cmd_unpack)
    sp = sub.add_parser("diff")
    sp.add_argument("before")
    sp.add_argument("after")
    sp.set_defaults(func=cmd_diff)
    args = parser.parse_args()
    # Absolute: clang and ucc-frontend run in the engine's folders, and job files name their
    # predefines by this path.
    args.work = os.path.abspath(args.work)
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())
