"""Compares our record layouts with clang's on the quick benchmark's compiles.

    python tools/sema/compare_layouts.py --ucc-frontend build/tests/sema/Release/ucc-frontend.exe ^
        --quick-cache bench-results/quick-cache/clang

clang-cl -fsyntax-only -Xclang -fdump-record-layouts-complete prints the layout of every record
it completed: the offset of each field and base, the vfptr and vbptr, size and alignment, with
the types of the fields spelled out. ucc-frontend prints the same for the records our semantic
analysis can lay out, and names the ones it cannot, with the reason.

The forced includes are passed to clang as "-Xclang -include" so that clang reads them as text:
given /FI, the driver picks up a precompiled header next to the file by itself, and the records
inside it are then not printed.

Each record of clang's is put in one group: records ours lays out, compared line by line; records
ours names but cannot lay out, counted by reason; and records ours does not have at all. A record
that is laid out differs either in its layout (an offset, a size, the vfptr or vbptr, the bases)
or only in how a field's type is spelled. Template specializations are counted apart from the
others: ours instantiates a class template only where a record's layout or a constant needs it,
and clang also where a function body does, so most of clang's specializations are missing from
ours. Lambdas' closure classes are not laid out by ours at all.

Options: --only NAME keeps the compiles whose source path contains NAME; --reuse-clang keeps
clang's dumps from an earlier run; --show N describes the first N differences of each kind.
"""
import argparse
import collections
import concurrent.futures
import json
import os
import re
import subprocess
import sys
import time

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "pp"))
import clang_args  # noqa: E402
from compare_with_clang import DATE, SOURCE_DATE_EPOCH, TIME, run_timed, split_job  # noqa: E402

MARKER = "*** Dumping AST Record Layout"
NOT_LAID_OUT = "*** Not laid out "
PLACE = re.compile(r"\((unnamed|anonymous)(?: struct| union| class| enum)? at (.*?):(\d+)(?::\d+)?\)")


def anon(match):
    """An unnamed class by file name and line: the column, the path's spelling and whether clang
    calls it unnamed or anonymous at that point do not matter here."""
    path = match.group(2).replace("\\", "/")
    return f"(anon {path.rsplit('/', 1)[-1].lower()}:{match.group(3)})"


def normalize(text):
    return PLACE.sub(anon, text.rstrip("\n"))


def record_name(header):
    """A record's name from its first line, without " (empty)"."""
    name = header.split("|", 1)[1].strip()
    return name[:-len(" (empty)")] if name.endswith(" (empty)") else name


def read_records(path):
    """The records of a dump: a list of (name, lines), and for ours the records not laid out."""
    records = []
    skipped = []
    if not os.path.exists(path):
        return records, skipped
    current = None
    for raw in open(path, encoding="utf-8", errors="replace"):
        line = raw.rstrip("\r\n")
        if line.startswith(MARKER):
            current = []
            records.append(current)
            continue
        if line.startswith(NOT_LAID_OUT):
            reason, _, name = line[len(NOT_LAID_OUT):].partition(" ")
            skipped.append((reason, normalize(name)))
            current = None
            continue
        if current is not None and line:
            current.append(normalize(line))
    named = []
    for lines in records:
        if not lines or "|" not in lines[0]:
            continue
        named.append((record_name(lines[0]), lines))
    return named, skipped


def split_line(line):
    """The offset column and the text after it."""
    offset, _, text = line.partition("|")
    return offset.strip(), text


def layout_key(line):
    """What a line says about the layout: its offset, and its text unless that is a field's
    type and name, of which only the name is kept."""
    offset, text = split_line(line)
    body = text.strip()
    if body.startswith("(") or body.startswith("[") or body.startswith("nvsize=") or not offset:
        return offset, body
    # "struct X name", "struct X (base)", "int[3] name": the last word is the name or the role.
    words = body.replace(" (empty)", "").split(" ")
    tail = words[-1] if words else ""
    if body.endswith("(base)") or body.endswith("(primary base)") or body.endswith("(virtual base)"):
        tail = body
    return offset, tail


OPEN, CLOSE = "`[", "]`"


def forms(text):
    """Every way a line of ours can read. ucc-frontend writes a specialization's value argument
    that equals its parameter's default between `[ and ]`: clang prints such an argument or
    leaves it out depending on which mention of the specialization it saw first."""
    if OPEN not in text:
        return (text,)

    def expand(t):
        i = t.find(OPEN)
        if i < 0:
            yield t
            return
        depth, j = 0, i
        while j < len(t):
            if t.startswith(OPEN, j):
                depth += 1
                j += 2
            elif t.startswith(CLOSE, j):
                depth -= 1
                j += 2
                if depth == 0:
                    break
            else:
                j += 1
        inner, rest = t[i + 2:j - 2], t[j:]
        for r in expand(rest):
            yield t[:i] + r
            for x in expand(inner):
                yield t[:i] + x + r

    out = set()
    for form in expand(text):
        while ">>" in form:
            form = form.replace(">>", "> >")
        out.add(form)
    return tuple(out)


def compare(theirs, ours):
    """'same', 'types' (only type spellings differ) or 'layout'."""
    if len(theirs) != len(ours):
        return "layout"
    verdict = "same"
    for a, b in zip(theirs, ours):
        if a == b:
            continue
        variants = forms(b)
        if a in variants:
            continue
        key = layout_key(a)
        if not any(key == layout_key(v) for v in variants):
            return "layout"
        verdict = "types"
    return verdict


def classify(theirs, ours, skipped):
    """Pairs clang's records with ours by name. Returns a list of (name, verdict, clang's lines,
    ours) and the list of ours that clang does not have. The verdict is 'same', 'types',
    'layout', 'not laid out' (ours is then the reason) or 'missing'."""
    laid = collections.defaultdict(list)
    entries = []
    for name, body in ours:
        entry = [name, body, False]
        entries.append(entry)
        for form in forms(name):
            laid[form].append(entry)
    not_laid = collections.defaultdict(list)
    for reason, name in skipped:
        entry = [reason, False]
        for form in forms(name):
            not_laid[form].append(entry)
    results = []
    for name, body in theirs:
        mine = next((e for e in laid.get(name, ()) if not e[2]), None)
        if mine is not None:
            mine[2] = True
            results.append((name, compare(body, mine[1]), body, mine[1]))
            continue
        # A class inside a function template is laid out once for each instantiation.
        skip = next((e for e in not_laid.get(name, ()) if not e[1] or e[0] == "in-template"), None)
        if skip is not None:
            skip[1] = True
            results.append((name, "not laid out", body, skip[0]))
        else:
            results.append((name, "missing", body, []))
    extras = [(e[0], e[1]) for e in entries if not e[2]]
    return results, extras


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--ucc-frontend", "--sema-dump", required=True)
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--quick-cache", required=True)
    parser.add_argument("--work", default=os.path.join("bench-results", "sema-compare"))
    parser.add_argument("--only", action="append", default=[])
    parser.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 4) // 2))
    parser.add_argument("--show", type=int, default=3, help="how many differences of each kind to describe")
    parser.add_argument("--reuse-clang", action="store_true", help="keep clang's dumps from an earlier run")
    args = parser.parse_args()

    ucc_frontend = os.path.abspath(args.ucc_frontend)
    work = os.path.abspath(args.work)
    os.makedirs(work, exist_ok=True)
    capture = json.load(open(os.path.join(args.quick_cache, "capture.json"), encoding="utf-8"))
    actions = [a for a in capture["sample"] if not args.only or any(o in a["args"] or o in a.get("source", "") for o in args.only)]
    if not actions:
        sys.exit("no compiles selected")

    env = dict(os.environ, SOURCE_DATE_EPOCH=SOURCE_DATE_EPOCH)
    empty = os.path.join(work, "empty.cpp")
    open(empty, "w").close()
    predefines_cache = {}
    jobs = []
    for action in actions:
        flat = clang_args.flatten(action["args"], action["cwd"])
        source, includes, systems, forced, rest = split_job(flat)
        for arg in rest:
            if arg.startswith("-resource-dir="):
                systems.insert(0, arg[len("-resource-dir="):] + "\\include")
        pack = 0
        for arg in flat:
            if arg.startswith(("/Zp", "-Zp")):
                pack = int(arg[3:]) if arg[3:].isdigit() else 1
        clang_command = []
        for arg in flat:
            if arg.startswith(("/FI", "-FI")):
                clang_command += ["-Xclang", "-include", "-Xclang", arg[3:]]
            else:
                clang_command.append(arg)
        name = f"{capture['sample'].index(action):03d}_{os.path.basename(source)}"
        job = {"name": name, "cwd": action["cwd"], "source": source, "command": clang_command,
               "clang_out": os.path.join(work, name + ".clang.txt"), "ours": os.path.join(work, name + ".ours.txt"),
               "job_file": os.path.join(work, name + ".job")}
        key = (action["cwd"], tuple(rest))
        if key not in predefines_cache:
            path = os.path.join(work, f"predefines_{len(predefines_cache)}.h")
            result = subprocess.run([args.clang, empty, *rest, "-E", "-Xclang", "-dM"], cwd=action["cwd"], capture_output=True, env=env)
            if result.returncode != 0:
                sys.exit(f"clang could not list its predefined macros:\n{result.stderr.decode(errors='replace')}")
            open(path, "wb").write(result.stdout.replace(b"\r\n", b"\n"))
            predefines_cache[key] = path
        with open(job["job_file"], "w", encoding="utf-8", newline="\n") as f:
            f.write(f"cwd {action['cwd']}\nmain {source}\npredefines {predefines_cache[key]}\ndate {DATE}\ntime {TIME}\npack {pack}\n")
            f.writelines(f"I {d}\n" for d in includes)
            f.writelines(f"S {d}\n" for d in systems)
            f.writelines(f"FI {d}\n" for d in forced)
        jobs.append(job)

    def run_clang(job):
        if args.reuse_clang and os.path.exists(job["clang_out"]):
            return job, 0.0, None
        with open(job["clang_out"], "wb") as out:
            code, _, err, cpu = run_timed([args.clang, *job["command"], "-fsyntax-only", "-Xclang", "-fdump-record-layouts-complete"],
                                          job["cwd"], out, env)
        if code != 0:
            return job, cpu, err.decode(errors="replace")[:2000]
        return job, cpu, None

    clang_cpu = 0.0
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for job, cpu, error in pool.map(run_clang, jobs):
            clang_cpu += cpu
            if error:
                sys.exit(f"clang failed on {job['source']}:\n{error}")

    list_path = os.path.join(work, "jobs.txt")
    with open(list_path, "w", encoding="utf-8", newline="\n") as f:
        f.writelines(f"{job['job_file']}\t{job['ours']}\n" for job in jobs)
    started = time.time()
    code, out, err, ours_cpu = run_timed([ucc_frontend, "--jobs", list_path], None, subprocess.PIPE)
    if code not in (0, 1):
        sys.exit(f"ucc-frontend failed ({code}): {err.decode(errors='replace')[-2000:]}")
    lines = out.decode(errors="replace").splitlines()
    for line in lines:
        if line.startswith("job ") and " errors 0" not in line:
            print("  " + line)

    totals = collections.Counter()
    reasons = {"plain": collections.Counter(), "template": collections.Counter()}
    examples = collections.defaultdict(list)
    missing_names = collections.Counter()
    for job in jobs:
        theirs, _ = read_records(job["clang_out"])
        ours, skipped = read_records(job["ours"])
        results, extras = classify(theirs, ours, skipped)
        for name, verdict, body, mine in results:
            totals["clang"] += 1
            if name.startswith("struct __NSConstantString_tag"):
                totals["implicit"] += 1
                continue
            if "(lambda at" in name:
                totals["lambda"] += 1
                continue
            group = "template" if "<" in name else "plain"
            totals[group] += 1
            totals[group, verdict] += 1
            if verdict == "not laid out":
                reasons[group][mine] += 1
            elif verdict == "missing":
                if group == "template":
                    missing_names[name.split("<", 1)[0]] += 1
                elif len(examples["missing"]) < args.show:
                    examples["missing"].append((job["name"], name, body, []))
            elif verdict != "same" and len(examples[verdict]) < args.show:
                examples[verdict].append((job["name"], name, body, mine))
        for name, body in extras:
            group = "template" if "<" in name else "plain"
            totals[group, "extra"] += 1
            if len(examples["extra"]) < args.show:
                examples["extra"].append((job["name"], name, [], body))

    print(f"compiles: {len(jobs)}, clang {clang_cpu:.1f} s CPU, ours {ours_cpu:.1f} s CPU (one process)")
    print(f"records clang laid out: {totals['clang']}  (lambdas: {totals['lambda']}, implicit: {totals['implicit']})")
    for group, title in (("plain", "not template specializations"), ("template", "template specializations")):
        print(f"  {title}: {totals[group]}")
        print(f"    laid out by us and the same: {totals[group, 'same']}")
        print(f"    the same but for how a type is spelled: {totals[group, 'types']}")
        print(f"    different layout: {totals[group, 'layout']}")
        print(f"    not laid out by us: {totals[group, 'not laid out']}  " + ", ".join(f"{r} {n}" for r, n in reasons[group].most_common()))
        print(f"    missing from ours: {totals[group, 'missing']}")
        print(f"    laid out by us and not by clang: {totals[group, 'extra']}")
    if args.show and missing_names:
        print("  templates most often missing: " + ", ".join(f"{n} {c}" for n, c in missing_names.most_common(12)))
    for kind in ("layout", "types", "missing", "extra"):
        for job_name, name, body, mine in examples[kind]:
            print(f"\n--- {kind}: {name}  ({job_name})")
            width = max([len(x) for x in body] + [10])
            for i in range(max(len(body), len(mine))):
                a = body[i] if i < len(body) else ""
                b = mine[i] if i < len(mine) else ""
                mark = "  " if a in forms(b) else "!="
                print(f"  {a:<{width}}  {mark}  {b}")
    return 1 if totals["plain", "layout"] or totals["template", "layout"] or totals["plain", "missing"] else 0


if __name__ == "__main__":
    sys.exit(main())
