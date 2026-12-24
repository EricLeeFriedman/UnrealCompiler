#!/usr/bin/env python3
"""Operations on vectors, by our own code generator, the interpreter and LLVM.

    vector_test.py <ucc-backend> <ucc-objrun> <work folder> [first seed] [seeds]

Makes modules of functions that each do one operation (arithmetic, a compare, a select, a cast, a
shuffle, an insert or extract, an intrinsic) on vectors of random elements and length, or many in a
loop with more values than there are registers, or in one another's results, for a
processor with SSE2 alone, with SSSE3 and with SSE4.2, and a program that gives each of them numbers
with the hard cases among them and prints what comes out. The interpreter says what is right; our code
generator must print the same, with our optimizer before it and without, and so must LLVM when there is a clang of version 20 or later
($UCC_LLVM_CLANG, ~/llvm20/bin/clang, or clang-20 or clang on PATH).
"""
import os
import platform
import random
import struct
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

from vectorcall_test import find_clang

FUNCTIONS = 500
ROUNDS = 6
FEATURES = ("+sse2", "+sse2,+sse3,+ssse3", "+sse2,+sse3,+ssse3,+sse4.1,+sse4.2,+popcnt")
INTS, FLOATS = ("i8", "i16", "i32", "i64"), ("float", "double")
BITS = {"i1": 1, "i8": 8, "i16": 16, "i32": 32, "i64": 64, "float": 32, "double": 64, "ptr": 64}
ICMP = ("eq", "ne", "ugt", "uge", "ult", "ule", "sgt", "sge", "slt", "sle")
FCMP = ("false", "oeq", "ogt", "oge", "olt", "ole", "one", "ord", "ueq", "ugt", "uge", "ult", "ule", "une", "uno", "true")
HARD = {
    "i": lambda rng, bits: rng.choice([0, 1, -1, 1 << (bits - 1), (1 << (bits - 1)) - 1, 1 << bits // 2, rng.getrandbits(bits), rng.getrandbits(bits), rng.getrandbits(4)]) % (1 << bits),
    "f": lambda rng: rng.choice([0.0, -0.0, 1.0, -1.5, float("inf"), float("-inf"), float("nan"), 1e30, -1e-30, 0.5, -2.5, 3.5, rng.uniform(-100, 100), rng.uniform(-1, 1)]),
}


class Maker:
    """The functions of one module, as text."""

    def __init__(self, rng, features):
        self.rng, self.features = rng, features
        self.functions, self.declared, self.names = [], set(), []

    def vector(self, elem, count):
        return f"<{count} x {elem}>"

    def count(self, elem, most=512):
        """How many: mostly what fills 16 bytes, and else a few more or less."""
        whole = 128 // max(BITS[elem], 8)
        if elem != "i1" and self.rng.random() < 0.6:
            return whole
        return self.rng.choice([n for n in (2, 3, 4, 6, 8, 16) if n * BITS[elem] <= most])

    def constant(self, elem, count, small=None):
        rng = self.rng
        def one():
            if rng.random() < 0.08:
                return f"{elem} {'0' if elem[0] == 'i' else '0.0'}"
            if elem == "i1":
                return f"i1 {rng.choice(['true', 'false'])}"
            if elem[0] == "i":
                return f"{elem} {rng.randrange(small) if small else rng.getrandbits(BITS[elem])}"
            return f"{elem} {rng.choice([0.5, 1.0, -2.0, 100.25, -0.0, 65536.0])}"
        if rng.random() < 0.15 and not small:
            return "zeroinitializer"
        if rng.random() < 0.5:
            return "<" + ", ".join([one()] * count) + ">"
        return "<" + ", ".join(one() for _ in range(count)) + ">"

    def load(self, lines, name, elem, count, pointer):
        """%name: a vector from an argument's memory. (One of i1 is made by a compare, or by that and a way
        through memory. The interpreter keeps those as a byte an element, so nothing else may read them there.)"""
        t = self.vector(elem, count)
        if elem == "i1":
            through = self.rng.random() < 0.3
            made = f"%{name}.i" if through else f"%{name}"
            lines += [f"%{name}.m = load <{count} x i8>, ptr {pointer}, align 1", f"{made} = icmp slt <{count} x i8> %{name}.m, zeroinitializer"]
            if through:
                lines += [f"store {t} {made}, ptr %scratch, align 1", f"%{name} = load {t}, ptr %scratch, align 1"]
        else:
            lines.append(f"%{name} = load {t}, ptr {pointer}, align 1")
        return f"%{name}"

    def store(self, lines, name, t, elem, at):
        """What a function gives. (Which NaN a NaN is, nobody promises: all are written as one.)"""
        if elem in FLOATS:
            n = t[1:].split(" x ")[0] if t[0] == "<" else ""
            i, flag = (f"<{n} x i{BITS[elem]}>", f"<{n} x i1>") if n else (f"i{BITS[elem]}", "i1")
            # (By their bits: what is tested must not be what tests it.)
            mask, inf = ((1 << 31) - 1, 0x7F800000) if elem == "float" else ((1 << 63) - 1, 0x7FF0000000000000)
            splat = lambda v: "<" + ", ".join([f"i{BITS[elem]} {v}"] * int(n)) + ">" if n else str(v)
            k = f"{name}.{at}"
            lines += [f"%{k}.b = bitcast {t} %{name} to {i}", f"store {i} %{k}.b, ptr %scratch, align 16"]
            for lane in range(int(n) if n else 1):
                w = f"i{BITS[elem]}"
                lines += [f"%{k}.{lane}.p = getelementptr i8, ptr %scratch, i64 {lane * BITS[elem] // 8}", f"%{k}.{lane}.v = load {w}, ptr %{k}.{lane}.p, align 1",
                          f"%{k}.{lane}.a = and {w} %{k}.{lane}.v, {mask}", f"%{k}.{lane}.n = icmp ugt {w} %{k}.{lane}.a, {inf}",
                          f"%{k}.{lane}.r = select i1 %{k}.{lane}.n, {w} {inf + 1}, {w} %{k}.{lane}.v", f"%{k}.{lane}.o = getelementptr i8, ptr %out, i64 {at + lane * BITS[elem] // 8}",
                          f"store {w} %{k}.{lane}.r, ptr %{k}.{lane}.o, align 1"]
            return
        value = f"%{name}"
        if t.endswith(" x i1>"):
            n = t[1:].split(" x ")[0]
            value = f"%{name}.{at}.w"
            lines.append(f"{value} = zext {t} %{name} to <{n} x i8>")
            t = f"<{n} x i8>"
        lines += [f"%{name}.{at}.o = getelementptr i8, ptr %out, i64 {at}", f"store {t} {value}, ptr %{name}.{at}.o, align 1"]

    def operand(self, lines, name, elem, count, pointer, constant=0.2):
        return self.constant(elem, count) if self.rng.random() < constant else self.load(lines, name, elem, count, pointer)

    def add(self):
        rng, lines = self.rng, []
        kind = rng.choice(self.KINDS)
        what, result, elem = getattr(self, kind)(lines)
        lines.append(f"%r = {what}")
        self.store(lines, "r", result, elem, 0)
        # (An operand used after the operation must still be what it was.)
        for k, name in enumerate("xy"):
            made = [line for line in lines if line.startswith(f"%{name} = load ")]
            t = made[0].split(" = load ")[1].split(", ptr")[0] if made else ""
            if made and not t.endswith(" x i1>") and rng.random() < 0.4:
                lines += [f"%{name}.o = getelementptr i8, ptr %out, i64 {128 + 128 * k}", f"store {t} %{name}, ptr %{name}.o, align 1"]
        n = len(self.functions)
        self.names.append(f"{kind}: {what}")
        body = "\n  ".join(lines)
        self.functions.append(f"define void @f{n}(ptr %out, ptr %a, ptr %b, ptr %c) #0 {{\n  %scratch = alloca [128 x i8], align 16\n  {body}\n  ret void\n}}")

    def add_loop(self):
        """A loop, half of them in another, with more vectors alive at once than there are registers, constants
        that every round needs, and phis that are given each other: what decides who gets a register."""
        rng, lines = self.rng, []
        F, I = "<4 x float>", "<4 x i32>"
        made = {F: [], I: [], "i32": [], "float": []}
        def new(t, text):
            name = f"%v{sum(map(len, made.values()))}.{len(lines)}"
            lines.append(f"{name} = {text}")
            made[t].append(name)
            return name
        def pick(t, constant=0.25):
            if rng.random() < constant:
                return self.constant({F: "float", I: "i32"}[t], 4) if t in (F, I) else str(rng.getrandbits(31)) if t == "i32" else str(rng.choice((0.5, -2.0, 100.25, 0.0)))
            # (Mostly an old one, so that many live long.)
            return made[t][min(rng.randrange(len(made[t])), rng.randrange(len(made[t])))]
        phis = [(t, f"%p{k}") for k, t in enumerate(rng.choice(((F, I, "i32"), (F, F, I, "i32"), (I, I, F, F, "i32"), (F, F, F, I, I, I, "i32", "i32"), (F, I, "float", "float", "i32"))))]
        for t, name in phis:
            made[t].append(name)
        lines += ["%at = zext i32 %i to i64", "%a.at = getelementptr <4 x float>, ptr %a, i64 %at", "%b.at = getelementptr <4 x i32>, ptr %b, i64 %at"]
        for t, name in ((F, "%a.at"), (I, "%b.at")):
            for k in range(rng.randrange(1, 6)):
                lines.append(f"%m{len(lines)} = getelementptr i8, ptr {name}, i64 {16 * k}")
                new(t, f"load {t}, ptr %m{len(lines) - 1}, align 1")
        for _ in range(rng.randrange(6, 30)):
            what = rng.randrange(9)
            if what <= 2:
                new(F, f"{rng.choice(('fadd', 'fsub', 'fmul'))} {F} {pick(F, 0)}, {pick(F)}")
            elif what == 3:
                new(I, f"{rng.choice(('add', 'sub', 'and', 'or', 'xor'))} {I} {pick(I, 0)}, {pick(I)}")
            elif what == 4:
                t = rng.choice((F, I))
                lines.append(f"%c{len(lines)} = " + (f"fcmp {rng.choice(('olt', 'oge', 'une', 'ult'))} {F}" if rng.random() < 0.5 else f"icmp {rng.choice(('slt', 'eq', 'ugt'))} {I}"))
                lines[-1] += f" {pick(F, 0)}, {pick(F)}" if "fcmp" in lines[-1] else f" {pick(I, 0)}, {pick(I)}"
                new(t, f"select <4 x i1> %c{len(lines) - 1}, {t} {pick(t)}, {t} {pick(t)}")
            elif what == 5:
                t = rng.choice((F, I))
                new(t, f"shufflevector {t} {pick(t, 0)}, {t} {pick(t)}, <4 x i32> <{', '.join(f'i32 {rng.randrange(8)}' for _ in range(4))}>")
            elif what == 6:
                self.declared.add("declare <4 x float> @llvm.fabs.v4f32(<4 x float>)")
                new(F, f"call {F} @llvm.fabs.v4f32({F} {pick(F, 0)})" if rng.random() < 0.5 else f"fneg {F} {pick(F, 0)}")
            elif what == 7:
                if rng.random() < 0.3 or not made["float"]:
                    new("float", f"extractelement {F} {pick(F, 0)}, i64 {rng.randrange(4)}")
                elif rng.random() < 0.5:
                    new("float", f"{rng.choice(('fadd', 'fsub', 'fmul'))} float {pick('float', 0)}, {pick('float', 0.6)}")
                else:
                    lines.append(f"%c{len(lines)} = fcmp {rng.choice(('olt', 'oge', 'une', 'oeq'))} float {pick('float', 0)}, {pick('float', 0.6)}")
                    new("float", f"select i1 %c{len(lines) - 1}, float {pick('float')}, float {pick('float')}")
            else:
                new("i32", f"{rng.choice(('add', 'xor', 'shl', 'lshr'))} i32 {pick('i32', 0)}, {rng.randrange(1, 31)}" if rng.random() < 0.6 else f"extractelement {I} {pick(I, 0)}, i64 {rng.randrange(4)}")
        lines.append("%next = add i32 %i, 1")
        # (The way back: to the count of rounds from this one's number or the next, on either side of the branch.)
        end = rng.choice(("icmp ult i32 %next, %count", "icmp ult i32 %i, %count", "icmp ugt i32 %count, %next", "icmp uge i32 %next, %count"))
        back = "%done, label %loop" if "uge" in end else "%loop, label %done"
        gives = [pick(t, 0.1) for t, _ in phis]
        last = [rng.choice((give, name)) for give, (_, name) in zip(gives, phis)]
        nested = rng.random() < 0.5
        before = "head" if nested else "entry"
        first = {F: "zeroinitializer", I: "zeroinitializer", "i32": "7", "float": "1.5"}
        start = [first[t] if not nested else f"%q{k}" for k, (t, _) in enumerate(phis)]
        text = ["entry:", "%scratch = alloca [128 x i8], align 16", "%n = load i32, ptr %c, align 1", "%n.few = and i32 %n, 7", "%count = add i32 %n.few, 1"]
        if nested:
            text += ["br label %head", "head:", "%o = phi i32 [ 0, %entry ], [ %o.next, %done ]"]
            text += [f"%q{k} = phi {t} [ {first[t]}, %entry ], [ %e{k}, %done ]" for k, (t, _) in enumerate(phis)]
        text += ["br label %loop", "loop:", f"%i = phi i32 [ 0, %{before} ], [ %next, %loop ]"]
        text += [f"{name} = phi {t} [ {begin}, %{before} ], [ {give}, %loop ]" for (t, name), begin, give in zip(phis, start, gives)]
        text += lines + [f"%end = {end}", f"br i1 %end, label {back}", "done:"]
        text += [f"%e{k} = phi {t} [ {give}, %loop ]" for k, ((t, _), give) in enumerate(zip(phis, last))]
        if nested:
            text += ["%o.next = add i32 %o, 1", "%o.end = icmp ult i32 %o.next, 3", "br i1 %o.end, label %head, label %leave", "leave:"]
        stores = []
        for k, (t, _) in enumerate(phis):
            stores.append(f"%f{k} = freeze {t} %e{k}")
            self.store(stores, f"f{k}", t, "float" if t in (F, "float") else "i32", 16 * k)
        self.names.append("loop")
        body = "\n  ".join(text + stores)
        self.functions.append(f"define void @f{len(self.functions)}(ptr %out, ptr %a, ptr %b, ptr %c) #0 {{\n  {body}\n  ret void\n}}")

    def add_tangle(self):
        """Many operations on 16 bytes one after another, read as one type and then as another, as SSE code does it: shuffles
        of shuffles, lanes chosen with masks, bits of constants, elements taken out and put in, halves made wider."""
        rng, lines, made = self.rng, [], []
        kinds = [(elem, 128 // BITS[elem]) for elem in INTS + FLOATS]
        def new(elem, n, text):
            name = f"%t{len(lines)}"
            lines.append(f"{name} = {text}")
            made.append((name, elem, n))
            return name
        def as_type(value, elem, n):
            name, had, count = value
            if had == elem:
                return name
            lines.append(f"%t{len(lines)} = bitcast {self.vector(had, count)} {name} to {self.vector(elem, n)}")
            return f"%t{len(lines) - 1}"
        def pick(elem, n, constant=0.0):
            if rng.random() < constant:
                return "zeroinitializer" if rng.random() < 0.3 else "<" + ", ".join([f"{elem} -1"] * n) + ">" if elem in INTS and rng.random() < 0.3 else self.constant(elem, n)
            return as_type(made[max(rng.randrange(len(made)), rng.randrange(len(made)))], elem, n)
        def scalar(elem, n):
            """A number that is no NaN: which one arithmetic gives, nobody promises."""
            whole = f"i{BITS[elem]}"
            v = pick(whole, n)
            k = len(lines)
            lines.extend([f"%w{k} = extractelement {self.vector(whole, n)} {v}, i64 {rng.randrange(n)}", f"%m{k} = and {whole} %w{k}, 1023", f"%f{k} = uitofp {whole} %m{k} to {elem}",
                          f"%s{k} = {rng.choice(('fadd', 'fmul', 'fsub'))} {elem} %f{k}, {rng.choice(('0.5', '-2.0', f'%f{k}'))}"])
            return f"%s{k}"
        for k in range(rng.randrange(2, 5)):
            elem, n = rng.choice(kinds)
            lines.append(f"%a{k} = getelementptr i8, ptr {rng.choice(('%a', '%b', '%c'))}, i64 {16 * rng.randrange(8)}")
            new(elem, n, f"load {self.vector(elem, n)}, ptr %a{k}, align {rng.choice((1, 16))}")
        # Some of it is only done at times, or three times over: values that live from block to block.
        ways, block, flow = [], "entry", rng.random() < 0.5
        def enter(k):
            nonlocal block
            name, elem, n = rng.choice(made)
            if rng.random() < 0.4:
                lines.extend([f"br label %l{k}", f"l{k}:", f"%i{k} = phi i32 [ 0, %{block} ], [ %i{k}.more, %e{k} ]",
                              f"%p{k} = phi {self.vector(elem, n)} [ {name}, %{block} ], [ %p{k}.more, %e{k} ]"])
                made.append((f"%p{k}", elem, n))
                ways.append(("loop", k, None, block, elem, n))
                block = f"l{k}"
            else:
                lines.extend([f"%b{k}.at = getelementptr i8, ptr %c, i64 {rng.randrange(100)}", f"%b{k}.n = load i8, ptr %b{k}.at", f"%b{k} = icmp slt i8 %b{k}.n, {rng.choice((1, 100))}",
                              f"br i1 %b{k}, label %y{k}, label %j{k}", f"y{k}:"])
                ways.append(("if", k, len(made), block, elem, n, name))
                block = f"y{k}"
        def leave():
            nonlocal block
            way = ways.pop()
            _, k, before, came, elem, n = way[:6]
            t, last = self.vector(elem, n), as_type(made[-1], elem, n)
            if way[0] == "loop":
                lines.extend([f"br label %e{k}", f"e{k}:", f"%p{k}.more = bitcast {t} {last} to {t}", f"%i{k}.more = add i32 %i{k}, 1", f"%i{k}.end = icmp eq i32 %i{k}.more, 3",
                              f"br i1 %i{k}.end, label %j{k}, label %l{k}", f"j{k}:"])
            else:
                lines.extend([f"br label %j{k}", f"j{k}:", f"%p{k} = phi {t} [ {way[6]}, %{came} ], [ {last}, %{block} ]"])
                del made[before:]
                made.append((f"%p{k}", elem, n))
            block = f"j{k}"
        for step in range(rng.randrange(4, 20)):
            if flow and len(ways) < 3 and rng.random() < 0.25:
                enter(f".{step}")
            elif ways and rng.random() < 0.3:
                leave()
            what = rng.randrange(12)
            elem, n = rng.choice(kinds)
            t = self.vector(elem, n)
            if what <= 3:
                if rng.random() < 0.6:
                    elem, n = rng.choice((("float", 4), ("i32", 4)))
                    t = self.vector(elem, n)
                shape = rng.randrange(5)
                lanes = [[rng.randrange(2 * n) for _ in range(n)], [k // 2 + n * (k & 1) for k in range(n)], [n // 2 + k // 2 + n * (k & 1) for k in range(n)],
                         [k % (n // 2) + (n if k >= n // 2 else 0) for k in range(n)], [rng.randrange(n)] * n][shape]
                new(elem, n, f"shufflevector {t} {pick(elem, n)}, {t} {pick(elem, n, 0.2)}, <{n} x i32> <{', '.join(f'i32 {k}' for k in lanes)}>")
                if elem in INTS[:3] and rng.random() < 0.5:
                    # Made wider with zeroes, one step after the other, as SSE2 does it.
                    elem, n = rng.choice(kinds[:2])
                    value = pick(elem, n)
                    while n > 2 and rng.random() < 0.8:
                        t, first = self.vector(elem, n), rng.choice((0, 0, 0, n // 2))
                        new(elem, n, f"shufflevector {t} {value}, {t} zeroinitializer, <{n} x i32> <{', '.join(f'i32 {first + k // 2 if k % 2 == 0 else n + first + k // 2}' for k in range(n))}>")
                        value, elem, n = made[-1], INTS[INTS.index(elem) + 1], n // 2
                        value = as_type(value, elem, n)
                    if rng.random() < 0.5:
                        lines.append(f"%d{len(lines)} = extractelement <4 x i32> {pick('i32', 4)}, i64 0")
                        name = lines[-1].split()[0]
                        lines.append(f"%s{len(lines)}.at = getelementptr i8, ptr %out, i64 {4 * rng.randrange(16, 32)}")
                        lines.append(f"store i32 {name}, ptr {lines[-1].split()[0]}, align 1")
            elif what <= 5:
                elem, n = rng.choice(kinds[:4])
                t = self.vector(elem, n)
                new(elem, n, f"{rng.choice(('and', 'or', 'xor'))} {t} {pick(elem, n, 0.1)}, {pick(elem, n, 0.5)}")
            elif what <= 8:
                # Lanes chosen: by the bits of a mask, whichever way it is written.
                x, y = pick(elem, n), pick(elem, n, 0.2)
                k = len(lines)
                op = f"fcmp {rng.choice(('olt', 'ole', 'oeq', 'une', 'uge'))}" if elem in FLOATS else f"icmp {rng.choice(('eq', 'sgt', 'ult', 'sle'))}"
                lines += [f"%c{k} = {op} {t} {x}, {y}", f"%m{k} = sext <{n} x i1> %c{k} to <{n} x i{BITS[elem]}>"]
                kind, count = rng.choice(kinds[:4])
                v = self.vector(kind, count)
                m = as_type((f"%m{k}", f"i{BITS[elem]}", n), kind, count)
                yes, no = pick(kind, count, 0.3), pick(kind, count, 0.3)
                swap = lambda a, b: f"{a}, {b}" if rng.random() < 0.5 else f"{b}, {a}"
                if rng.random() < 0.5:
                    lines += [f"%x{k} = xor {v} {swap(yes, no)}", f"%y{k} = and {v} {swap(m, f'%x{k}')}"]
                    new(kind, count, f"xor {v} {swap(no, f'%y{k}')}")
                else:
                    ones = "<" + ", ".join([f"{kind} -1"] * count) + ">"
                    lines += [f"%x{k} = and {v} {swap(m, yes)}", f"%n{k} = xor {v} {swap(m, ones)}", f"%y{k} = and {v} {swap(f'%n{k}', no)}"]
                    new(kind, count, f"or {v} {swap(f'%x{k}', f'%y{k}')}")
            elif what == 9 and rng.random() < 0.4:
                # Put together from numbers of two sizes.
                k = len(lines)
                wide, narrow = rng.choice((("i64", "i32"), ("i64", "i16"), ("i32", "i16"), ("i32", "i8")))
                n, m = 128 // BITS[wide], 128 // BITS[narrow]
                at, rest = rng.randrange(n), [j for j in range(m)]
                lines += [f"%l{k} = load {wide}, ptr {rng.choice(('%a', '%b', '%c'))}, align 1", f"%z{k} = insertelement {self.vector(wide, n)} undef, {wide} %l{k}, i64 {at}",
                          f"%y{k}.0 = bitcast {self.vector(wide, n)} %z{k} to {self.vector(narrow, m)}"]
                rest = [j for j in range(m) if j // (m // n) != at]
                for j, lane in enumerate(rest):
                    lines += [f"%n{k}.{j} = trunc {wide} %l{k} to {narrow}" if rng.random() < 0.5 else f"%n{k}.{j} = load {narrow}, ptr %a, align 1",
                              f"%y{k}.{j + 1} = insertelement {self.vector(narrow, m)} %y{k}.{j}, {narrow} %n{k}.{j}, i64 {lane}"]
                made.append((f"%y{k}.{len(rest)}", narrow, m))
            elif what == 9:
                elem, n = rng.choice((("float", 4), ("double", 2)))
                t = self.vector(elem, n)
                s = scalar(elem, n)
                base = "undef" if rng.random() < 0.4 else pick(elem, n, 0.2)
                at = rng.randrange(n) if base != "undef" else 0
                lines.append(f"%i{len(lines)} = insertelement {t} {base}, {elem} {s}, i64 {at}")
                if base == "undef":
                    new(elem, n, f"shufflevector {t} %i{len(lines) - 1}, {t} {pick(elem, n, 0.2)}, <{n} x i32> <{', '.join(f'i32 {rng.choice((0, 0, n, n + 1))}' for _ in range(n))}>")
                else:
                    made.append((f"%i{len(lines) - 1}", elem, n))
            else:
                source, to, op = rng.choice((("i8", "i16", "zext"), ("i8", "i32", "sext"), ("i16", "i32", "zext"), ("i16", "i32", "sext"), ("i32", "i64", "zext"), ("i32", "double", "sitofp"), ("float", "double", "fpext")))
                n, m = 128 // BITS[source], 128 // BITS[to]
                x = pick(source, n)
                if op == "fpext":  # (no NaN, whose bits the conversion may change)
                    lines += [f"%o{len(lines)} = fcmp ord <4 x float> {x}, {x}"]
                    lines += [f"%q{len(lines)} = select <4 x i1> %o{len(lines) - 1}, <4 x float> {x}, <4 x float> zeroinitializer"]
                    x = f"%q{len(lines) - 1}"
                first = rng.choice((0, 0, n - m))
                lines.append(f"%h{len(lines)} = shufflevector {self.vector(source, n)} {x}, {self.vector(source, n)} undef, <{m} x i32> <{', '.join(f'i32 {first + k}' for k in range(m))}>")
                new(to, m, f"{op} {self.vector(source, m)} %h{len(lines) - 1} to {self.vector(to, m)}")
        while ways:
            leave()
        stores = []
        for k, value in enumerate([made[-1]] + [rng.choice(made) for _ in range(3)]):
            stores += [f"%o{k}.at = getelementptr i8, ptr %out, i64 {16 * k}", f"store {self.vector(*value[1:])} {value[0]}, ptr %o{k}.at, align 1"]
        self.names.append("tangle")
        body = "\n  ".join(lines + stores)
        self.functions.append(f"define void @f{len(self.functions)}(ptr %out, ptr %a, ptr %b, ptr %c) #0 {{\nentry:\n  {body}\n  ret void\n}}")

    # Each gives (the instruction, the type of its result, the element it is of).

    def binary(self, lines):
        elem = self.rng.choice(INTS + FLOATS + ("i1",))
        n = self.count(elem)
        x, y = self.operand(lines, "x", elem, n, "%a", 0.1), self.operand(lines, "y", elem, n, "%b")
        if self.rng.random() < 0.1:
            y = x
        ops = ("fadd", "fsub", "fmul", "fdiv") if elem in FLOATS else ("add", "sub", "mul", "and", "or", "xor")
        return f"{self.rng.choice(ops)} {self.vector(elem, n)} {x}, {y}", self.vector(elem, n), elem

    def shift(self, lines):
        elem = self.rng.choice(INTS)
        n = self.count(elem)
        x = self.load(lines, "x", elem, n, "%a")
        by = f"{elem} {self.rng.randrange(BITS[elem])}"
        amount = "<" + ", ".join([by] * n) + ">" if self.rng.random() < 0.8 else self.constant(elem, n, BITS[elem])
        return f"{self.rng.choice(('shl', 'lshr', 'ashr'))} {self.vector(elem, n)} {x}, {amount}", self.vector(elem, n), elem

    def compare(self, lines, name="r"):
        elem = self.rng.choice(INTS + FLOATS)
        n = self.count(elem, 1024)
        x, y = self.operand(lines, "x", elem, n, "%a", 0.1), self.operand(lines, "y", elem, n, "%b")
        op = f"fcmp {self.rng.choice(FCMP)}" if elem in FLOATS else f"icmp {self.rng.choice(ICMP)}"
        return f"{op} {self.vector(elem, n)} {x}, {y}", self.vector("i1", n), "i1"

    def compare_bits(self, lines):
        what, t, _ = self.compare(lines)
        n = int(t[1:].split(" ")[0])
        lines.append(f"%m = {what}")
        return f"bitcast {t} %m to i{n}", f"i{n}", "i1"

    def bits_to_mask(self, lines):
        n = self.rng.choice((2, 4, 8, 16))
        lines += ["%x = load i32, ptr %a, align 1", f"%b{n} = trunc i32 %x to i{n}", f"%m = bitcast i{n} %b{n} to <{n} x i1>"]
        return f"sext <{n} x i1> %m to <{n} x i{128 // n}>", f"<{n} x i{128 // n}>", "i1"

    def select(self, lines):
        elem = self.rng.choice(INTS + FLOATS + ("i1",))
        n = self.count(elem)
        m = self.load(lines, "m", "i1", n, "%c")
        x, y = self.operand(lines, "x", elem, n, "%a"), self.operand(lines, "y", elem, n, "%b")
        t = self.vector(elem, n)
        return f"select <{n} x i1> {m}, {t} {x}, {t} {y}", t, elem

    def compare_select(self, lines):
        what, m, _ = self.compare(lines)
        n = int(m[1:].split(" ")[0])
        lines.append(f"%m = {what}")
        elem = self.rng.choice([e for e in INTS + FLOATS if BITS[e] * n <= 512])
        t = self.vector(elem, n)
        p, q = self.operand(lines, "p", elem, n, "%c"), self.operand(lines, "q", elem, n, "%b")
        return f"select {m} %m, {t} {p}, {t} {q}", t, elem

    def cast(self, lines):
        op = self.rng.choice(("trunc", "zext", "sext", "sitofp", "uitofp", "fptosi", "fptoui", "fpext", "fptrunc"))
        if op in ("trunc", "zext", "sext"):
            narrow, wide = sorted(self.rng.sample(("i1",) + INTS, 2), key=BITS.get)
            source, to = (wide, narrow) if op == "trunc" else (narrow, wide)
        elif op in ("sitofp", "uitofp"):
            source, to = self.rng.choice(("i1",) + INTS), self.rng.choice(FLOATS)
        elif op in ("fptosi", "fptoui"):
            source, to = self.rng.choice(FLOATS), self.rng.choice(INTS)
        else:
            source, to = ("float", "double") if op == "fpext" else ("double", "float")
        fits = [n for n in (2, 3, 4, 6, 8, 16) if n * max(BITS[source], BITS[to]) <= 512]
        whole = [n for n in fits if n * BITS[to] == 128 or n * BITS[source] == 128]
        n = self.rng.choice(whole if whole and self.rng.random() < 0.7 else fits)
        s, t = self.vector(source, n), self.vector(to, n)
        if op in ("fptosi", "fptoui"):
            # (Numbers that fit: any other gives poison.)
            wide = BITS[to] - (op == "fptosi")
            keep = min(wide, 52 if source == "double" else 32)
            lines += [f"%n = load <{n} x i64>, ptr %a, align 1", f"%k = lshr <{n} x i64> %n, <{', '.join([f'i64 {64 - keep}'] * n)}>", f"%u = uitofp <{n} x i64> %k to {s}",
                      f"%half = fmul {s} %u, <{', '.join([f'{source} 0.5'] * n)}>", f"%s = icmp slt <{n} x i64> %n, zeroinitializer"]
            if op == "fptosi":
                lines += [f"%neg = fneg {s} %half", f"%x = select <{n} x i1> %s, {s} %neg, {s} %half"]
            else:
                lines.append(f"%x = select <{n} x i1> %s, {s} %half, {s} %half")
            x = "%x"
        else:
            x = self.load(lines, "x", source, n, "%a")
        return f"{op} {s} {x} to {t}", t, to

    def shuffle(self, lines):
        rng = self.rng
        elem = rng.choice(INTS + FLOATS + ("i1",))
        n = self.count(elem)
        m = n if rng.random() < 0.7 else self.count(elem)
        t = self.vector(elem, n)
        x = self.load(lines, "x", elem, n, "%a")
        y = rng.choice([None, None, "poison", "zeroinitializer"]) or self.load(lines, "y", elem, n, "%b")
        shape = rng.randrange(10)
        start, step = rng.randrange(2 * n), rng.choice((1, 1, 1, 2))
        if shape < 4:
            mask = [rng.randrange(2 * n) for _ in range(m)]
        elif shape < 6:  # some along
            mask = [(start + step * k) % (2 * n) for k in range(m)]
        elif shape == 6:  # by turns
            half = rng.choice((0, n // 2))
            mask = [(k // 2 + half) % n + (n if k & 1 else 0) for k in range(m)]
        elif shape == 7:  # one everywhere
            mask = [start] * m
        elif shape == 8:  # of one operand
            mask = [rng.randrange(n) for _ in range(m)]
        else:  # each in its place
            mask = [k % n + rng.choice((0, n)) for k in range(m)]
        if y == "poison":
            mask = [k % n for k in mask]
        lines.append(f"%s = shufflevector {t} {x}, {t} {y}, <{m} x i32> <{', '.join(f'i32 {k}' for k in mask)}>")
        return f"freeze {self.vector(elem, m)} %s", self.vector(elem, m), elem

    def insert(self, lines):
        rng = self.rng
        elem = rng.choice(INTS + FLOATS + ("i1",))
        n = self.count(elem)
        t = self.vector(elem, n)
        at = rng.randrange(n)
        base = "zeroinitializer" if rng.random() < 0.2 else self.load(lines, "x", elem, n, "%a")
        lines.append(f"%e = load {elem if elem != 'i1' else 'i8'}, ptr %b, align 1")
        if elem == "i1":
            lines.append("%e1 = trunc i8 %e to i1")
        index = f"i64 {at}"
        if rng.random() < 0.15:
            lines += ["%i8 = load i8, ptr %c, align 1", f"%i = urem i8 %i8, {n}", "%index = zext i8 %i to i64"]
            index = "i64 %index"
        return f"insertelement {t} {base}, {elem} {'%e1' if elem == 'i1' else '%e'}, {index}", t, elem

    def build(self, lines):
        """A whole vector, one element after another, as _mm_set_ps and its like are."""
        elem = self.rng.choice(INTS + FLOATS)
        n = self.count(elem, 128)
        t = self.vector(elem, n)
        order = list(range(n))
        if self.rng.random() < 0.4:
            self.rng.shuffle(order)
        last = "poison"
        for k in order:
            lines += [f"%p{k} = getelementptr {elem}, ptr %a, i64 {self.rng.randrange(8)}", f"%e{k} = load {elem}, ptr %p{k}, align 1", f"%v{k} = insertelement {t} {last}, {elem} %e{k}, i64 {k}"]
            last = f"%v{k}"
        return f"freeze {t} {last}", t, elem

    def extract(self, lines):
        elem = self.rng.choice(INTS + FLOATS + ("i1",))
        n = self.count(elem)
        x = self.load(lines, "x", elem, n, "%a")
        index = f"i64 {self.rng.randrange(n)}"
        if self.rng.random() < 0.2:
            lines += ["%i8 = load i8, ptr %c, align 1", f"%i = urem i8 %i8, {n}", "%index = zext i8 %i to i64"]
            index = "i64 %index"
        what = f"extractelement {self.vector(elem, n)} {x}, {index}"
        if elem in FLOATS:
            return what, elem, elem
        lines.append(f"%e = {what}")
        if elem == "i64":
            return "freeze i64 %e", elem, elem
        return f"{self.rng.choice(('zext', 'sext'))} {elem} %e to i64", "i64", "i64"

    def intrinsic(self, lines):
        rng = self.rng
        elem = rng.choice(INTS + FLOATS)
        n = self.count(elem)
        t = self.vector(elem, n)
        x, y, z = self.load(lines, "x", elem, n, "%a"), self.operand(lines, "y", elem, n, "%b"), "%z"
        suffix = f"v{n}{'f' if elem in FLOATS else 'i'}{BITS[elem]}"
        if elem in FLOATS:
            name = rng.choice(("fabs", "copysign", "sqrt", "fmuladd", "maxnum", "minnum", "floor", "ceil", "trunc", "rint", "nearbyint"))
            count = 3 if name == "fmuladd" else 2 if name in ("copysign", "maxnum", "minnum") else 1
            if name in ("maxnum", "minnum"):  # (either zero may be the greater one)
                zero = f"<{', '.join([f'{elem} 0.0'] * n)}>"
                lines += [f"%xz = fcmp oeq {t} {x}, {zero}", f"%x1 = select <{n} x i1> %xz, {t} {zero}, {t} {x}", f"%yz = fcmp oeq {t} {y}, {zero}", f"%y1 = select <{n} x i1> %yz, {t} {zero}, {t} {y}"]
                x, y = "%x1", "%y1"
        else:
            name = rng.choice(("smax", "smin", "umax", "umin", "uadd.sat", "sadd.sat", "usub.sat", "ssub.sat", "abs", "ctpop"))
            count = 1 if name in ("abs", "ctpop") else 2
        if count == 3:
            self.load(lines, "z", elem, n, "%c")
        args = [f"{t} {v}" for v in (x, y, z)[:count]] + (["i1 false"] if name == "abs" else [])
        self.declared.add(f"declare {t} @llvm.{name}.{suffix}({', '.join([t] * count + (['i1'] if name == 'abs' else []))})")
        return f"call {t} @llvm.{name}.{suffix}({', '.join(args)})", t, elem

    def reduce(self, lines):
        rng = self.rng
        elem = rng.choice(INTS)  # (those of floats the interpreter does not do: codegen/vector_sums.ll)
        n = self.count(elem)
        t = self.vector(elem, n)
        x = self.load(lines, "x", elem, n, "%a")
        name = rng.choice(("add", "mul", "and", "or", "xor", "smax", "smin", "umax", "umin"))
        self.declared.add(f"declare {elem} @llvm.vector.reduce.{name}.v{n}{elem}({t})")
        return f"call {elem} @llvm.vector.reduce.{name}.v{n}{elem}({t} {x})", elem, elem

    def scalar(self, lines):
        rng = self.rng
        elem = rng.choice(("float", "double", "i32", "i64"))
        lines += [f"%x = load {elem}, ptr %a, align 1", f"%y = load {elem}, ptr %b, align 1"]
        if elem in FLOATS:
            name, suffix = rng.choice(("floor", "ceil", "trunc", "rint", "maxnum", "minnum")), f"f{BITS[elem]}"
            two = name in ("maxnum", "minnum")
            if two:
                lines += [f"%xz = fcmp oeq {elem} %x, 0.0", f"%x1 = select i1 %xz, {elem} 0.0, {elem} %x", f"%yz = fcmp oeq {elem} %y, 0.0", f"%y1 = select i1 %yz, {elem} 0.0, {elem} %y"]
            self.declared.add(f"declare {elem} @llvm.{name}.{suffix}({', '.join([elem] * (1 + two))})")
            return f"call {elem} @llvm.{name}.{suffix}({f'{elem} %x1, {elem} %y1' if two else f'{elem} %x'})", elem, elem
        if rng.random() < 0.5:
            self.declared.add(f"declare {elem} @llvm.ctpop.{elem}({elem})")
            return f"call {elem} @llvm.ctpop.{elem}({elem} %x)", elem, elem
        lines.append(f"%o = or {elem} %x, 256")
        self.declared.add(f"declare {elem} @llvm.cttz.{elem}({elem}, i1)")
        return f"call {elem} @llvm.cttz.{elem}({elem} %o, i1 true)", elem, elem

    KINDS = ["binary"] * 3 + ["shift"] * 2 + ["compare"] * 2 + ["compare_bits", "bits_to_mask"] + ["select"] * 2 + ["compare_select"] * 2 + ["cast"] * 4 + ["shuffle"] * 5 + \
            ["insert", "build", "extract"] + ["intrinsic"] * 3 + ["reduce", "scalar"]

    def inputs(self):
        """Three times 512 bytes for each round. (Read as any type: each round is of one, with hard cases.)"""
        out = bytearray()
        for r in range(ROUNDS):
            for _ in range(3):
                kind = ("i8", "float", "i16", "double", "i32", "i64")[r % 6]
                pack = {"i8": "<B", "i16": "<H", "i32": "<I", "i64": "<Q", "float": "<f", "double": "<d"}[kind]
                for _ in range(512 * 8 // BITS[kind]):
                    out += struct.pack(pack, HARD["f"](self.rng) if kind in FLOATS else HARD["i"](self.rng, BITS[kind]))
        return bytes(out)

    def module(self):
        data = self.inputs()
        table = ", ".join(f"ptr @f{k}" for k in range(len(self.functions)))
        n = len(self.functions)
        return f"""target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"
@inputs = internal global [{len(data)} x i8] c"{''.join(f'{chr(92)}{b:02X}' for b in data)}", align 16
@out = internal global [384 x i8] zeroinitializer, align 16
@table = internal global [{n} x ptr] [{table}]
@line = internal constant [15 x i8] c"%d %d %016llx\\0A\\00"
declare i32 @printf(ptr, ...)
{chr(10).join(sorted(self.declared))}
{chr(10).join(self.functions)}
define i32 @main() #1 {{
entry:
  br label %next
next:
  %k = phi i64 [ 0, %entry ], [ %k.more, %done ]
  %f.at = getelementptr [{n} x ptr], ptr @table, i64 0, i64 %k
  %f = load ptr, ptr %f.at
  br label %round
round:
  %r = phi i64 [ 0, %next ], [ %r.more, %print ]
  %r.at = mul i64 %r, 1536
  %a = getelementptr i8, ptr @inputs, i64 %r.at
  %b = getelementptr i8, ptr %a, i64 512
  %c = getelementptr i8, ptr %a, i64 1024
  call void %f(ptr @out, ptr %a, ptr %b, ptr %c)
  br label %sum
sum:
  %j = phi i64 [ 0, %round ], [ %j.more, %sum ]
  %h = phi i64 [ 1469598103934665603, %round ], [ %h.more, %sum ]
  %w.at = getelementptr i8, ptr @out, i64 %j
  %w = load i64, ptr %w.at
  store i64 0, ptr %w.at
  %h.x = xor i64 %h, %w
  %h.m = mul i64 %h.x, 1099511628211
  %h.s = lshr i64 %h.m, 29
  %h.more = xor i64 %h.m, %h.s
  %j.more = add i64 %j, 8
  %j.end = icmp eq i64 %j.more, 384
  br i1 %j.end, label %print, label %sum
print:
  %k32 = trunc i64 %k to i32
  %r32 = trunc i64 %r to i32
  %p = call i32 (ptr, ...) @printf(ptr @line, i32 %k32, i32 %r32, i64 %h.more)
  %r.more = add i64 %r, 1
  %r.end = icmp eq i64 %r.more, {ROUNDS}
  br i1 %r.end, label %done, label %round
done:
  %k.more = add i64 %k, 1
  %k.end = icmp eq i64 %k.more, {n}
  br i1 %k.end, label %end, label %next
end:
  ret i32 0
}}
attributes #0 = {{ noinline nounwind "target-features"="{self.features}" }}
attributes #1 = {{ noinline nounwind }}
"""


def one_module(seed, level, backend, objrun, clang, work):
    """What went wrong, or None."""
    maker = Maker(random.Random(seed * 10 + level), FEATURES[level])
    for k in range(FUNCTIONS):
        maker.add_loop() if k % 5 == 0 else maker.add_tangle() if k % 5 == 1 else maker.add()
    base = os.path.join(work, f"vector-{seed}-{level}")
    with open(base + ".ll", "w", encoding="utf-8") as f:
        f.write(maker.module())

    def run(*command):
        r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=300)
        if r.returncode:
            raise RuntimeError(f"{' '.join(command)}: exit status {r.returncode}\n{r.stdout[-300:]}{r.stderr[:1500]}")
        return r.stdout.splitlines()

    try:
        right = run(objrun, base + ".ll")
        run(backend, "compile", base + ".ll", "-o", base + ".ours.obj")
        results = {"our code generator": run(objrun, base + ".ours.obj")}
        run(backend, "compile", "--opt", base + ".ll", "-o", base + ".opt.obj")
        results["our optimizer"] = run(objrun, base + ".opt.obj")
        if clang:
            run(clang, "--target=x86_64-pc-windows-msvc", "-O1", "-w", "-c", "-x", "ir", base + ".ll", "-o", base + ".llvm.obj")
            results["LLVM"] = run(objrun, base + ".llvm.obj")
    except (RuntimeError, subprocess.TimeoutExpired) as e:
        return f"seed {seed}, {FEATURES[level]}: {e}"
    wrong = []
    for who, lines in results.items():
        bad = {}
        for want, got in zip(right, lines + [""] * (len(right) - len(lines))):
            if want != got:
                bad.setdefault(int(want.split()[0]), []).append(want.split()[1])
        wrong += [f"{base}.ll: {who} and the interpreter differ in @f{k}, rounds {', '.join(rounds)}: {maker.names[k]}" for k, rounds in list(bad.items())[:20]]
    return "\n".join(wrong) or None


def main():
    if not sys.platform.startswith("linux") or platform.machine() not in ("x86_64", "AMD64"):
        print("SKIPPED: ucc-objrun runs objects on Linux x86-64 only")
        return 0
    backend, objrun, work = sys.argv[1:4]
    first, count = int(sys.argv[4]) if len(sys.argv) > 4 else 1, int(sys.argv[5]) if len(sys.argv) > 5 else 2
    os.makedirs(work, exist_ok=True)
    clang = find_clang()
    with ThreadPoolExecutor(min(4, os.cpu_count() or 1)) as pool:
        jobs = [pool.submit(one_module, seed, level, backend, objrun, clang, work) for seed in range(first, first + count) for level in range(len(FEATURES))]
        wrong = [text for text in (job.result() for job in jobs) if text]
    if wrong:
        print("\n".join(wrong))
        return 1
    print(f"{count * len(FEATURES) * FUNCTIONS} operations on vectors")
    return 0


if __name__ == "__main__":
    sys.exit(main())
