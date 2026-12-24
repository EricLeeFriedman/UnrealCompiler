#!/usr/bin/env python3
"""Random functions in LLVM IR, through our backend and through LLVM without optimization.

    ir_fuzz.py UCC_BACKEND UCC_OBJRUN [--seeds A B] [--seconds N] [-j N] [--clang clang] [--work DIR] [--keep]

wide_fuzz.py writes C++, so what our backend reads there has the shape a frontend gives it. This writes the backend's input
itself, with what C++ seldom or never makes: integers of any width, vectors and numbers mixed freely, values that nothing
uses, constants in places where a frontend would have none, more values than there are registers. Nothing in a program is
undefined, so every compiler must agree: no nsw or nuw, amounts of shifts are below the width, no division by zero, and
the bits of a NaN are never looked at.

A program calls each function several times and prints what it returns, and at the end the memory that the functions share.
The exit status is 1 when a program did something else, or was refused.
"""

import argparse
import concurrent.futures
import os
import random
import subprocess
import sys
import time

TARGET = "--target=x86_64-pc-windows-msvc"
HEAD = """target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

@memory = global [128 x i8] c"%s", align 16
@places = global [4 x ptr] [ptr @memory, ptr getelementptr (i8, ptr @memory, i64 40), ptr getelementptr (i8, ptr @memory, i64 8), ptr getelementptr (i8, ptr @memory, i64 64)], align 16
@format = private constant [9 x i8] c"%%016llx\\0A\\00"
declare i32 @printf(ptr, ...)
declare void @exit(i32)
""" % "".join(chr(ord("a") + i % 26) for i in range(128))

PASSES = "ipfrlbudtjhwsacmkvqne"  # (docs/backend/optimizer.md)
WIDTHS = [1, 1, 2, 3, 5, 7, 8, 8, 9, 13, 16, 16, 17, 24, 25, 31, 32, 32, 32, 32, 33, 40, 45, 48, 57, 63, 64, 64, 64, 64, 65, 100, 128]
X86 = {"<16 x i8>": [("sse2.packuswb.128", "<8 x i16>", "<8 x i16>"), ("ssse3.pshuf.b.128", "<16 x i8>", "<16 x i8>"), ("sse41.pblendvb", *["<16 x i8>"] * 3)],
       "<8 x i16>": [("sse2.pmulhu.w", "<8 x i16>", "<8 x i16>"), ("sse2.packssdw.128", "<4 x i32>", "<4 x i32>"), ("sse2.psrai.w", "<8 x i16>", "i32")],
       "<4 x i32>": [("sse2.pmadd.wd", "<8 x i16>", "<8 x i16>"), ("ssse3.phadd.d.128", "<4 x i32>", "<4 x i32>"), ("sse2.pslli.d", "<4 x i32>", "i32")],
       "<4 x float>": [("sse.min.ps", "<4 x float>", "<4 x float>"), ("sse.max.ps", "<4 x float>", "<4 x float>"), ("sse.min.ss", "<4 x float>", "<4 x float>")],
       "<2 x double>": [("sse2.min.pd", "<2 x double>", "<2 x double>"), ("sse2.max.pd", "<2 x double>", "<2 x double>"), ("sse3.hadd.pd", "<2 x double>", "<2 x double>")]}
VECTORS = {"<16 x i8>": (16, "i8"), "<8 x i16>": (8, "i16"), "<4 x i32>": (4, "i32"), "<2 x i64>": (2, "i64"), "<4 x float>": (4, "float"), "<2 x double>": (2, "double")}
MASKS = {f"<{n} x i1>": n for n in (2, 4, 8, 16)}
FLOATS = {"float": 32, "double": 64}
COMPARES = ("eq", "ne", "slt", "sle", "sgt", "sge", "ult", "ule", "ugt", "uge")
FLOAT_COMPARES = ("oeq", "one", "olt", "ole", "ogt", "oge", "ord", "ueq", "une", "ult", "ule", "ugt", "uge", "uno")


def width(type):
    """The bits of an integer type; 0 for any other."""
    return int(type[1:]) if type[0] == "i" else 0


class Module:
    def __init__(self, seed):
        self.r = r = random.Random(seed)
        self.functions, self.declared = [], set()
        self.lines, self.values, self.count, self.block = [], [], 0, "entry"
        # A program has a few types, so that its values are used by each other; some programs have many.
        few = [f"i{r.choice(WIDTHS[:-3])}" for _ in range(r.randint(1, 4))] + ["i32", "i64"]
        self.types = [f"i{w}" for w in WIDTHS] if r.random() < .2 else few
        kind = r.random()
        if kind < .45:
            self.types = self.types + r.choices(list(FLOATS), k=r.randint(1, 4))
        if kind < .35:
            self.types = self.types + r.choices(list(VECTORS), k=r.randint(1, 5))

    # ---- values

    def type(self):
        return self.r.choice(self.types)

    def add(self, text, type=None):
        """An instruction and its name; one of no `type` is not used by others."""
        self.count += 1
        name = f"%v{self.count}"
        self.lines.append(f"  {name} = {text}")
        if type:
            self.values.append((name, type))
        return name

    def constant(self, type):
        r, w = self.r, width(type)
        if type in FLOATS:
            return r.choice(("0.0", "-0.0", "1.0", "-1.0", "0.5", "2.0", "3.0", "-7.25", "100.0", "65536.0", "4294967296.0", "-1048576.0"))
        if type in VECTORS:
            count, element = VECTORS[type]
            if r.random() < .2:
                return "zeroinitializer"
            if r.random() < .1:  # (the bits of a vector of another type)
                other = r.choice([t for t in VECTORS if t != type])
                return f"bitcast ({other} {'zeroinitializer' if self.is_float(other) or self.is_float(type) else self.plain(other)} to {type})"
            same = self.constant(element) if r.random() < .4 else None
            return "<" + ", ".join(f"{element} {same or self.constant(element)}" for _ in range(count)) + ">"
        top = (1 << w) - 1
        v = r.choice((0, 1, 2, 3, 7, top, top >> 1, (top >> 1) + 1, 1 << r.randrange(w), (1 << r.randrange(w)) - 1, r.getrandbits(w), r.getrandbits(w), r.randrange(300))) & top
        if w == 1:
            return "true" if v else "false"
        return str(v if v <= top >> 1 else v - top - 1)

    def plain(self, type):
        """A constant vector of numbers written as such."""
        count, element = VECTORS[type]
        return "<" + ", ".join(f"{element} {self.constant(element)}" for _ in range(count)) + ">"

    def mask(self, count, depth=2):
        """A vector of the results of compares: made by one, or out of others."""
        r, type = self.r, f"<{count} x i1>"
        have = [name for name, t in self.values if t == type]
        if have and r.random() < .5:
            return r.choice(have)
        kind = r.random()
        if depth and kind < .3:
            return self.add(f"{r.choice(('and', 'or', 'xor'))} {type} {self.mask(count, depth - 1)}, {self.mask(count, depth - 1)}", type)
        if depth and kind < .4:
            return self.add(f"xor {type} {self.mask(count, depth - 1)}, <{', '.join(['i1 true'] * count)}>", type)
        if depth and kind < .45:
            return self.add(f"select {type} {self.mask(count, depth - 1)}, {type} {self.mask(count, depth - 1)}, {type} {self.mask(count, depth - 1)}", type)
        of = r.choice([t for t in VECTORS if VECTORS[t][0] == count])
        if self.is_float(of):
            return self.add(f"fcmp {r.choice(FLOAT_COMPARES)} {of} {self.value(of, .05)}, {self.value(of, .3)}", type)
        return self.add(f"icmp {r.choice(COMPARES)} {of} {self.value(of, .05)}, {self.value(of, .3)}", type)

    def from_mask(self, type):
        """A vector chosen by, or made of, the results of compares; or a number with a bit for each."""
        r = self.r
        count, element = VECTORS[type]
        kind, mask = r.random(), self.mask(count)
        if kind < .5:
            self.add(f"select <{count} x i1> {mask}, {type} {self.value(type, .2)}, {type} {self.value(type, .3)}", type)
        elif kind < .75 and element not in FLOATS:
            self.add(f"{r.choice(('sext', 'zext'))} <{count} x i1> {mask} to {type}", type)
        elif kind < .9:
            self.add(f"bitcast <{count} x i1> {mask} to i{count}", f"i{count}")
        else:
            self.add(f"extractelement <{count} x i1> {mask}, i32 {r.randrange(count)}", "i1")

    def value(self, type, constants=.2):
        """An operand: a constant, a value there is, or one that is made for it out of another type's."""
        r = self.r
        if r.random() < constants or not any(t not in MASKS for _, t in self.values):
            return self.constant(type)
        have = [name for name, t in self.values if t == type]
        if have and r.random() < .85:
            return r.choice(have[-12:] if r.random() < .6 else have)
        name, other = r.choice([v for v in self.values if v[1] not in MASKS])
        return name if other == type else self.convert(name, other, type)

    def bits(self, name, type):
        """A floating-point value whose bits may be looked at: 1 in place of a NaN."""
        ok = self.add(f"fcmp ord {type} {name}, zeroinitializer" if type in VECTORS else f"fcmp ord {type} {name}, 0.0")
        count = VECTORS[type][0] if type in VECTORS else 0
        one = "<" + ", ".join(f"{VECTORS[type][1]} 1.0" for _ in range(count)) + ">" if count else "1.0"
        return self.add(f"select {f'<{count} x i1>' if count else 'i1'} {ok}, {type} {name}, {type} {one}", type)

    def is_float(self, type):
        return type in FLOATS or (type in VECTORS and VECTORS[type][1] in FLOATS)

    def convert(self, name, type, to):
        r, a, b = self.r, width(type), width(to)
        if a and b:
            return self.add(f"{'trunc' if a > b else r.choice(('zext', 'sext'))} {type} {name} to {to}", to)
        if type in FLOATS and to in FLOATS:
            return self.add(f"{'fpext' if to == 'double' else 'fptrunc'} {type} {name} to {to}", to)
        if a and to in FLOATS:
            if a > 64:
                return self.convert(self.convert(name, type, "i64"), "i64", to)
            if a == FLOATS[to] and r.random() < .3:
                return self.add(f"bitcast {type} {name} to {to}", to)
            return self.add(f"{r.choice(('sitofp', 'uitofp'))} {type} {name} to {to}", to)
        if type in FLOATS:
            if to in VECTORS:
                count, element = VECTORS[to]
                e = name if element == type else self.convert(name, type, element)
                return self.add(f"insertelement {to} {self.value(to, .5)}, {element} {e}, i32 {r.randrange(count)}", to)
            if r.random() < .5:  # (in range: a number that is not is 1)
                size = min(b, 32)
                if size > 1:
                    low, high = -float(1 << size - 1), float(1 << size - 1) if type == "double" else float(1 << size - 2)
                    x = self.add(f"fcmp oge {type} {name}, {low}", "i1")
                    y = self.add(f"fcmp olt {type} {name}, {high}", "i1")
                    ok = self.add(f"and i1 {x}, {y}", "i1")
                    kept = self.add(f"select i1 {ok}, {type} {name}, {type} 1.0", type)
                    made = self.add(f"fptosi {type} {kept} to i{size}", f"i{size}")
                    return made if size == b else self.convert(made, f"i{size}", to)
            same = f"i{FLOATS[type]}"
            made = self.add(f"bitcast {type} {self.bits(name, type)} to {same}", same)
            return made if same == to else self.convert(made, same, to)
        if type in VECTORS and to in VECTORS:
            return self.add(f"bitcast {type} {self.bits(name, type) if self.is_float(type) else name} to {to}", to)
        if type in VECTORS:
            count, element = VECTORS[type]
            at = str(r.randrange(count)) if r.random() < .8 else self.add(f"and i32 {self.value('i32')}, {count - 1}", "i32")
            made = self.add(f"extractelement {type} {name}, i32 {at}", element)
            return made if element == to else self.convert(made, element, to)
        count, element = VECTORS[to]
        e = name if element == type else self.convert(name, type, element)
        if r.random() < .3:
            first = self.add(f"insertelement {to} undef, {element} {e}, i32 0")
            return self.add(f"shufflevector {to} {first}, {to} undef, <{count} x i32> zeroinitializer", to)
        return self.add(f"insertelement {to} {self.value(to, .5)}, {element} {e}, i32 {r.randrange(count)}", to)

    # ---- instructions

    def compare(self, type=None):
        type = type or self.type()
        while type in VECTORS:
            type = self.type()
        if type in FLOATS:
            return self.add(f"fcmp {self.r.choice(FLOAT_COMPARES)} {type} {self.value(type, .05)}, {self.value(type, .4)}", "i1")
        return self.add(f"icmp {self.r.choice(COMPARES)} {type} {self.value(type, .05)}, {self.value(type, .4)}", "i1")

    def intrinsic(self, name, type, *operands):
        suffix = f"v{VECTORS[type][0]}{VECTORS[type][1]}" if type in VECTORS else {"float": "f32", "double": "f64"}.get(type, type)
        types = ", ".join(o.rsplit(" ", 1)[0] if type not in VECTORS else type for o in operands)
        self.declared.add(f"declare {type} @llvm.{name}.{suffix}({types})")
        return self.add(f"call {type} @llvm.{name}.{suffix}({', '.join(operands)})", type)

    def processor(self, type):
        """An instruction of the processor by its own name, most of which write over their first operand."""
        name, *types = self.r.choice(X86[type])
        self.declared.add(f"declare {type} @llvm.x86.{name}({', '.join(types)})")
        values = ", ".join(f"{t} {self.value(t, .1)}" if t in VECTORS else f"{t} {self.r.randrange(8)}" for t in types)
        return self.add(f"call {type} @llvm.x86.{name}({values})", type)

    def arithmetic(self, type):
        r = self.r
        if type in X86 and r.random() < .15:
            self.processor(type)
            return
        if type in VECTORS or type in FLOATS:
            count, element = VECTORS.get(type, (0, type))
            if element in FLOATS:
                self.add(f"{r.choice(('fadd', 'fsub', 'fmul', 'fdiv', 'fadd', 'fmul'))} {type} {self.value(type, .1)}, {self.value(type, .3)}", type)
                return
            kind = r.random()
            if kind < .6:
                self.add(f"{r.choice(('add', 'sub', 'mul', 'and', 'or', 'xor', 'add', 'sub'))} {type} {self.value(type, .1)}, {self.value(type, .35)}", type)
            elif kind < .75:
                by = r.randrange(width(element))
                self.add(f"{r.choice(('shl', 'lshr', 'ashr'))} {type} {self.value(type, .1)}, <{', '.join(f'{element} {by}' for _ in range(count))}>", type)
            else:
                self.intrinsic(r.choice(("smax", "smin", "umax", "umin")), type, f"{type} {self.value(type, .1)}", f"{type} {self.value(type, .3)}")
            return
        w, kind = width(type), r.random()
        if kind < .7 or w == 1:
            self.add(f"{r.choice(('add', 'sub', 'mul', 'and', 'or', 'xor', 'add', 'sub', 'mul'))} {type} {self.value(type, .1)}, {self.value(type, .35)}", type)
        elif kind < .88 or w > 64:
            by = str(r.randrange(w))
            if w >= 8 and r.random() < .5:
                by = self.add(f"urem {type} {self.value(type, 0)}, {w}", type) if w & w - 1 or r.random() < .3 else self.add(f"and {type} {self.value(type, 0)}, {w - 1}", type)
            elif w < 4 and int(by) >= 1 << w - 1:
                by = "1"  # (what would be written as a negative number)
            self.add(f"{r.choice(('shl', 'lshr', 'ashr'))} {type} {self.value(type, .1)}, {by}", type)
        else:
            by = self.add(f"or {type} {self.value(type, .5)}, 1", type)
            if r.random() < .5:
                self.add(f"{r.choice(('udiv', 'urem'))} {type} {self.value(type, .1)}, {by}", type)
            elif w > 2:  # (positive, so that the lowest number is not divided by -1)
                by = self.add(f"lshr {type} {by}, 1", type)
                by = self.add(f"or {type} {by}, 1", type)
                self.add(f"{r.choice(('sdiv', 'srem'))} {type} {self.value(type, .1)}, {by}", type)

    def special(self, type):
        r, w = self.r, width(type)
        if type in VECTORS and r.random() < .6:
            self.from_mask(type)
        elif type in VECTORS:
            count = VECTORS[type][0]
            order = ", ".join(f"i32 {r.randrange(2 * count)}" for _ in range(count))
            self.add(f"shufflevector {type} {self.value(type, .05)}, {type} {self.value(type, .3)}, <{count} x i32> <{order}>", type)
        elif type in FLOATS:
            if r.random() < .5:
                self.intrinsic("fabs", type, f"{type} {self.value(type, 0)}")
            else:
                self.add(f"fneg {type} {self.value(type, 0)}", type)
        elif w in (8, 16, 32, 64):
            kind = r.randrange(5)
            a, b = f"{type} {self.value(type, .1)}", f"{type} {self.value(type, .4)}"
            if kind == 0:
                self.intrinsic(r.choice(("fshl", "fshr")), type, a, a if r.random() < .6 else b, f"{type} {self.value(type, .5)}")
            elif kind == 1 and w > 8:
                self.intrinsic(r.choice(("ctpop", "bswap")), type, a)
            elif kind == 2:
                self.intrinsic(r.choice(("abs", "cttz", "ctlz")), type, a, "i1 false")
            else:
                self.intrinsic(r.choice(("smax", "smin", "umax", "umin", "uadd.sat", "usub.sat", "sadd.sat", "ssub.sat")), type, a, b)

    def memory(self):
        """A load or a store of whole bytes, at a place that is known or not."""
        r = self.r
        type = r.choice([t for t in self.types if t in FLOATS or t in VECTORS] + ["i8", "i16", "i32", "i64"])
        if r.random() < .6:
            place = f"getelementptr (i8, ptr @memory, i64 {r.choice((r.randrange(14) * 8, r.randrange(112)))})"
        else:
            index = self.add(f"and i64 {self.value('i64', 0)}, {r.choice((7, 63, 96))}", "i64")
            self.count += 1
            place = f"%p{self.count}"
            self.lines.append(f"  {place} = getelementptr inbounds i8, ptr @memory, i64 {index}")
        if type in VECTORS and r.random() < .4:
            self.half(type, place)
        elif r.random() < .5:
            self.add(f"load {type}, ptr {place}, align 1", type)
        else:
            v = self.value(type)
            if self.is_float(type):
                v = self.bits(v, type)
            self.lines.append(f"  store {type} {v}, ptr {place}, align 1")

    def half(self, type, place):
        """Half a vector loaded, with zeroes or half of another put beside it, or half of one stored (or some other lanes)."""
        r = self.r
        count, element = VECTORS[type]
        few = count // 2
        short = f"<{few} x {element}>"
        lanes = lambda numbers: "<" + ", ".join("i32 " + str(n) for n in numbers) + ">"
        if r.random() < .5:
            v = self.value(type, .05)
            if self.is_float(type):
                v = self.bits(v, type)
            first = r.choice((0, few))
            order = [r.randrange(count) for _ in range(few)] if r.random() < .25 else range(first, first + few)
            part = self.add(f"shufflevector {type} {v}, {type} poison, <{few} x i32> {lanes(order)}")
            self.lines.append(f"  store {short} {part}, ptr {place}, align 1")
            return
        part = self.add(f"load {short}, ptr {place}, align 1")
        wide = self.add(f"shufflevector {short} {part}, {short} poison, <{count} x i32> {lanes([*range(few)] + ['poison'] * few)}")
        for _ in range(r.choice((1, 1, 2))):
            other = f"<{', '.join([element + ' poison'] * few + [element + ' ' + ('0.0' if element in FLOATS else '0')] * few)}>" if r.random() < .5 else self.value(type, .2)
            if r.random() < .6:
                self.add(f"shufflevector {type} {wide}, {type} {other}, <{count} x i32> {lanes([*range(few), *range(count + few, 2 * count)])}", type)
            else:
                other = self.value(type, .2)
                self.add(f"shufflevector {type} {other}, {type} {wide}, <{count} x i32> {lanes([*range(few), *range(count, count + few)])}", type)

    def pointer(self):
        """Where 64 bytes are that a function may use: known, or read from memory."""
        r = self.r
        if r.random() < .3:
            return f"getelementptr (i8, ptr @memory, i64 {r.randrange(9) * 8})"
        self.count += 1
        name = f"%p{self.count}"
        self.lines.append(f"  {name} = load ptr, ptr getelementptr (i8, ptr @places, i64 {r.randrange(4) * 8}), align 8")
        return name

    def at(self, base, offset):
        if offset == 0:
            return base
        if base[0] != "%":
            return f"getelementptr (i8, ptr @memory, i64 {int(base.rsplit(' ', 1)[1][:-1]) + offset})"
        self.count += 1
        name = f"%p{self.count}"
        self.lines.append(f"  {name} = getelementptr inbounds i8, ptr {base}, i64 {offset}")
        return name

    def fields(self):
        """Neighbouring places written or copied one after the other, as the members of a structure are."""
        r = self.r
        to, source = self.pointer(), self.pointer()
        size = r.choice((1, 2, 4, 4, 8, 8, 8))
        type, first, shift = f"i{size * 8}", r.randrange(3) * size, r.choice((0, size, 2 * size, 16))
        places = [first + k * size for k in range(r.randint(2, 6))]
        if r.random() < .5:
            r.shuffle(places)
        kind, early = r.random(), {}
        if r.random() < .4:  # (everything is read before anything is written)
            early = {o: self.add(f"load {type}, ptr {self.at(source, o + shift if o + shift < 64 else o)}, align 1", type) for o in places}
        for o in places:
            if kind < .3 or r.random() < .1:
                v = r.choice(("0", "0", "-1", self.constant(type)))
            elif kind < .9:
                v = early.get(o) or self.add(f"load {type}, ptr {self.at(source, o + shift if o + shift < 64 else o)}, align 1", type)
            elif size == 8 and to[0] == "%":
                self.lines.append(f"  store ptr {to}, ptr {self.at(to, o)}, align 1")
                self.lines.append(f"  store i64 {self.value('i64', .5)}, ptr {self.at(to, o)}, align 1")
                continue
            else:
                v = self.value(type)
            self.lines.append(f"  store {type} {v}, ptr {self.at(to, o)}, align 1")
            if r.random() < .1:
                self.instruction()

    def update(self):
        """A number in memory changed where it is, by one thread or as if by several."""
        r = self.r
        type = r.choice(("i8", "i16", "i32", "i32", "i64", "i64"))
        place = self.at(self.pointer(), r.randrange(7) * 8)
        op = r.choice(("add", "sub", "and", "or", "xor"))
        if r.random() < .3:
            by = self.value(type, .6)
            if r.random() < .5:
                return self.exchange(type, place, by)
            was = self.add(f"atomicrmw {op} ptr {place}, {type} {by} seq_cst, align {width(type) // 8}", type)
            if r.random() < .6:
                self.add(f"icmp {r.choice(('eq', 'ne'))} {type} {was}, {r.choice((by, by, '1', '0'))}", "i1")
            return
        was = self.add(f"load {type}, ptr {place}, align 1", type)
        by = self.value(type, .5)
        if r.random() < .2:
            self.instruction()
        now = self.add(f"{op} {type} {was}, {by}" if r.random() < .8 else f"{op} {type} {by}, {was}", type)
        self.lines.append(f"  store {type} {now}, ptr {place}, align 1")
        if r.random() < .6:  # (nothing else uses them)
            self.values = [v for v in self.values if v[0] not in (was, now)]

    def exchange(self, type, place, new):
        """A compare-and-exchange that may find what it expects, both of what it gives used or not, and often a jump on it."""
        r = self.r
        expected = self.add(f"load {type}, ptr {place}, align 1", type) if r.random() < .5 else self.value(type, .5)
        result = self.add(f"cmpxchg ptr {place}, {type} {expected}, {type} {new} seq_cst seq_cst, align {width(type) // 8}")
        found = self.add(f"extractvalue {{ {type}, i1 }} {result}, 0", type) if r.random() < .7 else None
        done = self.add(f"extractvalue {{ {type}, i1 }} {result}, 1", "i1")
        if r.random() < .4:
            return
        if found and r.random() < .4:
            self.add(f"select i1 {done}, {type} {expected}, {type} {found}", type)
        if r.random() < .5:  # (nothing else asks)
            self.values = [v for v in self.values if v[0] != done]
        self.count += 1
        at, other, way = f"x{self.count}", self.value(type, .3), self.block
        self.lines.append(f"  br i1 {done}, label %{at}.done, label %{at}.end")
        kept = len(self.values)
        self.label(f"{at}.done")
        if r.random() < .5:
            self.lines.append(f"  store {type} {self.value(type)}, ptr {place}, align 1")
        x, last = self.value(type, .3), self.block
        self.lines.append(f"  br label %{at}.end")
        del self.values[kept:]
        self.label(f"{at}.end")
        self.add(f"phi {type} [ {x}, %{last} ], [ {other}, %{way} ]", type)

    def instruction(self):
        r, type = self.r, self.type()
        kind = r.random()
        if kind < .48:
            self.arithmetic(type)
        elif kind < .6:
            self.compare()
        elif kind < .74:
            yes, no = self.value(type, .3), self.value(type, .3)
            test = self.value("i1", 0) if r.random() < .3 else self.compare()
            self.add(f"select i1 {test}, {type} {yes}, {type} {no}", type)
        elif kind < .82:
            self.special(type)
        elif kind < .9:
            r.choice((self.memory, self.memory, self.fields, self.update))()
        elif kind < .94 and self.functions:
            name, result, arguments = r.choice(self.functions)
            passed = ", ".join(f"{t} {self.value(t)}" for t in arguments)
            self.add(f"call {result} @{name}({passed})", result)
        else:
            self.value(type, 0)

    def label(self, name):
        self.lines.append(f"{name}:")
        self.block = name

    def condition(self):
        """Mostly one that is found as the program runs."""
        return self.r.choice(("true", "false")) if self.r.random() < .1 else self.value("i1", 0)

    def stop(self):
        """A way that ends the program, seldom taken."""
        self.count += 1
        at, r = f"s{self.count}", self.r
        if r.random() < .5:
            condition = r.choice(("false", "false", "false", "true"))
        else:
            condition = self.add(f"icmp eq i64 {self.value('i64', 0)}, {r.getrandbits(40)}", "i1")
        ways = [f"label %{at}.stop", f"label %{at}.on"]
        if condition in ("false", "true") and r.random() < .5:
            ways.reverse()
            condition = "true" if condition == "false" else "false"
        self.lines.append(f"  br i1 {condition}, {', '.join(ways)}")
        kept = len(self.values)
        self.label(f"{at}.stop")
        for _ in range(r.randint(0, 3)):
            self.instruction()
        self.lines += [f"  call i32 (ptr, ...) @printf(ptr @format, i64 {self.value('i64', 0)})", "  call void @exit(i32 0)", "  unreachable"]
        del self.values[kept:]
        self.label(f"{at}.on")

    def branches(self, depth):
        """Two ways, or more, that meet again."""
        r = self.r
        self.count += 1
        at, types, kept, ends = f"b{self.count}", [self.type() for _ in range(r.randint(1, 3))], len(self.values), []
        ways = 2 if r.random() < .75 else r.randint(3, 6)
        if ways == 2:
            self.lines.append(f"  br i1 {self.condition()}, label %{at}.0, label %{at}.1")
        else:
            type = r.choice([t for t in self.types if width(t) > 3])  # (all the numbers of ways fit)
            on = self.value(type, 0)
            cases = {self.constant(type): r.randrange(1, ways) for _ in range(r.randint(ways, 9))}
            cases.update((str(k), k) for k in range(1, ways))  # (each way has one)
            self.lines.append(f"  switch {type} {on}, label %{at}.0 [ {' '.join(f'{type} {k}, label %{at}.{to}' for k, to in cases.items())} ]")
        for way in range(ways):
            self.label(f"{at}.{way}")
            if depth and r.random() < .4:
                self.region(depth - 1)
            else:
                for _ in range(r.choice((0, 0, 1, 2, 4))):
                    self.instruction()
            ends.append(([self.value(t, .3) for t in types], self.block))
            self.lines.append(f"  br label %{at}.end")
            del self.values[kept:]
        self.label(f"{at}.end")
        for i, t in enumerate(types):
            self.add(f"phi {t} " + ", ".join(f"[ {values[i]}, %{end} ]" for values, end in ends), t)

    def loop(self, depth):
        r = self.r
        self.count += 1
        at, types = f"l{self.count}", [self.type() for _ in range(r.randint(1, 4))]
        first, before = [self.value(t, .3) for t in types], self.block
        self.lines.append(f"  br label %{at}")
        self.label(at)
        phis = len(self.lines)
        names = [f"%{at}.{i}" for i in range(len(types))]
        self.values += list(zip(names, types)) + [(f"%{at}.i", "i32")]
        for _ in range(r.randint(1, 8)):
            self.instruction()
        if depth and r.random() < .5:
            self.region(depth - 1)
        after = [self.value(t, .1) for t in types]
        self.lines.append(f"  %{at}.next = add i32 %{at}.i, 1")
        self.lines.append(f"  %{at}.more = icmp ult i32 %{at}.next, {r.choice((1, 2, 3, 5, 9))}")
        self.lines.append(f"  br i1 %{at}.more, label %{at}, label %{at}.end")
        self.lines[phis:phis] = [f"  {n} = phi {t} [ {a}, %{before} ], [ {b}, %{self.block} ]" for n, t, a, b in zip(names, types, first, after)] + [
            f"  %{at}.i = phi i32 [ 0, %{before} ], [ %{at}.next, %{self.block} ]"]
        self.label(f"{at}.end")

    def region(self, depth):
        r = self.r
        for _ in range(r.randint(2, 12)):
            self.instruction()
        while depth and r.random() < .6:
            (self.branches if r.random() < .6 else self.loop)(depth - 1)
            if r.random() < .15:
                self.stop()
            for _ in range(r.randint(0, 5)):
                self.instruction()

    # ---- functions

    def function(self, number):
        r = self.r
        arguments = [self.type() for _ in range(r.choice((0, 1, 1, 2, 2, 3, 4, 5, 6, 7)))]
        arguments = ["i64" if width(t) > 64 else t for t in arguments]
        self.lines, self.count, self.block = [], 0, "entry"
        self.values = [(f"%a{i}", t) for i, t in enumerate(arguments)]
        if r.random() < .3:
            self.fields()
        self.region(r.randint(0, 3))
        total = "0"
        numbers = [v for v in self.values if v[1] not in MASKS]
        for name, type in r.choices(numbers, k=r.randint(1, 14)) if numbers else []:  # (a function with no argument may have made none)
            x = name if type == "i64" else self.convert(name, type, "i64")
            total = self.add(f"mul i64 {total}, 31", "i64")
            total = self.add(f"add i64 {total}, {x}", "i64")
        result = r.choice([t for t in self.types if 0 < width(t) <= 64])
        if result != "i64":
            total = self.convert(total, "i64", result)
        linkage, inlining = r.choice(("internal ", "")), r.choice(("noinline ", "", ""))
        passed = ", ".join(f"{t} %a{i}" for i, t in enumerate(arguments))
        self.functions.append((f"f{number}", result, arguments))
        return f"define {linkage}{result} @f{number}({passed}) {inlining}{{\nentry:\n" + "\n".join(self.lines) + f"\n  ret {result} {total}\n}}\n"

    def text(self):
        bodies = [self.function(k) for k in range(self.r.randint(1, 4))]
        self.lines, self.values, self.count = [], [], 0
        for name, result, arguments in self.functions:
            for _ in range(6):
                passed = ", ".join(f"{t} {self.constant(t)}" for t in arguments)
                x = self.add(f"call {result} @{name}({passed})", result)
                x = x if result == "i64" else self.add(f"zext {result} {x} to i64", "i64")
                self.lines.append(f"  call i32 (ptr, ...) @printf(ptr @format, i64 {x})")
        for i in range(16):
            x = self.add(f"load i64, ptr getelementptr (i8, ptr @memory, i64 {i * 8})", "i64")
            self.lines.append(f"  call i32 (ptr, ...) @printf(ptr @format, i64 {x})")
        return HEAD + "\n".join(sorted(self.declared)) + "\n\n" + "\n".join(bodies) + "\ndefine i32 @main() {\n" + "\n".join(self.lines) + "\n  ret i32 0\n}\n"


def run(*command):
    try:
        r = subprocess.run(command, capture_output=True, text=True, errors="replace", timeout=60)
        return r.returncode, r.stdout, r.stderr
    except subprocess.TimeoutExpired:
        return 124, "", "it does not end"


def check(args, seed):
    """(verdict, why): "same", "different", "refused", "disputed" (LLVM does not agree with itself) or "not made"."""
    module, obj = (os.path.join(args.work, f"{seed}{e}") for e in (".ll", ".obj"))
    with open(module, "w", encoding="utf-8") as f:
        f.write(Module(seed).text())

    def by_llvm(level):
        status, _, errors = run(args.clang, TARGET, "-c", level, "-msse4.2", "-w", "-x", "ir", module, "-o", obj)
        return (None, "", errors) if status else run(args.objrun, obj)

    def verdict():
        expected = by_llvm("-O0")
        if expected[0] != 0:
            return "not made", expected[2][:400]
        # (Without one of the passes the others see code that it hides from them.)
        without = f"--no-pass={random.Random(seed).choice(PASSES)}"
        for options in ([], ["--opt", "--opt-check"], ["--opt", "--opt-check", without], ["on LLVM -O2's"]):
            source = module
            if options and options[0][0] != "-":
                source = obj + ".ll"
                if run(args.clang, TARGET, "-S", "-emit-llvm", "-O2", "-msse4.2", "-w", "-x", "ir", module, "-o", source)[0]:
                    continue
            status, out, errors = run(args.backend, "compile", *(o for o in options if o[0] == "-"), source, "-o", obj)
            if status and options[0:1] == ["on LLVM -O2's"] and any(w in out + errors for w in ("read as its bits", "vector of elements of")):
                continue  # (LLVM reads a number as a vector of i2, or shifts a vector of i128, which no program of ours has)
            if status:
                return "refused", " ".join(options + [(out + errors)[:400]])
            got = run(args.objrun, obj)
            if got[:2] != expected[:2]:
                return "different" if by_llvm("-O2")[:2] == expected[:2] else "disputed", " ".join(options + [f"exit status {got[0]}", got[2][:300]])
        return "same", ""

    result = verdict()
    for made in (obj, obj + ".ll"):
        if os.path.exists(made):
            os.remove(made)
    if result[0] == "same" and not args.keep:
        os.remove(module)
    return result


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("backend")
    p.add_argument("objrun")
    p.add_argument("--seeds", type=int, nargs=2, default=(1, 1001), metavar=("A", "B"))
    p.add_argument("--seconds", type=float, default=0, help="go on past B for so long")
    p.add_argument("-j", type=int, default=os.cpu_count())
    p.add_argument("--clang", default="clang")
    p.add_argument("--work", default="ir-fuzz-work")
    p.add_argument("--keep", action="store_true", help="keep the modules that were the same too")
    args = p.parse_args()
    os.makedirs(args.work, exist_ok=True)
    counts, seed, end, deadline = {}, args.seeds[0], args.seeds[1], time.monotonic() + args.seconds
    with concurrent.futures.ThreadPoolExecutor(args.j) as pool:
        while seed < end or time.monotonic() < deadline:
            some = range(seed, seed + 8 * args.j if args.seconds else min(end, seed + 8 * args.j))
            for s, (verdict, why) in zip(some, pool.map(lambda s: check(args, s), some)):
                counts[verdict] = counts.get(verdict, 0) + 1
                if verdict != "same":
                    print(f"seed {s}: {verdict}: {why}".rstrip(), flush=True)
            seed = some.stop
    print(f"seeds {args.seeds[0]} to {seed - 1}: " + ", ".join(f"{n} {v}" for v, n in sorted(counts.items())))
    return 1 if counts.get("different") or counts.get("refused") else 0


if __name__ == "__main__":
    sys.exit(main())
