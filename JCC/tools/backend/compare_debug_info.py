#!/usr/bin/env python3
"""Compares the debug information of Windows x64 objects: what our backend writes, and what LLVM does
for the same module at -O0.

    compare_debug_info.py OURS.obj THEIRS.obj
    compare_debug_info.py --backend JCC_BACKEND --clang CLANG [--work DIR] [-j N] MODULE.ll ...

An argument @file stands for the paths in that file, one per line. The second form makes both objects
first, as compare_objects.py does; a module our backend does not compile is counted and left out.

Of ours alone: every subsection and record has the length it says and starts at a multiple of four, a
function's records are in the section that goes with its code, its size is inside that section, its lines
start at 0 and go up; a type names only types before it, and a variable is somewhere in its function.

What must be the same as in LLVM's: the compiler record, the source files and their checksums, which functions
are described, and of each its symbol, its name, whether others see it, what it says about itself
(noreturn, noinline) and its frame (setjmp, alloca, assembly, exceptions), the line it starts on, and the
line of every call: that is what a stack trace shows. Every line of ours must be one LLVM has, or the module.
The same record of every type, in the same order, with the same hash; and of each function the type, the parameters
and variables with their types, and the types it can name. The global variables, with their names, types and symbols, and those declared
in functions. The constants that have no storage, with their types and values.

What is not compared, as it follows from the code: sizes, offsets, frame registers, and a line that has no code
in ours (counted: the variable it reads is in a register, or its branch goes to what comes next), where a variable is,
which block it is in (ours has a block once in the function and once in each funclet that has code of it; LLVM gives the
variables of a block whose code is in several places to the block around it), and calls behind a branch on a
constant that is never taken, which LLVM keeps at -O0 (counted too). What ours does not have: the variables of coroutines, the command line. LLVM's
records for jump tables are passed over. Of a module that has calls inlined already (from clang -O1 -g), so are those calls the same: which,
their lines, their variables, and which are in which.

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
SYMBOLS, LINES, STRINGS, FILES, INLINED = 0xF1, 0xF2, 0xF3, 0xF4, 0xF6
S_FRAMEPROC, S_OBJNAME, S_THUNK32, S_COMPILE3, S_LPROC32_ID, S_GPROC32_ID, S_PROC_ID_END = 0x1012, 0x1101, 0x1102, 0x113C, 0x1146, 0x1147, 0x114F
S_CONSTANT, S_UDT, S_LOCAL, S_BUILDINFO, S_BLOCK32, S_END, S_INLINESITE, S_INLINESITE_END = 0x1107, 0x1108, 0x113E, 0x114C, 0x1103, 0x6, 0x114D, 0x114E
# Where a variable is, by the size of what comes before the stretch of code: in a register, in the frame, near a register.
PLACES = {0x1141: 4, 0x1142: 4, 0x1143: 8, 0x1145: 8}
NUMBERS = {0x8000: "<b", 0x8001: "<h", 0x8002: "<H", 0x8003: "<i", 0x8004: "<I", 0x8009: "<q", 0x800A: "<Q"}   # after the two bytes that say which
S_GLOBALS = {0x110C: "data of this module", 0x110D: "data", 0x1112: "thread data of this module", 0x1113: "thread data"}
S_PLACES = range(0x113F, 0x1146)
IS_PARAMETER, IS_OPTIMIZED_OUT = 1, 0x100
FIRST_TYPE = 0x1000
LF_VTSHAPE, LF_POINTER, LF_STRUCTURE, LF_BUILDINFO, LF_STRING_ID = 0x000A, 0x1002, 0x1505, 0x1603, 0x1605
FRAME_REGISTERS = 0xF << 14
HAS_FRAME_POINTER = 1
NO_INLINE = 0x40  # (compare_objects.py gives a coroutine "noinline" on LLVM's side)


class Function:
    __slots__ = ("symbol", "kind", "name", "size", "flags", "frame", "lines", "section", "start", "code", "type", "locals", "places", "named", "statics", "blocks", "sites")


class Site:
    """A call that was inlined: what was, its variables, the calls inlined into it, and its code: [(offset, size, file, line)]."""
    __slots__ = ("function", "code", "locals", "places", "sites", "steps")


def packed_numbers(data):
    """The numbers in the bytes that say which code an inlined call became, up to the zeros that fill the record."""
    numbers, at = [], 0
    while at < len(data):
        size = 1 if data[at] < 0x80 else 2 if data[at] < 0xC0 else 4
        numbers.append(int.from_bytes(data[at:at + size], "big") & (1 << (7, 14, 0, 29)[size - 1]) - 1)
        at += size
    return numbers


def site_code(steps, file, line):
    """The code of an inlined call, from the numbers of its record and the place of the function."""
    code, at, size, k = [], 0, None, 0

    def begin(distance):
        nonlocal at
        if code and code[-1][1] is None:   # (it goes on with another line)
            code[-1][1] = distance
        at += distance
        code.append([at, None, file, line])

    while k < len(steps) and steps[k]:
        what, value = steps[k], steps[k + 1]
        k += 2
        if what == 3:
            begin(value)
        elif what == 4:
            code[-1][1] = value
            at += value
        elif what == 5:
            file = value
        elif what in (6, 11):
            step = value >> 4 if what == 11 else value
            line += -(step >> 1) if step & 1 else step >> 1
            if what == 11:
                begin(value & 15)
        else:
            raise BadObject("an inlined call with a step of kind %d" % what)
    if any(steps[k:]) or any(size is None for _, size, _, _ in code):
        raise BadObject("an inlined call whose code does not end")
    return [tuple(c) for c in code]


class DebugInfo:
    """The .debug$S, .debug$T and .debug$H sections of an object. `strict`: refuse what we would not write."""

    def __init__(self, data, strict):
        self.object = obj = compare_objects.Object(data)
        self.strict = strict
        self.compiler = None
        self.functions = {}
        self.inlined = {}    # by the number of a function that was inlined somewhere: its file and line
        self.files = {}      # by offset in the table of files
        self.strings = b""
        self.placeless = 0   # variables that are said to be optimized out
        self.named = set()   # (name, type) that go with no function
        self.globals = []    # (name, type, kind, symbol, offset, in a section that goes with another) of those outside functions
        self.constants = []  # (name, type, value) of what has no storage, or is not in the object
        self.build = None
        self.read_types()
        tables = []
        for s in obj.sections[1:]:
            if s.name == ".debug$S":
                self.read_section(s, tables)
        files = {}
        for at, (string, kind, checksum) in self.files.items():
            files[at] = (self.strings[string:self.strings.index(b"\0", string)].decode("utf-8", "surrogateescape"), kind, checksum)
        self.files = files
        for f in self.functions.values():
            self.finish_sites(f, f.sites)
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

    def finish_sites(self, f, sites, around=None):
        """Finds where the code of inlined calls is, now that it is known where the functions are written."""
        for site in sites:
            if site.function not in self.inlined:
                raise BadObject("%s: a function that was inlined is nowhere" % f.symbol)
            code = site_code(site.steps, *self.inlined[site.function])
            site.code = [(at, size, self.files[file][0], line) for at, size, file, line in code]
            if self.strict:
                ends = [at + size for at, size, _, _ in site.code]
                if not code or any(size <= 0 for _, size, _, _ in code) or ends[-1] > f.size or any(end > c[0] for end, c in zip(ends, site.code[1:])):
                    raise BadObject("%s: the code of an inlined call is not in order, or outside it" % f.symbol)
                covered = {b for at, size, _, _ in site.code for b in range(at, at + size)}
                if around is not None and not covered <= around:
                    raise BadObject("%s: an inlined call is outside the one it is in" % f.symbol)
            self.finish_sites(f, site.sites, covered if self.strict else None)

    def read_types(self):
        self.types, self.hashes = [], []
        found = {name: [s for s in self.object.sections[1:] if s.name == name] for name in (".debug$T", ".debug$H")}
        for s in found[".debug$T"]:
            if s.selection or len(found[".debug$T"]) > 1 or struct.unpack_from("<I", s.data, 0)[0] != 4:
                raise BadObject(".debug$T is not one section that starts with 4")
            at = 4
            while at < len(s.data):
                length, kind = struct.unpack_from("<HH", s.data, at)
                if length < 2 or (length + 2) & 3 or at + 2 + length > len(s.data):
                    raise BadObject("a type's record that does not end where it should")
                self.types.append((kind, s.data[at + 4:at + 2 + length]))
                at += 2 + length
        for s in found[".debug$H"]:
            if struct.unpack_from("<IHH", s.data, 0) != (0x133C9C5, 0, 2) or len(s.data) != 8 + 8 * len(self.types):
                raise BadObject(".debug$H does not have a hash for each type")
            self.hashes = [s.data[i:i + 8] for i in range(8, len(s.data), 8)]
        if self.strict and len(set(self.types)) != len(self.types):
            raise BadObject("the same type twice")

    def type_key(self, number):
        """What a type is called in both objects."""
        if number < FIRST_TYPE or not self.hashes:
            return number
        kind, data = self.types[number - FIRST_TYPE]
        if kind == LF_POINTER and data[4] >> 5 == 1:   # (a reference, whatever its size)
            return "reference to", self.type_key(struct.unpack_from("<I", data)[0])
        return self.hashes[number - FIRST_TYPE].hex()

    def type_number(self, number):
        if number >= FIRST_TYPE + len(self.types):
            raise BadObject("a type %#x that does not exist" % number)
        return number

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
            elif kind == INLINED:
                if struct.unpack_from("<I", data, start)[0] or (size - 4) % 12:
                    raise BadObject("a list of inlined functions of another form")
                for function, file, line in struct.iter_unpack("<III", data[start + 4:end]):
                    self.inlined[self.type_number(function)] = (file, line)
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
        inside, placed, around, sites = None, True, [], []   # (around: the blocks at hand, innermost last, each its start, its end, and what is in it; sites: inlined calls)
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
                f.kind, f.lines, f.frame, f.flags, f.type, f.locals, f.places, f.named, f.statics = kind, [], None, 0, 0, [], [], set(), []
                f.sites = []
                f.blocks = []   # what is in each block: names of variables, and lists for the blocks in it
                if kind == S_THUNK32:
                    symbol, offset = place(p + 12)
                    f.size, _ = struct.unpack_from("<HB", data, p + 18)
                    f.name = text(p + 21)
                else:
                    f.size, = struct.unpack_from("<I", data, p + 12)
                    symbol, offset = place(p + 28)
                    f.flags = data[p + 34]
                    f.type = self.type_number(struct.unpack_from("<I", data, p + 24)[0])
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
            elif kind == S_INLINESITE:
                site = Site()
                site.function, = struct.unpack_from("<I", data, p + 8)
                site.steps, site.locals, site.places, site.sites = packed_numbers(data[p + 12:following]), [], [], []
                (sites[-1] if sites else inside).sites.append(site)
                sites.append(site)
                self.type_number(site.function)
            elif kind == S_INLINESITE_END:
                if not sites:
                    raise BadObject("the end of no inlined call")
                sites.pop()
            elif kind == S_BLOCK32:
                symbol, start = place(p + 12)
                block = (start, start + struct.unpack_from("<I", data, p + 8)[0], [])
                outer = around[-1] if around else (0, inside.size, inside.blocks)
                if self.strict and (symbol.name != inside.symbol or not outer[0] <= block[0] < block[1] <= outer[1]):
                    raise BadObject("%s: a block is outside what it is in" % inside.symbol)
                text(p + 18)
                outer[2].append(block[2])
                around.append(block)
            elif kind == S_END:
                if not around:
                    raise BadObject("the end of no block")
                around.pop()
            elif kind == S_LOCAL:
                number, flags = struct.unpack_from("<IH", data, p)
                if around:
                    around[-1][2].append(text(p + 6))
                (sites[-1] if sites else inside).places.append([])
                (sites[-1] if sites else inside).locals.append((text(p + 6), self.type_number(number), flags & IS_PARAMETER))
                placed = bool(flags & IS_OPTIMIZED_OUT)
                self.placeless += placed
            elif kind in S_PLACES and (self.strict or kind in PLACES):
                start = p + PLACES[kind]
                symbol, offset = place(start)
                size, = struct.unpack_from("<H", data, start + 6)
                pieces, begins = [], 0
                for gap in range(start + 8, following - 3, 4):   # (the record may end with two bytes that fill it)
                    skipped, length = struct.unpack_from("<HH", data, gap)
                    if self.strict and (skipped <= begins and skipped or not length or skipped + length >= size):
                        raise BadObject("%s: a variable has gaps that are not in order" % inside.symbol)
                    pieces.append((begins, skipped))
                    begins = skipped + length
                (sites[-1] if sites else inside).places[-1] += [(kind, bytes(data[p:start]), offset + a, offset + b) for a, b in (*pieces, (begins, size))]
                low, high = around[-1][:2] if around else (0, inside.size)
                if self.strict and (symbol.name != inside.symbol or offset < low or offset + size > high):
                    raise BadObject("%s: a variable is outside its function or block" % inside.symbol)
                placed = True
            elif kind in S_GLOBALS:
                symbol, offset = place(p + 4)
                home = self.object.sections[symbol.section] if symbol.section > 0 else None
                alone = s.selection == 5
                if self.strict and not inside and alone != bool(home and home.selection):
                    raise BadObject("%s is described in a section that does not go with it" % symbol.name)
                if self.strict and home and symbol.value + offset >= max(home.size, 1):   # (C has arrays of nothing)
                    raise BadObject("%s is described outside its section" % symbol.name)
                variable = (text(p + 10), self.type_number(struct.unpack_from("<I", data, p)[0]), S_GLOBALS[kind], symbol.name, offset, alone)
                (inside.statics if inside else self.globals).append(variable)
                if around:
                    around[-1][2].append(variable[0])
            elif kind == S_CONSTANT:
                number, form = struct.unpack_from("<IH", data, p)
                value_end = p + 6 + (0 if form < 0x8000 else struct.calcsize(NUMBERS[form]))
                if inside:   # (a variable that is always that)
                    low, high = around[-1][:2] if around else (0, inside.size)
                    if around:
                        around[-1][2].append(text(value_end))
                    (sites[-1] if sites else inside).places.append([(kind, bytes(data[p + 4:value_end]), low, high)])
                    (sites[-1] if sites else inside).locals.append((text(value_end), self.type_number(number), 0))
                else:
                    self.constants.append((text(value_end), self.type_number(number), form if form < 0x8000 else struct.unpack_from(NUMBERS[form], data, p + 6)[0]))
            elif kind == S_UDT:
                (inside.named if inside else self.named).add((text(p + 4), self.type_number(struct.unpack_from("<I", data, p)[0])))
            elif kind == S_BUILDINFO:
                self.build = self.type_number(struct.unpack_from("<I", data, p)[0])
            elif kind == S_PROC_ID_END:
                if inside is None or around or sites:
                    raise BadObject("the end of no function, or of one with a block or an inlined call that has no end")
                inside = None
            elif kind == S_COMPILE3:
                flags, machine, f0, f1, f2, f3, *_ = struct.unpack_from("<IH8H", data, p)
                self.compiler = (flags, machine, (f0, f1, f2, f3), text(p + 22))
            elif kind == S_OBJNAME:
                text(p + 4)
            elif self.strict:
                raise BadObject("a record of kind %#x" % kind)
            at = following
            if self.strict and not placed and struct.unpack_from("<HH", data, at)[1] not in PLACES:
                raise BadObject("%s: a variable is nowhere, and is not said to be" % inside.symbol)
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


def sites_of(info, sites):
    """What was inlined, with its variables, and what was inlined into that."""
    return sorted(((info.type_key(s.function), sorted({(name, str(info.type_key(number)), p) for name, number, p in s.locals}), sites_of(info, s.sites))
                   for s in sites), key=str)


def site_lines(info, sites, found):
    """By function that was inlined: the lines its code is on."""
    for s in sites:
        found[info.type_key(s.function)].update(c[2:] for c in s.code)
        site_lines(info, s.sites, found)
    return found


def same_type(ours, theirs):
    # (LLVM writes 0 for each entry of a table of virtual functions, and has its kind in the hash as we do.)
    return ours == theirs or (ours[0] == theirs[0] == LF_VTSHAPE and ours[1][:2] == theirs[1][:2])


def too_large_pointer(record):
    """A pointer's size is above bit 13. LLVM's to a variable of 64 bytes or more, which is reached by its address, does not fit there."""
    return record[0] == LF_POINTER and struct.unpack_from("<I", record[1], 4)[0] >> 19 != 0


def compare_types(ours, theirs, out):
    """The types must be the same up to the last ones, which say how the object was made and are LLVM's own."""
    if bool(ours.hashes) != bool(theirs.hashes):
        out.append("only one has hashes of the types")
    if any((kind == LF_STRUCTURE and b".coro_frame_ty" in data) or too_large_pointer((kind, data)) for kind, data in theirs.types):
        # LLVM describes the frame of a coroutine too, among the others, so the numbers are not the same: the hashes are.
        known = set(theirs.hashes)
        for (kind, data), found in zip(ours.types, ours.hashes):
            if found not in known and kind not in (LF_STRING_ID, LF_BUILDINFO, LF_POINTER):
                out.append("a type that LLVM does not have: %#x %s" % (kind, data))
        return
    n = 0
    while n < min(len(ours.types), len(theirs.types)) and same_type(ours.types[n], theirs.types[n]):
        n += 1
    for info in (ours, theirs):
        if any(kind not in (LF_STRING_ID, LF_BUILDINFO) for kind, _ in info.types[n:]) or info.build is None or info.types[info.build - FIRST_TYPE][0] != LF_BUILDINFO:
            out.append("types: %#x is %s, LLVM's %s (of %d and %d)" % (FIRST_TYPE + n, ours.types[n:n + 1], theirs.types[n:n + 1], len(ours.types), len(theirs.types)))
            return
    if ours.hashes[:n] != theirs.hashes[:n]:
        out.append("the hashes of the types")


def compare(ours, theirs, text=""):
    """The differences between two objects, how many functions were compared, how many lines, how many of LLVM's are not in ours,
    how many calls, how many only LLVM's has, how many variables, and how many of those have no place in ours."""
    ours, theirs = DebugInfo(ours, True), DebugInfo(theirs, False)
    out = []
    if ours.compiler != theirs.compiler:
        out.append("the compiler is %s, not %s" % (ours.compiler, theirs.compiler))
    if set(ours.files.values()) != set(theirs.files.values()):
        out.append("source files: ours %s, theirs %s" % (sorted(ours.files.values()), sorted(theirs.files.values())))
        return out, (len(ours.functions), 0, 0, 0, 0, 0, 0)   # (every line would differ)
    for symbol in sorted(set(ours.functions) ^ set(theirs.functions)):
        out.append("%s is described only by %s" % (symbol, "ours" if symbol in ours.functions else "LLVM"))
    compare_types(ours, theirs, out)
    x, y = ({(name, info.type_key(number)) for name, number in info.named} for info in (ours, theirs))
    y = {named for named in y if not named[0].endswith(".coro_frame_ty")}
    if x != y:
        out.append("types that can be named: ours %s, LLVM's %s" % (sorted(x - y), sorted(y - x)))
    x, y = ([(v[0], info.type_key(v[1])) + v[2:] for v in info.globals] for info in (ours, theirs))
    if x != y:
        out.append("global variables: ours %s, LLVM's %s" % ([v for v in x if v not in y] or x, [v for v in y if v not in x] or y))
    x, y = ([(name, info.type_key(number), value) for name, number, value in info.constants] for info in (ours, theirs))
    if x != y:
        out.append("constants: ours %s, LLVM's %s" % ([v for v in x if v not in y] or x, [v for v in y if v not in x] or y))
    lines = absent = dropped = called = 0
    known = module_lines(text)
    for symbol in sorted(set(ours.functions) & set(theirs.functions)):
        a, b = ours.functions[symbol], theirs.functions[symbol]
        split = coroutine(symbol, theirs.functions)
        for what, x, y in (("kind", a.kind, b.kind), ("name", a.name, b.name), ("section", split or a.section, split or b.section),
                           ("flags", a.flags & ~HAS_FRAME_POINTER, b.flags & ~(HAS_FRAME_POINTER | (NO_INLINE if split else 0))),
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
        described = []
        for info, f in ((ours, a), (theirs, b)):
            variables = [(name, info.type_key(number), parameter) for name, number, parameter in f.locals]
            described.append((("type", info.type_key(f.type)), ("types", {(name, info.type_key(number)) for name, number in f.named}),
                              ("parameters", [v for v in variables if v[2]]), ("variables", {v for v in variables if not v[2]}),
                              ("inlined calls", sites_of(info, f.sites)),
                              ("static variables", {(v[0], info.type_key(v[1])) + v[2:5] for v in f.statics})))
        for (what, x), (_, y) in zip(*described):
            if x != y:
                out.append("%s: its %s: %s, not %s" % (symbol, what, x, y))
        x, y = (site_lines(info, f.sites, collections.defaultdict(set)) for info, f in ((ours, a), (theirs, b)))
        wrong = {function: sorted(found - y[function]) for function, found in x.items() if found - y[function]}
        if wrong:
            out.append("%s: lines of inlined calls LLVM does not have: %s" % (symbol, wrong))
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
    return out, (len(ours.functions), lines, absent, called, dropped, sum(len(f.locals) for f in ours.functions.values()), ours.placeless)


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
            return module, (["%s: %s" % (type(error).__name__, error)], (0,) * 7), None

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
    totals = [0] * 7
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
    print("%d modules compared, %d differ, %d not compiled by both; %d functions, %d lines (%d have no code in ours), %d calls (and %d only in LLVM's), %d variables (%d have no place in ours)"
          % (len(results) - refused, different, refused, *totals))
    return 1 if different or not totals[0] else 0


if __name__ == "__main__":
    sys.exit(main())
