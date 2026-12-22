#!/usr/bin/env python3
"""What our backend costs beside LLVM: CPU time for each module, object sizes, stack frame sizes.

    compare_cost.py --clang CLANG [options] MODULE.ll ...

Every module is compiled by `ucc-backend times`, which times each step of our backend, and by clang
with the flags ucc.exe's LLVM step has (src/server/cc_compile.cpp), at -O0 and at -O2. A module our
backend does not compile is counted, with why, and left out of everything else. An argument @file
stands for the paths in that file, one per line. docs/backend-testing.md, "What it costs", says how
to read the report.

CPU time. Ours is the time of the four steps in one process (reading and verifying the text,
generating code, laying out the object, writing the file), as ucc.exe runs them in the frontend's
process. LLVM's is the user and system time of the clang process that ucc.exe starts, and the same
less what clang takes for an empty module (its start). Each is the best of --repeat runs. The
machine should have nothing else to do, or the numbers are too high, ours as well as LLVM's.

Frames. For every function in both objects, the stack its prologue takes, from the unwind codes in
.xdata: the registers pushed and the bytes allocated. A function with no unwind entry takes none.
The return address and space allocated while the function runs (alloca) are not in it.

Options:
    --backend EXE    ucc-backend (default: the one in build/)
    --levels L,...   LLVM's levels (default O0,O2)
    --repeat N       runs of each compile, the quickest counts (default 3)
    --no-handlers    our functions without their exception handlers (docs/backend/codegen.md); their
                     frames and code are then smaller than what a real build has
    --worst N        how many of the largest frame differences to list (default 20)
    --modules N      how many of the slowest modules to list (default 10)
    --json FILE      everything, for other tools
    --min-speedup N  exit with 1 unless LLVM's CPU time, its start left out, is N times ours at every level
    --work DIR       where the objects go (default: a temporary folder)
"""

import argparse
import collections
import json
import os
import shutil
import statistics
import struct
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import backends  # noqa: E402
import compare_objects  # noqa: E402

LLVM_FLAGS = ["--target=x86_64-pc-windows-msvc", "-msse4.2", "-mcx16", "-w", "-ffunction-sections", "-fdata-sections",
              "-mno-incremental-linker-compatible", "-c", "-x", "ir"]
STEPS = ("read", "codegen", "object", "write")
CODE = 0x20
CHAINED = 4  # UNW_FLAG_CHAININFO


# ---- frames -------------------------------------------------------------------------------------


def unwind_frame(data, at):
    """(bytes of stack the prologue takes, flags) from the UNWIND_INFO at data[at:]."""
    version_flags, _, count, _ = struct.unpack_from("<4B", data, at)
    size, i = 0, 0
    slots = struct.unpack_from("<%dH" % count, data, at + 4)
    while i < count:
        op, info = slots[i] >> 8 & 15, slots[i] >> 12
        if op == 0:  # UWOP_PUSH_NONVOL
            size += 8
            i += 1
        elif op == 1 and info == 0:  # UWOP_ALLOC_LARGE
            size += slots[i + 1] * 8
            i += 2
        elif op == 1:
            size += slots[i + 1] | slots[i + 2] << 16
            i += 3
        elif op == 2:  # UWOP_ALLOC_SMALL
            size += info * 8 + 8
            i += 1
        elif op in (3, 6):  # UWOP_SET_FPREG, UWOP_EPILOG
            i += 1
        elif op in (4, 8):  # UWOP_SAVE_NONVOL, UWOP_SAVE_XMM128
            i += 2
        elif op in (5, 9):  # the same, far
            i += 3
        elif op == 10:  # UWOP_PUSH_MACHFRAME
            size += 48 if info else 40
            i += 1
        else:
            raise compare_objects.BadObject("unwind code %d" % op)
    return size, version_flags >> 3


def frames(obj):
    """{function: bytes of stack its prologue takes} of an object, functions without an entry at 0."""
    functions, by_place = {}, {}
    for y in obj.symbols.values():
        if y.section > 0 and y.type == 0x20 and obj.sections[y.section].flags & CODE:
            functions[y.name] = 0
            by_place.setdefault((y.section, y.value), []).append(y.name)
    for s in obj.sections[1:]:
        if s.name != ".pdata":
            continue
        targets = {at: symbol for at, symbol, _ in s.relocs}
        for entry in range(0, s.size - 11, 12):
            place = []
            for field in (0, 8):  # (the function's start, its unwind data)
                y = obj.symbols[targets[entry + field]]
                place.append((y.section, y.value + struct.unpack_from("<I", s.data, entry + field)[0]))
            section, at = place[1]
            size, flags = unwind_frame(obj.sections[section].data, at)
            if not flags & CHAINED:  # (a later part of a function whose first entry has the frame)
                for name in by_place.get(place[0], ()):
                    functions[name] = size
    return functions


def sizes(obj, length):
    return {"file": length, "code": sum(s.size for s in obj.sections[1:] if s.flags & CODE),
            "unwind": sum(s.size for s in obj.sections[1:] if s.name in (".pdata", ".xdata"))}


def describe(path):
    data = open(path, "rb").read()
    obj = compare_objects.Object(data)
    return sizes(obj, len(data)), frames(obj)


# ---- time ---------------------------------------------------------------------------------------


def cpu_seconds(command):
    """(user and system time of the command, exit status, what it printed)"""
    with tempfile.TemporaryFile() as log:
        p = subprocess.Popen(command, stdin=subprocess.DEVNULL, stdout=log, stderr=log)
        _, status, usage = os.wait4(p.pid, 0)
        p.returncode = os.waitstatus_to_exitcode(status)
        log.seek(0)
        return usage.ru_utime + usage.ru_stime, p.returncode, log.read().decode(errors="replace")


def llvm(args, level, module, out):
    """The best CPU time in milliseconds, or None with the reason."""
    best = None
    for _ in range(args.repeat):
        seconds, status, log = cpu_seconds([args.clang, *LLVM_FLAGS, "-" + level, module, "-o", out])
        if status != 0:
            return None, log.strip()[-300:]
        best = seconds if best is None else min(best, seconds)
    return best * 1000, ""


def ours(args, module, out):
    """({step: ms}, functions, instructions, bytes of the module), or (None, reason, function)."""
    r = subprocess.run([args.backend, "times", *(["--no-handlers"] if args.no_handlers else []), "--repeat", str(args.repeat), "-o", out, module],
                       capture_output=True, encoding="utf-8", errors="replace")
    fields = r.stdout.rstrip("\n").split("\t")
    if r.returncode < 0 or len(fields) < 2:
        return None, "ucc-backend ended with %d: %s" % (r.returncode, r.stderr.strip()[-300:]), ""
    if fields[1] == "-":
        return None, fields[2], fields[3] if len(fields) > 3 else ""
    times = {step: float(us) / 1000 for step, us in zip(STEPS, fields[1:5])}
    return times, int(fields[7]), int(fields[8]), int(fields[5])


# ---- the report ---------------------------------------------------------------------------------


def percentile(values, p):
    return values[min(len(values) - 1, int(len(values) * p / 100))] if values else 0


def frame_report(rows, level, worst):
    """The distribution of our frames beside LLVM's at `level`: rows are (ours, theirs, function, module)."""
    pairs = [r for r in rows if r[0] or r[1]]
    out = {"functions": len(rows), "with_a_frame": len(pairs), "ours_total": sum(r[0] for r in rows), "llvm_total": sum(r[1] for r in rows)}
    for name, side in (("ours", 0), ("llvm", 1)):
        values = sorted(r[side] for r in rows)
        out[name] = {"median": percentile(values, 50), "p90": percentile(values, 90), "p99": percentile(values, 99), "max": values[-1] if values else 0}
    # (Of the functions where both have one: a leaf that LLVM gives no frame has no ratio.)
    ratios = sorted(r[0] / r[1] for r in pairs if r[1])
    out["ratio"] = {"median": percentile(ratios, 50), "p90": percentile(ratios, 90), "p99": percentile(ratios, 99), "max": ratios[-1] if ratios else 0}
    bounds = [(0, 0.5, "under half"), (0.5, 1, "smaller"), (1, 1, "the same"), (1, 1.5, "up to 1.5 times"), (1.5, 2, "up to 2 times"),
              (2, 4, "up to 4 times"), (4, float("inf"), "over 4 times")]
    counts = collections.Counter()
    for a, b, _, _ in pairs:
        if not b:
            counts["only ours has one"] += 1
        elif a == b:
            counts["the same"] += 1
        else:
            r = a / b
            counts[next(label for low, high, label in bounds if low != high and (low <= r < high if r < 1 else low < r <= high))] += 1
    out["distribution"] = {label: counts[label] for _, _, label in bounds} | {"only ours has one": counts["only ours has one"]}
    out["worst"] = [{"function": f, "module": m, "ours": a, "llvm": b} for a, b, f, m in sorted(pairs, key=lambda r: (r[1] - r[0], r[2]))[:worst] if a > b]
    return out


def report(args, results, refused, starts, out):
    say = lambda text="": print(text, file=out)
    total = {step: sum(r["ours"][step] for r in results) for step in STEPS}
    ours_ms = sum(total.values())
    summary = {"modules": len(results), "refused": len(refused), "ours_ms": ours_ms, "steps_ms": total, "llvm": {}}
    say("%d modules compiled (%.1f MB of text, %d functions), %d not" % (len(results), sum(r["text"] for r in results) / 1e6, sum(r["functions"] for r in results), len(refused)))
    for reason, n in collections.Counter(reason for _, reason, _ in refused).most_common():
        say("  %5d not compiled: %s" % (n, reason))
    if not results:
        return summary
    say()
    say("CPU time, ms            all modules   median module   ours is quicker by   and with clang's start left out")
    say("  %-20s %12.1f %15.2f" % ("ours", ours_ms, statistics.median(sum(r["ours"].values()) for r in results)))
    for step in STEPS:
        say("    %-18s %12.1f %15.2f   %.0f%% of ours" % (step, total[step], statistics.median(r["ours"][step] for r in results), 100 * total[step] / ours_ms))
    for level in args.levels:
        ms = sum(r["llvm"][level]["ms"] for r in results)
        work = sum(max(r["llvm"][level]["ms"] - starts[level], 0) for r in results)
        summary["llvm"][level] = {"ms": ms, "start_ms": starts[level], "work_ms": work, "speedup": ms / ours_ms, "work_speedup": work / ours_ms}
        say("  %-20s %12.1f %15.2f %15.1f times %27.1f times" % ("LLVM -" + level, ms, statistics.median(r["llvm"][level]["ms"] for r in results), ms / ours_ms, work / ours_ms))
    say()
    say("Bytes                         object            code     unwind data")
    names = [("ours", lambda r: r["size"])] + [("LLVM -" + level, lambda r, level=level: r["llvm"][level]["size"]) for level in args.levels]
    first = None
    for name, get in names:
        row = {k: sum(get(r)[k] for r in results) for k in ("file", "code", "unwind")}
        first = first or row
        summary.setdefault("bytes", {})[name] = row
        ratio = "" if row is first else "   ours is %.2f times the object, %.2f times the code" % (first["file"] / max(row["file"], 1), first["code"] / max(row["code"], 1))
        say("  %-20s %14d %15d %15d%s" % (name, row["file"], row["code"], row["unwind"], ratio))
    for level in args.levels:
        rows = [(size, r["llvm"][level]["frames"][f], f, r["module"]) for r in results for f, size in r["frames"].items() if f in r["llvm"][level]["frames"]]
        f = summary["llvm"][level]["frames"] = frame_report(rows, level, args.worst)
        say()
        say("Stack frames beside LLVM -%s: %d functions in both objects, %d with a frame in either" % (level, f["functions"], f["with_a_frame"]))
        say("  all together: ours %d bytes, LLVM %d (%.2f times)" % (f["ours_total"], f["llvm_total"], f["ours_total"] / max(f["llvm_total"], 1)))
        for name in ("ours", "llvm", "ratio"):
            v = f[name]
            say(("  %-6s median %g, 90%% up to %g, 99%% up to %g, largest %g" if name != "ratio" else "  %-6s median %.2f, 90%% up to %.2f, 99%% up to %.2f, largest %.2f")
                % (name, v["median"], v["p90"], v["p99"], v["max"]))
        for label, n in f["distribution"].items():
            say("  %7d (%4.1f%%) %s" % (n, 100 * n / max(f["with_a_frame"], 1), label))
        if f["worst"]:
            say("  the largest differences, ours and LLVM's bytes:")
        for w in f["worst"]:
            say("    %8d %8d  %s (%s)" % (w["ours"], w["llvm"], w["function"][:140], os.path.basename(w["module"])))
    say()
    say("The modules our backend is slowest on, ms: read, codegen, object, write" + "".join("; LLVM -" + level for level in args.levels))
    for r in sorted(results, key=lambda r: -sum(r["ours"].values()))[:args.modules]:
        say("  %s  %s  %s" % (" ".join("%7.2f" % r["ours"][s] for s in STEPS), " ".join("%8.1f" % r["llvm"][level]["ms"] for level in args.levels), os.path.basename(r["module"])))
    return summary


def main(argv=None, out=sys.stdout):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--clang", required=True)
    parser.add_argument("--backend", default=backends.default_ucc_backend())
    parser.add_argument("--levels", default="O0,O2", type=lambda s: s.split(","))
    parser.add_argument("--repeat", type=int, default=3)
    parser.add_argument("--no-handlers", action="store_true")
    parser.add_argument("--worst", type=int, default=20)
    parser.add_argument("--modules", type=int, default=10)
    parser.add_argument("--json")
    parser.add_argument("--min-speedup", type=float)
    parser.add_argument("--work")
    parser.add_argument("paths", nargs="+", metavar="MODULE.ll")
    args = parser.parse_args(argv)
    if not hasattr(os, "wait4"):
        sys.exit("compare_cost.py: runs where a process's CPU time can be asked for (Linux, macOS)")
    modules = []
    for path in args.paths:
        modules += open(path[1:], encoding="utf-8").read().split("\n") if path.startswith("@") else [path]
    modules = [m for m in modules if m]
    work = args.work or tempfile.mkdtemp(prefix="ucc-cost-")
    os.makedirs(work, exist_ok=True)
    try:
        empty = os.path.join(work, "empty.ll")
        with open(empty, "w", encoding="utf-8") as f:
            f.write('target triple = "x86_64-pc-windows-msvc"\n')
        starts = {}
        for level in args.levels:
            starts[level], log = llvm(args, level, empty, os.path.join(work, "llvm.obj"))
            if starts[level] is None:
                sys.exit("compare_cost.py: %s does not compile an empty module: %s" % (args.clang, log))
        results, refused = [], []
        for module in modules:
            obj = os.path.join(work, "ours.obj")
            times, *rest = ours(args, module, obj)
            if times is None:
                refused.append((module, *rest))
                continue
            r = {"module": module, "ours": times, "functions": rest[0], "instructions": rest[1], "text": rest[2], "llvm": {}}
            r["size"], r["frames"] = describe(obj)
            for level in args.levels:
                theirs = os.path.join(work, "llvm.obj")
                ms, log = llvm(args, level, module, theirs)
                if ms is None:
                    refused.append((module, "LLVM -%s does not compile it: %s" % (level, log), ""))
                    break
                size, llvm_frames = describe(theirs)
                r["llvm"][level] = {"ms": ms, "size": size, "frames": llvm_frames}
            else:
                results.append(r)
        summary = report(args, results, refused, starts, out)
        if args.json:
            with open(args.json, "w", encoding="utf-8") as f:
                json.dump({"summary": summary, "refused": refused, "modules": results}, f, indent=1)
        if args.min_speedup:
            slow = [level for level in args.levels if not results or summary["llvm"][level]["work_speedup"] < args.min_speedup]
            if slow:
                print("compare_cost.py: not %g times quicker than LLVM -%s" % (args.min_speedup, ", -".join(slow)), file=out)
                return 1
        return 0
    finally:
        if not args.work:
            shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
