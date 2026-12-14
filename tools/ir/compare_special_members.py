#!/usr/bin/env python3
r"""Which constructors, assignments and destructors do our functions call, and clang's? For unity files.

    python3 tools/ir/compare_special_members.py --build build/ninja-release --clang /opt/llvm20/bin/clang++ \
        --work /tmp/compile-suite --windows-root /tmp/compile-suite-u/root --unity /mnt/project-files/unity/unity_includes \
        --out <dir> [--jobs 4] [--summary <file.json>] <unity list name>...

Each name is a unity include list, such as Module.Core.2.cpp. Its job is made from the module's first
compile suite job, as tools/unity-gate does it, and both modules are written from our preprocessor's tokens, as
tools/ir/compare_suite_abi.py does it. clang's module is kept in <out>, so a second run makes only ours.

For every function both modules define, the special members it calls (constructors ??0, destructors
??1, assignments ??4, and the deleting and vector destructors) are compared as multisets:

  kind      ours calls one special member of a class and clang another of the same class: a copy
            where clang moves ("copy->move"), or the other way. The likeliest source of a wrong
            program: a moved-from object left full, a copy of something that cannot be copied.
  extra     ours calls a special member clang does not, of a class clang calls none of there.
            Often a trivial one clang does in place: worth a look where the class is not trivial.
  missing   clang calls a special member ours does not.

And for variables both define: a dynamic initializer (??__E) ours has and clang does not, which is a
table clang writes as constant data and ours builds at start-up.

A test tool, run by hand.
"""
import argparse
import collections
import json
import os
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compare_suite_abi  # noqa: E402

DEFINE = re.compile(r'^define [^@]*@("(?:[^"\\]|\\.)*"|[\w.$]+)\(')
CALL = re.compile(r'(?:call|invoke) [^@]*@("(?:[^"\\]|\\.)*"|[\w.$]+)\(')
SPECIAL = re.compile(r'^\?\?(0|1|4|_G|_E|_D)')


def unquote(name):
    return name[1:-1] if name.startswith('"') else name


def calls(text):
    """Each defined function's calls of special members, as a Counter, by its name."""
    out = {}
    current = None
    for line in text.split("\n"):
        if current is None:
            m = DEFINE.match(line)
            if m:
                current = unquote(m.group(1))
                out[current] = collections.Counter()
            continue
        if line.startswith("}"):
            current = None
            continue
        if '"funclet"' in line:
            continue  # (a cleanup while an exception unwinds: ours makes none)
        for m in CALL.finditer(line):
            callee = unquote(m.group(1))
            if SPECIAL.match(callee):
                out[current][callee] += 1
    return out


def owner(symbol):
    """The class part of a special member's name, "?$TOptional@H@@" of "??0?$TOptional@H@@QEAA@XZ": the
    text up to the access and calling convention."""
    body = symbol[3:] if symbol[2] in "014" else symbol[4:]
    m = re.search(r'@@[QAIUMES][EA]A', body)
    return body[:m.start()] if m else body


def kind(symbol):
    """copy / move / default / other, for a constructor or assignment; "dtor" for the rest."""
    if symbol[2] not in "04":
        return "dtor"
    if "$$QEAV" in symbol or "$$QEAU" in symbol:
        return "move"
    if re.search(r'AEB[VUT]', symbol):
        return "copy"
    if symbol.endswith("XZ"):
        return "default"
    return "other"


def initializers(text):
    return set(unquote(m.group(1))[len("??__E"):] for m in re.finditer(r'^define [^@]*@("\?\?__E[^"]*")', text, re.M))


def unity_job(args, name):
    """The job for unity list `name`: its module's first compile suite job, compiling the list instead."""
    mod = re.sub(r'^Module\.([A-Za-z0-9_]+?)(\.[0-9]+)?\.cpp$', r'\1', name)
    jobs = sorted(j for j in os.listdir(os.path.join(args.work, "jobs")) if f"_{mod}_" in j)
    if not jobs:
        return None
    src = os.path.join(args.windows_root, "D/Dev/UnrealCompiler/engine/Engine/Source/_unity")
    os.makedirs(src, exist_ok=True)
    with open(os.path.join(args.unity, name + ".txt"), encoding="utf-8", errors="replace") as f:
        listing = f.read()
    with open(os.path.join(src, name), "w", encoding="utf-8") as f:
        f.write(listing)
    with open(os.path.join(args.work, "jobs", jobs[0]), encoding="utf-8", errors="replace") as f:
        text = f.read()
    path = os.path.join(args.out, name + ".job")
    with open(path, "w", encoding="utf-8") as f:
        f.write(re.sub(r'^main .*$', f"main _unity/{name}", text, flags=re.M))
    return path


def modules(args, name):
    base = os.path.join(args.out, name)
    job = unity_job(args, name)
    if job is None:
        return None, None, "no compile suite job for the module"
    tests = os.path.join(args.build, "tests")
    with open(base + ".ours.list", "w") as f:
        f.write(f"{job}\t{base}.ours\n")
    subprocess.run([os.path.join(tests, "sema", "ucc-frontend"), "--jobs", base + ".ours.list", "--ir", "--no-debug-info", "--windows-root", args.windows_root],
                   capture_output=True)
    if not os.path.exists(base + ".clang.ll"):
        with open(base + ".tok.list", "w") as f:
            f.write(f"{job}\t{base}.tok\n")
        r = subprocess.run([os.path.join(tests, "pp", "ucc-preprocess"), "--jobs", base + ".tok.list", "--locations", "--windows-root", args.windows_root], capture_output=True)
        if r.returncode != 0 or not os.path.exists(base + ".tok"):
            return None, None, "ucc-preprocess failed"
        with open(base + ".tok", encoding="utf-8", errors="replace") as f:
            text = compare_suite_abi.join_tokens(f.read().split("\n"))
        os.remove(base + ".tok")
        with open(base + ".cpp", "w", encoding="utf-8") as f:
            f.write(text)
        c = subprocess.run([args.clang, *compare_suite_abi.CLANG_FLAGS, "-o", base + ".clang.ll", "-x", "c++", base + ".cpp"], capture_output=True)
        if c.returncode != 0:
            return None, None, "clang failed: " + c.stderr.decode(errors="replace")[:300]
    if not os.path.exists(base + ".ours.ll"):
        return None, None, "ucc-frontend wrote no module"
    with open(base + ".ours.ll", encoding="utf-8", errors="replace") as f:
        ours = f.read()
    with open(base + ".clang.ll", encoding="utf-8", errors="replace") as f:
        theirs = f.read()
    return ours, theirs, None


def compare(args, name):
    ours, theirs, why = modules(args, name)
    if why is not None:
        return {"name": name, "error": why}
    a, b = calls(ours), calls(theirs)
    found = []
    for fn in sorted(set(a) & set(b)):
        if a[fn] == b[fn]:
            continue
        only_ours = a[fn] - b[fn]
        only_theirs = b[fn] - a[fn]
        theirs_by_owner = collections.defaultdict(list)
        for s in only_theirs:
            theirs_by_owner[owner(s)].append(s)
        matched = set()
        for s in only_ours:
            others = [t for t in theirs_by_owner.get(owner(s), []) if t[2] == s[2]]
            if others:
                for t in others:
                    matched.add(t)
                    found.append({"fn": fn, "what": "kind", "ours": s, "clang": t, "bucket": f"{kind(s)}->{kind(t)}"})
            elif not any(owner(t) == owner(s) for t in b[fn]):
                found.append({"fn": fn, "what": "extra", "ours": s, "bucket": f"extra {kind(s)}"})
        for t in only_theirs:
            if t not in matched and not any(owner(s) == owner(t) for s in a[fn]):
                found.append({"fn": fn, "what": "missing", "clang": t, "bucket": f"missing {kind(t)}"})
        # (Copies where clang moves, of any class: a defaulted move that ours makes member by member
        # and clang calls as one, where ours copies a member.)
        def by_kind(c):
            k = collections.Counter()
            for sym, n in c.items():
                if sym[2] in "04":
                    k[kind(sym)] += n
            return k
        ka, kb = by_kind(a[fn]), by_kind(b[fn])
        if ka["copy"] > kb["copy"] and kb["move"] > ka["move"]:
            found.append({"fn": fn, "what": "copies", "ours": sorted(s for s in only_ours if kind(s) == "copy"),
                          "clang": sorted(t for t in only_theirs if kind(t) == "move"), "bucket": "copies where clang moves"})
    # (Only where clang's variable holds its value already: clang names the initializers of
    # variables of internal linkage otherwise, "__cxx_global_var_init".)
    statically = {}
    for m in re.finditer(r'^@("(?:[^"\\]|\\.)*"|[\w.$?@]+) = ([^\n]*)$', theirs, re.M):
        rest = m.group(2)
        statically[unquote(m.group(1))] = not re.search(r'\b(external|extern_weak)\b', rest) and "zeroinitializer" not in rest
    def variable(i):
        name = i[:-len("@@YAXXZ")]
        return name if name.startswith("?") else "?" + name
    started = sorted(i for i in initializers(ours) - initializers(theirs) if statically.get(variable(i), False))
    return {"name": name, "found": found, "initializers": started, "common": len(set(a) & set(b))}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--build", required=True)
    ap.add_argument("--clang", required=True)
    ap.add_argument("--work", required=True)
    ap.add_argument("--windows-root", required=True)
    ap.add_argument("--unity", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--jobs", type=int, default=4)
    ap.add_argument("--summary")
    ap.add_argument("names", nargs="+")
    args = ap.parse_args()
    os.makedirs(args.out, exist_ok=True)
    with ThreadPoolExecutor(args.jobs) as pool:
        results = list(pool.map(lambda n: compare(args, n), args.names))
    buckets = collections.Counter()
    for r in results:
        if "error" in r:
            print(f"{r['name']}: {r['error']}")
            continue
        print(f"{r['name']}: {r['common']} functions in both, {len(r['found'])} differences, {len(r['initializers'])} start-up initializers clang has not")
        for f in r["found"]:
            buckets[f["bucket"]] += 1
    for bucket, count in buckets.most_common():
        print(f"{count:6d}  {bucket}")
    if args.summary:
        with open(args.summary, "w") as f:
            json.dump(results, f, indent=1)


if __name__ == "__main__":
    main()
