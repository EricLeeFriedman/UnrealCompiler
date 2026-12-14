#!/usr/bin/env python3
r"""Would our object files link where clang-cl's do? Checked for whole compile suite jobs.

    python3 tools/ir/compare_suite_objects.py --work /tmp/compile-suite --windows-root /tmp/compile-suite/root \
        --build build/ninja-release --clang /opt/llvm20/bin/clang++ [--jobs 4] [--out <dir>] \
        [--summary <file.json>] [--sample N] [<job name>...]

With no job names, every job in <work>/jobs. For each job, our module (ucc-frontend --ir) and
clang's (from our preprocessor's tokens, as tools/ir/compare_suite_abi.py makes it) are each
compiled to a COFF object for x86_64-pc-windows-msvc, and their symbols are compared. clang's
symbols are kept in <out>/<name>.clang.json, so a second run makes only ours:

  missing     external symbols clang's object defines, outside a COMDAT the linker keeps one of,
              that ours does not define: another object that wants one would not link.
  data_import symbols ours reads directly that clang's reads through "__imp_" and that name data
              (a variable, a static member, a virtual table): an import library has no such name
              for data, so the link fails. (A function is fine: the import library has a thunk.)
  unknown     symbols ours needs that clang's object neither defines nor needs, by either name:
              most often an inline function ours generates and clang does not, calling something
              no DLL exports. C names (the runtime's) are left out.

A test tool, run by hand. The linker is not run: there are no import libraries here. The last
line is the totals; --summary writes every job's lists as JSON.
"""
import argparse
import json
import os
import random
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compare_suite_abi  # noqa: E402

BACKEND = ["--target=x86_64-pc-windows-msvc", "-msse4.2", "-w", "-O0", "-c", "-x", "ir"]


def symbols(readobj, obj):
    """(strong definitions, COMDAT definitions, undefined) external names of a COFF object."""
    text = subprocess.run([readobj, "--symbols", obj], capture_output=True, text=True).stdout
    shared, defined, undefined = set(), [], set()
    for block in text.split("  Symbol {")[1:]:
        name = re.search(r"Name: (.*)", block)
        section = re.search(r"Section: .*\((\d+)\)", block)
        storage = re.search(r"StorageClass: (\w+)", block)
        selection = re.search(r"Selection: (\w+)", block)
        if not name or not section or not storage:
            continue
        if selection and selection.group(1) not in ("0x0", "NoDuplicates"):
            shared.add(section.group(1))
        if storage.group(1) != "External" and storage.group(1) != "WeakExternal":
            continue
        n = name.group(1).strip()
        if storage.group(1) == "WeakExternal":
            # (LLVM's linkonce_odr outside a COMDAT: an undefined name with a default definition
            # here that the linker takes when no other object defines it. It is defined.)
            defined.append((n, "weak"))
            shared.add("weak")
            continue
        if section.group(1) == "0":
            undefined.add(n)
        else:
            defined.append((n, section.group(1)))
    strong = {n for n, s in defined if s not in shared}
    weak = {n for n, s in defined if s in shared}
    return strong, weak, undefined - strong - weak


def data_names(undname, names):
    """Of MSVC-mangled names, those of data: a variable, a static member, a virtual table. A
    function's demangled form ends with its parameters (and qualifiers)."""
    if not names:
        return set()
    text = subprocess.run([undname], input="\n".join(names) + "\n", capture_output=True, text=True).stdout
    out = set()
    lines = text.split("\n")
    for i, line in enumerate(lines):
        if line not in names or not line.startswith("?") or i + 1 >= len(lines):
            continue
        shown = lines[i + 1].strip()
        while True:
            stripped = re.sub(r"\s+(const|volatile|&&|&|__ptr64|__restrict)$", "", shown)
            if stripped == shown:
                break
            shown = stripped
        if not shown.endswith(")"):
            out.add(line)
    return out


def clang_symbols(args, name, base):
    """clang's object's symbols for the job, as symbols() gives them, kept in <out>/<name>.clang.json
    (they do not change with our compiler, and making them is most of the time); or an error."""
    cache = base + ".clang.json"
    if os.path.exists(cache):
        with open(cache) as f:
            kept = json.load(f)
        return tuple(set(kept[k]) for k in ("strong", "weak", "undefined")), None
    abi = compare_suite_abi.compare(args, name)
    for ext in (".tok", ".cpp", ".tok.list"):
        if os.path.exists(base + ext):
            os.remove(base + ext)
    if os.path.exists(base + ".ours.ll"):
        os.remove(base + ".ours.ll")  # (made again, by this run's ucc-frontend)
    if not os.path.exists(base + ".clang.ll"):
        return None, abi.splitlines()[0] if abi else "no module"
    r = subprocess.run([args.backend, *BACKEND, base + ".clang.ll", "-o", base + ".clang.obj"], capture_output=True)
    if r.returncode != 0:
        return None, "clang object: " + r.stderr.decode(errors="replace")[:300]
    found = symbols(args.readobj, base + ".clang.obj")
    with open(cache, "w") as f:
        json.dump({"strong": sorted(found[0]), "weak": sorted(found[1]), "undefined": sorted(found[2])}, f)
    return found, None


def compare(args, name):
    base = os.path.join(args.out, name)
    result = {"name": name}
    theirs, error = clang_symbols(args, name, base)
    if error:
        result["error"] = error
        return result
    job = os.path.join(args.work, "jobs", name + ".job")
    with open(base + ".ours.list", "w") as f:
        f.write(f"{job}\t{base}.ours\n")
    subprocess.run([os.path.join(args.build, "tests", "sema", "ucc-frontend"), "--jobs", base + ".ours.list", "--ir", "--no-debug-info",
                    "--windows-root", args.windows_root], capture_output=True)
    os.remove(base + ".ours.list")
    if not os.path.exists(base + ".ours.ll"):
        result["error"] = "no module of ours"
        return result
    r = subprocess.run([args.backend, *BACKEND, base + ".ours.ll", "-o", base + ".ours.obj"], capture_output=True)
    if r.returncode != 0:
        result["error"] = "our object: " + r.stderr.decode(errors="replace")[:300]
        return result
    with open(base + ".ours.ll", encoding="utf-8", errors="replace") as f:
        result["not_generated"] = sum(1 for line in f if line.startswith("; not generated"))
    o_strong, o_weak, o_undef = symbols(args.readobj, base + ".ours.obj")
    c_strong, c_weak, c_undef = theirs
    c_all = c_strong | c_weak | c_undef
    result["missing"] = sorted(c_strong - o_strong)
    data_import, unknown = [], []
    imported = [u for u in o_undef if u not in c_all and "__imp_" + u in c_undef]
    data = data_names(args.undname, imported)
    for u in sorted(o_undef):
        if u in c_all:
            continue
        if "__imp_" + u in c_undef:
            if u in data:
                data_import.append(u)
            continue
        if not u.startswith("?") or u.startswith(("??2@", "??3@", "??_U@", "??_V@")):
            continue  # a C name (the runtime's, or Windows'), or the runtime's operator new or delete
        unknown.append(u)
    result["data_import"] = data_import
    result["unknown"] = unknown
    if not args.keep:
        for ext in (".ours.ll", ".clang.ll", ".ours.obj", ".clang.obj"):
            if os.path.exists(base + ext):
                os.remove(base + ext)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--work", required=True, help="the compile suite's work directory, with jobs/")
    parser.add_argument("--windows-root", required=True, help="where the unpacked compile suite keeps its drives")
    parser.add_argument("--build", required=True, help="the build directory, with tests/pp/ucc-preprocess and tests/sema/ucc-frontend")
    parser.add_argument("--clang", required=True, help="clang++ 20")
    parser.add_argument("--readobj", default="llvm-readobj", help="llvm-readobj (any recent version)")
    parser.add_argument("--undname", default="llvm-undname", help="llvm-undname (any recent version)")
    parser.add_argument("--out", default="/tmp/compare_suite_objects", help="where the files compared are written")
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--sample", type=int, default=0, help="this many jobs chosen at random (seed 1)")
    parser.add_argument("--keep", action="store_true", help="keep the modules and objects")
    parser.add_argument("--summary", help="write every job's result here as JSON")
    parser.add_argument("names", nargs="*")
    args = parser.parse_args()
    args.backend = args.clang
    os.makedirs(args.out, exist_ok=True)
    names = args.names or sorted(f[:-len(".job")] for f in os.listdir(os.path.join(args.work, "jobs")) if f.endswith(".job"))
    if args.sample:
        names = sorted(random.Random(1).sample(names, min(args.sample, len(names))))
    rows = []
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for r in pool.map(lambda n: compare(args, n), names):
            rows.append(r)
            if "error" in r:
                print(f"== {r['name']}: {r['error']}", flush=True)
                continue
            line = f"== {r['name']}: {len(r['missing'])} missing, {len(r['data_import'])} data imports, {len(r['unknown'])} unknown, {r['not_generated']} not generated"
            print(line, flush=True)
            for key in ("missing", "data_import", "unknown"):
                for s in r[key][:5]:
                    print(f"   {key} {s}", flush=True)
    if args.summary:
        with open(args.summary, "w") as f:
            json.dump(rows, f, indent=1)
    ok = [r for r in rows if "error" not in r]
    clean = [r for r in ok if not r["missing"] and not r["data_import"] and not r["unknown"]]
    print(f"{len(rows)} jobs: {len(rows) - len(ok)} not compared, {len(clean)} clean, "
          f"{sum(1 for r in ok if r['missing'])} with missing, {sum(1 for r in ok if r['data_import'])} with data imports, "
          f"{sum(1 for r in ok if r['unknown'])} with unknown")
    return 0


if __name__ == "__main__":
    sys.exit(main())
