#!/usr/bin/env python3
r"""Is the data our objects start with the data clang-cl's start with? Checked byte by byte, for whole compile suite jobs.

    python3 tools/ir/compare_suite_data.py --work /tmp/compile-suite --windows-root /tmp/compile-suite/root \
        --build build/ninja-release --clang /opt/llvm20/bin/clang++ [--jobs 4] [--out <dir>] \
        [--summary <file.json>] [--sample N] [--shard I/N] [<job name>...]

With no job names, every job in <work>/jobs. Each job's two modules are made as
tools/ir/compare_suite_abi.py makes them, and each is compiled to a COFF object with every
variable in a section of its own (-fdata-sections). Then, for every data symbol both objects
define with the same name (a variable, a static member, a function's static, a string literal,
a virtual table), the bytes it starts with are compared, and so is each relocation in them: its
place, its type, and what it points at. What a relocation points at is a name when the symbol
has one outside the object (but a string literal's is left out: ours names its literals
privately); otherwise (a private or internal variable, a section) it is the
content of what it points at, compared the same way, so two strings that each object names
differently are still the same.

What it prints for each job is each symbol that differs, as one of:

  size       the two have different sizes
  zero       one side's bytes are all zero, without relocations, and the other's are not: that
             side most likely makes the variable when the program starts (or never does)
  bytes      the bytes differ (the first difference is shown)
  relocs     the relocations differ
  file       clang's data points at the name of the file it compiled, which is not the source's
             (the module is made from one file of our preprocessor's tokens): a __builtin_FILE().
             Not compared, and not shown
  (A "zero" of a name in KNOWN is counted, not shown: see there.)

A relocation to a captureless lambda's static invoker matches one to the other side's by its
place alone, since the two sides name it differently (LAMBDA_INVOKER says why).

--summary writes every job's result, and a "total" line last: the jobs compared, those that
could not be (errors), and the differences shown, so a sweep with nothing left reads
"differences": 0 and any later regression is a number above it.

The guards of statics and thread-local indexes, which are zero in both, are not compared
differently from the rest. A test tool, run by hand.
"""
import argparse
import hashlib
import json
import os
import random
import re
import struct
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compare_suite_abi  # noqa: E402

BACKEND = ["--target=x86_64-pc-windows-msvc", "-msse4.2", "-w", "-O0", "-c", "-x", "ir", "-fdata-sections"]
CODE, INITIALIZED, UNINITIALIZED, REMOVE, OVERFLOW = 0x20, 0x40, 0x80, 0x800, 0x01000000
SKIPPED_SECTIONS = (".debug", ".drectve", ".llvm_addrsig", ".xdata", ".pdata", ".CRT$", ".llvm.", ".text")


class Coff:
    pass


def read_coff(path):
    """The sections and symbols of a COFF object (plain or /bigobj)."""
    with open(path, "rb") as f:
        b = f.read()
    o = Coff()
    if b[0:4] == b"\x00\x00\xff\xff":
        nsec, symptr, nsym = struct.unpack_from("<III", b, 44)
        sechdr, symsize = 56, 20
    else:
        nsec, _, symptr, nsym, optsize = struct.unpack_from("<HIIIH", b, 2)
        sechdr, symsize = 20 + optsize, 18
    strtab = symptr + nsym * symsize

    def name_of(raw):
        if raw[:4] == b"\x00\x00\x00\x00":
            off = struct.unpack_from("<I", raw, 4)[0]
            end = b.index(b"\x00", strtab + off)
            return b[strtab + off:end].decode(errors="replace")
        return raw.rstrip(b"\x00").decode(errors="replace")

    o.sections = []
    for i in range(nsec):
        h = sechdr + 40 * i
        raw = b[h:h + 8]
        if raw[:2] == b"//":  # (a long offset, in base 64)
            off = 0
            for c in raw[2:].rstrip(b"\x00").decode():
                off = off * 64 + "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".index(c)
            name = b[strtab + off:b.index(b"\x00", strtab + off)].decode(errors="replace")
        elif raw[:1] == b"/":
            off = int(raw[1:].rstrip(b"\x00"))
            name = b[strtab + off:b.index(b"\x00", strtab + off)].decode(errors="replace")
        else:
            name = raw.rstrip(b"\x00").decode(errors="replace")
        size, dataptr, relptr, _, nrel, _, chars = struct.unpack_from("<IIIIHHI", b, h + 16)
        relocs = []
        if relptr:
            if chars & OVERFLOW and nrel == 0xFFFF:
                nrel = struct.unpack_from("<I", b, relptr)[0]
                relptr += 10
                nrel -= 1
            for r in range(nrel):
                relocs.append(struct.unpack_from("<IIH", b, relptr + 10 * r))
        data = b[dataptr:dataptr + size] if dataptr and not chars & UNINITIALIZED else bytes(size)
        o.sections.append({"name": name, "data": data, "chars": chars, "relocs": relocs, "symbols": []})
    o.symbols = {}
    i = 0
    while i < nsym:
        s = symptr + i * symsize
        raw = b[s:s + 8]
        if symsize == 20:
            value, secnum, _, storage, naux = struct.unpack_from("<IiHBB", b, s + 8)
        else:
            value, secnum, _, storage, naux = struct.unpack_from("<IhHBB", b, s + 8)
        o.symbols[i] = (name_of(raw), value, secnum, storage, naux)
        if secnum > 0 and naux == 0 and storage in (2, 3):
            o.sections[secnum - 1]["symbols"].append((value, name_of(raw), storage))
        i += 1 + naux
    return o


def data_symbols(o):
    """Each data symbol's name to (section index, start, end, external)."""
    out = {}
    for si, sec in enumerate(o.sections):
        if sec["chars"] & (CODE | REMOVE) or not sec["chars"] & (INITIALIZED | UNINITIALIZED):
            continue
        if sec["name"].startswith(SKIPPED_SECTIONS):
            continue
        syms = sorted(sec["symbols"])
        for k, (value, name, storage) in enumerate(syms):
            end = len(sec["data"])
            for later in syms[k + 1:]:
                if later[0] > value:
                    end = later[0]
                    break
            out[name] = (si, value, end, storage == 2)
    return out


def content(o, si, start, end, depth, seen):
    """The bytes from start to end of section si, with each relocation as (place, type, target)."""
    sec = o.sections[si]
    relocs = []
    for va, symidx, rtype in sec["relocs"]:
        if start <= va < end:
            relocs.append((va - start, rtype, target(o, symidx, depth, seen)))
    return sec["data"][start:end], sorted(relocs)


def target(o, symidx, depth, seen):
    name, value, secnum, storage, naux = o.symbols[symidx]
    if secnum <= 0 or storage == 2 and not name.startswith("??_C@") or o.sections[secnum - 1]["chars"] & CODE and not naux:
        return function_name(same_name(name))  # (a function by its name, whether it is internal or not: clang makes some internal that ours does not)
    if depth > 3 or (secnum, value) in seen:
        return "local"
    seen = seen | {(secnum, value)}
    sec = o.sections[secnum - 1]
    if naux:  # a section's symbol: all of the section
        start, end = 0, len(sec["data"])
    else:
        start, end = value, len(sec["data"])
        for v, _, _ in sorted(sec["symbols"]):
            if v > value:
                end = v
                break
    data, relocs = content(o, secnum - 1, start, end, depth + 1, seen)
    if any(t.startswith("FILE") for _, _, t in relocs) or FILE_MARKS and any(m in data for m in FILE_MARKS):
        return "FILE"
    return "local:" + hashlib.sha1(data + repr(relocs).encode()).hexdigest()[:12] + f"+{value if naux else 0}"


# Differences known and left as they are, not shown: UE_LOG's "static constexpr ... LOG_Static(Format,
# __builtin_FILE(), __builtin_LINE(), &LOG_Dynamic)", made the first time through by ours (the
# evaluator holds no variable's address, nor a reference member), a constant by clang's.
KNOWN = ("?LOG_Static@",)
FILE_MARKS = []  # (the directory clang's modules are made in, and the jobs' main files, as clang's __builtin_FILE() names them)


# A captureless lambda's static invoker, the function its conversion to a function pointer gives:
# clang names it as a member of the lambda's class, "?__invoke@<lambda_N>@<scope>@@CA...", ours is
# "lambda.N.invoke", internal to its object, as all of ours lambdas' functions are. The two are
# not compared by name: a relocation to either is "<lambda invoker>", so two relocations match
# when they are in the same place, of the same type, and both point at a lambda's invoker (by
# position). Which lambda is not checked; the code is not compared anywhere in this tool.
LAMBDA_INVOKER = re.compile(r"^(lambda\.\d+\.invoke|\?__invoke@<lambda_\d+>@.*)$")


def function_name(name):
    """A function's name as compared: a lambda's invoker by what it is (LAMBDA_INVOKER)."""
    return "<lambda invoker>" if LAMBDA_INVOKER.match(name) else name


def same_name(name):
    """A name as both sides would agree on it: an anonymous namespace's own name left out."""
    return re.sub(r"\?A0x[0-9a-fA-F]+@", "?A@", name)


def diff(ours, theirs):
    """The differences between the data both objects define, as [name, kind, detail]."""
    a = data_symbols(ours)
    b = {same_name(name): place for name, place in data_symbols(theirs).items()}
    out = []
    for name in sorted(a):
        other = same_name(name)
        plain = re.match(r"^\?([A-Za-z_]\w*)@@3", name)
        if other not in b and plain and not a[name][3]:
            other = plain.group(1)  # (clang names a static variable of the global namespace by its name alone)
        if other not in b or name.startswith("."):
            continue
        da, ra = content(ours, a[name][0], a[name][1], a[name][2], 0, frozenset())
        db, rb = content(theirs, b[other][0], b[other][1], b[other][2], 0, frozenset())
        if da == db and ra == rb:
            continue
        if len(da) != len(db):
            # (the size of the last symbol in a section includes the section's padding)
            if da[:len(db)] == db and not any(da[len(db):]) and ra == rb or db[:len(da)] == da and not any(db[len(da):]) and ra == rb:
                continue
            out.append([name, "size", f"ours {len(da)} clang {len(db)}"])
            continue
        za, zb = not any(da) and not ra, not any(db) and not rb
        if za and any(t == "FILE" for _, _, t in rb):
            # (A UE_LOG record whose name is too long to keep, "??@<md5>@", made the first time
            # through by ours as its LOG_Static is (KNOWN): its data names the file clang compiled.)
            out.append([name, "file", "clang's data names the file it compiled (__builtin_FILE): not compared"])
            continue
        if za != zb:
            out.append([name, "zero", "ours zero" if za else "clang zero"])
            continue
        if any(t == "FILE" for _, _, t in rb):
            out.append([name, "file", "clang's data names the file it compiled (__builtin_FILE): not compared"])
            continue
        if ra != rb:
            only_a = [r for r in ra if r not in rb][:2]
            only_b = [r for r in rb if r not in ra][:2]
            out.append([name, "relocs", f"ours {only_a} clang {only_b}"])
            continue
        at = next(i for i in range(len(da)) if da[i] != db[i])
        out.append([name, "bytes", f"at {at} of {len(da)}: ours {da[at:at + 16].hex()} clang {db[at:at + 16].hex()}"])
    return out


def compare(args, name):
    base = os.path.join(args.out, name)
    result = {"name": name}
    abi = compare_suite_abi.compare(args, name)
    for ext in (".tok", ".tok.list", ".ours.list"):
        if os.path.exists(base + ext):
            os.remove(base + ext)
    for side in ("ours", "clang"):
        if not os.path.exists(base + f".{side}.ll"):
            result["error"] = (abi.splitlines() or ["no module"])[0][:300]
            return result
        r = subprocess.run([args.clang, *BACKEND, base + f".{side}.ll", "-o", base + f".{side}.obj"], capture_output=True)
        if r.returncode != 0:
            result["error"] = f"{side} object: " + r.stderr.decode(errors="replace")[:300]
            return result
    result["diffs"] = diff(read_coff(base + ".ours.obj"), read_coff(base + ".clang.obj"))
    if not args.keep:
        for ext in (".cpp", ".ours.obj", ".clang.obj") + ((".ours.ll", ".clang.ll") if not result["diffs"] else ()):
            if os.path.exists(base + ext):
                os.remove(base + ext)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--work", required=True, help="the compile suite's work directory, with jobs/")
    parser.add_argument("--windows-root", required=True, help="where the unpacked compile suite keeps its drives")
    parser.add_argument("--build", required=True, help="the build directory, with tests/pp/ucc-preprocess and tests/sema/ucc-frontend")
    parser.add_argument("--clang", required=True, help="clang++ 20")
    parser.add_argument("--out", default="/tmp/compare_suite_data", help="where the files compared are written")
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--sample", type=int, default=0, help="this many jobs chosen at random (seed 1)")
    parser.add_argument("--shard", default="", help="I/N: only every Nth job, starting with the Ith (from 0)")
    parser.add_argument("--keep", action="store_true", help="keep the modules and objects (the modules are kept anyway where the data differ)")
    parser.add_argument("--summary", help="write every job's result here as JSON")
    parser.add_argument("names", nargs="*")
    args = parser.parse_args()
    os.makedirs(args.out, exist_ok=True)
    FILE_MARKS.extend([args.out.encode(), args.out.encode("utf-16-le")])
    names = args.names or sorted(f[:-len(".job")] for f in os.listdir(os.path.join(args.work, "jobs")) if f.endswith(".job"))
    if args.sample:
        names = sorted(random.Random(1).sample(names, min(args.sample, len(names))))
    if args.shard:
        i, n = (int(x) for x in args.shard.split("/"))
        names = names[i::n]
    # (clang is given each job's source under the main file's name as the job gives it, which
    # its __builtin_FILE() then names: that name marks clang's data too.)
    for name in names:
        with open(os.path.join(args.work, "jobs", name + ".job"), encoding="utf-8", errors="replace") as f:
            for line in f:
                if line.startswith("main "):
                    FILE_MARKS.extend([line[5:].rstrip("\n").encode(), line[5:].rstrip("\n").encode("utf-16-le")])
    rows = []
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for r in pool.map(lambda n: compare(args, n), names):
            rows.append(r)
            if "error" in r:
                print(f"== {r['name']}: {r['error']}", flush=True)
            else:
                shown = shown_diffs(r)
                known = sum(1 for d in r["diffs"] if d[1] == "zero" and d[0].startswith(KNOWN))
                print(f"== {r['name']}: {len(shown)} differ ({len(r['diffs']) - len(shown) - known} name the file clang compiled, {known} known)", flush=True)
                for d in shown[:20]:
                    print(f"   {d[1]} {d[0]}: {d[2]}", flush=True)
            if args.summary:
                write_summary(args.summary, rows)
    t = total(rows)
    print(f"total: {t['differences']} differences in {t['compared']} jobs compared ({t['errors']} not compared)", flush=True)
    return 1 if t["differences"] else 0


def shown_diffs(r):
    """A job's differences that count: not the file clang compiled, nor a KNOWN "zero"."""
    return [d for d in r.get("diffs", []) if d[1] != "file" and not (d[1] == "zero" and d[0].startswith(KNOWN))]


def total(rows):
    """The sweep in one line: jobs compared, jobs that could not be, and the differences shown."""
    compared = [r for r in rows if "error" not in r]
    return {"total": True, "compared": len(compared), "errors": len(rows) - len(compared),
            "differences": sum(len(shown_diffs(r)) for r in compared),
            "jobs_with_differences": sum(1 for r in compared if shown_diffs(r))}


def write_summary(path, rows):
    """Every job's result, then the total (the last entry, "total": true)."""
    with open(path, "w") as f:
        json.dump(rows + [total(rows)], f)


if __name__ == "__main__":
    sys.exit(main())
