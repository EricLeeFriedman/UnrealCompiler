#!/usr/bin/env python3
"""Compares Windows x64 COFF objects: one our object writer made, and LLVM's for the same module.

    compare_objects.py [options] OURS.obj THEIRS.obj
    compare_objects.py [options] --backend JCC_BACKEND --clang CLANG [--work DIR] MODULE.ll ...

The second form makes both objects first: ours with `jcc-backend COMMAND module.ll -o out.obj`
(--command, default object-stubs; it may have options in it), theirs with `clang -c -O0`. An argument @file stands for the paths
in that file, one per line. LLVM's objects are kept in the work folder and used again.

What must be the same: the sections (name, flags, alignment, how the linker merges them, which
section they go with), the bytes and relocations of every section that holds data, the symbols (name,
class, type, section, and value where it is an offset in data), the linker directives.

Of the tables exceptions are handled by, what does not depend on where code is: for each function, its
states and what is around each (whatever their numbers are), its try blocks, what each handler catches, its
filters.

What is not compared, as it follows from the code: the bytes and relocations of code, unwind
tables (.pdata, .xdata) and the labels for them, functions that are always inlined, the constants code reads (__real@..., what stands before the variables in
.rdata, or what is thrown in .xdata), the functions of the runtime library code calls without the module naming them (memset),
whether the parts of a coroutine are in its COMDAT (ours are, LLVM's are not), the names of the coroutine that does nothing, .llvm_addrsig, debug sections,
the order of sections and symbols, the time stamp.

Options:
    --stubs          ours has no real code (object-stubs): do not count undefined symbols that only
                     LLVM's object has. Always on with --command object-stubs
    -j N             objects made at a time (default 2)
    --list           print a line for every module that differs, not the first 40
    -v               print every difference of a module, not the first 6

Exit status 0 when everything is the same, 1 when something differs, 2 when a file is not read.
"""

import argparse
import collections
import concurrent.futures
import hashlib
import os
import re
import struct
import subprocess
import sys

CODE, UNINIT, COMDAT = 0x20, 0x80, 0x1000
RELOC_OVERFLOW = 0x01000000
SELECTIONS = {0: "", 1: "nodeduplicate", 2: "any", 3: "samesize", 4: "exactmatch", 5: "associative", 6: "largest"}
RELOC_NAMES = {1: "ADDR64", 2: "ADDR32", 3: "ADDR32NB", 4: "REL32", 11: "SECREL"}
RELOC_SIZES = {1: 8}
BIGOBJ_ID = bytes.fromhex("c7a1bad1eebaa94baf20faf66aa4dcb8")
# (.refptr.x holds the address of x, for code that may be too far from it: it is absent, or in a DLL.)
CONSTANT_NAMES = ("__real@", "__xmm@", "__ymm@", ".refptr.")


# What LLVM makes for exception handling and coroutines, all of it from code: tables and labels, then
# the functions it splits handlers, filters and coroutines into.
CODE_LABELS = re.compile(r"\$(ehgcr_|cppxdata\$|stateUnwindMap\$|handlerMap\$|tryMap\$|ip2state\$|unwindMap\$|parent_frame)")
CODE_FUNCTIONS = re.compile(r"\?(dtor|catch|catch_dtor|filt|fin)\$|.*\.(resume|destroy|cleanup)$|\.L__NoopCoro_ResumeDestroy$")

# (Names LLVM gives the funclets of a function, which nothing refers to; ours have none.)
FUNCLET_NAMES = re.compile(r"\?(dtor|catch|catch_dtor)\$")
# The parts a coroutine is split into. LLVM leaves them outside the coroutine's COMDAT, and ours are in it.
COROUTINE_PARTS = re.compile(r".*\.(resume|destroy|cleanup)$")
# The coroutine that does nothing: LLVM's names for it are private.
NOOP_COROUTINE = re.compile(r"(\.L)?(__NoopCoro_ResumeDestroy|NoopCoro\.Frame\.Const)$")


class BadObject(Exception):
    pass


class Section:
    __slots__ = ("number", "name", "flags", "align", "size", "data", "relocs", "selection", "partner", "checksum",
                 "counted_relocs", "leader", "identity", "symbols", "has_definition")


class Symbol:
    __slots__ = ("name", "value", "section", "type", "cls", "aux", "index", "is_section")


class Object:
    """A COFF object, read whole. Raises BadObject when something in it does not add up."""

    def __init__(self, data):
        try:
            self.read(data)
        except (struct.error, IndexError, ValueError, UnicodeDecodeError) as error:
            raise BadObject("damaged: %s" % error)

    def read(self, data):
        self.bigobj = data[:4] == b"\0\0\xff\xff" and data[12:28] == BIGOBJ_ID
        if self.bigobj:
            machine, = struct.unpack_from("<H", data, 6)
            count, symbols_at, symbol_count = struct.unpack_from("<III", data, 44)
            headers = 56
        else:
            machine, count, _, symbols_at, symbol_count, optional, _ = struct.unpack_from("<HHIIIHH", data, 0)
            headers = 20 + optional
        if machine != 0x8664:
            raise BadObject("not an x64 object")
        record = 20 if self.bigobj else 18
        strings_at = symbols_at + symbol_count * record
        strings_size, = struct.unpack_from("<I", data, strings_at)
        if strings_at + strings_size != len(data):
            raise BadObject("the string table does not end the file")

        def string(at):
            if not 4 <= at < strings_size:
                raise BadObject("a name outside the string table")
            start = strings_at + at
            return data[start:data.index(b"\0", start)].decode("utf-8", "surrogateescape")

        self.sections = [None]
        for i in range(count):
            raw_name, _, _, size, raw, relocs, _, reloc_count, _, flags = struct.unpack_from("<8sIIIIIIHHI", data, headers + i * 40)
            s = Section()
            s.number = i + 1
            text = raw_name.rstrip(b"\0").decode("utf-8", "surrogateescape")
            if text.startswith("//"):
                at = 0
                for c in text[2:]:
                    at = at * 64 + "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".index(c)
                text = string(at)
            elif text.startswith("/"):
                text = string(int(text[1:]))
            s.name = text
            s.flags = flags & ~0x00F00000 & ~RELOC_OVERFLOW
            s.align = 1 << (((flags >> 20) & 15) - 1) if flags & 0x00F00000 else 0
            s.size = size
            s.data = b"" if flags & UNINIT or not raw else data[raw:raw + size]
            if not flags & UNINIT and len(s.data) != size:
                raise BadObject("the bytes of section %s are not in the file" % text)
            if flags & RELOC_OVERFLOW:
                if reloc_count != 0xFFFF:
                    raise BadObject("a relocation count that overflows without saying 65535")
                total, = struct.unpack_from("<I", data, relocs)
                relocs, reloc_count = relocs + 10, total - 1
            if relocs + 10 * reloc_count > symbols_at and reloc_count:
                raise BadObject("relocations outside the file")
            s.relocs = [struct.unpack_from("<IIH", data, relocs + k * 10) for k in range(reloc_count)]
            s.selection = 0
            s.partner = None
            s.leader = None
            s.identity = None
            s.has_definition = False
            s.symbols = []
            self.sections.append(s)

        self.symbols = {}
        self.source = None
        i = 0
        while i < symbol_count:
            at = symbols_at + i * record
            y = Symbol()
            if data[at:at + 4] == b"\0\0\0\0":
                y.name = string(struct.unpack_from("<I", data, at + 4)[0])
            else:
                y.name = data[at:at + 8].rstrip(b"\0").decode("utf-8", "surrogateescape")
            y.value, y.section, y.type, y.cls, aux = struct.unpack_from("<IiHBB" if self.bigobj else "<IHHBB", data, at + 8)
            if not self.bigobj and y.section >= 0xFFFE:
                y.section -= 0x10000   # (-1 and -2: absolute, debug)
            y.aux = data[at + record:at + record * (1 + aux)]
            y.index = i
            y.is_section = False
            if y.section > count:
                raise BadObject("%s is in a section that does not exist" % y.name)
            if y.section > 0:
                s = self.sections[y.section]
                if y.cls == 3 and aux == 1 and y.value == 0 and y.name == s.name and not s.has_definition:
                    y.is_section = s.has_definition = True
                    length, relocs, _, s.checksum, low, s.selection = struct.unpack_from("<IHHIHB", y.aux, 0)
                    s.partner = low | (struct.unpack_from("<H", y.aux, 16)[0] << 16 if self.bigobj else 0)
                    if length != s.size or relocs != min(len(s.relocs), 0xFFFF):
                        raise BadObject("the symbol of section %s has another size or count than the section" % s.name)
                else:
                    if s.leader is None:
                        s.leader = y.name
                    s.symbols.append(y)
            if y.cls == 103:
                self.source = y.aux.rstrip(b"\0").decode("utf-8", "surrogateescape")
            self.symbols[i] = y
            i += 1 + aux
        for s in self.sections[1:]:
            if not s.has_definition:
                raise BadObject("section %d (%s) has no symbol" % (s.number, s.name))
            for at, symbol, kind in s.relocs:
                if at + RELOC_SIZES.get(kind, 4) > s.size:
                    raise BadObject("a relocation outside section %s" % s.name)
                if symbol not in self.symbols:
                    raise BadObject("a relocation of %s refers to no symbol" % s.name)
        for s in self.sections[1:]:
            self.identify(s, 0)

    def identify(self, s, depth):
        """What a section is called in both objects: its name, and what it is kept or dropped with."""
        if s.identity is None:
            if s.selection == 5:
                if depth > 8 or not 0 < s.partner < len(self.sections):
                    raise BadObject("section %s goes with a section that does not exist" % s.name)
                s.identity = "%s with (%s)" % (s.name, self.identify(self.sections[s.partner], depth + 1))
            elif s.selection:
                s.identity = "%s of %s" % (s.name, s.leader)
            else:
                s.identity = s.name
        return s.identity


def handler_tables(obj):
    """{function: what its exception tables say, without addresses of code}."""
    functions = collections.defaultdict(list)
    for y in obj.symbols.values():
        if y.section > 0 and y.type == 0x20 and obj.sections[y.section].flags & CODE and not CODE_FUNCTIONS.match(y.name):
            functions[y.section].append((y.value, y.name))
    for found in functions.values():
        found.sort()
    relocs = {}

    def address(s, at):
        """(section number, offset) an image-relative field refers to, or None when it is not relocated."""
        if s.number not in relocs:
            relocs[s.number] = {r[0]: r for r in s.relocs}
        found = relocs[s.number].get(at)
        if not found:
            return None
        y = obj.symbols[found[1]]
        return y.section, y.value + struct.unpack_from("<I", s.data, at)[0], y

    def name_of(where):
        if where is None:
            return None
        section, value, y = where
        if section > 0:
            named = [z for z in obj.sections[section].symbols if z.value == value]
            return named[0].name if named else (obj.sections[section].identity, "unnamed")
        return y.name

    def words(where, count):
        return struct.unpack_from("<%di" % count, obj.sections[where[0]].data, where[1])

    tables = {}
    for s in obj.sections[1:]:
        if s.name != ".pdata":
            continue
        for entry in range(0, s.size, 12):
            begin, info = address(s, entry), address(s, entry + 8)
            xdata, at = obj.sections[info[0]], info[1]
            if not xdata.data[at] >> 3 & 3:
                continue
            handler_at = at + 4 + 2 * ((xdata.data[at + 2] + 1) & ~1)
            name = [n for value, n in functions[begin[0]] if value <= begin[1]][-1]
            if name in tables:
                continue   # (a funclet's, which shares its function's)
            handler = name_of(address(xdata, handler_at))
            if handler == "__CxxFrameHandler3":
                table = address(xdata, handler_at + 4)
                _, states, _, tries, _, ips, _, _, _, flags = words(table, 10)
                section = obj.sections[table[0]]
                unwind, blocks, places = (address(section, table[1] + k) for k in (8, 16, 24))
                around = [(words((unwind[0], unwind[1] + 8 * k), 1)[0], address(obj.sections[unwind[0]], unwind[1] + 8 * k + 4) is not None) for k in range(states)]
                caught = []
                for k in range(tries):
                    row = (blocks[0], blocks[1] + 20 * k)
                    low, high, catch_high, count = words(row, 4)
                    handlers = address(obj.sections[row[0]], row[1] + 16)
                    each = []
                    for n in range(count):
                        one = (handlers[0], handlers[1] + 20 * n)
                        adjectives, _, thing = words(one, 3)
                        each.append((adjectives, name_of(address(obj.sections[one[0]], one[1] + 4)), thing != 0))
                    caught.append((low, high, catch_high, each))
                used = sorted({words((places[0], places[1] + 8 * k + 4), 1)[0] for k in range(ips)})
                tables[name] = (handler, flags, around, caught, used)
            elif handler == "__C_specific_handler":
                count, = struct.unpack_from("<I", xdata.data, handler_at + 4)
                scopes = set()
                for k in range(count):
                    row = handler_at + 8 + 16 * k
                    action = struct.unpack_from("<I", xdata.data, row + 8)[0] if address(xdata, row + 8) is None else name_of(address(xdata, row + 8))
                    finally_block = address(xdata, row + 12) is None
                    scopes.add("finally" if finally_block else str(action))
                tables[name] = (handler, sorted(scopes))
            else:
                tables[name] = (handler,)
    return tables


def follows_from_code(s):
    """Sections whose being there, or whose contents, the code decides."""
    if s.name == ".drectve" and not s.size:
        return True   # (LLVM makes an empty one for an empty list of linker options)
    if s.name.startswith(".debug$") or s.name in (".llvm_addrsig", ".pdata", ".llvm.call-graph-profile"):
        return True
    if s.name == ".xdata" and s.selection in (0, 5) and all(CODE_LABELS.match(y.name) for y in s.symbols):
        return True
    return bool(s.selection == 2 and s.leader and s.leader.startswith(CONSTANT_NAMES))


def code_constants(s):
    """A section LLVM makes for the jump tables of a function in a COMDAT."""
    return s.name == ".rdata" and s.selection == 5 and not s.symbols


def symbol_name(name):
    """The default of a weak symbol has the name of some other symbol of the object at its end."""
    return re.sub(r"^(\.weak\..*\.default)(\..*)?$", r"\1", name, flags=re.S)


def in_any_order(table):
    """A function's C++ exception table without the numbers of its states: states that end in the same one may be
    numbered in any order. A state is what is done when it ends, whether calls are in it, the try blocks it is
    in or is a handler of, and the states inside it."""
    if not table or table[0] != "__CxxFrameHandler3":
        return table
    handler, flags, around, caught, used = table
    inside = collections.defaultdict(list)
    for state, (outer, _) in enumerate(around):
        inside[outer].append(state)

    def tree(state):
        blocks = sorted(("in" if low <= state <= high else "handler of", repr(each))
                        for low, high, catch_high, each in caught if low <= state <= catch_high)
        return (state >= 0 and around[state][1], state in used, blocks, sorted(tree(x) for x in inside[state]))
    sys.setrecursionlimit(100000)
    return handler, flags, tree(-1)


class Comparison:
    def __init__(self, ours, theirs, stubs, optional=(), from_code=(), text=None):
        self.text = text
        self.from_code = from_code
        self.optional = optional
        self.ours, self.theirs, self.stubs = ours, theirs, stubs
        self.differences = []
        self.shift = {}       # by identity: how much later LLVM's variables start (what code reads is before them)
        self.loose = set()    # sections whose variables are at other distances from each other
        self.data_sections = 0
        self.run()

    def differ(self, text, *args):
        self.differences.append(text % args if args else text)

    def run(self):
        ours, theirs = self.by_identity(self.ours), self.by_identity(self.theirs)
        if self.ours.source and self.ours.source != self.theirs.source:   # (a module may not say)
            self.differ("source file: %r, LLVM %r", self.ours.source, self.theirs.source)
        pairs = []
        for identity in sorted(set(ours) | set(theirs)):
            a, b = ours.get(identity, []), theirs.get(identity, [])
            if len(a) != len(b):
                extra = b[len(a):]
                if not a and all(code_constants(s) for s in b) or (not a and self.only_code_constants(b, self.theirs)):
                    continue
                if not b and all(s.flags & CODE and s.symbols and all(COROUTINE_PARTS.match(y.name) for y in s.symbols) for s in a):
                    continue
                if not b and (all(s.leader in self.optional for s in a) or self.only_code_constants(a, self.ours)):
                    continue
                self.differ("section %s: %d, LLVM %d%s", identity, len(a), len(b),
                            " (%d bytes)" % sum(s.size for s in extra) if extra else "")
            pairs += zip(a, b)
        for a, b in pairs:
            self.find_shift(a, b)
        for a, b in pairs:
            self.compare_section(a, b)
        self.compare_symbols()

    @staticmethod
    def only_code_constants(sections, obj):
        """The main .rdata, when one object has it for what code reads and the module has no variable for it."""
        return all(s.name == ".rdata" and not s.selection and not s.symbols for s in sections) and not any(
            obj.symbols[r[1]].is_section and obj.symbols[r[1]].section in [s.number for s in sections]
            for t in obj.sections[1:] if not t.flags & CODE and t not in sections for r in t.relocs)

    @staticmethod
    def by_identity(obj):
        table = collections.defaultdict(list)
        for s in obj.sections[1:]:
            if not follows_from_code(s):
                table[s.identity].append(s)
        return table

    def find_shift(self, a, b):
        self.shift[a.identity] = 0
        if a.name not in (".rdata", ".xdata") or a.selection or a.size == b.size:
            return
        delta = b.size - a.size
        places = {y.name: y.value for y in b.symbols}
        if delta % 4 == 0 and all(places.get(y.name) == y.value + delta for y in a.symbols):
            keep = min(a.size, b.size)
            if self.bytes_without_addends(a)[a.size - keep:] == self.bytes_without_addends(b)[b.size - keep:]:
                self.shift[a.identity] = delta
                return
        self.loose.add(a.identity)

    @staticmethod
    def bytes_without_addends(s):
        data = bytearray(s.data)
        for at, _, kind in s.relocs:
            size = RELOC_SIZES.get(kind, 4)
            data[at:at + size] = bytes(size)
        return bytes(data)

    def target(self, obj, s, reloc):
        """What a relocation refers to, in words that are the same for both objects."""
        at, index, kind = reloc
        size = RELOC_SIZES.get(kind, 4)
        addend = int.from_bytes(s.data[at:at + size], "little", signed=True)
        y = obj.symbols[index]
        name = symbol_name(y.name)
        if NOOP_COROUTINE.match(name):
            name = name.removeprefix(".L")
        if y.is_section:
            t = obj.sections[y.section]
            name = "(%s)" % t.identity
            if t.flags & CODE:
                addend = 0   # (a block's address: where it is depends on the code)
            elif t.identity in self.loose:
                # The bytes there say what it is.
                name += repr(self.bytes_without_addends(t)[addend:addend + 16].split(b"\0")[0])
                addend = 0
            elif obj is self.theirs:
                addend -= self.shift.get(t.identity, 0)
        return RELOC_NAMES.get(kind, str(kind)), name, addend

    def compare_section(self, a, b):
        what = a.identity
        if a.flags != b.flags:
            self.differ("section %s: flags %08x, LLVM %08x", what, a.flags, b.flags)
            return
        if a.align != b.align and what not in self.loose and not self.shift[what]:
            self.differ("section %s: aligned to %d, LLVM %d", what, a.align, b.align)
        if a.selection != b.selection:
            self.differ("section %s: %s, LLVM %s", what, SELECTIONS.get(a.selection), SELECTIONS.get(b.selection))
        if a.flags & CODE:
            return
        self.data_sections += 1
        if a.name == ".drectve":
            if a.data != b.data:
                self.differ("directives: %r, LLVM %r", a.data.decode("utf-8", "replace"), b.data.decode("utf-8", "replace"))
            return
        if what in self.loose:
            self.compare_loose(a, b)
            return
        shift = self.shift[what]
        if a.size + shift != b.size:
            self.differ("section %s: %d bytes, LLVM %d", what, a.size, b.size - shift)
            return
        # (Both may have tables of their code before the first variable.)
        first = min((y.value for y in a.symbols), default=0) if shift else 0
        ra = [(r[0],) + self.target(self.ours, a, r) for r in a.relocs if r[0] >= first]
        rb = [(r[0] - shift,) + self.target(self.theirs, b, r) for r in b.relocs if r[0] - shift >= first]
        if ra != rb:
            for x in range(max(len(ra), len(rb))):
                left, right = ra[x] if x < len(ra) else None, rb[x] if x < len(rb) else None
                if left != right:
                    self.differ("section %s: relocation %r, LLVM %r", what, left, right)
                    break
        # (What both have: from `skip` in ours, from `skip + shift` in LLVM's.)
        skip = max(-shift, 0)
        da, db = bytearray(self.bytes_without_addends(a)[skip:]), bytearray(self.bytes_without_addends(b)[skip + shift:])
        places = sorted({y.value for y in a.symbols} | {a.size}) if self.from_code else []
        for y in a.symbols:
            if y.name in self.from_code and y.value >= skip:
                end = next(p for p in places if p > y.value or p == a.size)
                da[y.value - skip:end - skip] = db[y.value - skip:end - skip] = bytes(end - y.value)
        if da != db:
            at = next(i for i in range(len(da)) if da[i] != db[i])
            self.differ("section %s: byte %d is %02x, LLVM %02x", what, at + skip, da[at], db[at])
        elif a.data == b.data and a.checksum != b.checksum:
            self.differ("section %s: checksum %08x, LLVM %08x", what, a.checksum, b.checksum)

    def compare_loose(self, a, b):
        """Variable by variable: other things stand between them. (Those without a name are compared
        where something refers to them.)"""
        def pieces(obj, s):
            data = self.bytes_without_addends(s)
            places = sorted({y.value for y in s.symbols} | {len(data)})
            found = {}
            for y in s.symbols:
                end = next(p for p in places if p > y.value or p == len(data))
                relocs = [(r[0] - y.value,) + self.target(obj, s, r) for r in s.relocs if y.value <= r[0] < end]
                found[y.name] = (data[y.value:end], relocs)
            return found
        ours, theirs = pieces(self.ours, a), pieces(self.theirs, b)
        for name in sorted(set(ours) & set(theirs)):
            (da, ra), (db, rb) = ours[name], theirs[name]
            size = min(len(da), len(db))   # (what follows a variable may be one without a name)
            common = min(len(ra), len(rb))
            if ra[:common] != rb[:common] or (not common and da[:min(size, 8)] != db[:min(size, 8)]):
                self.differ("section %s: the contents of %s", a.identity, name)

    def from_library(self, name):
        """A function the module does not name: code calls it for an instruction or an intrinsic."""
        return self.text is not None and not re.search(r'@"?(\\01)?%s(?![\w.$-])' % re.escape(name), self.text)

    def compare_symbols(self):
        ours, theirs = self.symbol_table(self.ours, None), self.symbol_table(self.theirs, self.shift)
        for name in sorted(set(ours) | set(theirs)):
            a, b = ours.get(name), theirs.get(name)
            if a == b or NOOP_COROUTINE.match(name):
                continue
            if a and b and COROUTINE_PARTS.match(name) and [x[1:] for x in a] == [x[1:] for x in b]:
                continue
            if not a and self.stubs and (CODE_FUNCTIONS.match(name) or all(x[0] == "undefined" for x in b)):
                continue
            if not b and name in self.optional:
                continue
            undefined = all(x[0] == "undefined" for x in (a or []) + (b or []))
            if undefined and (not a or not b) and self.from_library(name):
                continue
            if undefined and not b and name == "memcmp":   # (LLVM writes a short one in place, and ours is a call)
                continue
            if not a and FUNCLET_NAMES.match(name):
                continue
            self.differ("symbol %s: %s, LLVM %s", name, a or "none", b or "none")

    def symbol_table(self, obj, shift):
        table = collections.defaultdict(list)
        for y in obj.symbols.values():
            if y.is_section or y.cls == 103 or CODE_LABELS.match(y.name):
                continue
            name = symbol_name(y.name)
            if y.cls == 105:
                tag, search = struct.unpack_from("<II", y.aux, 0)
                table[name].append(("weak", symbol_name(obj.symbols[tag].name), search, y.type))
            elif y.section == 0:
                table[name].append(("undefined",) if not y.value else ("common", y.value, y.type, y.cls))
            elif y.section < 0:
                table[name].append(("absolute", y.value, y.type, y.cls))
            else:
                s = obj.sections[y.section]
                if follows_from_code(s) and s.leader and s.leader.startswith(CONSTANT_NAMES):
                    continue
                value = None if s.flags & CODE or s.identity in self.loose else y.value - (shift or {}).get(s.identity, 0)
                table[name].append(("in " + s.identity, value, y.type, y.cls))
        for found in table.values():
            found.sort(key=repr)
        return dict(table)


def compare(ours, theirs, stubs=False, optional=(), from_code=(), text=None):
    """(differences, number of data sections compared) of two objects, given as bytes. `optional`:
    functions that only ours may have; `from_code`: variables whose bytes depend on where code is;
    `text`: the module."""
    a, b = Object(ours), Object(theirs)
    result = Comparison(a, b, stubs, optional, from_code, text)
    if not stubs:
        x, y = handler_tables(a), handler_tables(b)
        for name in sorted(set(x) | set(y)):
            if x.get(name) != y.get(name) and in_any_order(x.get(name)) != in_any_order(y.get(name)):
                result.differ("exceptions of %s: %r, LLVM %r", name, x.get(name), y.get(name))
    return result.differences, result.data_sections


# ---- modules ------------------------------------------------------------------------------------


def llvm_object(clang, module, work, flags=()):
    """The path of LLVM's object for `module`, made unless it is there. None when LLVM refuses it."""
    with open(module, "rb") as f:
        text = f.read()
    written = text
    if b"presplitcoroutine" in text:
        # (CoroCleanup simplifies the parts of a coroutine even at -O0, which our backend does not: it takes out a
        # cleanup that has nothing left to do in the part, with its state, and joins branches that have lines of their own.)
        text = re.sub(rb"(\) )(?:(?:noinline|optnone) )*presplitcoroutine", rb"\1noinline optnone presplitcoroutine", text)
    name = hashlib.sha256(text).hexdigest()[:24] + "".join(flags)
    # (The passes of -O0 inline what is always inlined, and its exception states with it, which our backend
    # does not. They also split coroutines, so a module that has one needs them.)
    passes = [] if b"@llvm.coro." in text else ["-Xclang", "-disable-llvm-passes"]
    path = os.path.join(work, "llvm", name + ".obj")
    failed = path + ".failed"
    if os.path.exists(path):
        return path, None
    if not os.path.exists(failed):
        temporary = "%s.%d.tmp" % (path, os.getpid())
        source = module
        if text != written:
            source = temporary + ".ll"
            with open(source, "wb") as f:
                f.write(text)
        # (Some modules use instructions beyond the baseline without saying so.)
        for extra in ([], ["-march=x86-64-v3"]):
            done = subprocess.run([clang, "--target=x86_64-pc-windows-msvc", "-c", "-O0", *passes, "-w", *flags, *extra, "-x", "ir", source, "-o", temporary],
                                  capture_output=True, text=True, errors="replace")
            if done.returncode == 0:
                os.replace(temporary, path)
                return path, None
        with open(failed, "w", encoding="utf-8") as f:
            f.write(done.stderr)
    with open(failed, encoding="utf-8") as f:
        lines = [line for line in f.read().splitlines() if "error" in line]
    return None, lines[0] if lines else "clang failed"


def distances_in_code(text):
    """The variables of a module that hold how far one block is from another."""
    return {m.group(1).strip('"') for m in re.finditer(r'^@("[^"]*"|[^\s]+) = [^\n]*sub \((?:i64|i32) ptrtoint \(ptr blockaddress', text, re.M)}


def always_inlined(text):
    """The functions of a module LLVM drops after putting them where they are called: ours may keep them."""
    if "alwaysinline" not in text:
        return ()
    groups = {m.group(1) for m in re.finditer(r"^attributes #(\d+) = \{[^\n]*\balwaysinline\b", text, re.M)}
    names = set()
    for m in re.finditer(r'^define (?:internal|private|linkonce|linkonce_odr) [^\n]*?@("[^"]*"|[^\s(]+)\(([^\n]*)$', text, re.M):
        if re.search(r"\balwaysinline\b", m.group(2)) or groups & set(re.findall(r"#(\d+)", m.group(2))):
            names |= {m.group(1).strip('"'), ".L" + m.group(1).strip('"')}
    return names


def compare_modules(modules, backend, clang, work, command="object-stubs", jobs=2, stubs=True, clang_flags=()):
    """A list of (module, status, differences); status: same, differs, not written, not compiled. `clang_flags`: more for LLVM's side."""
    os.makedirs(os.path.join(work, "llvm"), exist_ok=True)
    os.makedirs(os.path.join(work, "ours"), exist_ok=True)

    def ours_path(index):
        return os.path.join(work, "ours", "%d.obj" % index)

    def make_ours(start):
        messages = {}
        chunk = list(range(start, min(start + 50, len(modules))))
        arguments = []
        for i in chunk:
            if os.path.exists(ours_path(i)):
                os.remove(ours_path(i))
            arguments += [modules[i], "-o", ours_path(i)]
        done = subprocess.run([backend, *command.split()] + arguments, capture_output=True, text=True, errors="replace")
        for i in chunk:
            if not os.path.exists(ours_path(i)):
                messages[i] = next((line[len(modules[i]) + 1:].strip() for line in done.stderr.splitlines() if line.startswith(modules[i] + ":")),
                                   "exit status %d" % done.returncode)
        return messages

    results = []
    with concurrent.futures.ThreadPoolExecutor(jobs) as pool:
        theirs = pool.map(lambda m: llvm_object(clang, m, work, clang_flags), modules)
        failures = {}
        for messages in pool.map(make_ours, range(0, len(modules), 50)):
            failures.update(messages)
        for i, (path, message) in enumerate(theirs):
            if not path:
                results.append((modules[i], "not compiled by LLVM", [message]))
            elif i in failures:
                results.append((modules[i], "not written", [failures[i]]))
            else:
                with open(modules[i], encoding="utf-8", errors="surrogateescape") as f:
                    text = f.read()
                with open(ours_path(i), "rb") as a, open(path, "rb") as b:
                    try:
                        differences, _ = compare(a.read(), b.read(), stubs, always_inlined(text), distances_in_code(text),
                                                 text)
                    except BadObject as error:
                        differences = [str(error)]
                results.append((modules[i], "differs" if differences else "same", differences))
    return results


def report(results, shown=6, listed=40):
    """Prints the modules that are not the same, then the counts. True when all are."""
    counts = collections.Counter(status for _, status, _ in results)
    bad = [r for r in results if r[1] != "same"]
    for module, status, differences in bad[:listed]:
        print("%s: %s" % (module, status))
        for text in differences[:shown]:
            print("    " + text)
        if len(differences) > shown:
            print("    ... and %d more" % (len(differences) - shown))
    if len(bad) > listed:
        print("... and %d more modules" % (len(bad) - listed))
    print("%d modules: %s" % (len(results), ", ".join("%d %s" % (n, status) for status, n in sorted(counts.items()))))
    return not bad


def expand(arguments):
    paths = []
    for a in arguments:
        if a.startswith("@"):
            with open(a[1:], encoding="utf-8") as f:
                paths += [line for line in f.read().splitlines() if line]
        else:
            paths.append(a)
    return paths


def main():
    parser = argparse.ArgumentParser(usage=__doc__, add_help=True)
    parser.add_argument("files", nargs="+")
    parser.add_argument("--backend")
    parser.add_argument("--clang")
    parser.add_argument("--work", default="compare-objects")
    parser.add_argument("--command", default="object-stubs")
    parser.add_argument("--stubs", action="store_true")
    parser.add_argument("-j", type=int, default=2)
    parser.add_argument("--list", action="store_true")
    parser.add_argument("-v", action="store_true")
    args = parser.parse_args()
    files = expand(args.files)
    shown = 10 ** 9 if args.v else 6
    if args.backend:
        if not args.clang:
            parser.error("--backend needs --clang")
        results = compare_modules(files, args.backend, args.clang, args.work, args.command, args.j,
                                  args.stubs or args.command == "object-stubs")
        return 0 if report(results, shown, 10 ** 9 if args.list else 40) else 1
    if len(files) != 2:
        parser.error("two objects, or --backend with modules")
    try:
        with open(files[0], "rb") as a, open(files[1], "rb") as b:
            differences, sections = compare(a.read(), b.read(), args.stubs)
    except (OSError, BadObject) as error:
        print("compare_objects.py: %s" % error, file=sys.stderr)
        return 2
    for text in differences[:shown]:
        print(text)
    if len(differences) > shown:
        print("... and %d more" % (len(differences) - shown))
    print("%d differences, %d data sections compared" % (len(differences), sections))
    return 1 if differences else 0


if __name__ == "__main__":
    sys.exit(main())
