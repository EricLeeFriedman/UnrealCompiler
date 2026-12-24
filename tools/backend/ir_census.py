#!/usr/bin/env python3
r"""A census of the LLVM IR our frontend writes, and what LLVM costs on it: the evidence our own
backend is planned from (docs/backend/ir-census.md).

  modules  counts every construct in the modules given (any LLVM IR text: ours or clang's).
  suite    runs ucc-frontend on every job of the UE compile suite (docs/developing-on-linux.md),
           counts each module as it is written and deletes it. For the jobs of one module group
           in every --time-every, it also times clang (the LLVM step of the build) on the module
           at -O0, -O1 and -O2 and reads the COMDAT sections of the objects.
  origin   on one job in every --every, with debug info on: which file each function's
           definition is in (the job's own source, a header its shared PCH has, another header),
           and the debug metadata the modules carry.
  report   writes the document's tables from the results of the others.

    python3 tools/backend/ir_census.py modules tests/ir/cases/*.ll --out census.json
    python3 tools/backend/ir_census.py suite --work /tmp/compile-suite --windows-root /tmp/compile-suite/root \
        --ucc-frontend build/release/bin/ucc-frontend --clang /opt/llvm20/bin/clang --out /tmp/census
    python3 tools/backend/ir_census.py origin --work /tmp/compile-suite --windows-root /tmp/compile-suite/root \
        --ucc-frontend build/release/bin/ucc-frontend --out /tmp/census
    python3 tools/backend/ir_census.py report /tmp/census --md docs/backend/ir-census.md --data docs/backend/data

How a module is counted. Names and literal values are taken out of every line (a global is `@`,
a local `%`, a number `N`, a string `c""`; intrinsic names, types, alignments and vector lengths
stay), and the lines that are left are counted: a module of a million instructions has a few
thousand distinct lines. Each distinct line (a "shape") is then read once: its opcode, flags,
types, attributes, intrinsic, operand bundles and constant expressions. Every bare word of every
line is counted under its opcode too, so a keyword this script has no name for still shows up.
Global variables and metadata are read line by line, as their values are the point.
"""
from __future__ import annotations

import argparse
import array
import collections
import concurrent.futures
import hashlib
import json
import os
import pickle
import re
import struct
import subprocess
import sys
import time
import zlib

# How the build's LLVM step runs clang on a module (tools/bench/full_build.py BACKEND_FLAGS),
# without its -O2.
LLVM_FLAGS = ["--target=x86_64-pc-windows-msvc", "-msse4.2", "-w", "-ffunction-sections", "-fdata-sections",
              "-mno-incremental-linker-compatible"]
LEVELS = ("O0", "O1", "O2")

LINKAGES = {"private", "internal", "available_externally", "linkonce", "weak", "common", "appending", "extern_weak",
            "linkonce_odr", "weak_odr", "external"}

# ---------------------------------------------------------------------------------------------
# Taking names and values out of a module's text.

STRING = re.compile(r'\bc"[^"\n]*"')
GLOBAL_NAME = re.compile(r'@(?!llvm\.)(?:"[^"\n]*"|[-\w$.]+)')
COMDAT_NAME = re.compile(r'\$(?:"[^"\n]*"|[-\w$.]+)')
LOCAL_NAME = re.compile(r'%(?:"[^"\n]*"|[-\w$.]+)')
ARRAY_LENGTH = re.compile(r"\[\d+ x ")
NUMBER = re.compile(r'(?<![\w.%@"$#])(?<!align )-?(?:0x[KLMHR]?[0-9A-Fa-f]+|\d+(?:\.\d+)?(?:e[+-]?\d+)?)(?! x )(?![\w.])')
LABEL = re.compile(r"^[-\w$.]+:[^\n]*$", re.M)
METADATA_LINE = re.compile(r"^!.*\n?", re.M)
GLOBAL_LINE = re.compile(r"^@.*\n?", re.M)


def normalize(text: str) -> str:
    text = STRING.sub('c""', text)
    text = GLOBAL_NAME.sub("@", text)
    text = COMDAT_NAME.sub("$", text)
    text = LOCAL_NAME.sub("%", text)
    text = ARRAY_LENGTH.sub("[N x ", text)
    text = NUMBER.sub("N", text)
    return LABEL.sub("L:", text)


# ---------------------------------------------------------------------------------------------
# Types.

SCALAR = re.compile(r"(?:i\d+|ptr|void|float|double|half|bfloat|x86_fp80|fp128|ppc_fp128|label|token|metadata|x86_amx|opaque)\b")
ADDRSPACE = re.compile(r" addrspace\(\w+\)")


def parse_type(s: str, i: int):
    """The type that starts at s[i] (spaces skipped): (its text, the index after it), or
    (None, i) where no type starts."""
    n = len(s)
    while i < n and s[i] == " ":
        i += 1
    start = i
    if i < n and s[i] in "[{<":
        depth = 0
        while i < n:
            c = s[i]
            if c in "[{<(":
                depth += 1
            elif c in "]}>)":
                depth -= 1
                if depth == 0:
                    i += 1
                    break
            i += 1
    else:
        m = SCALAR.match(s, i)
        if not m:
            return None, start
        i = m.end()
        m = ADDRSPACE.match(s, i)
        if m:
            i = m.end()
    # A function type: "void (ptr, ...)".
    if s.startswith(" (", i):
        depth, j = 0, i + 1
        while j < n:
            if s[j] == "(":
                depth += 1
            elif s[j] == ")":
                depth -= 1
                if depth == 0:
                    j += 1
                    break
            j += 1
        i = j
    return s[start:i], i


def split_top(s: str) -> list:
    """s at its top-level commas."""
    parts, depth, last = [], 0, 0
    for i, c in enumerate(s):
        if c in "([{<":
            depth += 1
        elif c in ")]}>":
            depth -= 1
        elif c == "," and depth == 0:
            parts.append(s[last:i].strip())
            last = i + 1
    tail = s[last:].strip()
    if tail:
        parts.append(tail)
    return parts


_sizes: dict = {}


def size_align(t: str):
    """(bytes, alignment) of a type under the Windows x64 data layout. Array lengths must be
    there (the raw text, not the normalized)."""
    r = _sizes.get(t)
    if r is not None:
        return r
    r = _size_align(t)
    if len(_sizes) < 200000:
        _sizes[t] = r
    return r


def _size_align(t: str):
    t = t.strip()
    if t.startswith("i") and t[1:].isdigit():
        bits = int(t[1:])
        size = (bits + 7) // 8
        align = 1
        while align < size and align < (16 if bits > 64 else 8):
            align *= 2
        return (size + align - 1) // align * align, align
    if t.startswith("ptr"):
        return 8, 8
    if t in ("float",):
        return 4, 4
    if t in ("double",):
        return 8, 8
    if t in ("half", "bfloat"):
        return 2, 2
    if t in ("x86_fp80", "fp128", "ppc_fp128"):
        return 16, 16
    if t.startswith("["):
        m = re.match(r"\[(\d+) x (.*)\]$", t, re.S)
        if not m:
            return 0, 1
        size, align = size_align(m.group(2))
        return int(m.group(1)) * size, align
    if t.startswith("<{"):
        return sum(size_align(f)[0] for f in split_top(t[2:-2])), 1
    if t.startswith("<"):
        m = re.match(r"<(\d+) x (.*)>$", t, re.S)
        if not m:
            return 0, 1
        size = int(m.group(1)) * size_align(m.group(2))[0]
        align = 1
        while align < size:
            align *= 2
        return (size + align - 1) // align * align if align else 0, max(align, 1)
    if t.startswith("{"):
        offset, most = 0, 1
        for f in split_top(t[1:-1]):
            size, align = size_align(f)
            offset = (offset + align - 1) // align * align + size
            most = max(most, align)
        return (offset + most - 1) // most * most, most
    return 0, 1


# ---------------------------------------------------------------------------------------------
# One module.

DEFINE = re.compile(r"^define ([^@\n]*)@(\"[^\"\n]*\"|[-\w$.]+)", re.M)
PERSONALITY = re.compile(r" personality ptr @(\"[^\"\n]*\"|[-\w$.]+)")
DECLARED = re.compile(r"^declare [^@\n]*@(\"?[A-Za-z_][\w$.]*\"?)\(", re.M)
GLOBAL = re.compile(r'^@("[^"\n]*"|[-\w$.]+) = ((?:[a-z_]+(?:\([a-z]+\))? )*?)(global|constant|alias|ifunc) (.*)$')
WORD = re.compile(r"(?<![\w.@%$!\"#])[a-z_][a-z_0-9]*(?![\w.\"(:])")
CONSTEXPR = re.compile(r"\b(getelementptr|bitcast|ptrtoint|inttoptr|addrspacecast|trunc|zext|sext|add|sub|mul|xor|and|or|shl|"
                       r"icmp|fcmp|select|extractelement|insertelement|shufflevector|fptosi|fptoui|sitofp|uitofp|fpext|fptrunc|"
                       r"blockaddress|dso_local_equivalent|no_cfi|ptrauth)(?: [a-z]+)* ?\(")
QUOTED = re.compile(r'"[^"\n]*"')
MD_NAMED = re.compile(r"^!([A-Za-z_.][\w.]*) = ")
MD_NODE = re.compile(r"^!\d+ = (?:distinct )?!(\w+)\(")
MD_FIELD = re.compile(r"(?<=[(, ])([a-zA-Z]\w*): ")
MD_ENUM = re.compile(r"\b(DW_\w+|DIFlag\w+|DISPFlag\w+|FullDebug|LineTablesOnly|NoDebug|CSK_\w+)\b")
MD_STRING = re.compile(r'!"([^"\n]*)"')
# Calls by callee: C names (the run time's and the C library's functions), and C++ functions
# whose own name says failure or logging (check(), ensure(), UE_LOG's slow side).
CALL_C = re.compile(r"^  (?:%[-\w$.]+ = )?(?:tail |musttail |notail )?(?:call|invoke) [^@\n]*@\"?([A-Za-z_][\w$.]*)\"?\(", re.M)
CALL_COLD = re.compile(r"^  (?:%[-\w$.]+ = )?(?:call|invoke) [^@\n]*@\"\?\??(\w*(?:Fail|Ensure|Fatal|Log|Assert)\w*)@", re.M)
SWITCH = re.compile(r"^  switch [^\n]*\[\n((?:    [^\n]*\n)*)", re.M)
STATIC_INIT = ('"??__E', '"??__F', "_GLOBAL__", "global.init.", '"global.init.')


def bucket(n: int) -> int:
    """The power of two a count falls under: 0, 1, 2, 4, 8, ... (n is in [bucket, 2*bucket))."""
    b = 1
    while b * 2 <= n:
        b *= 2
    return b if n > 0 else 0


def count_instructions(body: str) -> int:
    """The instructions of a function body or part of one whose lines are whole: its lines
    indented by two spaces, which leaves out a switch's cases and its closing bracket, an
    invoke's second line and debug records."""
    n = body.count("\n  ") - body.count("\n   ") - body.count("\n  ]")
    if body.startswith("  ") and not body.startswith("   "):
        n += 1
    return n


def census_module(text: str, with_metadata_detail: bool = False) -> dict:
    """What one module holds. Counters are plain dicts; "dups" is packed (name hash, body hash,
    instructions) of each linkonce_odr function."""
    c = {k: collections.Counter() for k in (
        "shapes", "global", "global.word", "global.type", "global.section", "global.constexpr", "global.special",
        "md.named", "md.node", "md.string", "md.field", "md.enum", "personality", "declared", "asm",
        "fn.linkage", "fn.linkage.instructions", "fn.size", "fn.size.instructions", "fn.blocks", "fn.allocas", "fn.params",
        "switch.cases", "call.c", "call.cold", "total")}
    total = c["total"]
    total["bytes"] = len(text)

    # Metadata, line by line, then out of the text.
    for line in METADATA_LINE.findall(text):
        m = MD_NAMED.match(line)
        if m:
            c["md.named"][m.group(1)] += 1
            continue
        m = MD_NODE.match(line)
        if m:
            kind = m.group(1)
            c["md.node"][kind] += 1
            if with_metadata_detail:
                for f in set(MD_FIELD.findall(line)):
                    c["md.field"][kind + "." + f] += 1
                for e in MD_ENUM.findall(line):
                    c["md.enum"][e] += 1
        else:
            c["md.node"]["tuple"] += 1
            if not with_metadata_detail:
                for s in MD_STRING.findall(line):
                    # A linker option by its name ("/DEFAULTLIB:x" is "/DEFAULTLIB").
                    c["md.string"][re.split(r"[:=]", s, maxsplit=1)[0] if s.startswith("/") else s[:60]] += 1
    text = METADATA_LINE.sub("", text)

    # Global variables, line by line, then out of the text.
    ctors = set()
    for line in GLOBAL_LINE.findall(text):
        census_global(line.rstrip("\n"), c, ctors)
    text = GLOBAL_LINE.sub("", text)

    for name in PERSONALITY.findall(text):
        c["personality"][name.strip('"')] += 1
    for name in DECLARED.findall(text):
        c["declared"][name.strip('"')] += 1
    for line in re.findall(r"^[^\n]*\basm [^\n]*$|^module asm[^\n]*$", text, re.M):
        c["asm"][re.sub(r"%[-\w$.]+", "%", line.strip())[:300]] += 1
    c["call.c"].update(CALL_C.findall(text))
    c["call.cold"].update(CALL_COLD.findall(text))
    for cases in SWITCH.findall(text):
        c["switch.cases"][bucket(cases.count("\n"))] += 1

    defines = DEFINE.findall(text)
    norm = normalize(text)
    shapes = c["shapes"]
    shapes.update(norm.split("\n"))

    # Function by function: sizes, linkage, the copies of inline functions.
    chunks = norm.split("\n}\n")
    if not norm.endswith("\n}\n") and norm.rstrip("\n").endswith("\n}"):
        chunks[-1] = chunks[-1].rstrip("\n")[:-2]
        chunks.append("")
    dups = array.array("Q")
    if len(chunks) - 1 != len(defines):
        total["modules whose functions could not be told apart"] = 1
        defines = []
    crc = zlib.crc32
    for (prefix, name), chunk in zip(defines, chunks):
        at = chunk.rfind("\ndefine ")
        at = 0 if at < 0 else at + 1
        body_at = chunk.find("\n", at) + 1
        body = chunk[body_at:] if body_at > 0 else ""
        n = count_instructions(body)
        blocks = body.count("\nL:") + 1
        first = prefix.split(" ", 1)[0]
        linkage = first if first in LINKAGES else "external"
        if " dllexport " in " " + prefix:
            linkage += "+dllexport"
        c["fn.linkage"][linkage] += 1
        c["fn.linkage.instructions"][linkage] += n
        c["fn.size"][bucket(n)] += 1
        c["fn.size.instructions"][bucket(n)] += n
        c["fn.blocks"][bucket(blocks)] += 1
        c["fn.allocas"][bucket(body.count(" = alloca "))] += 1
        header = chunk[at:body_at]
        c["fn.params"][0 if "@()" in header else header.count(", ") + 1] += 1
        total["functions"] += 1
        total["instructions"] += n
        total["blocks"] += blocks
        if n > total["largest function"]:
            total["largest function"] = n
        if blocks > total["most blocks"]:
            total["most blocks"] = blocks
        if name.startswith(STATIC_INIT) or name in ctors:
            total["cold: instructions in start-up functions"] += n
            total["cold: start-up functions"] += 1
        if first == "linkonce_odr":
            dups.append(int.from_bytes(hashlib.blake2b(name.encode(), digest_size=8).digest(), "little"))
            dups.append((crc(body.encode()) << 32) | n)

    # Cold code: blocks that end in unreachable (after a call that does not return), and
    # exception cleanup from a cleanuppad to the next cleanupret.
    pieces = norm.split("\n  unreachable\n")
    for piece in pieces[:-1]:
        at = piece.rfind("\nL:")
        total["cold: instructions in blocks that end in unreachable"] += (count_instructions(piece[at + 1:] + "\n") if at >= 0 else 0) + 1
        total["cold: blocks that end in unreachable"] += 1
    # Blocks that stop in the debugger: the failure side of check() and ensure().
    pieces = norm.split("  call void @llvm.debugtrap()")
    for i in range(len(pieces) - 1):
        before, after = pieces[i], pieces[i + 1]
        at, end = before.rfind("\nL:"), after.find("\nL:")
        n = 1
        if at >= 0 and (i == 0 or "\nL:" in before):
            n += count_instructions(before[at + 1:before.rfind("\n") + 1])
        if end >= 0:
            n += count_instructions(after[after.find("\n"):end + 1])
        total["cold: instructions in blocks that call llvm.debugtrap"] += n
        total["cold: calls of llvm.debugtrap"] += 1
    pieces = norm.split(" = cleanuppad ")
    for piece in pieces[1:]:
        end = piece.find("\n  cleanupret ")
        total["cold: instructions in cleanup pads"] += (count_instructions(piece[:end] + "\n") + 1 if end >= 0 else 0) + 1
        total["cold: cleanup pads"] += 1
    total["modules"] = 1
    out = {k: dict(v) for k, v in c.items()}
    out["dups"] = dups.tobytes()
    return out


def census_global(line: str, c: dict, ctors: set) -> None:
    m = GLOBAL.match(line)
    total = c["total"]
    if not m:
        total["global lines not read"] += 1
        return
    name, prefix, kind, rest = m.groups()
    words = prefix.split()
    if name.startswith("llvm."):
        c["global.special"][name] += 1
        if name == "llvm.global_ctors":
            ctors.update(re.findall(r'ptr @("[^"\n]*"|[-\w$.]+), ptr', rest))
    if kind in ("alias", "ifunc"):
        c["global"][" ".join(words + [kind])] += 1
        return
    t, end = parse_type(rest, 0)
    if t is None:
        total["global lines not read"] += 1
        return
    init = rest[end:]
    # What follows the initializer: ", section "x", comdat, align N" (an initializer's own
    # commas are inside brackets, but a string's text may hold anything, so strings go first).
    plain = STRING.sub('c""', init)
    parts = [x for x in split_top(plain) if x]
    value = parts[0] if parts and not plain.lstrip().startswith(",") else ""
    tail = parts[1:] if value else parts
    size = size_align(t)[0]
    external = "external" in words or "extern_weak" in words or not value
    flags = list(words)
    for p in tail:
        if p.startswith("section "):
            c["global.section"][p[8:].strip('"')] += 1
            flags.append("section")
        elif p.startswith("comdat"):
            flags.append("comdat")
        elif p.startswith("align "):
            total["global: align " + p[6:]] += 1
        elif p.startswith("!"):
            pass
        else:
            flags.append(p.split(" ", 1)[0])
    c["global"][" ".join(flags + [kind])] += 1
    c["global.type"][ARRAY_LENGTH.sub("[N x ", t) if len(t) < 60 else t.split(" ", 1)[0][:1] + "...(long)"] += 1
    if external:
        total["global: declarations"] += 1
        return
    total["global: definitions"] += 1
    total["global: bytes"] += size
    relocated = "@" in value
    if value == "zeroinitializer" or value == "null" or value == "N" or re.fullmatch(r"-?\d+|0\.0+e\+00|false", value):
        zero = value in ("zeroinitializer", "null", "0", "false") or value.startswith("0.0")
    else:
        zero = False
    what = "constant" if kind == "constant" else ("zero" if zero else "writable")
    total[f"global: {what} bytes"] += size
    total[f"global: {what} definitions"] += 1
    if relocated:
        total["global: definitions that hold addresses"] += 1
        total["global: addresses held"] += value.count("@")
        total["global: bytes of definitions that hold addresses"] += size
    value = normalize(value) if len(value) < 4000 else normalize(value[:4000])
    for w in set(WORD.findall(value)) - {"x"}:
        c["global.word"][w] += 1
    for e in CONSTEXPR.findall(value):
        c["global.constexpr"][e] += 1


# ---------------------------------------------------------------------------------------------
# COFF objects: the COMDAT sections a link would keep one copy of.

def comdats(data: bytes) -> dict:
    """{"sections": bytes of all sections with contents, "comdat": bytes of COMDAT sections,
    "symbols": packed (name hash, bytes) of each COMDAT's own symbol with the sections tied to it}."""
    if data[0:4] == b"\x00\x00\xff\xff":
        nsections, symtab, nsymbols = struct.unpack_from("<III", data, 44)
        sections_at, sym_size, big = 56, 20, True
    else:
        _, nsections, _, symtab, nsymbols, optional, _ = struct.unpack_from("<HHIIIHH", data, 0)
        sections_at, sym_size, big = 20 + optional, 18, False
    strings_at = symtab + nsymbols * sym_size
    sizes, chars = [0], [0]
    for i in range(nsections):
        size, _, _, _, _, _, ch = struct.unpack_from("<IIIIHHI", data, sections_at + i * 40 + 16)
        sizes.append(size if not ch & 0x80 else 0)  # (uninitialized data takes no file bytes)
        chars.append(ch)
    parent = {}   # an associative section -> the section it goes with
    owner = {}    # a COMDAT section -> its own symbol's name
    i = 0
    while i < nsymbols:
        at = symtab + i * sym_size
        if big:
            value, section, _, storage, aux = struct.unpack_from("<IiHBB", data, at + 8)
        else:
            value, section, _, storage, aux = struct.unpack_from("<IhHBB", data, at + 8)
        if section > 0 and chars[section] & 0x1000:
            if storage == 3 and aux >= 1 and value == 0 and section not in parent and section not in owner and data[at + sym_size + 14] == 5:
                number, = struct.unpack_from("<H", data, at + sym_size + 12)
                if big:
                    number |= struct.unpack_from("<H", data, at + sym_size + 16)[0] << 16
                parent[section] = number
            elif storage == 2 and section not in owner:
                raw = data[at:at + 8]
                if raw[:4] == b"\0\0\0\0":
                    start = strings_at + struct.unpack_from("<I", raw, 4)[0]
                    raw = data[start:data.index(b"\0", start)]
                owner[section] = raw.rstrip(b"\0")
        i += 1 + aux
    by_name = collections.Counter()
    for s, name in owner.items():
        by_name[name] += sizes[s]
    for s, p in parent.items():
        if p in owner:
            by_name[owner[p]] += sizes[s]
    packed = array.array("Q")
    for name, size in by_name.items():
        packed.append(int.from_bytes(hashlib.blake2b(name, digest_size=8).digest(), "little"))
        packed.append(size)
    return {"sections": sum(sizes), "comdat": sum(s for s, ch in zip(sizes, chars) if ch & 0x1000), "symbols": packed.tobytes()}


# ---------------------------------------------------------------------------------------------
# The suite.

def job_group(name: str) -> str:
    """The module group (a DLL, a program or a static library) of a suite job: "0003_ACLPlugin_x.cpp"."""
    return name.split("_", 2)[1]


def timed(command: list, timeout: int):
    """(exit code, CPU seconds, wall seconds) of a command."""
    start = time.time()
    if not hasattr(os, "wait4"):
        # (Windows: no CPU time of a child here, so the wall time stands in for it.)
        try:
            code = subprocess.run(command, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=timeout).returncode
        except subprocess.TimeoutExpired:
            return -1, float(timeout), float(timeout)
        return code, time.time() - start, time.time() - start
    p = subprocess.Popen(command, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    try:
        # (wait4 gives this child's own CPU time, whatever else runs.)
        deadline = start + timeout
        while True:
            pid, status, usage = os.wait4(p.pid, os.WNOHANG)
            if pid:
                break
            if time.time() > deadline:
                p.kill()
                os.wait4(p.pid, 0)
                return -1, float(timeout), float(timeout)
            time.sleep(0.005)
        p.returncode = os.waitstatus_to_exitcode(status)
        return p.returncode, usage.ru_utime + usage.ru_stime, time.time() - start
    except ChildProcessError:
        return -2, 0.0, time.time() - start


def suite_job(args) -> dict:
    name, cfg = args
    work, out_dir = cfg["work"], cfg["scratch"]
    base = os.path.join(out_dir, name)
    listing = base + ".list"
    with open(listing, "w", encoding="utf-8") as f:
        f.write(os.path.join(work, "jobs", name + ".job") + "\t" + base + "\n")
    command = [cfg["ucc_frontend"], "--jobs", listing, "--ir", "--no-debug-info"]
    if cfg["windows_root"]:
        command += ["--windows-root", cfg["windows_root"]]
    ll = base + ".ll"
    result = {"name": name}
    code, cpu, _ = timed(command, cfg["timeout"])
    result["frontend_cpu"] = round(cpu, 3)
    result["frontend_code"] = code
    try:
        if not os.path.exists(ll):
            result["status"] = "no module"
            return result
        text = open(ll, encoding="utf-8", errors="replace").read()
        result["incomplete"] = text.count("\n; not generated: ")
        try:
            result["census"] = census_module(text)
        except Exception as e:  # (one odd module must not stop the run)
            result["status"] = f"census failed: {e!r}"[:300]
            return result
        result["status"] = "counted"
        del text
        if cfg["time"]:
            times = {}
            for level in ("read",) + LEVELS:
                obj = f"{base}.{level}.obj"
                if level == "read":
                    # LLVM reading and verifying the text and writing it back as bitcode, with
                    # no code generated: what the text itself costs.
                    cmd = [cfg["clang"], *LLVM_FLAGS, "-O0", "-Xclang", "-disable-llvm-passes", "-emit-llvm", "-c", "-x", "ir", ll, "-o", obj]
                else:
                    cmd = [cfg["clang"], *LLVM_FLAGS, "-" + level, "-c", "-x", "ir", ll, "-o", obj]
                code, cpu, wall = timed(cmd, cfg["llvm_timeout"])
                entry = {"code": code, "cpu": round(cpu, 4), "wall": round(wall, 4)}
                if code == 0 and os.path.exists(obj):
                    entry["bytes"] = os.path.getsize(obj)
                    if level != "read":
                        try:
                            entry.update(comdats(open(obj, "rb").read()))
                        except Exception as e:
                            entry["coff_error"] = repr(e)[:200]
                if os.path.exists(obj):
                    os.remove(obj)
                times[level] = entry
            result["llvm"] = times
        return result
    finally:
        for path in (ll, listing):
            if os.path.exists(path):
                os.remove(path)


def merge(agg: dict, census: dict) -> None:
    """Adds one module's counts: agg[table][key] = [count, modules]."""
    for table, counts in census.items():
        if table == "dups":
            continue
        into = agg.setdefault(table, {})
        for key, n in counts.items():
            e = into.get(key)
            if e is None:
                into[key] = [n, 1]
            else:
                e[0] += n
                e[1] += 1


class Duplicates:
    """The copies of inline (linkonce_odr) functions, as modules arrive group by group: what a
    group's link keeps one of, and what the whole build would need once."""

    def __init__(self):
        self.t = collections.Counter()
        self.build_names = set()
        self.build_bodies = set()
        self.group = None
        self.group_names = set()
        self.group_bodies = set()
        self.copies = collections.Counter()   # name -> modules that define it
        self.weight = collections.Counter()   # name -> instructions over all its copies

    def add(self, group: str, packed: bytes, tag: str = "") -> None:
        if group != self.group:
            self.group, self.group_names, self.group_bodies = group, set(), set()
            self.t["groups"] += 1
        a = array.array("Q")
        a.frombytes(packed)
        t = self.t
        for i in range(0, len(a), 2):
            name, n = a[i], a[i + 1] & 0xFFFFFFFF
            body = name ^ (a[i + 1] >> 32) * 0x9E3779B97F4A7C15 & 0xFFFFFFFFFFFFFFFF
            t[tag + "compiled functions"] += 1
            t[tag + "compiled instructions"] += n
            self.copies[name] += 1
            self.weight[name] += n
            if name not in self.group_names:
                self.group_names.add(name)
                t[tag + "one per group by name: functions"] += 1
                t[tag + "one per group by name: instructions"] += n
            if body not in self.group_bodies:
                self.group_bodies.add(body)
                t[tag + "one per group by name and body: functions"] += 1
                t[tag + "one per group by name and body: instructions"] += n
            if name not in self.build_names:
                self.build_names.add(name)
                t[tag + "one per build by name: functions"] += 1
                t[tag + "one per build by name: instructions"] += n
            if body not in self.build_bodies:
                self.build_bodies.add(body)
                t[tag + "one per build by name and body: functions"] += 1
                t[tag + "one per build by name and body: instructions"] += n


class Comdats:
    """COMDAT bytes of the objects of each group at one level: all of them, and one copy each."""

    def __init__(self):
        self.groups = {}
        self.seen = {}

    def add(self, group: str, entry: dict) -> None:
        g = self.groups.setdefault(group, {"objects": 0, "object bytes": 0, "section bytes": 0, "comdat bytes": 0, "comdat bytes kept": 0,
                                           "comdats": 0, "comdats kept": 0})
        seen = self.seen.setdefault(group, set())
        g["objects"] += 1
        g["object bytes"] += entry["bytes"]
        g["section bytes"] += entry["sections"]
        g["comdat bytes"] += entry["comdat"]
        a = array.array("Q")
        a.frombytes(entry["symbols"])
        for i in range(0, len(a), 2):
            g["comdats"] += 1
            if a[i] not in seen:
                seen.add(a[i])
                g["comdats kept"] += 1
                g["comdat bytes kept"] += a[i + 1]


def cmd_suite(args) -> int:
    names = json.load(open(os.path.join(args.work, "jobs.json")))["jobs"]
    if args.only:
        names = [n for n in names if any(o in n for o in args.only)]
    if args.every > 1:
        names = [n for i, n in enumerate(names) if i % args.every == args.every // 2]
    if args.limit:
        names = names[:args.limit]
    os.makedirs(args.out, exist_ok=True)
    scratch = os.path.join(args.out, "scratch")
    os.makedirs(scratch, exist_ok=True)

    def is_timed(name: str) -> bool:
        if not args.clang or args.time_every <= 0:
            return False
        return int(hashlib.sha1(job_group(name).encode()).hexdigest(), 16) % args.time_every == 0

    cfg = {"work": os.path.abspath(args.work), "scratch": os.path.abspath(scratch), "ucc_frontend": os.path.abspath(args.ucc_frontend),
           "windows_root": os.path.abspath(args.windows_root) if args.windows_root else "", "clang": args.clang,
           "timeout": args.timeout, "llvm_timeout": args.llvm_timeout}
    state_path = os.path.join(args.out, "suite-state.pickle")
    if os.path.exists(state_path) and not args.restart:
        state = pickle.load(open(state_path, "rb"))
        print(f"resuming after {state['done']} jobs")
    else:
        state = {"done": 0, "agg": {}, "agg_gen": {}, "dups": Duplicates(), "comdats": {level: Comdats() for level in LEVELS}, "jobs": []}
    start = time.time()
    todo = [(n, dict(cfg, time=is_timed(n))) for n in names[state["done"]:]]
    print(f"{len(names)} jobs, {sum(1 for _, c in todo if c['time'])} of the {len(todo)} left timed with LLVM", flush=True)

    def save() -> None:
        with open(state_path + ".tmp", "wb") as f:
            pickle.dump(state, f, protocol=pickle.HIGHEST_PROTOCOL)
        os.replace(state_path + ".tmp", state_path)

    with concurrent.futures.ProcessPoolExecutor(args.jobs) as pool:
        # (In order: the copies of inline functions are counted group by group.)
        for r in pool.map(suite_job, todo, chunksize=1):
            name = r["name"]
            census = r.pop("census", None)
            row = {"name": name, "status": r["status"], "frontend_cpu": r["frontend_cpu"], "incomplete": r.get("incomplete", 0)}
            if census is not None:
                merge(state["agg"], census)
                gen = ".gen.cpp" in name
                merge(state["agg_gen"].setdefault("gen" if gen else "other", {}), {k: census[k] for k in ("total", "fn.linkage.instructions")})
                state["dups"].add(job_group(name), census["dups"])
                t = census["total"]
                row.update(bytes=t["bytes"], instructions=t.get("instructions", 0), functions=t.get("functions", 0), largest=t.get("largest function", 0))
            if "llvm" in r:
                row["llvm"] = {}
                for level, e in r["llvm"].items():
                    row["llvm"][level] = {k: v for k, v in e.items() if k != "symbols"}
                    if level in LEVELS and "symbols" in e:
                        state["comdats"][level].add(job_group(name), e)
            state["jobs"].append(row)
            state["done"] += 1
            if state["done"] % 200 == 0:
                elapsed = time.time() - start
                left = len(names) - state["done"]
                print(f"{state['done']} of {len(names)}, {elapsed:.0f} s, about {elapsed / (state['done'] - (len(names) - len(todo))) * left / 60:.0f} min left; "
                      f"{len(state['agg'].get('shapes', {}))} shapes", flush=True)
            if state["done"] % 1000 == 0:
                save()
    save()
    write_results(state, args.out)
    print(f"done in {time.time() - start:.0f} s: {args.out}")
    return 0


def write_results(state: dict, out: str) -> None:
    agg = state["agg"]
    shapes = agg.get("shapes", {})
    tables = {k: v for k, v in agg.items() if k != "shapes"}
    d = state["dups"]
    copies = collections.Counter(bucket(n) for n in d.copies.values())
    weight_by_copies = collections.Counter()
    for name, n in d.copies.items():
        weight_by_copies[bucket(n)] += d.weight[name]
    result = {
        "tables": tables,
        "by_file_kind": state["agg_gen"],
        "duplicates": dict(d.t),
        "duplicates_by_copies": {"names": dict(copies), "instructions": dict(weight_by_copies)},
        "comdats": {level: c.groups for level, c in state["comdats"].items()},
        "jobs": state["jobs"],
    }
    with open(os.path.join(out, "suite.json"), "w", encoding="utf-8") as f:
        json.dump(result, f)
    with open(os.path.join(out, "shapes.tsv"), "w", encoding="utf-8") as f:
        for line, (n, modules) in sorted(shapes.items(), key=lambda kv: -kv[1][0]):
            f.write(f"{n}\t{modules}\t{line}\n")


# ---------------------------------------------------------------------------------------------
# Where each function's definition is written (with debug info on).

DEFINE_DBG = re.compile(r"^define ([^@\n]*)@(?:\"[^\"\n]*\"|[-\w$.]+)\(.*?(?: !dbg !(\d+))? \{$", re.M)
SUBPROGRAM_FILE = re.compile(r"^!(\d+) = distinct !DISubprogram\([^\n]*?\bfile: !(\d+)", re.M)
DIFILE = re.compile(r'^!(\d+) = !DIFile\(filename: "([^"\n]*)"', re.M)


def fold_path(path: str, cwd: str) -> str:
    """A Windows path as one spelling: joined to cwd if relative, "/" between parts, ".." and
    "." taken out, lower case."""
    path = path.replace("\\5C", "/").replace("\\", "/")
    if not re.match(r"^[A-Za-z]:|^/", path):
        path = cwd.replace("\\", "/") + "/" + path
    parts = []
    for part in path.split("/"):
        if part == "..":
            if parts:
                parts.pop()
        elif part not in (".", ""):
            parts.append(part)
    return "/".join(parts).lower()


def run_frontend(cfg: dict, job_file: str, base: str, extra: list):
    listing = base + ".list"
    with open(listing, "w", encoding="utf-8") as f:
        f.write(job_file + "\t" + base + "\n")
    command = [cfg["ucc_frontend"], "--jobs", listing, *extra]
    if cfg["windows_root"]:
        command += ["--windows-root", cfg["windows_root"]]
    code, cpu, _ = timed(command, cfg["timeout"])
    os.remove(listing)
    return code, cpu


def origin_job(args) -> dict:
    name, cfg = args
    job_file = os.path.join(cfg["work"], "jobs", name + ".job")
    job = open(job_file, encoding="utf-8").read()
    cwd = re.search(r"^cwd (.*)$", job, re.M).group(1)
    main = fold_path(re.search(r"^main (.*)$", job, re.M).group(1), cwd)
    base = os.path.join(cfg["scratch"], name)
    result = {"name": name}
    # The files the shared PCH's header reads: a job like this one whose source is that header.
    pch_files = set()
    forced = re.findall(r"^FI (.*)$", job, re.M)
    shared = [f for f in forced if "SharedPCH." in f.replace("\\", "/").rsplit("/", 1)[-1]]
    result["shared_pch"] = shared[0].replace("\\", "/").rsplit("/", 1)[-1] if shared else ""
    if shared:
        pch_job = base + ".pch.job"
        with open(pch_job, "w", encoding="utf-8") as f:
            f.write("".join(line + "\n" for line in job.split("\n")
                            if line and not line.startswith("FI ") and not line.startswith("main ")) + "main " + shared[0] + "\n")
        deps = base + ".pch.deps"
        run_frontend(cfg, pch_job, base + ".pch", ["--deps", deps])
        if os.path.exists(deps):
            root = cfg["windows_root"].rstrip("/") + "/"
            for line in open(deps, encoding="utf-8").read().split("\n"):
                # (Off Windows the list names host paths: drive X: is <root>/X.)
                if root != "/" and line.startswith(root):
                    line = line[len(root)] + ":" + line[len(root) + 1:]
                if line:
                    pch_files.add(fold_path(line, cwd))
            os.remove(deps)
        os.remove(pch_job)
        result["pch_files"] = len(pch_files)
    ll = base + ".ll"
    code, cpu = run_frontend(cfg, job_file, base, ["--ir"])
    result["frontend_cpu"] = round(cpu, 3)
    if not os.path.exists(ll):
        result["status"] = "no module"
        return result
    try:
        text = open(ll, encoding="utf-8", errors="replace").read()
        result["bytes"] = len(text)
        files = {n: fold_path(f, cwd) for n, f in DIFILE.findall(text)}
        subprogram = dict(SUBPROGRAM_FILE.findall(text))
        by = collections.Counter()
        chunks = text.split("\n}\n")
        for chunk in chunks:
            at = chunk.rfind("\ndefine ")
            at = 0 if at < 0 and chunk.startswith("define ") else at + 1
            m = DEFINE_DBG.match(chunk, at) if at >= 0 else None
            if not m:
                continue
            body = chunk[m.end() + 1:] + "\n"
            # (Debug intrinsics are not instructions of the program.)
            n = count_instructions(body) - body.count("@llvm.dbg.")
            first = m.group(1).split(" ", 1)[0]
            inline = "inline" if first == "linkonce_odr" else "not inline"
            path = files.get(subprogram.get(m.group(2) or "", ""), "")
            if not path:
                where = "no location"
            elif path == main:
                where = "the job's own source"
            elif path.endswith(".gen.cpp") or path.endswith(".generated.h"):
                where = "a UHT file (.gen.cpp or .generated.h)"
            elif path in pch_files:
                where = "a header the shared PCH has"
            elif path.endswith((".cpp", ".c", ".cc", ".cxx")):
                where = "another source file (unity or included .cpp)"
            else:
                where = "a header the shared PCH does not have"
            by[f"{where}|{inline}|functions"] += 1
            by[f"{where}|{inline}|instructions"] += n
        result["origin"] = dict(by)
        census = census_module(text, with_metadata_detail=True)
        census.pop("dups")
        # (Only what debug info adds: the rest is the main run's.)
        result["census"] = {k: census[k] for k in ("md.named", "md.node", "md.field", "md.enum", "total")}
        result["census"]["dbg.shapes"] = {k: v for k, v in census["shapes"].items() if "dbg" in k and "!dbg !N" != k.strip() and
                                          ("llvm.dbg" in k or "#dbg" in k)}
        result["status"] = "counted"
    except Exception as e:
        result["status"] = f"failed: {e!r}"[:300]
    finally:
        if os.path.exists(ll):
            os.remove(ll)
    return result


def cmd_origin(args) -> int:
    names = json.load(open(os.path.join(args.work, "jobs.json")))["jobs"]
    names = [n for i, n in enumerate(names) if i % args.every == args.every // 2]
    if args.limit:
        names = names[:args.limit]
    scratch = os.path.join(args.out, "scratch-origin")
    os.makedirs(scratch, exist_ok=True)
    cfg = {"work": os.path.abspath(args.work), "scratch": os.path.abspath(scratch), "ucc_frontend": os.path.abspath(args.ucc_frontend),
           "windows_root": os.path.abspath(args.windows_root) if args.windows_root else "", "timeout": args.timeout}
    agg, origin, jobs = {}, collections.Counter(), []
    with concurrent.futures.ProcessPoolExecutor(args.jobs) as pool:
        for r in pool.map(origin_job, [(n, cfg) for n in names], chunksize=1):
            census = r.pop("census", None)
            if census is not None:
                merge(agg, census)
            for k, v in r.pop("origin", {}).items():
                origin[k] += v
            jobs.append(r)
            if len(jobs) % 20 == 0:
                print(f"{len(jobs)} of {len(names)}", flush=True)
    with open(os.path.join(args.out, "origin.json"), "w", encoding="utf-8") as f:
        json.dump({"origin": dict(origin), "tables": agg, "jobs": jobs}, f)
    print(f"{len(jobs)} jobs: {os.path.join(args.out, 'origin.json')}")
    return 0


# ---------------------------------------------------------------------------------------------
# Reading the shapes.

CALLING_CONVENTIONS = {"ccc", "fastcc", "coldcc", "ghccc", "anyregcc", "preserve_mostcc", "preserve_allcc", "preserve_nonecc",
                       "cxx_fast_tlscc", "tailcc", "swiftcc", "swifttailcc", "cfguard_checkcc", "x86_stdcallcc", "x86_fastcallcc",
                       "x86_thiscallcc", "x86_vectorcallcc", "x86_regcallcc", "win64cc", "x86_64_sysvcc", "x86_intrcc", "arm_apcscc"}
CASTS = {"trunc", "zext", "sext", "fptrunc", "fpext", "fptoui", "fptosi", "uitofp", "sitofp", "ptrtoint", "inttoptr", "bitcast",
         "addrspacecast"}
FLAG = re.compile(r'(?:align N?\d*|[a-z_][a-z_0-9]*(?:\((?:[^()]|\([^()]*\))*\))?|"[^"]*"(?:="[^"]*")?|#N?\d*) ?')
ATTACHMENT = re.compile(r", !([A-Za-z_.][\w.]*) !")
VECTOR = re.compile(r"<\d+ x [^<>]+>")
BUNDLE = re.compile(r'"([\w.-]+)"\(')
INT = re.compile(r"\bi(\d+)\b")


def type_kind(t: str) -> str:
    """A type as a row of a table: a scalar or vector as it is, an array or struct by its kind."""
    if t.startswith("[") or t.startswith("{") or t.startswith("<{"):
        return t if len(t) <= 28 else ("array" if t.startswith("[") else "struct") + " (other)"
    return t


def flags_then_type(s: str, i: int):
    """The keywords before a type, then the type: ([flags], type or None, index after)."""
    flags = []
    while True:
        t, end = parse_type(s, i)
        if t is not None:
            return flags, t, end
        m = FLAG.match(s, i)
        if not m or m.end() == i:
            return flags, None, i
        flags.append(m.group(0).strip())
        i = m.end()


def matching(s: str, i: int) -> int:
    """The index after the bracket that closes the one at s[i]."""
    depth = 0
    for j in range(i, len(s)):
        if s[j] in "([{<":
            depth += 1
        elif s[j] in ")]}>":
            depth -= 1
            if depth == 0:
                return j + 1
    return len(s)


def read_parameters(text: str, where: str, facts: list) -> None:
    params = split_top(text)
    facts.append((where + ": number of arguments", str(len(params))))
    for p in params:
        if p == "...":
            facts.append((where + ": argument type", "... (variable arguments)"))
            continue
        t, end = parse_type(p, 0)
        if t is None:
            facts.append((where + ": argument type", "(not read)"))
            continue
        facts.append((where + ": argument type", type_kind(t)))
        rest = p[end:]
        for m in FLAG.finditer(rest):
            w = m.group(0).strip()
            if w and w not in ("N",) and not w.startswith('"'):
                w = re.sub(r"\(.*\)", "(...)", w)
                if not SCALAR.fullmatch(w) and w not in ("getelementptr", "inbounds", "true", "false", "null", "undef", "poison",
                                                          "zeroinitializer", "to", "x", "splat", "nuw", "nsw", "none"):
                    facts.append((where + ": argument attribute", w))
        if "@" in rest:
            facts.append((where + ": argument value", "a global's address"))
        elif re.fullmatch(r" ?N", rest) or " N" == rest[-2:]:
            facts.append((where + ": argument value", "a constant"))


def read_shape(line: str) -> list:
    """What one shape says, as (table, key) pairs; each counts once for every line of the shape."""
    facts = []
    add = facts.append
    if not line.strip():
        return facts
    if line.startswith("  ") and not line.startswith("   "):
        s = line.strip()
        if s == "]":
            return facts
        for name in ATTACHMENT.findall(s):
            add(("metadata attached to instructions", name))
        at = s.find(", !")
        if at >= 0:
            s = s[:at]
        if s.startswith("% = "):
            s = s[4:]
        m = re.match(r"(tail |musttail |notail )?([a-z_]+) ?", s)
        if not m:
            add(("lines not read", line[:80]))
            return facts
        op, rest = m.group(2), s[m.end():]
        add(("opcode", op))
        if m.group(1):
            add(("opcode: keywords", f"{op} | {m.group(1).strip()}"))
        for t in VECTOR.findall(rest):
            add(("types: vectors", t))
        for width in INT.findall(rest):
            add(("types: integer widths (every mention in an instruction)", "i" + width))
        for t in re.findall(r"\b(float|double|half|bfloat|x86_fp80|fp128)\b", rest):
            add(("types: floating point (every mention in an instruction)", t))
        for e in CONSTEXPR.findall(rest):
            add(("constant expressions as operands", e))
        for w in set(WORD.findall(rest)):
            if not SCALAR.fullmatch(w) and w not in ("x", "label", "to"):
                add(("opcode: keywords", f"{op} | {w}"))
        if op in ("call", "invoke", "callbr"):
            flags, t, i = flags_then_type(rest, 0)
            for f in flags:
                f = re.sub(r"\(.*\)", "(...)", f)
                add(("calls: calling convention" if f in CALLING_CONVENTIONS or re.fullmatch(r"cc ?N?\d*", f) else "calls: flags and return attributes", f))
            add(("calls: return type", type_kind(re.sub(r" \(.*\)$", "", t or "?"))))
            if t and t.endswith("...)"):
                add(("calls: kind", "of a function with variable arguments"))
            callee = rest[i:].lstrip()
            kind = op + (" (" + m.group(1).strip() + ")" if m.group(1) else "")
            if callee.startswith("@llvm."):
                name = re.match(r"@(llvm\.[\w.]+)", callee).group(1)
                add(("intrinsics called", name))
                add(("calls: kind", kind + ", intrinsic"))
            elif callee.startswith("@"):
                add(("calls: kind", kind + ", direct"))
            elif callee.startswith("%"):
                add(("calls: kind", kind + ", indirect"))
            elif callee.startswith("null"):
                add(("calls: kind", kind + ", of a null pointer constant"))
            elif callee.startswith("asm"):
                add(("calls: kind", kind + ", inline assembly"))
            else:
                add(("calls: kind", kind + ", other callee (" + callee.split(" ", 1)[0] + ")"))
            at = callee.find("(") if not callee.startswith("asm") else callee.rfind('"') + 1
            if at >= 0 and at < len(callee) and callee[at] == "(":
                end = matching(callee, at)
                if not callee.startswith("@llvm."):
                    read_parameters(callee[at + 1:end - 1], "calls", facts)
                for b in BUNDLE.findall(callee[end:]):
                    add(("calls: operand bundles", b))
            return facts
        flags, t, i = flags_then_type(rest, 0)
        detail = " ".join([op] + flags + ([type_kind(t)] if t else []))
        tail = rest[i:]
        if op in CASTS:
            to = tail.rfind(" to ")
            detail += " to " + type_kind(tail[to + 4:]) if to >= 0 else ""
            add(("casts", detail))
        elif op in ("icmp", "fcmp"):
            add(("comparisons", detail))
        elif op in ("load", "store"):
            align = re.search(r"align (\d+)", tail)
            add(("loads and stores", detail + (f", align {align.group(1)}" if align else "")))
            if op == "store":
                add(("stores: value", "a constant" if re.match(r" (N|true|false|null|zeroinitializer|undef|poison)\b", tail) else
                     ("a global's address or other constant expression" if tail.startswith(" @") or re.match(r" [a-z]", tail) else "a value")))
        elif op == "alloca":
            align = re.search(r"align (\d+)", tail)
            dynamic = re.match(r", i\d+ %", tail)
            add(("stack slots (alloca)", detail + (f", align {align.group(1)}" if align else "") + (", size not constant" if dynamic else "")))
        elif op == "getelementptr":
            indices = split_top(tail.lstrip(", "))[1:]
            what = ", ".join(("constant" if re.search(r" N$", x) else "variable") for x in indices)
            add(("address arithmetic (getelementptr)", f"{detail}, indices: {what}"))
        elif op == "select":
            operands = split_top(tail.lstrip(" %,N"))
            second = parse_type(operands[0], 0)[0] if operands else None
            add(("other instructions in detail", f"select {type_kind(second) if second else '?'} (condition {t})"))
        elif op == "phi":
            add(("phi", f"{detail}, {tail.count('[')} incoming"))
        elif op in ("atomicrmw", "cmpxchg", "fence"):
            add(("atomics", detail + " ... " + " ".join(re.findall(r"\b(?:seq_cst|acquire|release|acq_rel|monotonic|unordered|syncscope\(\S+\))", tail))))
        elif op == "br":
            add(("branches and returns", "br conditional" if t == "i1" else "br unconditional"))
        elif op in ("ret", "switch", "resume", "indirectbr", "unreachable"):
            add(("branches and returns", detail))
        elif op in ("cleanuppad", "catchpad", "catchswitch", "cleanupret", "catchret", "landingpad"):
            add(("exception handling", re.sub(r"\[.*\]", "[...]", s)))
        elif op in ("add", "sub", "mul", "udiv", "sdiv", "urem", "srem", "shl", "lshr", "ashr", "and", "or", "xor",
                    "fadd", "fsub", "fmul", "fdiv", "frem", "fneg"):
            add(("arithmetic", detail))
            if re.search(r", N$", tail) or re.match(r" N,", tail):
                add(("arithmetic: with a constant operand", op))
        else:
            add(("other instructions in detail", detail))
        return facts
    if line.startswith("   "):
        s = line.strip()
        if s.startswith("to label"):
            add(("invoke: unwind", "to a label" if "unwind label" in s else s))
        elif s.startswith("#dbg"):
            add(("debug records", s.split("(", 1)[0]))
        elif "label %" in s:
            t, _ = parse_type(s, 0)
            add(("switch: case type", t or "?"))
        else:
            add(("lines not read", s[:80]))
        return facts
    for word in ("define", "declare"):
        if line.startswith(word + " "):
            s = line[len(word) + 1:]
            flags, t, i = flags_then_type(s, 0)
            linkage = [f for f in flags if f in LINKAGES]
            add((f"{word}: linkage", linkage[0] if linkage else "external"))
            for f in flags:
                if f in LINKAGES:
                    continue
                f = re.sub(r"\(.*\)", "(...)", f)
                add((f"{word}: calling convention" if f in CALLING_CONVENTIONS or re.fullmatch(r"cc ?N?\d*", f) else f"{word}: keywords before the name", f))
            add((f"{word}: return type", type_kind(t or "?")))
            at = s.find("(", i)
            if at < 0:
                add(("lines not read", line[:80]))
                return facts
            end = matching(s, at)
            if "@llvm." in s[i:at]:
                add(("intrinsics declared", s[i:at].strip().lstrip("@")))
            else:
                read_parameters(s[at + 1:end - 1], word, facts)
            suffix = s[end:].rstrip("{ ")
            for sec in re.findall(r'section "([^"]*)"', suffix):
                add((f"{word}: section", sec))
            suffix = re.sub(r'section "[^"]*"', "section", suffix)
            suffix = re.sub(r"personality ptr @", "personality", suffix)
            for m in FLAG.finditer(suffix):
                w = m.group(0).strip()
                if w and w != "ptr":
                    add((f"{word}: keywords after the parameters", re.sub(r"\(.*\)", "(...)", w)))
            return facts
    if line.startswith("$ = comdat "):
        add(("comdat selection", line[11:]))
    elif line.startswith("attributes "):
        body = line[line.find("{") + 1:line.rfind("}")]
        for m in FLAG.finditer(body.strip()):
            add(("attribute groups", m.group(0).strip()))
    elif line == "L:" or line == "}":
        pass
    elif line.startswith("; not generated"):
        add(("module-level lines", "; not generated: (a function or initializer the frontend left out)"))
    elif line.startswith(";"):
        add(("module-level lines", "; (comment)"))
    else:
        add(("module-level lines", " ".join(line.split(" ")[:2])))
    return facts


def read_shapes(path: str) -> dict:
    """tables[table][key] = lines, from shapes.tsv. (How many modules have a key is not known
    from shapes: a key's lines are summed over shapes.)"""
    tables: dict = {}
    most_modules: dict = {}
    with open(path, encoding="utf-8") as f:
        for row in f:
            n, modules, line = row.rstrip("\n").split("\t", 2)
            n, modules = int(n), int(modules)
            for table, key in read_shape(line):
                t = tables.setdefault(table, collections.Counter())
                t[key] += n
                mm = most_modules.setdefault(table, {})
                if modules > mm.get(key, 0):
                    mm[key] = modules
    return {"tables": {k: dict(v) for k, v in tables.items()}, "modules_at_least": most_modules}


# ---------------------------------------------------------------------------------------------
# The report.

def num(n) -> str:
    if isinstance(n, float):
        return f"{n:,.1f}" if abs(n) < 100 else f"{n:,.0f}"
    return f"{n:,}"


def pct(part, whole) -> str:
    if not whole:
        return ""
    p = 100.0 * part / whole
    return f"{p:.1f}%" if p >= 0.05 or part == 0 else ("<0.1%" if p >= 0.001 else "<0.001%")


def md_table(headers: list, rows: list, right: tuple = ()) -> str:
    out = ["| " + " | ".join(headers) + " |", "|" + "|".join("---:" if i in right else "---" for i in range(len(headers))) + "|"]
    for r in rows:
        out.append("| " + " | ".join(str(x).replace("|", "\\|") for x in r) + " |")
    return "\n".join(out) + "\n"


def code(s: str) -> str:
    return "`" + s.replace("`", "'") + "`"


def counted(table: dict, total=None, top: int = 0, modules: dict = None, exact: dict = None, least: int = 0, key_name: str = "", code_keys=True) -> str:
    """A table of a counter: key, lines, share, and the modules that have it where known."""
    items = sorted(table.items(), key=lambda kv: (-kv[1], kv[0]))
    whole = total if total is not None else sum(table.values())
    rest = []
    if top and len(items) > top:
        items, rest = items[:top], items[top:]
    headers = [key_name or "", "count", "share"]
    if exact is not None:
        headers.append("modules")
    elif modules is not None:
        headers.append("modules (at least)")
    rows = []
    for k, n in items:
        if n < least:
            continue
        row = [code(k) if code_keys else k, num(n), pct(n, whole)]
        if exact is not None:
            row.append(num(exact.get(k, 0)))
        elif modules is not None:
            row.append(num(modules.get(k, 0)))
        rows.append(row)
    if rest:
        rows.append([f"({len(rest)} more, in the data file)", num(sum(n for _, n in rest)), pct(sum(n for _, n in rest), whole)] + ([""] if len(headers) > 3 else []))
    return md_table(headers, rows, right=(1, 2, 3))


def percentile(values: list, p: float) -> float:
    if not values:
        return 0.0
    values = sorted(values)
    return values[min(len(values) - 1, int(p / 100.0 * len(values)))]


def cmd_report(args) -> int:
    d = json.load(open(os.path.join(args.results, "suite.json")))
    shapes = read_shapes(os.path.join(args.results, "shapes.tsv"))
    S, M = shapes["tables"], shapes["modules_at_least"]
    T = {k: {kk: vv[0] for kk, vv in v.items()} for k, v in d["tables"].items()}      # counts
    TM = {k: {kk: vv[1] for kk, vv in v.items()} for k, v in d["tables"].items()}     # modules
    origin_path = os.path.join(args.results, "origin.json")
    origin = json.load(open(origin_path)) if os.path.exists(origin_path) else None
    tot = T["total"]
    jobs = d["jobs"]
    n_modules = tot.get("modules", 0)
    n_instr = tot.get("instructions", 0)
    statuses = collections.Counter(j["status"] if j["status"] in ("counted", "no module") else "census failed" for j in jobs)
    incomplete = sum(1 for j in jobs if j.get("incomplete"))
    out = []
    w = out.append

    def section(title: str, table: str, **kw) -> None:
        if table in S:
            w(f"### {title}\n")
            w(counted(S[table], modules=M[table], **kw))

    w(args.intro.strip() + "\n" if args.intro else "")
    w("## What was counted\n")
    rows = [["compiles in the suite", num(len(jobs))],
            ["modules counted", num(n_modules)],
            ["compiles with no module (the frontend stopped or ran out of time)", num(statuses.get("no module", 0))],
            ["modules with something left out (a `; not generated` line)", num(incomplete)],
            ["IR text", f"{tot.get('bytes', 0) / 1e9:,.1f} GB"],
            ["functions defined", num(tot.get("functions", 0))],
            ["basic blocks", num(tot.get("blocks", 0))],
            ["instructions", num(n_instr)],
            ["distinct shapes (lines with names and values taken out)", num(sum(1 for _ in open(os.path.join(args.results, 'shapes.tsv'), encoding='utf-8')))],
            ["largest function, in instructions", num(max((j.get("largest", 0) for j in jobs), default=0) or tot.get("largest function", 0))],
            ]
    w(md_table(["", ""], rows, right=(1,)))

    w("## Instructions\n")
    w(f"Every opcode in the suite's modules. {len(S.get('opcode', {}))} opcodes appear.\n")
    w(counted(S.get("opcode", {}), modules=M.get("opcode", {}), key_name="opcode"))
    groups = collections.Counter()
    for op, n in S.get("opcode", {}).items():
        g = ("loads, stores and stack slots" if op in ("load", "store", "alloca") else
             "calls and invokes" if op in ("call", "invoke", "callbr") else
             "address arithmetic" if op == "getelementptr" else
             "branches, switches and returns" if op in ("br", "ret", "switch", "unreachable", "indirectbr", "resume") else
             "casts" if op in CASTS else
             "comparisons" if op in ("icmp", "fcmp") else
             "phi and select" if op in ("phi", "select") else
             "exception pads" if op in ("cleanuppad", "catchpad", "catchswitch", "cleanupret", "catchret", "landingpad") else
             "atomics" if op in ("atomicrmw", "cmpxchg", "fence") else
             "vector and aggregate elements" if op in ("extractelement", "insertelement", "shufflevector", "extractvalue", "insertvalue") else
             "integer and floating-point arithmetic")
        groups[g] += n
    w("By kind:\n")
    w(counted(groups, code_keys=False, key_name="kind"))

    w("### Keywords on each opcode\n")
    w("Every bare word on an instruction's line, by opcode: flags, predicates, attributes, orderings and constant keywords. "
      "A word the backend has no meaning for would show here.\n")
    by_op = collections.defaultdict(list)
    for k, n in S.get("opcode: keywords", {}).items():
        op, word = k.split(" | ")
        by_op[op].append((n, word))
    rows = []
    for op, n in sorted(S.get("opcode", {}).items(), key=lambda kv: -kv[1]):
        words = sorted(by_op.get(op, []), reverse=True)
        if words:
            rows.append([code(op), ", ".join(f"{code(word)} {num(c)}" for c, word in words)])
    w(md_table(["opcode", "words and how many lines have each"], rows))

    section("Loads and stores", "loads and stores", top=40)
    section("What is stored", "stores: value", code_keys=False)
    section("Stack slots", "stack slots (alloca)", top=40)
    section("Address arithmetic", "address arithmetic (getelementptr)", top=20)
    section("Arithmetic", "arithmetic", top=70)
    section("Arithmetic with a constant operand", "arithmetic: with a constant operand")
    section("Comparisons", "comparisons", top=70)
    section("Casts", "casts", top=70)
    section("Phi", "phi", top=25)
    section("Branches and returns", "branches and returns", top=40)
    if "switch.cases" in T:
        w("### Switch sizes\n")
        w(md_table(["cases", "switches"], [[f"{k} to {int(k) * 2 - 1}" if int(k) > 1 else k, num(n)] for k, n in sorted(T["switch.cases"].items(), key=lambda kv: int(kv[0]))], right=(1,)))
    section("Switch case types", "switch: case type")
    section("Vector, aggregate and other instructions", "other instructions in detail", top=60)
    section("Atomics", "atomics")
    section("Exception handling", "exception handling")
    section("Where an invoke unwinds", "invoke: unwind", code_keys=False)
    section("Constant expressions used as operands", "constant expressions as operands")
    section("Metadata attached to instructions", "metadata attached to instructions")
    section("Debug records", "debug records")

    w("## Types\n")
    section("Integer widths", "types: integer widths (every mention in an instruction)")
    section("Floating point", "types: floating point (every mention in an instruction)")
    section("Vectors", "types: vectors")

    w("## Calls\n")
    section("Kinds of call", "calls: kind", code_keys=False)
    section("Calling conventions written on calls", "calls: calling convention")
    section("Flags and return attributes on calls", "calls: flags and return attributes")
    section("Return types of calls", "calls: return type", top=30)
    section("Number of arguments", "calls: number of arguments", code_keys=False)
    section("Argument types", "calls: argument type", top=30)
    section("Argument attributes", "calls: argument attribute")
    section("Constant arguments", "calls: argument value", code_keys=False)
    section("Operand bundles", "calls: operand bundles")
    if T.get("asm"):
        w("### Inline assembly\n")
        w(counted(T["asm"], exact=TM["asm"], top=30))
    w("### Intrinsics\n")
    called = S.get("intrinsics called", {})
    declared = TM.get("declared", {})
    w(f"{len(called)} intrinsics are called. \"modules\" is the number of modules that declare it.\n")
    x86 = {k: v for k, v in called.items() if k.startswith("llvm.x86.")}
    generic = {k: v for k, v in called.items() if not k.startswith("llvm.x86.")}
    w(f"Generic ({len(generic)}):\n")
    w(counted(generic, exact=declared, key_name="intrinsic"))
    w(f"x86 ({len(x86)}):\n")
    w(counted(x86, exact=declared, key_name="intrinsic"))
    never = sorted(k for k in declared if k.startswith("llvm.") and k not in called)
    if never:
        w("Declared and never called: " + ", ".join(code(k) for k in never) + ".\n")
    w("### Run-time and C library functions called by name\n")
    w("Calls of functions with C names (not C++-mangled), which the backend or its tests must know: the C++ run time's, the C library's and the compiler's own helpers. "
      "Lambdas and local statics, which our frontend also gives plain names, are left out.\n")
    c_calls = {k: v for k, v in T.get("call.c", {}).items() if not k.startswith("llvm.") and not re.match(r"(lambda|static|thunk|global\.init|\.str|__nop$)", k)}
    c_modules = {k: v for k, v in TM.get("call.c", {}).items()}
    w(counted(c_calls, exact=c_modules, top=80, key_name="function"))

    w("## Functions\n")
    w("### Size\n")
    rows = []
    sizes, weights = T.get("fn.size", {}), T.get("fn.size.instructions", {})
    for k in sorted(sizes, key=int):
        rows.append([f"{k} to {int(k) * 2 - 1}" if int(k) > 1 else k, num(sizes[k]), pct(sizes[k], sum(sizes.values())), num(weights.get(k, 0)), pct(weights.get(k, 0), n_instr)])
    w(md_table(["instructions", "functions", "share", "their instructions", "share"], rows, right=(1, 2, 3, 4)))
    for title, key in (("Basic blocks in a function", "fn.blocks"), ("Stack slots in a function", "fn.allocas")):
        t = T.get(key, {})
        w(f"### {title}\n")
        w(md_table(["count", "functions", "share"], [[f"{k} to {int(k) * 2 - 1}" if int(k) > 1 else k, num(t[k]), pct(t[k], sum(t.values()))] for k in sorted(t, key=int)], right=(1, 2)))
    t = T.get("fn.params", {})
    w("### Parameters of a defined function\n")
    w(md_table(["parameters", "functions", "share"], [[k, num(t[k]), pct(t[k], sum(t.values()))] for k in sorted(t, key=int)], right=(1, 2)))
    w("### Linkage, by instructions\n")
    rows = []
    for k, n in sorted(T.get("fn.linkage.instructions", {}).items(), key=lambda kv: -kv[1]):
        rows.append([code(k), num(T["fn.linkage"].get(k, 0)), num(n), pct(n, n_instr)])
    w(md_table(["linkage", "functions", "instructions", "share"], rows, right=(1, 2, 3)))
    for word in ("define", "declare"):
        for title, key in (("linkage", "linkage"), ("keywords before the name", "keywords before the name"), ("calling conventions", "calling convention"),
                           ("return types", "return type"), ("number of parameters", "number of arguments"), ("parameter types", "argument type"),
                           ("parameter attributes", "argument attribute"), ("keywords after the parameters", "keywords after the parameters"), ("sections", "section")):
            if word == "declare" and key in ("number of arguments", "return type", "argument type"):
                continue
            section(f"`{word}`: {title}", f"{word}: {key}", top=30)
    if T.get("personality"):
        w("### Personality functions\n")
        w(counted(T["personality"], exact=TM["personality"]))
    section("COMDAT selection kinds", "comdat selection")
    section("Attribute groups", "attribute groups")
    section("Other module-level lines", "module-level lines", code_keys=False)
    if S.get("lines not read"):
        section("Lines this script could not read", "lines not read")

    w("## Global variables\n")
    g = {k[8:]: v for k, v in tot.items() if k.startswith("global: ")}
    rows = [[k, num(g[k])] for k in ("definitions", "declarations", "bytes", "constant definitions", "constant bytes", "writable definitions", "writable bytes",
                                     "zero definitions", "zero bytes", "definitions that hold addresses", "addresses held", "bytes of definitions that hold addresses") if k in g]
    w("\"Constant\" is a `constant`; \"zero\" is a `global` whose initializer is all zero (it needs no bytes in the object); \"writable\" is any other `global`. "
      "An address held is a relocation the object carries.\n")
    w(md_table(["", ""], rows, right=(1,)))
    w("### Forms\n")
    w(counted(T.get("global", {}), exact=TM.get("global", {}), key_name="keywords"))
    w("### Alignment\n")
    w(counted({k[6:]: v for k, v in g.items() if k.startswith("align ")}, code_keys=False))
    w("### Types\n")
    w(counted(T.get("global.type", {}), exact=TM.get("global.type", {}), top=30))
    w("### Keywords in initializers\n")
    w("Counted once for each variable whose initializer has the word.\n")
    w(counted({k: v for k, v in T.get("global.word", {}).items() if not SCALAR.fullmatch(k) and k != "to" and not re.search(r"lambda|_\d", k)}, exact=TM.get("global.word", {}), top=20))
    if T.get("global.constexpr"):
        w("### Constant expressions in initializers\n")
        w(counted(T["global.constexpr"], exact=TM["global.constexpr"]))
    if T.get("global.section"):
        w("### Sections\n")
        w(counted(T["global.section"], exact=TM["global.section"], top=40))
    if T.get("global.special"):
        w("### LLVM's own variables\n")
        w(counted(T["global.special"], exact=TM["global.special"]))

    w("## Metadata\n")
    w("The suite runs without debug information, as the benchmark builds do, so these modules carry only linker options.\n")
    for title, key in (("Named metadata", "md.named"), ("Node kinds", "md.node"), ("Linker options and strings", "md.string")):
        if T.get(key):
            w(f"### {title}\n")
            w(counted(T[key], exact=TM[key], top=40))
    if origin:
        ot = {k: {kk: vv[0] for kk, vv in v.items()} for k, v in origin["tables"].items()}
        om = {k: {kk: vv[1] for kk, vv in v.items()} for k, v in origin["tables"].items()}
        counted_jobs = [j for j in origin["jobs"] if j["status"] == "counted"]
        w("### With debug information\n")
        w(f"{len(counted_jobs)} compiles spread evenly over the suite (one in {args.origin_every}), run again with debug information on: "
          f"{sum(j['bytes'] for j in counted_jobs) / 1e9:.1f} GB of text, {sum(j['bytes'] for j in counted_jobs) / max(1, len(counted_jobs)) / 1e6:.0f} MB a module on average.\n")
        for title, key in (("Named metadata", "md.named"), ("Node kinds", "md.node"), ("Tags, flags and other enumerators", "md.enum"), ("Fields of each node kind", "md.field"),
                           ("Debug intrinsics", "dbg.shapes")):
            if ot.get(key):
                w(f"#### {title}\n")
                w(counted(ot[key], exact=om[key], top=80))

    # ---- Unreal-specific measures.
    w("## Measures for Unreal-specific speed-ups\n")
    w("### Cold code\n")
    cold = [["instructions in blocks that call `llvm.debugtrap` (the failing side of `check` and `ensure`)", "cold: instructions in blocks that call llvm.debugtrap", "cold: calls of llvm.debugtrap", "blocks"],
            ["instructions in blocks that end in `unreachable`", "cold: instructions in blocks that end in unreachable", "cold: blocks that end in unreachable", "blocks"],
            ["instructions from a `cleanuppad` to its `cleanupret` (exception cleanup)", "cold: instructions in cleanup pads", "cold: cleanup pads", "pads"],
            ["instructions in start-up functions (dynamic initializers, their `atexit` destructors, and `llvm.global_ctors` entries)", "cold: instructions in start-up functions", "cold: start-up functions", "functions"]]
    rows = [[a, num(tot.get(k, 0)), pct(tot.get(k, 0), n_instr), f"{num(tot.get(k2, 0))} {unit}", num(TM["total"].get(k, 0))] for a, k, k2, unit in cold]
    if args.startup_sample:
        # (The whole run's count missed the frontend's global.init functions; a later sample has them.)
        st = json.load(open(os.path.join(args.startup_sample, "suite.json")))["tables"]["total"]
        k, k2 = "cold: instructions in start-up functions", "cold: start-up functions"
        rows[-1] = [cold[-1][0] + f", from a sample of {num(st['modules'][0])} modules", num(st[k][0]), pct(st[k][0], st["instructions"][0]) + " of the sample",
                    f"{num(st[k2][0])} functions", num(st[k][1])]
    rows.append(["`invoke` instructions (calls with an unwind edge)", num(S.get("opcode", {}).get("invoke", 0)), pct(S.get("opcode", {}).get("invoke", 0), n_instr), "", ""])
    w(md_table(["", "instructions", "share of all", "in", "modules"], rows, right=(1, 2, 3, 4)))
    if T.get("call.cold"):
        w("Calls of functions whose name says failure, assertion or logging (the slow side of `check`, `ensure` and `UE_LOG`):\n")
        # (Not constructors and destructors of classes with such a name: "0FLogCategoryBase".)
        T["call.cold"] = {k: v for k, v in T["call.cold"].items() if not re.match(r"[0-9A-Z_][A-Z][A-Z]?[a-z]", k) or re.match(r"(Check|Ensure|Fail|Fatal|Log|Assert)", k)}
        w(counted(T["call.cold"], total=sum(S.get("opcode", {}).get(k, 0) for k in ("call", "invoke")), exact=TM["call.cold"], top=12, key_name="function"))
        w("(Share is of all calls and invokes.)\n")

    w("### UHT-generated files (`.gen.cpp`)\n")
    kinds = d.get("by_file_kind", {})
    rows = []
    for label, key in (("`.gen.cpp` files", "gen"), ("all other files", "other")):
        t = {k: v[0] for k, v in kinds.get(key, {}).get("total", {}).items()}
        rows.append([label, num(t.get("modules", 0)), num(t.get("bytes", 0) // 1000000), num(t.get("functions", 0)), num(t.get("instructions", 0)), pct(t.get("instructions", 0), n_instr),
                     num(t.get("global: definitions", 0)), num(t.get("global: constant bytes", 0)), num(t.get("global: writable bytes", 0) + t.get("global: zero bytes", 0)),
                     num(t.get("global: addresses held", 0))])
    w(md_table(["", "modules", "IR text, MB", "functions", "instructions", "share of instructions", "global definitions", "constant data bytes", "other data bytes", "addresses in data"], rows, right=tuple(range(1, 10))))
    for label, key in (("`.gen.cpp` files", "gen"), ("all other files", "other")):
        t = kinds.get(key, {}).get("fn.linkage.instructions", {})
        whole = sum(v[0] for v in t.values())
        w(f"Instructions of {label} by linkage: " + ", ".join(f"{code(k)} {pct(v[0], whole)}" for k, v in sorted(t.items(), key=lambda kv: -kv[1][0])) + ".\n")

    dups = d.get("duplicates", {})
    if dups.get("compiled functions"):
        w("### Copies of inline functions\n")
        w(f"Every `linkonce_odr` function of every module, over {num(dups.get('groups', 0))} module groups (a DLL, a program or a static library). "
          "\"One per group\" is what is left if each group compiled each function once; \"one per build\" if the whole build did. "
          "\"By name\" is what the linker does (it keeps one definition of a name). \"By name and body\" also tells apart copies of one name whose instructions differ once names and values are taken out, "
          "so it is the floor for a cache keyed by a function's content.\n")
        rows = []
        cf, ci = dups["compiled functions"], dups["compiled instructions"]
        for label, key in (("compiled today", "compiled"), ("one per group, by name", "one per group by name:"), ("one per group, by name and body", "one per group by name and body:"),
                           ("one per build, by name", "one per build by name:"), ("one per build, by name and body", "one per build by name and body:")):
            f, i = dups.get(key + " functions", 0), dups.get(key + " instructions", 0)
            rows.append([label, num(f), pct(f, cf), num(i), pct(i, ci), pct(i, n_instr)])
        w(md_table(["", "functions", "share", "instructions", "share of inline", "share of all instructions"], rows, right=(1, 2, 3, 4, 5)))
        bc = d.get("duplicates_by_copies", {})
        if bc:
            w("Inline functions by the number of modules that define them:\n")
            rows = [[f"{k} to {int(k) * 2 - 1}" if int(k) > 1 else k, num(bc["names"][k]), pct(bc["names"][k], sum(bc["names"].values())), num(bc["instructions"][k]), pct(bc["instructions"][k], ci)]
                    for k in sorted(bc["names"], key=int)]
            w(md_table(["modules that define it", "function names", "share", "instructions over all copies", "share"], rows, right=(1, 2, 3, 4)))

    if origin:
        w("### Where function definitions are written\n")
        o = origin["origin"]
        counted_jobs = [j for j in origin["jobs"] if j["status"] == "counted"]
        whole = sum(v for k, v in o.items() if k.endswith("|instructions"))
        w(f"From the {len(counted_jobs)} compiles run with debug information: each defined function by the file its definition is in. "
          "A header \"the shared PCH has\" is any file the compile's shared PCH header reads; a function with no location is one the compiler makes (implicit special members, "
          "initializers of variables, thunks).\n")
        places = sorted({k.split("|")[0] for k in o}, key=lambda p: -sum(o.get(f"{p}|{i}|instructions", 0) for i in ("inline", "not inline")))
        rows = []
        for p in places:
            fi, fn = o.get(f"{p}|inline|functions", 0), o.get(f"{p}|not inline|functions", 0)
            ii, ni = o.get(f"{p}|inline|instructions", 0), o.get(f"{p}|not inline|instructions", 0)
            rows.append([p, num(fi + fn), num(ii + ni), pct(ii + ni, whole), num(ii), num(ni)])
        w(md_table(["definition is in", "functions", "instructions", "share", "of them inline (`linkonce_odr`)", "not inline"], rows, right=(1, 2, 3, 4, 5)))
        pch = collections.Counter(j.get("shared_pch") or "(none)" for j in counted_jobs)
        w("Shared PCH of the sampled compiles: " + ", ".join(f"{code(k)} {n}" for k, n in pch.most_common()) + ".\n")

    # ---- LLVM baselines.
    timed_jobs = [j for j in jobs if "llvm" in j and all(j["llvm"].get(level, {}).get("code") == 0 for level in ("read",) + LEVELS)]
    failed = [j for j in jobs if "llvm" in j and j not in timed_jobs]
    if timed_jobs:
        w("## LLVM compile-time baselines\n")
        ti = sum(j["instructions"] for j in timed_jobs)
        groups_timed = len({job_group(j["name"]) for j in timed_jobs})
        w(f"{num(len(timed_jobs))} modules were compiled by LLVM at each level: every compile of {groups_timed} module groups, one group in {args.time_every} chosen by a hash of its name. "
          f"They hold {num(ti)} instructions, {pct(ti, n_instr)} of the suite's. "
          + (f"{len(failed)} more modules LLVM did not take at some level and are left out. " if failed else "")
          + "Times are CPU seconds (user plus system) of the clang process, four at a time on four cores.\n")
        rows = []
        o2 = sum(j["llvm"]["O2"]["cpu"] for j in timed_jobs)
        fe = sum(j["frontend_cpu"] for j in timed_jobs)
        for level, label in (("read", "read, verify and write bitcode (no code generated)"), ("O0", "`-O0`"), ("O1", "`-O1`"), ("O2", "`-O2` (what the build uses)")):
            cpu = sum(j["llvm"][level]["cpu"] for j in timed_jobs)
            size = sum(j["llvm"][level].get("bytes", 0) for j in timed_jobs)
            rows.append([label, num(cpu), f"{cpu / o2:.2f}x", num(cpu / len(timed_jobs) * 1000) + " ms", num(int(ti / cpu)), num(cpu * n_instr / ti),
                         num(size // 1000000) if level != "read" else ""])
        rows.append(["our frontend on the same compiles, for scale", num(fe), f"{fe / o2:.2f}x", num(fe / len(timed_jobs) * 1000) + " ms", "", num(sum(j["frontend_cpu"] for j in jobs)), ""])
        w(md_table(["", "CPU s", "against -O2", "mean a module", "instructions a CPU second", "whole suite, estimated CPU s", "objects, MB"], rows, right=(1, 2, 3, 4, 5, 6)))
        w("The whole-suite estimate scales the timed modules by instructions; the frontend's row is measured over the whole suite. "
          "The suite runs the frontend from source with no PCH image, so its row is not what a build pays.\n")
        w("### By module size\n")
        buckets = collections.defaultdict(list)
        for j in timed_jobs:
            n = j["instructions"]
            b = "under 1,000" if n < 1000 else "1,000 to 9,999" if n < 10000 else "10,000 to 49,999" if n < 50000 else "50,000 to 199,999" if n < 200000 else "200,000 and over"
            buckets[b].append(j)
        rows = []
        for b in ("under 1,000", "1,000 to 9,999", "10,000 to 49,999", "50,000 to 199,999", "200,000 and over"):
            js = buckets.get(b, [])
            if not js:
                continue
            cpus = {level: sum(j["llvm"][level]["cpu"] for j in js) for level in ("read",) + LEVELS}
            rows.append([b, num(len(js)), pct(sum(j["instructions"] for j in js), ti)] + [num(cpus[level]) for level in ("read",) + LEVELS] + [pct(cpus["O2"], o2), f"{cpus['O2'] / max(cpus['O0'], 1e-9):.1f}x"])
        w(md_table(["instructions in the module", "modules", "share of instructions", "read", "-O0", "-O1", "-O2", "share of -O2 time", "-O2 over -O0"], rows, right=tuple(range(1, 9))))
        w("### Spread of a module's time\n")
        rows = []
        for level in ("read",) + LEVELS:
            v = [j["llvm"][level]["cpu"] for j in timed_jobs]
            rows.append([level if level == "read" else "-" + level] + [f"{percentile(v, p):.3f}" for p in (10, 50, 90, 99)] + [f"{max(v):.1f}"])
        w(md_table(["CPU s a module", "10th percentile", "median", "90th", "99th", "largest"], rows, right=(1, 2, 3, 4, 5)))
        w("### UHT-generated files\n")
        rows = []
        for label, pick in (("`.gen.cpp` files", True), ("all other files", False)):
            js = [j for j in timed_jobs if (".gen.cpp" in j["name"]) == pick]
            if js:
                rows.append([label, num(len(js)), pct(sum(j["instructions"] for j in js), ti)] +
                            [f"{num(sum(j['llvm'][level]['cpu'] for j in js))} ({pct(sum(j['llvm'][level]['cpu'] for j in js), sum(j['llvm'][level]['cpu'] for j in timed_jobs))})" for level in ("read",) + LEVELS])
        w(md_table(["", "modules", "share of instructions", "read", "-O0", "-O1", "-O2"], rows, right=tuple(range(1, 7))))

        comdat = d.get("comdats", {})
        complete_groups = collections.Counter(job_group(j["name"]) for j in timed_jobs)
        all_in_group = collections.Counter(job_group(j["name"]) for j in jobs)
        whole_groups = {g for g, n in complete_groups.items() if n == all_in_group[g]}
        if comdat:
            w("### COMDAT sections a link throws away\n")
            w(f"From the objects of the {len(whole_groups)} timed groups whose every compile gave an object. A COMDAT section's bytes are its own and those of the sections tied to it "
              "(unwind data); \"kept\" is one copy of each COMDAT symbol in a group, the rest is what the linker reads and discards. Bytes are section contents, without symbols or relocations.\n")
            rows = []
            for level in LEVELS:
                gs = [v for g, v in comdat.get(level, {}).items() if g in whole_groups]
                if not gs:
                    continue
                sb, cb, kept = (sum(g[k] for g in gs) for k in ("section bytes", "comdat bytes", "comdat bytes kept"))
                cn, ck = sum(g["comdats"] for g in gs), sum(g["comdats kept"] for g in gs)
                shares = sorted((g["comdat bytes"] - g["comdat bytes kept"]) / g["comdat bytes"] for g in gs if g["comdat bytes"])
                rows.append(["-" + level, num(sum(g["objects"] for g in gs)), num(sum(g["object bytes"] for g in gs) // 1000000), num(sb // 1000000), num(cb // 1000000), pct(cb, sb),
                             num((cb - kept) // 1000000), pct(cb - kept, cb), pct(cn - ck, cn), f"{100 * percentile(shares, 50):.0f}%"])
            w(md_table(["", "objects", "object files, MB", "section contents, MB", "in COMDATs, MB", "share", "discarded, MB", "share of COMDAT bytes", "share of COMDAT symbols", "median group's discarded share"], rows, right=tuple(range(1, 10))))
    text = "\n".join(out)
    os.makedirs(os.path.dirname(os.path.abspath(args.md)), exist_ok=True)
    with open(args.md, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    if args.data:
        os.makedirs(args.data, exist_ok=True)
        data = {"from_shapes": S, "from_shapes_modules_at_least": M, "tables": d["tables"], "by_file_kind": d.get("by_file_kind"), "duplicates": dups,
                "duplicates_by_copies": d.get("duplicates_by_copies"), "comdats": d.get("comdats"), "origin": origin and {"origin": origin["origin"], "tables": origin["tables"]}}
        with open(os.path.join(args.data, "ir-census.json"), "w", encoding="utf-8", newline="\n") as f:
            json.dump(data, f, indent=1, sort_keys=True)
            f.write("\n")
        with open(os.path.join(args.data, "ir-census-shapes.tsv"), "w", encoding="utf-8", newline="\n") as f, open(os.path.join(args.results, "shapes.tsv"), encoding="utf-8") as src:
            f.write("lines\tmodules\tshape\n")
            for i, row in enumerate(src):
                if i >= args.shapes:
                    break
                f.write(row)
        with open(os.path.join(args.data, "llvm-baselines.tsv"), "w", encoding="utf-8", newline="\n") as f:
            f.write("compile\tinstructions\tir_bytes\tfrontend_cpu_s\tread_cpu_s\tO0_cpu_s\tO1_cpu_s\tO2_cpu_s\tO0_obj_bytes\tO1_obj_bytes\tO2_obj_bytes\n")
            for j in timed_jobs:
                l = j["llvm"]
                f.write("\t".join(str(x) for x in (j["name"], j["instructions"], j["bytes"], j["frontend_cpu"], l["read"]["cpu"], l["O0"]["cpu"], l["O1"]["cpu"], l["O2"]["cpu"],
                                                   l["O0"].get("bytes", 0), l["O1"].get("bytes", 0), l["O2"].get("bytes", 0))) + "\n")
    print(f"{args.md}: {len(text.splitlines())} lines")
    return 0


def cmd_modules(args) -> int:
    agg = {}
    for path in args.files:
        merge(agg, census_module(open(path, encoding="utf-8", errors="replace").read(), with_metadata_detail=args.metadata_detail))
    state = {"agg": agg, "agg_gen": {}, "dups": Duplicates(), "comdats": {}, "jobs": []}
    os.makedirs(args.out, exist_ok=True)
    write_results(state, args.out)
    t = agg.get("total", {})
    print(f"{len(args.files)} modules, {t.get('instructions', [0])[0]} instructions, {len(agg.get('shapes', {}))} shapes: {args.out}")
    return 0


def main(argv=None) -> int:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="command", required=True)
    sp = sub.add_parser("modules")
    sp.add_argument("files", nargs="+")
    sp.add_argument("--out", required=True)
    sp.add_argument("--metadata-detail", action="store_true", help="count the fields of debug metadata too")
    sp.set_defaults(fn=cmd_modules)
    sp = sub.add_parser("suite")
    sp.add_argument("--work", required=True, help="the unpacked compile suite")
    sp.add_argument("--windows-root")
    sp.add_argument("--ucc-frontend", required=True)
    sp.add_argument("--clang", help="clang of the LLVM the package ships, to time (none: no timing)")
    sp.add_argument("--out", required=True)
    sp.add_argument("--jobs", type=int, default=os.cpu_count() or 4)
    sp.add_argument("--time-every", type=int, default=8, help="time the jobs of one module group in this many")
    sp.add_argument("--timeout", type=int, default=600)
    sp.add_argument("--llvm-timeout", type=int, default=1800)
    sp.add_argument("--only", action="append")
    sp.add_argument("--limit", type=int, default=0)
    sp.add_argument("--every", type=int, default=1, help="only one job in this many (a quick sample)")
    sp.add_argument("--restart", action="store_true")
    sp.set_defaults(fn=cmd_suite)
    sp = sub.add_parser("origin")
    sp.add_argument("--work", required=True)
    sp.add_argument("--windows-root")
    sp.add_argument("--ucc-frontend", required=True)
    sp.add_argument("--out", required=True)
    sp.add_argument("--jobs", type=int, default=os.cpu_count() or 4)
    sp.add_argument("--every", type=int, default=128, help="one job in this many")
    sp.add_argument("--timeout", type=int, default=900)
    sp.add_argument("--limit", type=int, default=0)
    sp.set_defaults(fn=cmd_origin)
    sp = sub.add_parser("report")
    sp.add_argument("results", help="the --out of suite (and origin)")
    sp.add_argument("--md", required=True)
    sp.add_argument("--data", help="a folder for the data files")
    sp.add_argument("--intro", help="text to put first")
    sp.add_argument("--time-every", type=int, default=8)
    sp.add_argument("--origin-every", type=int, default=128)
    sp.add_argument("--startup-sample", help="the --out of a suite --every N run, for the start-up functions' row")
    sp.add_argument("--shapes", type=int, default=5000, help="how many of the most common shapes the data keeps")
    sp.set_defaults(fn=cmd_report)
    args = p.parse_args(argv)
    return args.fn(args)


if __name__ == "__main__":
    sys.exit(main())
