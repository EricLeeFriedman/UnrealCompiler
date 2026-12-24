#!/usr/bin/env python3
r"""Splits one LLVM IR module into two that link in its place (docs/backend-bisect.md).

    python3 tools/backend/split_module.py module.ll --list
    python3 tools/backend/split_module.py module.ll --functions f,g --rest rest.ll --chosen chosen.ll
    python3 tools/backend/split_module.py module.ll --half 1 --rest rest.ll --chosen chosen.ll

The chosen functions go to one module and everything else stays in the other: the data, the
functions not chosen, the start-up initializers. Each module declares what the other defines, so
the two objects made from them link where the whole module's object did. That lets two backends
share one module: the bisector (bisect_backends.py) narrows a failure to a function this way, and the
mixed-object tests give half of a program's functions to each backend.

The text of every function is kept byte for byte, apart from the names below, so a backend is
handed what it would have been handed in the whole module. This is text work on the lines of the
module, as LLVM and our frontend print them: no LLVM tool is needed.

What changes:
  * A local symbol (internal or private) that one module defines and the other uses becomes
    external, under its name with ".ucs<tag>" added. The tag is unique to the module, so split
    modules of one program do not clash.
  * A `linkonce` or `linkonce_odr` symbol that the other module uses becomes `weak` or
    `weak_odr`: an optimizer may drop the first kind from a module that does not use it.
  * Numbered symbols (@0, @1) get names, as a module may not skip numbers.
  * In the chosen module, a local function that sat in another symbol's COMDAT leaves it.

Functions that cannot move stay with the rest, and `--list` says why:
  * `available_externally` functions (no code is made for them here).
  * A function that shares its COMDAT group with another symbol, unless it is local.
  * A function another symbol is an alias of, or that `blockaddress` names from outside it, or
    that llvm.used lists.
  * A function that names a variable which has an alias, or that alias: in a module of its own it
    would see two unrelated external variables, which a compiler may take to be different.
  * An SEH filter that reads its function's frame (llvm.localrecover), and that function.
"""
import argparse
import hashlib
import random
import re
import sys

LINKAGES = ("private", "internal", "available_externally", "linkonce", "weak", "common", "appending", "extern_weak",
            "linkonce_odr", "weak_odr", "external")
LOCAL = ("private", "internal")
# What may stand between a global's "=" and its "global", "constant" or "alias".
GLOBAL_WORD = re.compile(r"\s*([a-z_]+(?:\([^)]*\))?)")
NAME = r'"[^"]*"|[-a-zA-Z$._0-9]+'
SYMBOL = re.compile("@(?:" + NAME + ")")
STRINGS = re.compile(r'([@$%])"[^"]*"|"[^"]*"|;.*')
COMDAT = re.compile(r"\bcomdat\b(?:\s*\(\s*\$(" + NAME + r")\s*\))?")
# What ends the part of a function's header a declaration may keep.
HEADER_END = re.compile(r'\s(?:section|partition|comdat|align|gc|prefix|prologue|personality)\b|\s!|\{\s*$')
BRACKETS = {"[": "]", "{": "}", "<": ">", "(": ")"}


def blank_strings(line):
    """The line with its string constants, attribute strings and comments turned to spaces: names
    in quotes stay. Nothing moves, so a place in the result is the same place in the line."""
    return STRINGS.sub(lambda m: m.group(0) if m.group(1) else " " * len(m.group(0)), line)


def unquoted(name):
    return name[1:-1] if name.startswith('"') else name


def closing(text, at):
    """The index after the bracket that closes the one at `at`."""
    depth = 0
    i = at
    while i < len(text):
        c = text[i]
        if c == '"':
            i = text.index('"', i + 1)
        elif c in "[{<(":
            depth += 1
        elif c in "]}>)":
            depth -= 1
            if depth == 0:
                return i + 1
        i += 1
    raise ValueError("no closing bracket: " + text[at:at + 60])


def type_end(text, at):
    """The index after the type that starts at `at` (blanks before it are passed over)."""
    while text[at] == " ":
        at += 1
    if text[at] in "[{<":
        i = closing(text, at)
    else:
        i = re.compile(r'%"[^"]*"|[%\w.$-]+(?:\("[^"]*"[^)]*\))?').match(text, at).end()
    while True:
        m = re.compile(r"\s*(addrspace\(\d+\)|\*)").match(text, i)
        if m:
            i = m.end()
        elif text[i:i + 2] == " (":  # a function type
            i = closing(text, i + 1)
        else:
            return i


class Symbol:
    """A function, variable or alias the module defines or declares."""

    def __init__(self, name, kind, first, last):
        self.name = name          # as written after '@', quotes and all
        self.kind = kind          # "define", "declare", "global", "alias"
        self.first = first        # its lines: [first, last)
        self.last = last
        self.linkage = "external"
        self.defined = kind != "declare"
        self.comdat = None        # the name of its COMDAT group, unquoted
        self.pinned = ""          # for a function: why it cannot move

    @property
    def local(self):
        return self.linkage in LOCAL

    @property
    def plain(self):
        return unquoted(self.name)


class Module:
    def __init__(self, text):
        self.text = text
        self.lines = text.split("\n")
        self.blank = [blank_strings(line) for line in self.lines]
        self.symbols = {}         # name as written -> Symbol
        self.order = []
        self.owner = [None] * len(self.lines)  # for a line of a symbol, that symbol
        self._read()
        self._pin()

    def _add(self, symbol):
        # (A declaration and a definition of one name: the definition is the one to know.)
        if symbol.name not in self.symbols or symbol.defined:
            self.symbols[symbol.name] = symbol
        self.order.append(symbol)
        for i in range(symbol.first, symbol.last):
            self.owner[i] = symbol

    def _read(self):
        lines, blank = self.lines, self.blank
        i = 0
        while i < len(lines):
            line = blank[i]
            if line.startswith(("define ", "declare ")):
                kind = line.split(" ", 1)[0]
                name = SYMBOL.search(line)
                if name is None:
                    raise ValueError("no function name: " + lines[i][:120])
                last = i + 1
                if kind == "define":
                    if not line.rstrip().endswith("{"):
                        raise ValueError("a function header on more than one line: " + lines[i][:120])
                    while lines[last].rstrip() != "}":
                        last += 1
                    last += 1
                symbol = Symbol(name.group(0)[1:], kind, i, last)
                words = line[:name.start()].split()
                if len(words) > 1 and words[1] in LINKAGES:
                    symbol.linkage = words[1]
                if kind == "define":
                    m = COMDAT.search(line, closing(line, name.end()))
                    if m:
                        symbol.comdat = unquoted(m.group(1)) if m.group(1) else symbol.plain
                self._add(symbol)
                i = last
                continue
            m = re.match("@(" + NAME + r")\s*=", line)
            if m:
                at = m.end()
                words = []
                while True:
                    w = GLOBAL_WORD.match(line, at)
                    if w is None:
                        raise ValueError("not a global: " + lines[i][:120])
                    at = w.end()
                    if w.group(1) in ("global", "constant", "alias", "ifunc"):
                        break
                    words.append(w.group(1))
                symbol = Symbol(m.group(1), "alias" if w.group(1) in ("alias", "ifunc") else "global", i, i + 1)
                symbol.words = words
                symbol.keyword = w.group(1)
                symbol.type_at = at
                symbol.type_end = type_end(line, at)
                if words and words[0] in LINKAGES:
                    symbol.linkage = words[0]
                rest = line[symbol.type_end:].strip()
                symbol.defined = symbol.kind == "alias" or (rest != "" and not rest.startswith(",")) and symbol.linkage != "extern_weak"
                c = COMDAT.search(line, symbol.type_end)
                if c:
                    symbol.comdat = unquoted(c.group(1)) if c.group(1) else symbol.plain
                self._add(symbol)
            i += 1

    def _pin(self):
        groups = {}
        for s in self.order:
            if s.comdat is not None:
                groups.setdefault(s.comdat, []).append(s)
        for s in self.order:
            if s.kind != "define":
                continue
            if s.linkage == "available_externally":
                s.pinned = "available_externally"
            elif s.comdat is not None and len(groups[s.comdat]) > 1 and not (s.local and s.comdat != s.plain):
                s.pinned = "shares its COMDAT group"
        for i, line in enumerate(self.blank):
            owner = self.owner[i]
            if owner is not None and owner.kind == "alias":
                for m in SYMBOL.finditer(line, owner.type_end):
                    self._pin_function(m.group(0)[1:], "another symbol is an alias of it", None)
            elif owner is not None and owner.kind == "global" and owner.plain in ("llvm.used", "llvm.compiler.used"):
                for m in SYMBOL.finditer(line, owner.type_end):
                    self._pin_function(m.group(0)[1:], "llvm.used lists it", None)
            if "@llvm.localrecover" in line and owner is not None and owner.kind == "define":
                # (A filter reads its function's frame: the two are compiled together.)
                self._pin_function(owner.name, "llvm.localrecover reads another function's frame", None)
                for m in re.finditer(r"@llvm\.localrecover\s*\(\s*ptr\s+@(" + NAME + ")", line):
                    self._pin_function(m.group(1), "llvm.localrecover reads its frame", None)
            if "blockaddress" in line:
                for m in re.finditer(r"blockaddress\s*\(\s*@(" + NAME + ")", line):
                    self._pin_function(m.group(1), "blockaddress names it from outside", owner)
        aliased = self._aliased_variables()
        for i, line in enumerate(self.blank):
            owner = self.owner[i]
            if aliased and owner is not None and owner.kind == "define" and any(m.group(0)[1:] in aliased for m in SYMBOL.finditer(line)):
                self._pin_function(owner.name, "it names a variable that has an alias", None)

    def _aliased_variables(self):
        """The names (as written) of the aliases of variables and of the variables they are of."""
        names = set()
        for a in self.order:
            if a.kind != "alias":
                continue
            targets = [m.group(0)[1:] for m in SYMBOL.finditer(self.blank[a.first], a.type_end)]
            variables = [t for t in targets if t in self.symbols and self.symbols[t].kind == "global"]
            if variables:
                names.update(variables)
                names.add(a.name)
        return names

    def _pin_function(self, name, why, unless_owner):
        s = self.symbols.get(name)
        if s is not None and s.kind == "define" and s is not unless_owner and not s.pinned:
            s.pinned = why

    def functions(self):
        """The functions the module defines, in order."""
        return [s for s in self.order if s.kind == "define"]

    def movable(self):
        """The names (unquoted) of the functions that can be chosen, in order."""
        return [s.plain for s in self.functions() if not s.pinned]

    def pinned(self):
        """name (unquoted) -> why it cannot be chosen."""
        return {s.plain: s.pinned for s in self.functions() if s.pinned}

    # ---- the split ------------------------------------------------------------------------------

    def split(self, chosen, tag=None):
        """(rest, chosen): the text of the two modules. `chosen` holds unquoted function names."""
        chosen = set(chosen)
        by_plain = {s.plain: s for s in self.functions()}
        for name in sorted(chosen):
            if name not in by_plain:
                raise ValueError("the module defines no function " + name)
            if by_plain[name].pinned:
                raise ValueError(name + " cannot move: " + by_plain[name].pinned)
        tag = tag or hashlib.sha1(self.text.encode("utf-8", "replace")).hexdigest()[:8]
        moved = {s for s in self.functions() if s.plain in chosen}

        # Which symbols each side names. A side is the lines it keeps whole: for the chosen module
        # the chosen functions, for the rest every other line that names symbols for the linker
        # (metadata is not one: see _metadata).
        used_by_chosen, used_by_rest = set(), set()
        for i, line in enumerate(self.blank):
            owner = self.owner[i]
            if owner in moved:
                used = used_by_chosen
            elif line.startswith("!"):
                continue
            else:
                used = used_by_rest
            for m in SYMBOL.finditer(line):
                # (Its own header and its own global line are not uses of a symbol.)
                if owner is None or m.group(0)[1:] != owner.name or (i != owner.first):
                    used.add(m.group(0)[1:])
        rename = {}
        shared = set()  # symbols one module defines and the other uses, whose definition must change for that
        for s in self.symbols.values():
            if not s.defined:
                continue
            crosses = s.name in (used_by_rest if s in moved else used_by_chosen)
            if (s.local or s.linkage.startswith("linkonce")) and crosses:
                shared.add(s)
            if (s.local and crosses) or s.plain.isdigit():
                rename[s.name] = '"%s.ucs%s"' % (s.plain, tag)

        rest, part = [], []
        for i, line in enumerate(self.lines):
            blank = self.blank[i]
            owner = self.owner[i]
            if owner is None:
                if blank.startswith("!"):
                    rest.append(self._renamed(i, rename))
                    part.append(self._metadata(i, rename, moved, shared))
                elif blank.startswith(("module asm", "uselistorder")):
                    rest.append(line)
                else:  # target, types, COMDAT groups, attributes, comments
                    rest.append(line)
                    part.append(line)
                continue
            if owner.kind == "declare":
                rest.append(line)
                part.append(line)
                continue
            first = i == owner.first
            text = self._renamed(i, rename)
            if first and owner in shared:
                text = self._made_external(text, owner)
            here, there = (part, rest) if owner in moved else (rest, part)
            if first and owner in moved and owner.comdat is not None and owner.comdat != owner.plain:
                text = self._without_comdat(text)
            here.append(text)
            if not first or (owner.local and owner not in shared) or owner.plain.startswith("llvm."):
                continue
            if not owner.defined:
                there.append(line)
            else:
                there.append(self._declaration(owner, rename))
        return "\n".join(rest), "\n".join(part)

    def _renamed(self, i, rename):
        line = self.lines[i]
        if not rename:
            return line
        out, at = [], 0
        for m in SYMBOL.finditer(self.blank[i]):
            new = rename.get(m.group(0)[1:])
            if new is not None:
                out.append(line[at:m.start() + 1] + new)
                at = m.end()
        return "".join(out) + line[at:]

    def _metadata(self, i, rename, moved, shared):
        """A metadata line for the chosen module: a local symbol that module cannot see is null."""
        line = self.lines[i]
        out, at = [], 0
        for m in SYMBOL.finditer(self.blank[i]):
            s = self.symbols.get(m.group(0)[1:])
            if s is not None and s.defined and s.local and s not in shared and s not in moved:
                out.append(line[at:m.start()] + "null")
            elif m.group(0)[1:] in rename:
                out.append(line[at:m.start() + 1] + rename[m.group(0)[1:]])
            else:
                continue
            at = m.end()
        return "".join(out) + line[at:]

    @staticmethod
    def _made_external(text, symbol):
        """The first line of a definition the other module uses: a local symbol is made external,
        and one that may be dropped when its module does not use it (linkonce) is kept (weak)."""
        if symbol.linkage.startswith("linkonce"):
            return text.replace(" linkonce", " weak", 1)
        if symbol.kind == "define":
            return re.sub(r"^define (?:private|internal) (?:dso_local )?", "define dso_local ", text, count=1)
        return re.sub(r"= (?:private|internal) (?:dso_local )?", "= dso_local ", text, count=1)

    @staticmethod
    def _without_comdat(text):
        blank = blank_strings(text)
        m = None
        for m in COMDAT.finditer(blank):
            pass
        return text[:m.start()].rstrip() + " " + text[m.end():].lstrip()

    def _declaration(self, symbol, rename):
        """A declaration, for the other module, of a symbol this one defines."""
        blank = self.blank[symbol.first]
        name = '@' + rename.get(symbol.name, symbol.name)
        if symbol.kind == "define":
            at = SYMBOL.search(blank)
            before = [w for w in blank[len("define "):at.start()].split() if w not in LINKAGES and w != "dllexport"]
            if symbol.local and "dso_local" not in before:
                before.insert(0, "dso_local")
            close = closing(blank, at.end())
            end = HEADER_END.search(blank, close)
            params = self._renamed_piece(symbol.first, at.end(), close, rename)
            tail = self._renamed_piece(symbol.first, close, end.start(), rename).rstrip()
            return "declare " + " ".join(before + [name]) + params + tail
        if symbol.kind == "alias":
            kind = blank[symbol.type_at:symbol.type_end].strip()
            paren = kind.find("(")
            if paren >= 0:
                return "declare %s %s%s" % (kind[:paren].strip(), name, kind[paren:])
            return "%s = external dso_local global %s" % (name, kind)
        words = [w for w in symbol.words if w not in LINKAGES and w != "dllexport"]
        if symbol.local and "dso_local" not in words:
            words.insert(0, "dso_local")
        align = re.search(r",\s*align\s+\d+", blank[symbol.type_end:])
        kind = self.lines[symbol.first][symbol.type_at:symbol.type_end].strip()
        return "%s = external %s%s %s%s" % (name, "".join(w + " " for w in words), symbol.keyword, kind, align.group(0) if align else "")

    def _renamed_piece(self, i, start, end, rename):
        line = self.lines[i]
        out, at = [], start
        for m in SYMBOL.finditer(self.blank[i], start, end):
            new = rename.get(m.group(0)[1:])
            if new is not None:
                out.append(line[at:m.start() + 1] + new)
                at = m.end()
        return "".join(out) + line[at:end]


def split(text, chosen, tag=None):
    """(rest, chosen): two modules that link in place of the module `text`, the second with the
    functions named in `chosen` (unquoted names) and the first with everything else."""
    return Module(text).split(chosen, tag)


def half(module, seed):
    """A random half of the module's movable functions, the same for the same seed."""
    names = module.movable()
    random.Random(seed).shuffle(names)
    return sorted(names[:(len(names) + 1) // 2])


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("module")
    parser.add_argument("--list", action="store_true", help="print the functions that can move, and those that cannot with the reason")
    parser.add_argument("--functions", help="the chosen functions, separated by commas, or @file with a name on each line")
    parser.add_argument("--half", type=int, metavar="SEED", help="choose a random half of the functions")
    parser.add_argument("--rest", help="where to write the module with everything else")
    parser.add_argument("--chosen", help="where to write the module with the chosen functions")
    parser.add_argument("--tag", help="what to add to the names of symbols made external (default: from the module's text)")
    args = parser.parse_args()
    module = Module(open(args.module, encoding="utf-8", errors="surrogateescape", newline="").read())
    if args.list:
        for name in module.movable():
            print(name)
        for name, why in module.pinned().items():
            print("%s\t(stays: %s)" % (name, why))
        return 0
    if args.half is not None:
        chosen = half(module, args.half)
    elif args.functions is not None:
        if args.functions.startswith("@"):
            chosen = [n for n in open(args.functions[1:], encoding="utf-8").read().split("\n") if n]
        else:
            chosen = [n for n in args.functions.split(",") if n]
    else:
        parser.error("one of --list, --functions and --half is needed")
    if not args.rest or not args.chosen:
        parser.error("--rest and --chosen are needed")
    rest, part = module.split(chosen, args.tag)
    for path, text in ((args.rest, rest), (args.chosen, part)):
        with open(path, "w", encoding="utf-8", errors="surrogateescape", newline="") as f:
            f.write(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
