#!/usr/bin/env python3
"""Compares the debug information of Windows x64 objects: what our backend writes, and what LLVM does
for the same module at -O0.

    compare_debug_info.py OURS.obj THEIRS.obj
    compare_debug_info.py --backend UCC_BACKEND --clang CLANG [--work DIR] [-j N] MODULE.ll ...

An argument @file stands for the paths in that file, one per line. The second form makes both objects
first, as compare_objects.py does; a module our backend does not compile is counted and left out.

Of ours alone: every subsection and record has the length it says and starts at a multiple of four, a
function's records are in the section that goes with its code, its size is inside that section, its lines
start at 0 and go up.

What must be the same as in LLVM's: the compiler record, the source files and their checksums, which functions
are described, and of each its symbol, its name, whether others see it, what it says about itself
(noreturn, noinline) and its frame (setjmp, alloca, assembly, exceptions), the line it starts on, and the
line of every call: that is what a stack trace shows. Every line of ours must be one LLVM has, or the module.

What is not compared, as it follows from the code: sizes, offsets, frame registers, and a line that has no code
in ours (counted: the variable it reads is in a register, or its branch goes to what comes next), and calls behind a branch on a
constant that is never taken, which LLVM keeps at -O0 (counted too). What ours does
not have yet: variables, types and their numbers. LLVM's records for inlined calls and jump tables are passed over.

Exit status 0 when nothing differs, 1 when something does, 2 when a file is not read.
"""
import argparse
import bisect
import collections
import concurrent.futures
import os
import re
import struct
import subprocess
import sys

import compare_objects
from compare_objects import BadObject

SECTION, SECREL, REL32 = 10, 11, 4
SYMBOLS, LINES, STRINGS, FILES = 0xF1, 0xF2, 0xF3, 0xF4
S_FRAMEPROC, S_OBJNAME, S_THUNK32, S_COMPILE3, S_LPROC32_ID, S_GPROC32_ID, S_PROC_ID_END = 0x1012, 0x1101, 0x1102, 0x113C, 0x1146, 0x1147, 0x114F
FRAME_REGISTERS = 0xF << 14
HAS_FRAME_POINTER = 1


class Function:
    __slots__ = ("symbol", "kind", "name", "size", "flags", "frame", "lines", "section", "start", "code")


class DebugInfo:
    """The .debug$S sections of an object. `strict`: refuse what we would not write."""

    def __init__(self, data, strict):
        self.object = obj = compare_objects.Object(data)
        self.strict = strict
        self.compiler = None
        self.functions = {}
        self.files = {}      # by offset in the table of files
        self.strings = b""
        tables = []
        for s in obj.sections[1:]:
            if s.name == ".debug$S":
                self.read_section(s, tables)
        files = {}
        for at, (string, kind, checksum) in self.files.items():
            files[at] = (self.strings[string:self.strings.index(b"\0", string)].decode("utf-8", "surrogateescape"), kind, checksum)
        self.files = files
        for symbol, size, runs in tables:
            f = self.functions.get(symbol)
            if f is None:
                raise BadObject("lines of %s, which has no record" % symbol)
            if size != f.size:
                raise BadObject("%s has another size in its line table" % symbol)
            f.lines = [(at, files[file][0], line) for file, entries in runs for at, line in entries]
            offsets = [at for at, _, _ in f.lines]
            if offsets != sorted(offsets) or (strict and len(set(offsets)) != len(offsets)) or (offsets and offsets[-1] >= size):
                raise BadObject("the lines of %s are not in order, or outside it" % symbol)

    def read_section(self, s, tables):
        data = s.data
        relocs = {}
        for at, symbol, kind in s.relocs:
            if at in relocs:
                raise BadObject("two relocations at one place in .debug$S")
            relocs[at] = (self.object.symbols[symbol], kind)
        used = set()

        def place(at):
            """The function that six bytes name, by an offset and a section."""
            (a, kind_a), (b, kind_b) = relocs[at], relocs[at + 4]
            if a is not b or kind_a != SECREL or kind_b != SECTION:
                raise BadObject("a function's address in .debug$S is not one")
            used.update((at, at + 4))
            offset, = struct.unpack_from("<I", data, at)
            return a, offset

        if struct.unpack_from("<I", data, 0)[0] != 4:
            raise BadObject(".debug$S does not start with 4")
        at = 4
        while at < len(data):
            kind, size = struct.unpack_from("<II", data, at)
            start, end = at + 8, at + 8 + size
            if end > len(data):
                raise BadObject("a subsection longer than its section")
            if kind == SYMBOLS:
                self.read_symbols(s, data, start, end, place)
            elif kind == LINES:
                symbol, offset = place(start)
                flags, code = struct.unpack_from("<HI", data, start + 6)
                step = 12 if flags & 1 else 8
                p, runs = start + 12, []
                while p < end:
                    file, count, length = struct.unpack_from("<III", data, p)
                    if length != 12 + step * count or not count:
                        raise BadObject("a run of lines with another length than its lines have")
                    entries = [struct.unpack_from("<II", data, p + 12 + 8 * k) for k in range(count)]
                    runs.append((file, [(o, line & 0xFFFFFF) for o, line in entries]))
                    p += length
                if p != end:
                    raise BadObject("a line table that does not end where it says")
                tables.append((symbol.name, code, runs))
            elif kind == FILES:
                p = start
                while p < end:
                    string, length, checksum = struct.unpack_from("<IBB", data, p)
                    self.files[p - start] = (string, checksum, data[p + 6:p + 6 + length])
                    p += (6 + length + 3) & ~3
            elif kind == STRINGS:
                self.strings = data[start:end]
            elif self.strict:
                raise BadObject("a subsection of kind %#x" % kind)
            at = (end + 3) & ~3
            if data[end:at].strip(b"\0"):
                raise BadObject("something between two subsections")
        if self.strict and used != set(relocs):
            raise BadObject("a relocation in .debug$S that is not a function's address")

    def read_symbols(self, s, data, at, end, place):
        inside = None
        while at < end:
            length, kind = struct.unpack_from("<HH", data, at)
            p, following = at + 4, at + 2 + length
            if following > end or following & 3:
                raise BadObject("a record that ends outside its subsection, or not at a multiple of four")

            def text(p):
                stop = data.index(b"\0", p)
                if stop >= following or following - stop > 4 or data[stop:following].strip(b"\0"):
                    raise BadObject("a name that does not end its record")
                return data[p:stop].decode("utf-8", "surrogateescape")

            if kind in (S_GPROC32_ID, S_LPROC32_ID, S_THUNK32):
                f = inside = Function()
                f.kind, f.lines, f.frame, f.flags = kind, [], None, 0
                if kind == S_THUNK32:
                    symbol, offset = place(p + 12)
                    f.size, _ = struct.unpack_from("<HB", data, p + 18)
                    f.name = text(p + 21)
                else:
                    f.size, = struct.unpack_from("<I", data, p + 12)
                    symbol, offset = place(p + 28)
                    f.flags = data[p + 34]
                    f.name = text(p + 35)
                f.symbol, f.section = symbol.name, s.identity
                if symbol.cls == 105:   # (weak: where it is, the symbol that stands in for it says)
                    symbol = self.object.symbols[struct.unpack_from("<I", symbol.aux)[0]]
                code = self.object.sections[symbol.section]
                f.start, f.code = symbol.value + offset, code
                if f.start + f.size > code.size or not code.flags & compare_objects.CODE:
                    raise BadObject("%s is described as larger than it is" % f.symbol)
                if (code.selection != 0) != (s.selection == 5) or (s.selection == 5 and s.partner not in (code.number, code.partner if code.selection == 5 else 0)):
                    raise BadObject("%s is described in a section that does not go with its code" % f.symbol)
                if f.symbol in self.functions:
                    raise BadObject("%s is described twice" % f.symbol)
                self.functions[f.symbol] = f
            elif kind == S_FRAMEPROC:
                values = struct.unpack_from("<IIIIIHI", data, p)
                inside.frame = values[6]
            elif kind == S_PROC_ID_END:
                if inside is None:
                    raise BadObject("the end of no function")
                inside = None
            elif kind == S_COMPILE3:
                flags, machine, f0, f1, f2, f3, *_ = struct.unpack_from("<IH8H", data, p)
                self.compiler = (flags, machine, (f0, f1, f2, f3), text(p + 22))
            elif kind == S_OBJNAME:
                text(p + 4)
            elif self.strict:
                raise BadObject("a record of kind %#x" % kind)
            at = following
        if inside is not None:
            raise BadObject("%s has no end" % inside.symbol)

    def calls(self, f):
        """How often each function is called from each line."""
        found = collections.Counter()
        offsets = [at for at, _, _ in f.lines]
        for at, symbol, kind in f.code.relocs:
            here = at - f.start
            if kind != REL32 or not 0 < here < f.size:
                continue
            code = f.code.data
            name = self.object.symbols[symbol].name
            if code[at - 1] != 0xE8 and not (code[at - 2:at] == b"\xff\x15" and name.startswith("__imp_")):
                continue
            index = bisect.bisect_right(offsets, here) - 1
            found[(name, f.lines[index][1:] if index >= 0 else None)] += 1
        return found


def coroutine(symbol, functions):
    """Whether it is a coroutine or one of the parts it is split into. LLVM keeps in each part the calls that only another can
    reach, and puts the parts outside the coroutine's COMDAT."""
    return symbol + ".resume" in functions or symbol.endswith((".resume", ".destroy", ".cleanup"))


def runtime(symbol):
    """Whether code calls this without the module saying so."""
    return symbol in ("__extendhfsf2", "memcpy", "memset", "memmove", "__chkstk", "_CxxThrowException") or symbol.startswith((".text", "?catch$", "?dtor$"))


def module_lines(text):
    """By function: the lines its instructions are on, as the module says."""
    scopes = {int(n): int(parent) for n, parent in re.findall(r"^!(\d+) = (?:distinct )?!DILexicalBlock(?:File)?\(scope: !(\d+)", text, re.M)}
    lines = collections.defaultdict(set)
    for line, scope in re.findall(r"^!\d+ = (?:distinct )?!DILocation\(line: (\d+),.*?scope: !(\d+)", text, re.M):
        scope = int(scope)
        while scope in scopes:
            scope = scopes[scope]
        lines[scope].add(int(line))
    return {(quoted or bare): lines[int(node)]
            for quoted, bare, node in re.findall(r'^define [^@]*@(?:"([^"]*)"|([\w.$]+))\(.*!dbg !(\d+) .*\{$', text, re.M)}


def compare(ours, theirs, text=""):
    """The differences between two objects, how many functions were compared, how many lines, how many of LLVM's are not in ours,
    and how many calls."""
    ours, theirs = DebugInfo(ours, True), DebugInfo(theirs, False)
    out = []
    if ours.compiler != theirs.compiler:
        out.append("the compiler is %s, not %s" % (ours.compiler, theirs.compiler))
    if set(ours.files.values()) != set(theirs.files.values()):
        out.append("source files: ours %s, theirs %s" % (sorted(ours.files.values()), sorted(theirs.files.values())))
        return out, (len(ours.functions), 0, 0, 0, 0)   # (every line would differ)
    for symbol in sorted(set(ours.functions) ^ set(theirs.functions)):
        out.append("%s is described only by %s" % (symbol, "ours" if symbol in ours.functions else "LLVM"))
    lines = absent = dropped = called = 0
    known = module_lines(text)
    for symbol in sorted(set(ours.functions) & set(theirs.functions)):
        a, b = ours.functions[symbol], theirs.functions[symbol]
        split = coroutine(symbol, theirs.functions)
        for what, x, y in (("kind", a.kind, b.kind), ("name", a.name, b.name), ("section", split or a.section, split or b.section),
                           ("flags", a.flags & ~HAS_FRAME_POINTER, b.flags & ~HAS_FRAME_POINTER),
                           ("frame", (a.frame or 0) & ~FRAME_REGISTERS, (b.frame or 0) & ~FRAME_REGISTERS),
                           # (Without a prologue it may start on its first statement's line.)
                           ("first line", a.lines[:1], b.lines[:1] if (a.frame or 0) & FRAME_REGISTERS else a.lines[:1])):
            if x != y:
                out.append("%s: its %s is %s, not %s" % (symbol, what, x, y))
        mine, wanted = {x[1:] for x in a.lines}, {x[1:] for x in b.lines}
        lines += len(wanted)
        absent += len(wanted - mine)
        # (LLVM leaves out a switch without cases, for one: such a line must still be one of the function's in the module.)
        wrong = {x for x in mine - wanted if x[1] not in known.get(symbol, ())}
        if wrong:
            out.append("%s: lines LLVM does not have: %s" % (symbol, sorted(wrong)))
        if split:
            continue
        x, y = ours.calls(a), theirs.calls(b)
        count_x, count_y = collections.Counter(), collections.Counter()
        for count, calls in ((count_x, x), (count_y, y)):
            for (callee, _), n in calls.items():
                count[callee] += n
        for callee, line in sorted(set(x) | set(y), key=str):
            # (What only one calls is a function of the runtime library, or behind a branch that is never taken, as
            # are the calls that ours has fewer of: it leaves such blocks out.)
            if runtime(callee) or not count_x[callee] or not count_y[callee]:
                continue
            if x[callee, line] > y[callee, line] or (count_x[callee] >= count_y[callee] and x[callee, line] != y[callee, line]):
                out.append("%s: %d calls of %s on %s, not %d" % (symbol, x[callee, line], callee, line, y[callee, line]))
        dropped += sum(n for callee, n in (count_y - count_x).items() if not runtime(callee))
        called += sum(x.values())
    return out, (len(ours.functions), lines, absent, called, dropped)


def compare_modules(modules, backend, clang, work, jobs):
    os.makedirs(os.path.join(work, "llvm"), exist_ok=True)

    def one(module):
        ours = os.path.join(work, os.path.basename(module) + ".ours.obj")
        ran = subprocess.run([backend, "compile", module, "-o", ours], capture_output=True, text=True, errors="replace")
        if ran.returncode:
            return module, None, ran.stderr.strip()
        try:
            theirs, why = compare_objects.llvm_object(clang, module, work)
            if theirs is None:
                return module, None, why
            with open(ours, "rb") as a, open(theirs, "rb") as b:
                with open(module, encoding="utf-8", errors="surrogateescape") as f:
                    return module, compare(a.read(), b.read(), f.read()), None
        except (BadObject, struct.error, KeyError, IndexError, ValueError) as error:
            return module, (["%s: %s" % (type(error).__name__, error)], (0, 0, 0, 0, 0)), None

    with concurrent.futures.ThreadPoolExecutor(jobs) as pool:
        return list(pool.map(one, modules))


def main():
    parser = argparse.ArgumentParser(usage=__doc__)
    parser.add_argument("files", nargs="+")
    parser.add_argument("--backend")
    parser.add_argument("--clang")
    parser.add_argument("--work", default="compare-debug-info")
    parser.add_argument("-j", type=int, default=os.cpu_count())
    parser.add_argument("-v", action="store_true", help="every difference")
    args = parser.parse_args()
    files = compare_objects.expand(args.files)
    if args.backend:
        if not args.clang:
            parser.error("--backend needs --clang")
        results = compare_modules(files, args.backend, args.clang, args.work, args.j)
    elif len(files) == 2:
        try:
            with open(files[0], "rb") as a, open(files[1], "rb") as b:
                results = [(files[0], compare(a.read(), b.read()), None)]
        except (OSError, BadObject) as error:
            print("compare_debug_info.py: %s" % error, file=sys.stderr)
            return 2
    else:
        parser.error("two objects, or --backend with modules")
    shown = 10 ** 9 if args.v else 4
    different = refused = 0
    totals = [0] * 5
    for module, result, why in results:
        if result is None:
            refused += 1
            continue
        differences, counts = result
        totals = [x + y for x, y in zip(totals, counts)]
        if differences:
            different += 1
            if different <= 40 or args.v:
                print(module)
                for text in differences[:shown]:
                    print("    " + text)
                if len(differences) > shown:
                    print("    ... and %d more" % (len(differences) - shown))
    print("%d modules compared, %d differ, %d not compiled by both; %d functions, %d lines (%d have no code in ours), %d calls (and %d only in LLVM's)"
          % (len(results) - refused, different, refused, *totals))
    return 1 if different or not totals[0] else 0


if __name__ == "__main__":
    sys.exit(main())
