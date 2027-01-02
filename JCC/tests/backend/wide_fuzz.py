#!/usr/bin/env python3
"""Random C++ programs of the kinds Csmith and YARPGen don't write, through our backend and LLVM, compared
(docs/backend-testing.md).

    python3 tests/backend/wide_fuzz.py <jcc-backend> <jcc-objrun> --work <dir> [--clang <clang>] [--jcc-frontend <exe>]
        [--seeds FROM TO | --seconds N] [--backends ours-opt,ours,ours-on-O2,mixed] [--only <kinds>] [--reduce] [-j N]

A program is made from its seed. It has a few structs, global arrays and functions, and what it computes goes into a
checksum that each function prints as it goes on, so the first line that differs says where to look. What it is
made of:

    int       numbers of 8 to 64 bits, signed and unsigned, mixed as C mixes them; bit counts, rotations, saturation
    float     float and double: arithmetic, compares with NaN and signed zeros, conversions both ways
    vector    SSE to SSE4.2 intrinsics on __m128, __m128d and __m128i, loads and stores of whole and part vectors
    struct    structs of mixed fields, arrays, bit-fields, unions and vectors: copied, passed and returned by value
    pointer   pointers that may or may not mean the same variable, bytes of one type written through another
    switch    dense, sparse, falling through, on every width
    object    classes with virtual functions, constructors and destructors, lambdas, function pointers, varargs
    throw     exceptions through all of that
    atomic    interlocked operations and volatile variables
    loop      arrays on the stack, summed, filled, copied and searched, with counters of every width, up and down,
              with pointers that walk, a loop in a loop, and loops made of goto: some with two ways in, state machines,
              switches into a loop, a number in memory that each round reads and writes, variables that change places each round,
              the address of one handed to the next round; memory of any size from the stack

    call      functions that end in a call of another with what they were given in another order, through pointers too, and
              small functions that only read, called again and again

`--only int,float` leaves the other kinds out. Every program is defined behaviour in LLVM IR: a signed operation that
could overflow (the generator keeps the range of every expression) is done on unsigned numbers, indices are masked,
conversions of floats are guarded, and NaNs count as one value, since which NaN an operation gives is not promised.

The reference is LLVM -O0. A program that differs while LLVM's -O2 object differs from the reference too is reported as
"disputed" and not counted against us, and so is a mixed one that differs with both halves made by LLVM. A failure stays in <work>/<seed>; `--reduce` cuts it down to a small program
(small.cpp there). Exit status 1 if there is one.
"""
import argparse
import concurrent.futures
import os
import random
import re
import shutil
import subprocess
import sys
import time

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(REPO, "tools", "backend"))
import backends  # noqa: E402
import split_module  # noqa: E402
CONFORMANCE = os.path.join(REPO, "tests", "conformance")
SYSROOT = os.path.join(CONFORMANCE, "sysroot", "include")
TARGET = "--target=x86_64-pc-windows-msvc"
FEATURES = ["-msse4.2"]
KINDS = ("int", "float", "vector", "struct", "pointer", "switch", "object", "throw", "atomic", "loop", "call")

INTS = {"i8": (8, True), "u8": (8, False), "i16": (16, True), "u16": (16, False), "i32": (32, True), "u32": (32, False), "i64": (64, True), "u64": (64, False)}
FLOATS = ("f32", "f64")
VECTORS = ("v4f", "v2d", "vi")

DEBUG_MARK = "// with debug information"
HEAD = '''#include <stdio.h>
#include <string.h>
#include <stdarg.h>
#include <smmintrin.h>
typedef signed char i8; typedef unsigned char u8; typedef short i16; typedef unsigned short u16;
typedef int i32; typedef unsigned u32; typedef long long i64; typedef unsigned long long u64;
typedef float f32; typedef double f64; typedef __m128 v4f; typedef __m128d v2d; typedef __m128i vi;
#define NOINLINE __declspec(noinline)
static u64 sum = 1; static int fuel;
NOINLINE static void h(u64 x) { sum = (sum ^ x) * 0x100000001B3ull; sum ^= sum >> 29; }
static void h(i8 x) { h((u64)x); } static void h(u8 x) { h((u64)x); } static void h(i16 x) { h((u64)x); } static void h(u16 x) { h((u64)x); }
static void h(i32 x) { h((u64)x); } static void h(u32 x) { h((u64)x); } static void h(i64 x) { h((u64)x); } static void h(bool x) { h((u64)x); }
NOINLINE static void h(f64 x) { u64 b = 0x7ff8; if (x == x) memcpy(&b, &x, 8); h(b); }
static void h(f32 x) { h((f64)x); }
NOINLINE static void h(vi x) { u64 a[2]; _mm_storeu_si128((vi*)a, x); h(a[0]); h(a[1]); }
NOINLINE static void h(v4f x) { f32 a[4]; _mm_storeu_ps(a, x); h(a[0]); h(a[1]); h(a[2]); h(a[3]); }
NOINLINE static void h(v2d x) { f64 a[2]; _mm_storeu_pd(a, x); h(a[0]); h(a[1]); }
static void line(int n) { printf("%d %016llx\\n", n, sum); }
static i32 to_i32(f64 x) { return x > -2147483000.0 && x < 2147483000.0 ? (i32)x : 7; }
static u32 to_u32(f64 x) { return x > -0.5 && x < 4294967000.0 ? (u32)x : 9; }
static i64 to_i64(f64 x) { return x > -9.0e18 && x < 9.0e18 ? (i64)x : -7; }
static u64 to_u64(f64 x) { return x > -0.5 && x < 1.8e19 ? (u64)x : 11; }
static i8 to_i8(f32 x) { return x > -128.0f && x < 127.0f ? (i8)x : 3; }
static u16 to_u16(f32 x) { return x >= 0.0f && x < 65535.0f ? (u16)x : 5; }
static v4f clean(v4f x) { return _mm_and_ps(x, _mm_cmpord_ps(x, x)); }
static v2d clean(v2d x) { return _mm_and_pd(x, _mm_cmpord_pd(x, x)); }
static f32 clean(f32 x) { return x == x ? x : 1.5f; }
static f64 clean(f64 x) { return x == x ? x : 2.5; }
template <class T, class F> static T bits(F x) { T r; static_assert(sizeof(T) == sizeof(F), ""); memcpy(&r, &x, sizeof r); return r; }
template <class T> static T rotl(T x, int n) { return (T)((x << (n & (sizeof(T) * 8 - 1))) | (x >> ((0 - n) & (sizeof(T) * 8 - 1)))); }
template <class T> static T smaller(T a, T b) { return b < a ? b : a; }
template <class T> static T larger(T a, T b) { return a < b ? b : a; }
template <class T> static T clamped(T x, T a, T b) { return x < a ? a : x > b ? b : x; }
template <class T> static void swapped(T& a, T& b) { T c = a; a = b; b = c; }
'''
OBJECTS = '''struct Watch { i32 v; Watch(i32 x) : v(x) { h(v); } Watch(const Watch& o) : v(o.v ^ 5) { h(v); } ~Watch() { h(~v); } Watch& operator=(const Watch& o) { v = o.v + 0u; return *this; } };
struct Base { i32 b; Base(i32 x) : b(x) {} virtual i64 one(i32 x) { return (i64)x + b; } virtual f64 two(f64 x, u8 y) { return x * y; } virtual ~Base() { h(b); } };
struct Left : Base { f32 f; Left(i32 x) : Base(x), f((f32)x) {} i64 one(i32 x) override { return (i64)x * b; } };
struct Other { i16 o; Other(i32 x) : o((i16)x) {} virtual i32 three(i16 x) { return x - o; } virtual ~Other() { h(o); } };
struct Both : Left, Other { u64 q; Both(i32 x) : Left(x), Other(x), q((u64)x * 77) {} i32 three(i16 x) override { return (i32)(q >> 40) ^ x; } f64 two(f64 x, u8 y) override { return x - y + f; } };
NOINLINE static i64 many(int n, ...) { va_list a; va_start(a, n); i64 r = n; for (int i = 0; i < n; i++) { switch (i & 3) { case 0: r += (u32)va_arg(a, i32); break; case 1: { f64 d = va_arg(a, f64); r ^= to_i32(d); break; } case 2: r = (i64)((u64)r + va_arg(a, u64)); break; default: r ^= va_arg(a, i32); } } va_end(a); return r; }
NOINLINE static void raise(u32 k) { switch (k % 7) { case 0: throw (i32)k; case 1: throw (f64)k * 0.5; case 2: throw Watch((i32)k); case 3: throw (u16)k; default: h(k); } }
'''


class Value:
    """An expression of an integer type and the numbers it may be."""
    __slots__ = ("text", "type", "lo", "hi")

    def __init__(self, text, type, lo=None, hi=None):
        self.text, self.type = text, type
        a, b = limits(type)
        self.lo, self.hi = (a, b) if lo is None or lo < a or hi > b else (lo, hi)


def limits(type):
    bits, signed = INTS[type]
    return (-(1 << bits - 1), (1 << bits - 1) - 1) if signed else (0, (1 << bits) - 1)


def promoted(type):
    return "i32" if INTS[type][0] < 32 else type


def common(a, b):
    a, b = promoted(a), promoted(b)
    if a == b:
        return a
    (wa, sa), (wb, sb) = INTS[a], INTS[b]
    return a if wa > wb or (wa == wb and not sa) else b


def unsigned(type):
    return "u" + type[1:]


def literal(n, type):
    if type == "i64" and n == -(1 << 63):
        return "(-9223372036854775807ll - 1)"
    if type == "i32" and n == -(1 << 31):
        return "(-2147483647 - 1)"
    text = str(n) + {"u32": "u", "i64": "ll", "u64": "ull"}.get(type, "")
    text = f"({text})" if n < 0 else text
    return text if INTS[type][0] >= 32 else f"({type}){text}"


class Struct:
    def __init__(self, name):
        self.name = name
        self.fields = []  # (path, type): what can be read and written: scalars and vectors
        self.parts = []   # (path, struct): structs inside


def literal_at(n, type):
    lo, hi = limits(type)
    return max(lo, min(hi, n))


class Program:
    """The C++ text of one seed."""

    def __init__(self, seed, kinds=KINDS):
        self.r = random.Random(seed)
        r = self.r
        # A program is about a few kinds of code, so that they meet often enough.
        self.kinds = set(k for k in kinds if r.random() < .6) or {r.choice(kinds)}
        if not self.kinds & {"int", "float", "vector"}:
            self.kinds.add(r.choice([k for k in ("int", "float", "vector") if k in kinds] or ["int"]))
        self.names = 0
        self.indexing = self.handler = False
        self.structs = []
        self.functions = []  # (name, result type, parameter types)
        self.scalars = list(INTS) if "int" in self.kinds else r.sample(sorted(INTS), 3)
        if "i32" not in self.scalars:
            self.scalars.append("i32")
        self.types = list(self.scalars)
        if "float" in self.kinds:
            self.types += FLOATS * 3
        if "vector" in self.kinds:
            self.types += VECTORS * 3
        out = [HEAD, OBJECTS]
        if "struct" in self.kinds:
            for _ in range(r.randint(1, 4)):
                out.append(self.struct())
        self.globals = []  # (name, type, count)
        for type in sorted(set(self.types)) + r.sample(self.types, 2):
            count = r.choice((1, 4, 8, 16, 16, 32))
            name = self.name("g")
            values = [self.constant(type) for _ in range(r.randint(0, min(count, 8)))]
            how = r.choice(("static ", "static ", "", "alignas(16) static ", "alignas(16) ", "static thread_local "))
            if type in VECTORS:
                out.append(f"{how}{type} {name}[{count}];")
            else:
                out.append(f"{how}{type} {name}[{count}] = {{{', '.join(values)}}};")
            self.globals.append((name, type, count))
        self.scope, self.counters, self.fixed, self.readers = [], {}, set(), []  # (readers: as functions)
        if "call" in self.kinds:
            for _ in range(r.randint(1, 4)):
                out.append(self.reader())
        for f in range(r.randint(2, 5) + (2 if "call" in self.kinds else 0)):
            out.append(self.function(f))
        out.append(self.main())
        # (Some are compiled with debug information, which must not change what a program does.)
        self.text = "\n".join(([DEBUG_MARK] if r.random() < .25 else []) + out) + "\n"

    def name(self, prefix):
        self.names += 1
        return f"{prefix}{self.names}"

    def struct(self):
        r = self.r
        s = Struct(self.name("S"))
        lines = []
        few = r.random() < .5  # small ones go in registers
        for _ in range(r.randint(1, 3) if few else r.randint(2, 7)):
            f, kind = self.name("m"), r.random()
            if kind < .12 and self.structs:
                inner = r.choice(self.structs)
                lines.append(f"  {inner.name} {f};")
                s.parts.append((f, inner))
                s.fields += [(f"{f}.{p}", t) for p, t in inner.fields]
            elif kind < .27:
                type, n = r.choice(self.types), r.choice((2, 3, 4))
                lines.append(f"  {type} {f}[{n}];")
                s.fields += [(f"{f}[{i}]", type) for i in range(n)]
            elif kind < .42:
                for _ in range(r.randint(1, 4)):
                    f, type = self.name("m"), r.choice(self.scalars)
                    lines.append(f"  {type} {f} : {r.randint(1, INTS[type][0])};")
                    s.fields.append((f, type + ":"))
            elif kind < .5:
                a, b = r.choice((("u32", "f32"), ("u64", "f64"), ("i64", "i32"), ("u16", "u8")))
                x, y = self.name("m"), self.name("m")
                lines.append(f"  union {{ {a} {x}; {b} {y}; }};")
                s.fields.append((x, a))  # (the other half is only written: a NaN's bits are nobody's business)
                if b in INTS:
                    s.fields.append((y, b))
            else:
                type = r.choice(self.types)
                lines.append(f"  {type} {f};")
                s.fields.append((f, type))
        if len(s.fields) > 24:
            s.fields = r.sample(s.fields, 24)
        hashes = " ".join(f"h(({t.rstrip(':')})x.{p});" for p, t in s.fields)
        self.structs.append(s)
        return f"struct {s.name} {{\n" + "\n".join(lines) + f"\n}};\nNOINLINE static void h(const {s.name}& x) {{ {hashes} }}"

    # ---- values --------------------------------------------------------------------------------------

    def constant(self, type):
        r = self.r
        if type in INTS:
            lo, hi = limits(type)
            n = r.choice((r.randint(-3, 9), r.randint(-3, 9), 1 << r.randrange(INTS[type][0]), (1 << r.randrange(INTS[type][0])) - 1, r.randint(lo, hi), lo, hi, r.randint(-300, 300)))
            return literal(max(lo, min(hi, n)), type)
        if type in FLOATS:
            text = r.choice(("0.0", "-0.0", "1.0", "-1.0", "0.5", "2.0", "%d.0" % r.randint(-9, 99), "%.3f" % r.uniform(-20, 20), "%.6e" % (r.uniform(-1, 1) * 10 ** r.randint(-12, 12)), "16777217.0", "0.1"))
            text += "f" if type == "f32" else ""
            return f"({text})" if text[0] == "-" else text
        if type == "v4f":
            return r.choice(("_mm_setzero_ps()", "_mm_set1_ps(%s)" % self.constant("f32"), "_mm_setr_ps(%s)" % ", ".join(self.constant("f32") for _ in range(4))))
        if type == "v2d":
            return r.choice(("_mm_setzero_pd()", "_mm_set1_pd(%s)" % self.constant("f64"), "_mm_setr_pd(%s)" % ", ".join(self.constant("f64") for _ in range(2))))
        return r.choice(("_mm_setzero_si128()", "_mm_set1_epi32(%s)" % self.constant("i32"), "_mm_set1_epi8(%s)" % self.constant("i8"), "_mm_set1_epi16(%s)" % self.constant("i16"),
                         "_mm_setr_epi32(%s)" % ", ".join(self.constant("i32") for _ in range(4)), "_mm_setr_epi16(%s)" % ", ".join(self.constant("i16") for _ in range(8)),
                         "_mm_setr_epi8(%s)" % ", ".join(self.constant("i8") for _ in range(16)), "_mm_set_epi64x(%s, %s)" % (self.constant("i64"), self.constant("i64"))))

    def places(self, type, write=False):
        """The variables, elements and fields of a type in scope, as text."""
        found = [n for n, t in self.scope if t == type and not (write and n in self.fixed)]
        for n, t in self.scope:
            if isinstance(t, Struct):
                # (A bit-field of an unsigned type is an int where it is read, if it fits in one.)
                found += [f"(({type}){n}.{p})" if u[-1] == ":" and not write else f"{n}.{p}" for p, u in t.fields if u.rstrip(":") == type][:6]
            elif t == "*" + type:
                found.append("*" + n)
            elif t[0] == "[" and t[1] == type and not (write and n in self.fixed):
                found.append((n, t[2]))
        for n, t, count in self.globals:
            if t == type:
                found.append((n, count))
        return found

    def place(self, type, write=False):
        """One of them, or None."""
        found = self.places(type, write)
        if not found:
            return None
        one = self.r.choice(found)
        return one if isinstance(one, str) else f"{one[0]}[{self.index(one[1])}]"

    def index(self, count):
        r = self.r
        small = [n for n, (lo, hi) in self.counters.items() if 0 <= lo and hi < count]
        if small and r.random() < .7:
            return r.choice(small)
        if count == 1 or self.indexing or r.random() < .4:
            return str(r.randrange(count))
        self.indexing = True
        text = f"{self.integer(1).text} & {count - 1}" if r.random() < .8 else f"(u32){self.integer(1).text} % {count}u"
        self.indexing = False
        return text

    def read(self, type):
        return (self.place(type) if self.r.random() < .9 else None) or self.constant(type)

    def integer(self, depth):
        r = self.r
        if depth <= 0 or r.random() < .12:
            if self.counters and r.random() < .25:
                n = r.choice(list(self.counters))
                return Value(n, "i32", *self.counters[n])
            type = r.choice(self.scalars)
            if r.random() < .2:
                n = r.randint(*r.choice(((0, 9), (-9, 300), limits(type))))
                n = max(limits(type)[0], min(limits(type)[1], n))
                return Value(literal(n, type), type, n, n)
            return Value(self.read(type), type)
        kind = r.random()
        if kind < .42:
            return self.arithmetic(self.integer(depth - 1), self.integer(depth - 1), r.choice("+-*+-*&|^"))
        if kind < .5:
            a, b = self.integer(depth - 1), self.integer(depth - 1)
            if r.random() < .6:
                t = b.type
                n = r.choice((2, 3, 5, 7, 8, 10, 16, 60, 100, 127, 255, 1000, 4096, 65537, -1, -2, -3, -8, -7))
                if not limits(t)[0] <= n <= limits(t)[1]:
                    n = 7
                b = Value(literal(n, t), t, n, n)
            elif b.lo <= 0 <= b.hi:
                b = Value(f"({b.text} | 1)", promoted(b.type))
            t = common(a.type, b.type)
            if INTS[t][1] and a.lo == limits(t)[0] and b.lo <= -1 <= b.hi:
                a, b, t = Value(f"({unsigned(t)}){a.text}", unsigned(t)), Value(f"({unsigned(t)}){b.text}", unsigned(t)), unsigned(t)
            return Value(f"({a.text} {r.choice('/%')} {b.text})", t)
        if kind < .6:
            a, t = self.integer(depth - 1), None
            t = promoted(a.type)
            n = r.randrange(INTS[t][0])
            by = str(n) if r.random() < .6 else f"({self.integer(depth - 1).text} & {INTS[t][0] - 1})"
            if r.random() < .5:
                return Value(f"({a.text} << {by})", t)
            return Value(f"({a.text} >> {by})", t, min(a.lo, 0), max(a.hi, 0)) if limits(t)[0] <= a.lo else Value(f"({a.text} >> {by})", t)
        if kind < .68:
            return Value(f"({self.condition(depth - 1)})", "i32", 0, 1) if r.random() < .7 else Value(f"(i32)({self.condition(depth - 1)})", "i32", 0, 1)
        if kind < .74:
            a, b = self.integer(depth - 1), self.integer(depth - 1)
            t = common(a.type, b.type)
            same = limits(t)[0] <= min(a.lo, b.lo)
            return Value(f"({self.condition(depth - 1)} ? {a.text} : {b.text})", t, *((min(a.lo, b.lo), max(a.hi, b.hi)) if same else ()))
        if kind < .8:
            a = self.integer(depth - 1)
            t = promoted(a.type)
            if r.random() < .5:
                return Value(f"(~{a.text})", t, ~a.hi, ~a.lo) if INTS[t][1] else Value(f"(~{a.text})", t)
            if INTS[t][1] and a.lo == limits(t)[0]:
                return Value(f"(0u - ({unsigned(t)}){a.text})", unsigned(t))
            return Value(f"(-{a.text})", t, -a.hi, -a.lo) if INTS[t][1] else Value(f"(-{a.text})", t)
        if kind < .9:
            a, t = self.integer(depth - 1), r.choice(self.scalars)
            fits = limits(t)[0] <= a.lo and a.hi <= limits(t)[1]
            return Value(f"({t}){a.text}", t, *((a.lo, a.hi) if fits else ()))
        return self.special_integer(depth)

    def arithmetic(self, a, b, op):
        t = common(a.type, b.type)
        if op in "+-*" and INTS[t][1]:
            ends = [a.lo + b.lo, a.hi + b.hi] if op == "+" else [a.lo - b.hi, a.hi - b.lo] if op == "-" else [x * y for x in (a.lo, a.hi) for y in (b.lo, b.hi)]
            lo, hi = limits(t)
            if min(ends) < lo or max(ends) > hi:
                t = unsigned(t)
                return Value(f"(({t}){a.text} {op} ({t}){b.text})", t)
            return Value(f"({a.text} {op} {b.text})", t, min(ends), max(ends))
        if op in "&|^" and a.lo >= 0 and b.lo >= 0:
            return Value(f"({a.text} {op} {b.text})", t, 0, min(a.hi, b.hi) if op == "&" else (1 << max(a.hi, b.hi).bit_length()) - 1)
        return Value(f"({a.text} {op} {b.text})", t)

    def special_integer(self, depth):
        r = self.r
        inner = lambda t: f"({t}){self.integer(depth - 1).text}"
        choices = [
            lambda: Value(f"__builtin_popcount({inner('u32')})", "i32", 0, 32),
            lambda: Value(f"__builtin_popcountll({inner('u64')})", "i32", 0, 64),
            lambda: Value(f"__builtin_clz({inner('u32')} | 1)", "i32", 0, 31),
            lambda: Value(f"__builtin_ctzll({inner('u64')} | 0x8000000000000000ull)", "i32", 0, 63),
            lambda: Value(f"__builtin_bswap32({inner('u32')})", "u32"),
            lambda: Value(f"__builtin_bswap64({inner('u64')})", "u64"),
        ]
        for t in self.scalars:
            choices.append(lambda t=t: Value(f"{r.choice(('smaller', 'larger'))}<{t}>({inner(t)}, {inner(t)})", t))
            if t[0] == "u":
                choices.append(lambda t=t: Value(f"rotl<{t}>({inner(t)}, {self.integer(0).text if r.random() < .3 else r.randrange(INTS[t][0])})", t))
            lo, hi = sorted((r.randint(-100, 300), r.randint(-100, 300)))
            if limits(t)[0] <= lo and hi <= limits(t)[1]:
                choices.append(lambda t=t, lo=lo, hi=hi: Value(f"clamped<{t}>({inner(t)}, {literal(lo, t)}, {literal(hi, t)})", t, lo, hi))
        if "float" in self.kinds:
            f = lambda: self.number(r.choice(FLOATS), depth - 1)
            for t in ("i32", "u32", "i64", "u64", "i8", "u16"):
                choices.append(lambda t=t: Value(f"to_{t}({f()})" if t not in ("i8", "u16") else f"to_{t}((f32){f()})", t))
            choices.append(lambda: Value(f"bits<u32>(clean((f32){f()}))", "u32"))
            choices.append(lambda: Value(f"bits<u64>(clean((f64){f()}))", "u64"))
        choices.append(lambda: self.turned(inner))
        found = [f for f in self.readers if f[1] in INTS]
        if found:
            choices += [lambda: Value((f := r.choice(found)) and self.call(f, depth - 1), f[1])] * 6
        if "vector" in self.kinds:
            v = lambda t: self.vector(t, depth - 1)
            more = [
                lambda: Value(f"_mm_movemask_epi8({v('vi')})", "i32", 0, 65535),
                lambda: Value(f"_mm_movemask_ps(clean({v('v4f')}))", "i32", 0, 15),
                lambda: Value(f"_mm_movemask_pd(clean({v('v2d')}))", "i32", 0, 3),
                lambda: Value(f"_mm_cvtsi128_si32({v('vi')})", "i32"),
                lambda: Value(f"_mm_cvtsi128_si64({v('vi')})", "i64"),
                lambda: Value(f"_mm_extract_epi32({v('vi')}, {r.randrange(4)})", "i32"),
                lambda: Value(f"_mm_extract_epi64({v('vi')}, {r.randrange(2)})", "i64"),
                lambda: Value(f"_mm_extract_epi16({v('vi')}, {r.randrange(8)})", "i32", 0, 65535),
                lambda: Value(f"_mm_extract_epi8({v('vi')}, {r.randrange(16)})", "i32", 0, 255),
                lambda: Value(f"_mm_cvttss_si32({v('v4f')})", "i32"),
                lambda: Value(f"_mm_cvtsd_si64({v('v2d')})", "i64"),
                lambda: Value(f"_mm_test{r.choice(('z', 'c', 'nzc'))}_si128({v('vi')}, {v('vi')})", "i32", 0, 1),
                lambda: Value(f"_mm_{r.choice(('comi', 'ucomi'))}{r.choice(('lt', 'le', 'gt', 'ge', 'eq', 'neq'))}_ss({v('v4f')}, {v('v4f')})", "i32", 0, 1),
                lambda: Value(f"_mm_comi{r.choice(('lt', 'le', 'gt', 'ge', 'eq', 'neq'))}_sd({v('v2d')}, {v('v2d')})", "i32", 0, 1),
                lambda: Value(f"_mm_crc32_{r.choice(('u8', 'u16', 'u32'))}({inner('u32')}, {inner('u8')})", "u32"),
            ]
            choices += more
        if "object" in self.kinds:
            choices.append(lambda: Value(f"many({(n := r.randint(1, 9))}, {', '.join([inner('i32'), self.number('f64', depth - 1), inner('u64'), inner('u16')][i & 3] for i in range(n))})", "i64"))
        return r.choice(choices)()

    def turned(self, inner):
        """A number put together from its own bits, or from bytes in memory: a rotation, a swap of bytes, a load."""
        r, t = self.r, self.r.choice(("u32", "u64"))
        bits, one, kind = INTS[t][0], "u" if t == "u32" else "ull", r.random()
        if kind < .4:
            sizes = [(g, INTS[u][0] // 8 * c) for g, u, c in self.globals if u in INTS and INTS[u][0] // 8 * c >= bits // 8]
            if sizes:
                g, size = r.choice(sizes)
                at, count = r.randint(0, size - bits // 8), r.choice((2, bits // 8, bits // 8))
                order = list(range(count))
                if r.random() < .4:
                    order.reverse()
                if r.random() < .15:
                    r.shuffle(order)
                return Value("(" + " | ".join(f"(({t})((const u8*){g})[{at + b}] << {i * 8})" for i, b in enumerate(order)) + ")", t)
        x = inner(t)
        if kind < .7:
            n = r.randrange(1, bits)
            other = bits - n if r.random() < .85 else r.randrange(1, bits)
            return Value(f"(({x} << {n}) {r.choice('|^+')} ({x} >> {other}))", t)
        masks = [0xFF << 8 * i for i in range(bits // 8)]
        parts = [f"(({x} {'<<' if i < bits // 16 else '>>'} {abs(bits - 8 - 16 * i)}) & {masks[bits // 8 - 1 - i]:#x}{one})" for i in range(bits // 8)]
        if r.random() < .3:
            parts.pop(r.randrange(len(parts)))
        return Value("(" + " | ".join(parts) + ")", t)

    def condition(self, depth):
        r = self.r
        kind = r.random()
        if depth > 0 and kind < .2:
            return f"({self.condition(depth - 1)} {r.choice(('&&', '||'))} {self.condition(depth - 1)})"
        if kind < .25:
            return f"!({self.condition(depth - 1)})"
        if kind > .97 or (kind > .8 and "switch" in self.kinds and r.random() < .3):  # one number in or out of ranges
            a = self.integer(min(depth - 1, 1))
            t = promoted(a.type)
            near = r.choice((0, 0, 48, 65, 97, 128, -1, 1000, *limits(t)))
            ends = sorted(literal_at(near + r.randint(-3, 40), t) for _ in range(4))
            lo, hi, lo2, hi2 = (literal(n, t) for n in ends)
            return r.choice((f"({a.text} >= {lo} && {a.text} <= {hi})", f"({a.text} < {lo} || {a.text} > {hi})", f"({a.text} == {lo} || {a.text} == {hi} || {a.text} == {hi2})",
                             f"(({a.text} >= {lo} && {a.text} <= {hi}) || ({a.text} >= {lo2} && {a.text} < {hi2}))", f"({a.text} != {lo} && {a.text} != {lo2} && {a.text} < {hi2})",
                             f"({a.text} > {lo} && {a.text} != {hi} && {self.condition(depth - 1)})"))
        op = r.choice(("<", "<=", ">", ">=", "==", "!="))
        if "float" in self.kinds and kind < .5:
            t = r.choice(FLOATS)
            return f"{self.number(t, depth - 1)} {op} {self.number(t, depth - 1)}"
        a, b = self.integer(depth - 1), self.integer(depth - 1 if r.random() < .5 else 0)
        if kind > .92:
            return f"({a.text} & {1 << r.randrange(INTS[promoted(a.type)][0] - 1)}{'ll' if INTS[promoted(a.type)][0] > 32 else ''}) != 0"
        return f"{a.text} {op} {b.text}"

    def number(self, type, depth):
        r = self.r
        if depth <= 0 or r.random() < .12:
            return self.read(type)
        inner = lambda t=type: self.number(t, depth - 1)
        kind, f = r.random(), "f" if type == "f32" else ""
        if kind < .5:
            return f"({inner()} {r.choice('+-*+-*/')} {inner()})"
        if kind < .56:
            return f"(-{inner()})"
        if kind < .66:
            a = self.integer(depth - 1)
            return f"({type}){a.text}"
        if kind < .73:
            return f"({type}){inner('f64' if type == 'f32' else 'f32')}"
        if kind < .8:
            return f"({self.condition(depth - 1)} ? {inner()} : {inner()})"
        if kind < .86:
            return f"{r.choice(('smaller', 'larger'))}<{type}>({inner()}, {inner()})"
        found = [f for f in self.readers if f[1] == type]
        if found and r.random() < .5:
            return self.call(r.choice(found), depth - 1)
        if kind < .95:
            return f"__builtin_{r.choice(('fabs', 'sqrt', 'floor', 'ceil', 'trunc'))}{f}({inner()})"
        if "vector" in self.kinds:
            return f"_mm_cvtss_f32({self.vector('v4f', depth - 1)})" if type == "f32" else f"_mm_cvtsd_f64({self.vector('v2d', depth - 1)})"
        return f"clamped<{type}>({inner()}, -2.0{f}, 7.5{f})"

    def memory(self, type, write=False):
        """(an address of 16 bytes as a pointer to `type`, whether it is known to be aligned) for loads of vectors."""
        r = self.r
        found = [(n, t, c) for n, t, c in self.globals if t in INTS or t in FLOATS]
        size = lambda t: INTS[t][0] // 8 if t in INTS else 4 if t == "f32" else 8
        want = [g for g in found if size(g[1]) * g[2] >= 16 and (g[1] == type if type in FLOATS else g[1] in INTS)]
        if not want:
            return None
        n, t, count = r.choice(want)
        room = count - 16 // size(t)
        small = [c for c, (lo, hi) in self.counters.items() if 0 <= lo and hi <= room]
        at = r.choice(small) if small and r.random() < .6 else str(r.randint(0, room))
        return f"{n} + {at}"

    def vector(self, type, depth):
        r = self.r
        if depth <= 0 or r.random() < .12:
            return self.read(type)
        v = lambda t=type: self.vector(t, depth - 1)
        n = lambda t: f"({t}){self.integer(depth - 1).text}"
        cmp = r.choice(("eq", "lt", "le", "gt", "ge", "neq", "nlt", "nle", "ord", "unord"))
        if type in ("v4f", "v2d"):
            s, e = ("ps", "ss") if type == "v4f" else ("pd", "sd")
            scalar = "f32" if type == "v4f" else "f64"
            f = lambda: self.number(scalar, depth - 1) if "float" in self.kinds else self.constant(scalar)
            lanes = 4 if type == "v4f" else 2
            at = self.memory(scalar)
            choices = [
                lambda: f"_mm_{r.choice(('add', 'sub', 'mul', 'div', 'min', 'max', 'add', 'sub', 'mul'))}_{s}({v()}, {v()})",
                lambda: f"_mm_{r.choice(('add', 'sub', 'mul', 'div', 'min', 'max'))}_{e}({v()}, {v()})",
                lambda: f"_mm_{r.choice(('and', 'or', 'xor', 'andnot'))}_{s}(clean({v()}), clean({v()}))",
                lambda: f"_mm_cmp{cmp}_{s}({v()}, {v()})",
                lambda: f"_mm_cmp{cmp}_{e}(clean({v()}), {v()})",
                lambda: f"_mm_and_{s}(_mm_cmp{cmp}_{s}({v()}, {v()}), clean({v()}))",
                lambda: f"_mm_shuffle_{s}({v()}, {v()}, {r.randrange(256 if lanes == 4 else 4)})",
                lambda: f"_mm_shuffle_{s}({v()}, {v()}, {r.randrange(256 if lanes == 4 else 4)})",
                lambda: f"_mm_unpack{r.choice(('lo', 'hi'))}_{s}({v()}, {v()})",
                lambda: f"_mm_sqrt_{s}({v()})",
                lambda: f"_mm_move_{e}({v()}, {v()})",
                lambda: f"_mm_blend_{s}({v()}, {v()}, {r.randrange(1 << lanes)})",
                lambda: f"_mm_blendv_{s}({v()}, {v()}, _mm_cmp{cmp}_{s}({v()}, {v()}))",
                lambda: f"_mm_{r.choice(('hadd', 'hsub', 'addsub'))}_{s}({v()}, {v()})",
                lambda: f"_mm_dp_{s}({v()}, {v()}, {r.randrange(256)})",
                lambda: f"_mm_round_{s}({v()}, {r.choice((0, 1, 2, 3, 8, 9, 10, 11))})",
                lambda: f"_mm_round_{e}({v()}, {v()}, {r.choice((0, 1, 2, 3))})",
                lambda: f"_mm_set1_{s}({f()})",
                lambda: f"_mm_set_{e}({f()})",
                lambda: f"_mm_setr_{s}({', '.join(f() for _ in range(lanes))})",
                lambda: f"_mm_castsi128_{s}({v('vi')})",
                lambda: f"({self.condition(depth - 1)} ? {v()} : {v()})",
            ]
            if at:
                choices += [lambda: f"_mm_loadu_{s}({at})"] * 3 + [lambda: f"_mm_load_{e}({at})", lambda: f"_mm_load1_{s}({at})"]
            if type == "v4f":
                choices += [
                    lambda: f"_mm_cvtepi32_ps({v('vi')})", lambda: f"_mm_cvtpd_ps({v('v2d')})", lambda: f"_mm_move{r.choice(('hl', 'lh'))}_ps({v()}, {v()})",
                    lambda: f"_mm_insert_ps({v()}, {v()}, {r.randrange(256)})", lambda: f"_mm_move{r.choice(('hdup', 'ldup'))}_ps({v()})",
                    lambda: f"_mm_cvtsi32_ss({v()}, {n('i32')})", lambda: f"_mm_cvtsd_ss({v()}, {v('v2d')})", lambda: f"_mm_cvtsi64_ss({v()}, {n('i64')})",
                ]
                if at:
                    choices += [lambda: f"_mm_loadl_pi({v()}, (__m64*)({at}))", lambda: f"_mm_loadh_pi({v()}, (__m64*)({at}))"]
            else:
                choices += [
                    lambda: f"_mm_cvtepi32_pd({v('vi')})", lambda: f"_mm_cvtps_pd({v('v4f')})", lambda: f"_mm_movedup_pd({v()})",
                    lambda: f"_mm_cvtsi32_sd({v()}, {n('i32')})", lambda: f"_mm_cvtss_sd({v()}, {v('v4f')})", lambda: f"_mm_cvtsi64_sd({v()}, {n('i64')})",
                ]
                if at:
                    choices += [lambda: f"_mm_loadl_pd({v()}, {at})", lambda: f"_mm_loadh_pd({v()}, {at})"]
            return r.choice(choices)()
        at = self.memory("vi")
        choices = [
            lambda: f"_mm_{r.choice(('add', 'sub'))}_epi{r.choice((8, 16, 32, 64))}({v()}, {v()})",
            lambda: f"_mm_{r.choice(('and', 'or', 'xor', 'andnot'))}_si128({v()}, {v()})",
            lambda: f"_mm_{r.choice(('adds', 'subs'))}_ep{r.choice('iu')}{r.choice((8, 16))}({v()}, {v()})",
            lambda: f"_mm_{r.choice(('min', 'max'))}_ep{r.choice('iu')}{r.choice((8, 16, 32))}({v()}, {v()})",
            lambda: f"_mm_cmp{r.choice(('eq', 'gt'))}_epi{r.choice((8, 16, 32, 64))}({v()}, {v()})",
            lambda: f"_mm_cmplt_epi{r.choice((8, 16, 32))}({v()}, {v()})",
            lambda: f"_mm_{r.choice(('mullo_epi16', 'mullo_epi32', 'mulhi_epi16', 'mulhi_epu16', 'mul_epu32', 'mul_epi32', 'madd_epi16', 'maddubs_epi16', 'mulhrs_epi16', 'sad_epu8', 'avg_epu8', 'avg_epu16'))}({v()}, {v()})",
            lambda: f"_mm_{r.choice(('slli', 'srli', 'srai'))}_epi{r.choice((16, 32))}({v()}, {r.randrange(34)})",
            lambda: f"_mm_{r.choice(('slli', 'srli'))}_epi64({v()}, {r.randrange(66)})",
            lambda: f"_mm_{r.choice(('sll', 'srl', 'sra'))}_epi{r.choice((16, 32))}({v()}, _mm_cvtsi32_si128({n('u8')} & 31))",
            lambda: f"_mm_{r.choice(('slli', 'srli'))}_si128({v()}, {r.randrange(17)})",
            lambda: f"_mm_shuffle_epi32({v()}, {r.randrange(256)})",
            lambda: f"_mm_shuffle{r.choice(('lo', 'hi'))}_epi16({v()}, {r.randrange(256)})",
            lambda: f"_mm_shuffle_epi8({v()}, {v()})",
            lambda: f"_mm_shuffle_epi8({v()}, _mm_setr_epi8({', '.join(str(r.choice((r.randrange(16), r.randrange(16), -1))) for _ in range(16))}))",
            lambda: f"_mm_unpack{r.choice(('lo', 'hi'))}_epi{r.choice((8, 16, 32, 64))}({v()}, {v()})",
            lambda: f"_mm_{r.choice(('packs_epi16', 'packs_epi32', 'packus_epi16', 'packus_epi32'))}({v()}, {v()})",
            lambda: f"_mm_alignr_epi8({v()}, {v()}, {r.randrange(33)})",
            lambda: f"_mm_blend_epi16({v()}, {v()}, {r.randrange(256)})",
            lambda: f"_mm_blendv_epi8({v()}, {v()}, {v()})",
            lambda: f"_mm_abs_epi{r.choice((8, 16, 32))}({v()})",
            lambda: f"_mm_sign_epi{r.choice((8, 16, 32))}({v()}, {v()})",
            lambda: f"_mm_{r.choice(('hadd_epi16', 'hadd_epi32', 'hsub_epi16', 'hadds_epi16'))}({v()}, {v()})",
            lambda: f"_mm_cvtep{r.choice('iu')}{r.choice(('8_epi16', '8_epi32', '8_epi64', '16_epi32', '16_epi64', '32_epi64'))}({v()})",
            lambda: f"_mm_insert_epi{r.choice(('8', '16', '32'))}({v()}, {n('i32')}, {r.randrange(4)})",
            lambda: f"_mm_insert_epi64({v()}, {n('i64')}, {r.randrange(2)})",
            lambda: f"_mm_set1_epi{r.choice((8, 16, 32))}({n('i32')})",
            lambda: f"_mm_setr_epi32({', '.join(n('i32') for _ in range(4))})",
            lambda: f"_mm_setr_epi16({', '.join(n('i16') for _ in range(8))})" if depth < 3 else v(),
            lambda: f"_mm_cvtsi32_si128({n('i32')})",
            lambda: f"_mm_cvtsi64_si128({n('i64')})",
            lambda: f"_mm_move_epi64({v()})",
            lambda: f"_mm_cvt{r.choice(('', 't'))}ps_epi32({v('v4f')})",
            lambda: f"_mm_cvt{r.choice(('', 't'))}pd_epi32({v('v2d')})",
            lambda: f"_mm_castps_si128(clean({v('v4f')}))",
            lambda: f"_mm_castpd_si128(clean({v('v2d')}))",
            lambda: f"_mm_castps_si128(_mm_cmp{cmp}_ps({v('v4f')}, {v('v4f')}))",
            lambda: f"_mm_mpsadbw_epu8({v()}, {v()}, {r.randrange(8)})",
            lambda: f"_mm_minpos_epu16({v()})",
            lambda: f"({self.condition(depth - 1)} ? {v()} : {v()})",
        ]
        if at:
            choices += [lambda: f"_mm_loadu_si128((vi*)({at}))"] * 4 + [lambda: f"_mm_loadl_epi64((vi*)({at}))"]
        return r.choice(choices)()

    def value(self, type, depth):
        if isinstance(type, Struct):
            same = [n for n, t in self.scope if t is type]
            calls = [f for f in self.functions if f[1] is type]
            if calls and depth > 0 and self.r.random() < .5:
                return self.call(self.r.choice(calls), depth - 1)
            return self.r.choice(same) if same else f"{type.name}()"
        if type in FLOATS:
            return self.number(type, depth)
        if type in VECTORS:
            return self.vector(type, depth)
        return f"({type}){self.integer(depth).text}"

    def call(self, function, depth):
        name, _, parameters = function
        arguments = []
        for t in parameters:
            if isinstance(t, str) and t[0] == "*":
                arguments.append(self.pointer(t[1:]))
            elif isinstance(t, tuple):  # by reference
                found = [n for n, u in self.scope if u is t[0]]
                arguments.append(self.r.choice(found) if found else f"{t[0].name}()")
            else:
                arguments.append(self.value(t, min(depth, 2)))
        return f"{name}({', '.join(arguments)})"

    def pointer(self, type):
        r = self.r
        found = [n for n, t in self.scope if t == "*" + type]
        found += ["&" + n for n, t in self.scope if t == type and n not in self.fixed]
        for n, t in self.scope:
            if isinstance(t, Struct):
                found += [f"&{n}.{p}" for p, u in t.fields if u == type][:3]
        found += [f"&{n}[{self.index(c)}]" for n, t, c in self.arrays() if t == type]
        return r.choice(found)

    def arrays(self):
        """(name, type, count) of the arrays that may be written."""
        return self.globals + [(n, t[1], t[2]) for n, t in self.scope if isinstance(t, tuple) and n not in self.fixed]

    # ---- statements ----------------------------------------------------------------------------------

    def assignment(self):
        r = self.r
        type = r.choice(self.types)
        to = self.place(type, write=True)
        if type in VECTORS or r.random() < .55:
            return f"{to} = {self.value(type, r.randint(1, 4))};"
        if type in FLOATS:
            return f"{to} {r.choice('+-*')}= {self.number(type, 2)};"
        a = self.integer(2)
        kind = r.random()
        if kind < .3:
            return f"{to} = ({type})({unsigned(promoted(type))}({to}) {r.choice('+-*')} {a.text});"
        if kind < .6:
            return f"{to} {r.choice('&|^')}= {a.text};"
        field = "." in to  # (perhaps a bit-field, which is an int in a sum or a shift, if it fits in one)
        if kind < .8:
            return f"{to} {r.choice(('<<', '>>'))}= {r.randrange(min(INTS[type][0], 32 if field else 64))};"
        if INTS[type][0] < 32 or (type[0] == "u" and not field):  # (the sum is of ints, which it can't overflow)
            small = Value(f"({type if type[0] == 'u' else 'i16'})(i16){a.text}", "i16")
            return f"{to} {r.choice('+-')}= {small.text};" if r.random() < .5 else f"({to}){r.choice(('++', '--'))};"
        return f"{to} = {a.text};"

    def block(self, level, loop):
        """Lines of statements, in a scope of their own."""
        kept, out = (list(self.scope), dict(self.counters)), []
        for _ in range(self.r.randint(1, 5 if level < 2 else 3)):
            if self.room <= 0:
                out += [self.assignment()]
                break
            out += self.statement(level, loop)
        self.scope, self.counters = kept
        return ["  " + l for l in out]

    def statement(self, level, loop):
        r, kinds = self.r, self.kinds
        self.room -= 1
        inner = lambda loop=loop: self.block(level + 1, loop)
        choices = ["assign"] * 8 + ["local"] * 3 + ["hash"] * 2 + (["call"] * 2 if self.functions else [])
        if level < 4:
            choices += ["if"] * 4 + ["for"] * 3 + ["while"]
            if "switch" in kinds:
                choices += ["switch"] * 5
            if "throw" in kinds:
                choices += ["try"] * 3
            if "object" in kinds:
                choices += ["lambda"]
        if loop:
            choices += ["leave"] * 2
        if level > 0:
            choices += ["return"]
        if "struct" in kinds:
            choices += ["structs"] * 5
        if "pointer" in kinds:
            choices += ["pointers"] * 5
        if "object" in kinds:
            choices += ["objects"] * 4
        if "atomic" in kinds:
            choices += ["atomics"] * 3
        if "loop" in kinds:
            choices += ["array"] * 2 + ["frame"] + (["loops"] * 5 if level < 4 else [])
        if "vector" in kinds:
            choices += ["store"] * 4
        if "throw" in kinds:
            choices += ["raise"]
        return getattr(self, "s_" + r.choice(choices))(level, loop, inner)

    def s_assign(self, level, loop, inner):
        return [self.assignment()]

    def s_local(self, level, loop, inner):
        type, n = self.r.choice(self.types), self.name("v")
        line = f"{type} {n} = {self.value(type, 3)};"
        self.scope.append((n, type))
        return [line]

    def s_hash(self, level, loop, inner):
        type = self.r.choice(self.types)
        return [f"h({self.value(type, 2) if type in INTS or type in FLOATS else self.read(type)});"]

    def s_call(self, level, loop, inner):
        f = self.r.choice(self.functions)
        text, type = self.call(f, 2), f[1]
        if isinstance(type, Struct) or self.r.random() < .5:
            n = self.name("v")
            self.scope.append((n, type))
            return [f"{type.name if isinstance(type, Struct) else type} {n} = {text};"]
        return [f"h({text});"]

    def s_if(self, level, loop, inner):
        out = [f"if ({self.condition(3)}) {{"] + inner()
        if self.r.random() < .5:
            out += ["} else {"] + inner()
        return out + ["}"]

    def s_for(self, level, loop, inner):
        r, i = self.r, self.name("k")
        n, step, kind = r.choice((2, 3, 4, 4, 7, 8, 8, 16, 16, 20, 32)), r.choice((1, 1, 1, 2, 3)), r.random()
        if level > 1:
            n = min(n, 8)
        kept = dict(self.counters)
        before = []
        if kind < .6:
            head = f"for (i32 {i} = 0; {i} < {n}; {i} += {step}) {{"
        elif kind < .8:
            head = f"for (i32 {i} = {n - 1}; {i} >= 0; {i} -= {step}) {{"
        else:  # a number of rounds that is not known
            m = self.name("n")
            before = [f"i32 {m} = {self.integer(1).text} & {n - 1 if n in (2, 4, 8, 16, 32) else 1};"]
            head = f"for (i32 {i} = 0; {i} < {m}; {i}++) {{"
        self.counters[i] = (0, n - 1)
        body = inner(True)
        self.counters = kept
        return before + [head] + body + ["}"]

    def s_while(self, level, loop, inner):
        r, n = self.r, self.name("w")
        count = f"i32 {n} = {r.randint(1, 9)};"
        if r.random() < .5:
            return [count, f"while (--{n} > 0 && {self.condition(2)}) {{"] + inner(True) + ["}"]
        return [count, "do {"] + inner(True) + [f"}} while (--{n} > 0 && {self.condition(2)});"]

    def s_switch(self, level, loop, inner):
        r = self.r
        a = self.integer(2)
        lo, hi = limits(promoted(a.type))
        kind, count = r.random(), r.randint(2, 12)
        if kind < .5:
            start = r.randint(-3, 5) if lo < 0 else r.randint(0, 5)
            cases = [start + i for i in range(count) if r.random() < .85] or [start]
            if r.random() < .7:
                a = Value(f"({a.text} & 15)", promoted(a.type))
        elif kind < .8:
            cases = sorted({max(lo, min(hi, r.choice((r.randint(-200, 1000), 1 << r.randrange(20), r.randint(-9, 9))))) for _ in range(count)})
        else:
            cases = sorted({r.randint(lo, hi) for _ in range(count)} | {lo, hi})
        r.shuffle(cases)
        out, suffix = [f"switch ({a.text}) {{"], promoted(a.type)
        table = r.random() < .3  # one that only chooses a number
        type = r.choice(self.types)
        to = self.place(type, write=True) if table else None
        default = r.randrange(len(cases) + 1) if r.random() < .8 else -1
        for i, c in enumerate(cases):
            if i == default:
                out += ["default:"]
            out += [f"case {literal(c, suffix)}: {{"] + ([f"  {to} = {self.constant(type)};"] if table else inner(loop)) + ["}"]
            if r.random() < .75:
                out += ["break;"]
        if default == len(cases):
            out += ["default: {"] + inner(loop) + ["}"]
        return out + ["}"]

    def s_leave(self, level, loop, inner):
        return [f"if ({self.condition(2)}) {self.r.choice(('break', 'continue', 'break'))};"]

    def s_return(self, level, loop, inner):
        return [f"if ({self.condition(2)}) return {self.value(self.result, 2)};"]

    def s_structs(self, level, loop, inner):
        r = self.r
        s = r.choice(self.structs)
        have = [n for n, t in self.scope if t is s]
        kind, n = r.random(), self.name("s")
        if len(have) < 2 or kind < .2:
            if kind < .3 and have:
                line = [f"{s.name} {n} = {self.value(s, 2)};"]
            else:
                line = [f"{s.name} {n} = {{}};"]
                line += [f"{n}.{p} = {self.value(t.rstrip(':'), 2)};" for p, t in r.sample(s.fields, min(len(s.fields), 4))]
            self.scope.append((n, s))
            return line
        a, b = r.sample(have, 2)
        if kind < .5:
            return [f"{a} = {self.value(s, 2)};"]
        if kind < .6:
            return [f"swapped({a}, {b});"]
        if kind < .7:
            return [f"{a} = {self.condition(2)} ? {a} : {b};"]
        if kind < .8 and s.parts:
            p, _ = r.choice(s.parts)
            return [f"{a}.{p} = {b}.{p};"]
        if kind < .9:
            p, t = r.choice(s.fields)
            return [f"{a}.{p} = {self.value(t.rstrip(':'), 3)};"]
        return [f"h({a});"]

    def s_pointers(self, level, loop, inner):
        r, n = self.r, self.name("p")
        types = sorted(set(self.types))
        type, kind = r.choice(types), r.random()
        if kind < .4:
            line = [f"{type}* {n} = {self.pointer(type)};"]
            if r.random() < .3:
                line = [f"{type}* {n} = {self.condition(1)} ? {self.pointer(type)} : {self.pointer(type)};"]
            self.scope.append((n, "*" + type))
            return line
        have = [(p, t) for p, t in self.scope if isinstance(t, str) and t[0] == "*" and p not in self.fixed]
        if kind < .55 and have:
            p, t = r.choice(have)
            return [f"*{p} = {self.value(t[1:], 2)};", f"h({self.read(t[1:])});"]
        if kind < .62 and have:
            # Only what is older than the pointer: a pointer that a lambda captures would outlive the lambda's own variables.
            p, t = r.choice(have)
            scope = self.scope
            self.scope = scope[:scope.index((p, t))]
            target = self.pointer(t[1:])
            self.scope = scope
            return [f"{p} = {target};"]
        plain = [g for g in self.globals if g[1] in INTS]
        g, t, c = r.choice(plain)
        size = INTS[t][0] // 8 * c
        if kind < .75:  # bytes of a wider variable
            return [f"((u8*){g})[{r.randrange(size)}] = {self.value('u8', 2)};"]
        if kind < .82:
            return [f"h(((const u8*){g})[{self.integer(1).text} & {size - 1}]);"]
        n1 = r.randint(1, min(size, 24))
        at, to = r.randint(0, size - n1), r.randint(0, size - n1)
        if kind < .9:
            return [f"memmove((u8*){g} + {to}, (u8*){g} + {at}, {n1});"]
        if kind < .95:
            return [f"memset((u8*){g} + {to}, {self.integer(1).text}, {n1});"]
        u = r.choice([x for x in sorted(INTS) if INTS[x][0] // 8 <= size])
        w = INTS[u][0] // 8
        x = self.name("v")
        line = f"{u} {x} = {self.value(u, 1)};"
        self.scope.append((x, u))
        return [line, f"memcpy({f'&{x}, (u8*){g} + {r.randint(0, size - w)}' if r.random() < .5 else f'(u8*){g} + {r.randint(0, size - w)}, &{x}'}, {w});"]

    def s_store(self, level, loop, inner):
        r = self.r
        type = r.choice(VECTORS)
        scalar = {"v4f": "f32", "v2d": "f64", "vi": "vi"}[type]
        at = self.memory(scalar, write=True)
        if at is None:
            return [self.assignment()]
        v = self.vector(type, 3)
        if type == "vi":
            return [r.choice((f"_mm_storeu_si128((vi*)({at}), {v});", f"_mm_storel_epi64((vi*)({at}), {v});"))]
        s, e = ("ps", "ss") if type == "v4f" else ("pd", "sd")
        half = ("(__m64*)", "pi") if type == "v4f" else ("", "pd")
        return [r.choice((f"_mm_storeu_{s}({at}, {v});",) * 3 + (f"_mm_store_{e}({at}, {v});", f"_mm_storel_{half[1]}({half[0]}({at}), {v});", f"_mm_storeh_{half[1]}({half[0]}({at}), {v});"))]

    def s_objects(self, level, loop, inner):
        r, n = self.r, self.name("o")
        kind = r.random()
        if kind < .3:
            return [f"Watch {n}({self.value('i32', 2)});"]
        if kind < .75:
            m = self.name("o")
            c = r.choice(("Base", "Left", "Both"))
            out = [f"{c} {n}({self.value('i32', 1)}); Left {m}({self.value('i32', 1)});", f"Base* q{n} = {self.condition(1)} ? (Base*)&{n} : (Base*)&{m};"]
            out += [f"h(q{n}->one({self.value('i32', 2)}));", f"h(q{n}->two({self.number('f64', 2)}, {self.value('u8', 1)}));"]
            if c == "Both":
                out += [f"Other* x{n} = &{n}; h(x{n}->three({self.value('i16', 1)}));"]
            return out
        same = [f for f in self.functions if all(isinstance(t, str) and t[0] != "*" for t in f[2]) and isinstance(f[1], str)]
        if not same:
            return [self.assignment()]
        f = r.choice(same)
        return [f"{f[1]} (*{n})({', '.join(f[2])}) = {f[0]};", f"h({n}({', '.join(self.value(t, 1) for t in f[2])}));"]

    def s_lambda(self, level, loop, inner):
        r, n, x = self.r, self.name("l"), self.name("v")
        type, result = r.choice(self.types), r.choice(self.types)
        kept, kept_result = list(self.scope), self.result
        self.scope.append((x, type))
        how = r.choice(("&", "="))
        fixed = set(self.fixed)
        if how == "=":
            self.fixed |= {m for m, _ in kept}
            # (Fields of a copied struct can't be written either: only what is read is taken from them.)
            self.scope = [(m, t) for m, t in kept if not isinstance(t, (Struct, tuple))] + [(x, type)]
        self.result = result
        body = self.block(level + 1, False) + [f"  return {self.value(result, 2)};"]
        self.scope, self.result, self.fixed = kept, kept_result, fixed
        return [f"auto {n} = [{how}]({type} {x}) -> {result} {{"] + body + ["};", f"h({n}({self.value(type, 2)}));", f"h({n}({self.value(type, 2)}));"]

    def s_try(self, level, loop, inner):
        r, body, handler = self.r, inner, self.handler

        def inner():
            self.handler = True
            made = body()
            self.handler = handler
            return made

        out = ["try {"] + body() + [f"  raise({self.value('u32', 2)});"] + (body() if r.random() < .5 else []) + ["}"]
        for type, use in r.sample((("i32", "{}"), ("f64", "{}"), ("Watch&", "{}.v"), ("Watch", "{}.v"), ("u16", "{}")), r.randint(0, 3)):
            e = self.name("e")
            if type == "Watch" and any("Watch&" in l for l in out):
                continue
            kept = list(self.scope)
            if type in INTS or type in FLOATS:
                self.scope.append((e, type))
            out += [f"catch ({type} {e}) {{", f"  h({use.format(e)});"] + inner() + ["}"]
            self.scope = kept
        return out + ["catch (...) {"] + inner() + ["}"]

    def s_raise(self, level, loop, inner):
        return [f"raise({self.value('u32', 2)});"]

    def s_atomics(self, level, loop, inner):
        r, n = self.r, self.name("a")
        type = r.choice(("i32", "u32", "i64", "u64", "u8", "i16"))
        op = r.choice(("add", "sub", "and", "or", "xor"))
        found = [f"&{g}[{self.index(c)}]" for g, t, c in self.globals if t == type]
        out = []
        if not found or r.random() < .4:
            out, found = [f"{r.choice(('', 'volatile '))}{type} {n} = {self.value(type, 1)};"], [f"&{n}"]
        at = r.choice(found)
        kind = r.random()
        if kind < .4:
            return out + [f"h(({type})__atomic_fetch_{op}({at}, {self.value(type, 2)}, {r.choice(('__ATOMIC_SEQ_CST', '__ATOMIC_RELAXED', '__ATOMIC_ACQ_REL'))}));", f"h(({type})*({at}));"]
        if kind < .55:
            return out + [f"__atomic_store_n({at}, {self.value(type, 2)}, __ATOMIC_{r.choice(('SEQ_CST', 'RELEASE', 'RELAXED'))});", f"h(({type})__atomic_load_n({at}, __ATOMIC_ACQUIRE));"]
        if kind < .7:
            return out + [f"h(({type})__atomic_exchange_n({at}, {self.value(type, 2)}, __ATOMIC_SEQ_CST));", f"h(({type})*({at}));"]
        if kind < .9:
            e = self.name("v")
            expected = f"({type})*({at})" if r.random() < .6 else self.value(type, 1)
            return out + [f"{type} {e} = {expected};", f"h(__atomic_compare_exchange_n({at}, &{e}, {self.value(type, 2)}, false, __ATOMIC_SEQ_CST, __ATOMIC_SEQ_CST));", f"h({e}); h(({type})*({at}));"]
        return out + [f"__atomic_{op}_fetch({at}, {self.value(type, 1)}, __ATOMIC_SEQ_CST);", f"h(({type})*({at}));"]

    def s_array(self, level, loop, inner):
        r, n = self.r, self.name("b")
        type, count = r.choice(self.types), r.choice((2, 4, 4, 8, 8, 16, 32))
        some = ", ".join(self.value(type, 1) if r.random() < .3 else self.constant(type) for _ in range(r.randint(0, count)))
        self.scope.append((n, ("[", type, count)))
        return [f"{r.choice(('', '', 'alignas(16) '))}{type} {n}[{count}] = {{{some}}};"]

    def s_frame(self, level, loop, inner):
        """Memory of a size that is not known, or more of it than a page, from the stack."""
        r, n, j = self.r, self.name("b"), self.name("j")
        type, count = r.choice(self.types), r.choice((2, 4, 8, 16))
        self.fixed.add(j)
        self.scope.append((j, "i32"))
        fill = f"for (i32 {j} = 0; {j} < {count}; {j}++) {n}[{j}] = {self.value(type, 1)};"
        self.scope.pop()
        size = f"({count} + ({self.integer(1).text} & 63))"
        self.scope.append((n, ("[", type, count)))
        if r.random() < .3 or self.handler:  # (a handler can't have memory of an unknown size)
            at = r.choice((0, 300, 1000))
            # (Elements far into a large array, by the name the rest of the program has for them.)
            return [f"{type} large{n}[{at + count}]; {type}* {n} = large{n} + {at};", fill, f"h({n}[{r.randrange(count)}]);"]
        return [f"{type}* {n} = ({type}*)__builtin_alloca({size} * sizeof({type}));", fill]

    def s_loops(self, level, loop, inner):
        r = self.r
        a, t, count = r.choice([x for x in self.arrays() if x[2] > 1] or [("", "", 0)])
        if not a:
            return self.s_array(level, loop, inner)
        if r.random() < .2:
            return self.odd_loop(level, inner)
        if r.random() < .25:
            return self.carried_loop(a, t, count, level, inner)
        i, x, kind = self.name("j"), self.name("x"), r.random()
        ct = r.choice(("i32", "i32", "u32", "u32", "i64", "u64", "u8", "i16", "u16"))
        n = count if r.random() < .6 else r.randint(1, count)
        before = []
        if r.random() < .4:  # a number of rounds that is not known
            m = self.name("n")
            before, n = [f"{ct} {m} = ({ct})({self.integer(1).text} & {count - 1});"], m
        head = r.choice((f"for ({ct} {i} = 0; {i} < {n}; {i}++)", f"for ({ct} {i} = 0; {i} != {n}; ++{i})", f"for ({ct} {i} = {n}; {i}-- > 0;)",
                         f"for ({ct} {i} = {n}; {i}-- > 0;)", f"for ({ct} {i} = 0; {i} < {n}; {i} += {r.randint(2, 5)})"))
        kept = list(self.scope), set(self.fixed)

        def body(make):
            """What `make` gives where the counter can be read."""
            self.scope.append((i, ct))
            self.fixed.add(i)
            made = make()
            self.scope, self.fixed = list(kept[0]), set(kept[1])
            return made

        if kind < .3:  # a sum of some kind
            what = f"{a}[{i}]"
            if t in INTS:
                w = r.choice(("u8", "u16", "u32", "u32", "u64", "u64", t))
                start = self.constant(w)
                step = r.choice((f"{x} = ({w})((u64){x} {r.choice('+-*^&|')} (u64){what})", f"{x} = {x} < ({w}){what} ? ({w}){what} : {x}", f"{x} = ({w}){what} < {x} ? ({w}){what} : {x}"))
            elif t in FLOATS:
                w = r.choice(FLOATS)
                start = self.constant(w)
                step = r.choice((f"{x} = {x} {r.choice('+-*')} {what}", f"{x} = {x} < {what} ? {what} : {x}", f"{x} += ({w}){what} * ({w}){what}"))
            else:
                w, start = t, self.constant(t)
                step = f"{x} = " + (f"clean({r.choice(('_mm_add', '_mm_mul', '_mm_sub'))}_{'ps' if t == 'v4f' else 'pd'}({x}, {what}))" if t != "vi" else f"{r.choice(('_mm_add_epi32', '_mm_xor_si128', '_mm_max_epi16', '_mm_sub_epi8', '_mm_add_epi64'))}({x}, {what})")
            if r.random() < .3:
                step = f"if ({body(lambda: self.condition(2))}) {step}"
            self.scope.append((x, w))
            return before + [f"{w} {x} = {start};", f"{head} {step};", f"h({x});"]
        if kind < .55:  # one array from others
            to = i if r.random() < .6 else f"({i} + {r.randint(1, 5)}) & {count - 1}"
            others = [y for y in self.arrays() if y[1] == t and y[2] == count]
            b = r.choice(others)[0]
            shift = i if r.random() < .5 else f"({i} + {r.randint(1, 5)}) & {count - 1}"
            simple = f"{b}[{shift}]"
            line = body(lambda: r.choice((simple, simple, self.value(t, 2), f"{self.condition(1)} ? {simple} : {self.value(t, 1)}")))
            return before + [f"{head} {a}[{to}] = {line};"]
        if kind < .68:  # a pointer that walks
            back = r.random() < .3
            walk = f"for ({t}* {x} = {a} + {n}; {x} != {a};)" if back else f"for ({t}* {x} = {a}; {x} != {a} + {n}; {x}++)"
            at = f"*--{x}" if back else f"*{x}"
            return before + [f"{walk} {{ {at} = {self.value(t, 2)}; }}" if r.random() < .5 else f"{walk} h({at});"]
        if kind < .76 and t in INTS:  # a search
            return before + [f"{ct} {i} = 0;", f"while ({i} < {n} && {a}[{i}] {r.choice(('!=', '<', '>=', '=='))} {self.constant(t)}) {i}++;", f"h({i});"]
        if kind < .84:
            same = [y for y in self.arrays() if y[1] == t and y[0] != a]
            if same:
                b, _, size = r.choice(same)
                size = min(size, count)
                if t in INTS and r.random() < .4:
                    return [f"h(memcmp({a}, {b}, {size} * sizeof({t})) {r.choice(('== 0', '< 0', '> 0'))});"]
                return [r.choice((f"memcpy({a}, {b}, {size} * sizeof({t}));", f"for (i32 {i} = 0; {i} < {size}; {i}++) {a}[{i}] = {b}[{i}];"))]
        if kind < .92 and count >= 4:  # rows and columns
            j, rows = self.name("j"), count // 4 if count < 16 else 4
            columns = count // rows
            self.scope += [(i, ct), (j, "i32")]
            self.fixed |= {i, j}
            at = r.choice((f"{i} * {columns} + {j}", f"{j} * {rows} + {i}" if rows * columns == count else f"{i} * {columns} + {j}"))
            line = f"{a}[{at}] = {self.value(t, 2)};" if r.random() < .6 else f"h({a}[{at}]);"
            self.scope, self.fixed = list(kept[0]), set(kept[1])
            return [f"for ({ct} {i} = 0; {i} < {rows}; {i}++) for (i32 {j} = 0; {j} < {columns}; {j}++) {line}"]
        if kind < .96:  # one made of goto
            again, m = self.name("again"), self.name("n")
            return [f"i32 {m} = {r.randint(1, 9)};", f"{again}: {{"] + inner(False) + ["}", f"if (--{m} > 0 && {self.condition(2)}) goto {again};"]
        return before + [f"{head} {{"] + body(lambda: inner(True)) + ["}"]

    def carried_loop(self, a, t, count, level, inner):
        """A loop in which a number stays in memory from round to round, and something else may be the same memory."""
        if self.r.random() < .2:
            return self.handed_on_loop(t)
        r, i, m = self.r, self.name("j"), self.name("n")
        place = f"{a}[{r.randrange(count)}]"
        out = [f"i32 {m} = {r.choice((str(r.randint(1, 20)), f'({self.integer(1).text} & 15)'))};"]
        if r.random() < .4:
            p = self.name("p")
            out += [f"{t}* {p} = {r.choice((f'&{place}', self.pointer(t)))};"]
            self.scope.append((p, "*" + t))
            place = f"(*{p})"
        kept = list(self.scope), set(self.fixed), dict(self.counters)
        self.scope.append((i, "i32"))
        self.fixed.add(i)
        plus = lambda: self.value(t, 1)
        if t in INTS:
            change = lambda: f"{place} = ({t})((u64){place} {r.choice('+-*^|&')} (u64){plus()});"
        elif t in FLOATS:
            change = lambda: f"{place} = {place} {r.choice('+-*')} {plus()};"
        else:
            change = lambda: f"{place} = {'_mm_xor_si128' if t == 'vi' else '_mm_add_ps' if t == 'v4f' else '_mm_add_pd'}({place}, {plus()});"
        writes = [g for g in self.arrays() if g[1] == t]
        size = 16 if t in VECTORS else 8 if t == "f64" else 4 if t == "f32" else INTS[t][0] // 8
        others = [
            lambda: f"if ({self.condition(1)}) {r.choice(('break', 'continue'))};",
            lambda: f"if ({self.condition(1)}) {change()}",
            lambda: f"{(w := r.choice(writes))[0]}[{i} & {min(w[2] - 1, 3)}] = {plus()};",
            lambda: f"h({place});",
            lambda: self.assignment(),
        ]
        if t in INTS:  # (part of it, or of its neighbours)
            others.append(lambda: f"((u8*){a})[{r.randrange(count * size)}] ^= (u8){i};")
            others.append(lambda: f"memset((u8*){a} + {r.randrange(count * size - 1)}, {i}, 2);")
        body = [change()] + [r.choice(others)() for _ in range(r.randint(0, 3))]
        r.shuffle(body)
        self.scope, self.fixed, self.counters = kept
        return out + [f"for (i32 {i} = 0; {i} < {m}; {i}++) {{"] + ["  " + l for l in body] + ["}", f"h({place});"]

    def handed_on_loop(self, t):
        """A loop that hands an address to its next round: that of an element of an array nothing else knows, which both rounds use by its name too."""
        r, a, q, m = self.r, self.name("k"), self.name("p"), self.name("n")
        element = lambda: f"{a}[{r.randrange(3)}]"
        plus = lambda: self.value(t, 1)
        uses = [
            lambda: f"{element()} = {plus()};",
            lambda: f"h({element()});",
            lambda: f"{element()} = *{q};",
            lambda: f"*{q} = {plus()};",
            lambda: f"h(*{q});",
            lambda: f"if ({self.condition(1)}) {q} = &{element()};",
            lambda: f"if ({self.condition(1)}) {r.choice(('break', f'*{q} = {plus()}', f'h(*{q})'))};",
            lambda: self.assignment(),
        ]
        body = [r.choice(uses)() for _ in range(r.randint(2, 5))] + [f"{q} = &{element()};"]
        if r.random() < .5:
            r.shuffle(body)
        # (Copied from a constant or cleared, no element's address is worked out before the loop.)
        first = "" if t in VECTORS or r.random() < .3 else ", ".join(self.constant(t) for _ in range(3)) if r.random() < .7 else f"{plus()}, {plus()}, {plus()}"
        return [f"i32 {m} = {r.randint(1, 9)};", f"{t} {a}[3] = {{{first}}};", f"{t}* {q} = {self.pointer(t) if r.random() < .7 else f'&{element()}'};",
                f"while ({m}-- > 0) {{"] + ["  " + l for l in body] + ["}", f"h({r.choice((element(), f'*{q}'))});"]

    def odd_loop(self, level, inner):
        """A loop of a shape that few people write."""
        r, m = self.r, self.name("n")
        kind = r.random()
        part = lambda: ["{"] + (inner(False) if r.random() < .5 and level < 3 else ["  " + self.assignment()]) + ["}"]
        rounds = f"i32 {m} = {r.randint(2, 9)};"
        if kind < .35:  # variables that change places
            type = r.choice(self.types)
            names = [self.name("v") for _ in range(r.randint(2, 5))]
            out = [rounds] + [f"{type} {n} = {self.value(type, 1)};" for n in names]
            self.scope += [(n, type) for n in names]
            t, order = self.name("t"), r.sample(names, len(names))
            out += [f"while ({m}-- > 0) {{", f"  {type} {t} = {order[0]};"] + [f"  {x} = {y};" for x, y in zip(order, order[1:])] + [f"  {order[-1]} = {t if r.random() < .6 else self.value(type, 1)};"]
            if r.random() < .5:
                out += [f"  if ({self.condition(1)}) {r.choice(('break', 'continue'))};", f"  swapped({names[0]}, {names[1]});"]
            return out + ["}"] + [f"h({n});" for n in names]
        if kind < .55:  # two ways in
            a, b, end = self.name("one"), self.name("two"), self.name("end")
            return [rounds, f"if ({self.condition(2)}) goto {b};", f"{a}:"] + part() + [f"if (--{m} <= 0) goto {end};", f"{b}:"] + part() + [
                f"if ({self.condition(2)} && --{m} > 0) goto {a};", f"if (--{m} > 0) goto {b};", f"{end}: h({m});"]
        n = r.randint(3, 6)
        if kind < .8:  # a state machine
            state = self.name("v")
            out = [rounds, f"u32 {state} = (u32){self.integer(1).text} % {n}u;", f"while ({m}-- > 0) switch ({state}) {{"]
            for i in range(n):
                to = str(r.randrange(n + 1)) if r.random() < .6 else f"{self.condition(1)} ? {r.randrange(n)} : {r.randrange(n)}"
                out += [f"case {i}:"] + part() + [f"{state} = {to};"] + (["break;"] if r.random() < .8 else [])
            return out + [f"default: {state} = 0;", "}", f"h({state});"]
        out = [rounds, f"switch ((u32){self.integer(1).text} % {n}u) {{", "do {"]  # a switch into a loop
        for i in r.sample(range(n), n):
            out += [f"case {i}:"] + part()
        return out + [f"}} while (--{m} > 0 && {self.condition(1)});", "}", f"h({m});"]

    # ---- functions -----------------------------------------------------------------------------------

    def reader(self):
        """A function that changes nothing, and often reads only what it is given."""
        r, name = self.r, self.name("pure")
        types = [t for t in self.types if t not in VECTORS]
        result, globals = r.choice(types), self.globals
        self.scope = [(self.name("a"), r.choice(types)) for _ in range(r.randint(0, 4))]
        parameters = [t for _, t in self.scope]
        texts = ", ".join(f"{t} {n}" for n, t in self.scope)
        if r.random() < .6:
            self.globals = []
        out = [f"{r.choice(('NOINLINE static', 'NOINLINE static', 'static'))} {result} {name}({texts}) {{"]
        if r.random() < .4:
            out += [f"  if ({self.condition(1)}) return {self.value(result, 1)};"]
        if r.random() < .3:
            n = self.name("j")
            out += [f"  {result} x = {self.value(result, 1)};", f"  for (i32 {n} = 0; {n} < {r.randint(2, 9)}; {n}++) x = ({result})(x {r.choice('+-')} {self.value(result, 1)});" if result in FLOATS else
                    f"  for (i32 {n} = 0; {n} < {r.randint(2, 9)}; {n}++) x = ({result})((u64)x * 3 + (u64){self.value(result, 1)});", "  return x;", "}"]
        else:
            out += [f"  return {self.value(result, 3)};", "}"]
        self.globals, self.scope = globals, []
        self.readers.append((name, result, parameters))
        return "\n".join(out)

    def forward(self, number):
        """A function that passes on what it is given."""
        r = self.r
        spell = lambda t: (f"const {t[0].name}&" if isinstance(t, tuple) else t.name if isinstance(t, Struct) else t[1:] + "*" if t[0] == "*" else t)
        name, callee = f"f{number}", r.choice(self.functions)
        _, result, wanted = callee
        given = list(wanted)
        r.shuffle(given)
        if r.random() < .3 and given:
            given.pop()
        given += [r.choice(self.types + self.structs) for _ in range(r.randint(0, 3))]
        self.scope, self.counters, self.fixed, self.result = [], {}, set(), result
        named = [(self.name("a"), t) for t in given]
        self.scope = [(n, t) for n, t in named if not isinstance(t, tuple)]

        def passed(t):
            same = [n for n, u in named if u == t or (isinstance(t, tuple) and u is t[0])]
            if same and r.random() < .8:
                return r.choice(same)
            if isinstance(t, tuple):
                return f"{t[0].name}()"
            if isinstance(t, str) and t[0] == "*":
                return self.pointer(t[1:])
            numbers = [n for n, u in named if u in INTS]
            return f"({t}){r.choice(numbers)}" if t in INTS and numbers and r.random() < .6 else self.value(t, 1)

        def last():
            """A call of it, or of another with the same result."""
            f = callee if r.random() < .7 else r.choice([g for g in self.functions if g[1] == result])
            by, before = f[0], ""
            if r.random() < .25:
                by, before = self.name("to"), f"{spell(result)} (*volatile {{}})({', '.join(spell(t) for t in f[2])}) = {f[0]}; "
            return f"{{ {before.format(by)}return {by}({', '.join(passed(t) for t in f[2])}); }}"

        out = [f"{r.choice(('NOINLINE static', 'NOINLINE static', 'static', ''))} {spell(result)} {name}({', '.join(f'{spell(t)} {n}' for n, t in named)}) {{", f"  if (--fuel < 0) return {spell(result)}();"]
        self.room = 8
        for _ in range(r.choice((0, 0, 1, 2, 3))):
            out += ["  " + l for l in self.statement(2, False)]
        if r.random() < .5:
            out += [f"  if ({self.condition(2)}) {last()}"]
        out += ["  " + last(), "}"]
        self.functions.append((name, result, given))
        return "\n".join(out)

    def function(self, number):
        r = self.r
        if "call" in self.kinds and self.functions and r.random() < .5:
            return self.forward(number)
        name = f"f{number}"
        types = self.types + self.structs * 3
        self.result = r.choice(types)
        parameters, texts, self.scope, self.counters, self.fixed = [], [], [], {}, set()
        for _ in range(r.randint(0, 7)):
            t, n, kind = r.choice(types), self.name("a"), r.random()
            if isinstance(t, Struct) and kind < .2:
                parameters.append((t,))
                texts.append(f"const {t.name}& {n}")
                continue
            if isinstance(t, str) and "pointer" in self.kinds and kind < .3:
                t = "*" + t
                texts.append(f"{t[1:]}* {n}")
            else:
                texts.append(f"{t.name if isinstance(t, Struct) else t} {n}")
            parameters.append(t)
            self.scope.append((n, t))
        named = self.result.name if isinstance(self.result, Struct) else self.result
        how = r.choice(("NOINLINE static", "NOINLINE static", "static", "static inline", "__forceinline static", ""))
        out = [f"{how} {named} {name}({', '.join(texts)}) {{", f"  if (--fuel < 0) return {named}();"]
        self.room = r.choice((10, 20, 40, 60))  # statements
        for _ in range(r.randint(3, 9)):
            out += ["  " + l for l in self.statement(0, False)]
        out += [f"  h({n});" for n, t in self.scope if isinstance(t, Struct) or t[0] not in "*["][:12]
        out += [f"  for (int i = 0; i < {t[2]}; i++) h({n}[i]);" for n, t in self.scope if isinstance(t, tuple)]
        out += [f"  return {self.value(self.result, 2)};", "}"]
        self.functions.append((name, self.result, parameters))
        return "\n".join(out)

    def main(self):
        r = self.r
        self.scope, self.counters, self.fixed, self.result = [], {}, set(), "i32"
        out = ["int main() {"]
        for n, t, count in self.globals:
            if t in VECTORS:
                out += [f"  {n}[{i}] = {self.constant(t)};" for i in range(min(count, 4))]
        for round in range(3):
            for i in range(len(self.functions)):
                out += [f"  fuel = {r.choice((20, 60, 200))};"]
                call = f"h({self.call(self.functions[i], 1)});"
                out += [f"  try {{ {call} }} catch (...) {{ h(99); }}" if "throw" in self.kinds else f"  {call}", f"  line({round * 10 + i});"]
        for n, t, count in self.globals:
            out += [f"  for (int i = 0; i < {count}; i++) h({n}[i]);", f"  line({100 + int(n[1:])});"]
        return "\n".join(out + ["  return 0;", "}"])


# What our frontend does not know in clang 18's headers, by something of the same types.
STAND_INS = "\n".join(f"#define {a} {b}" for a, b in (
    ("_mm_cvtsd_ss(a, b)", "_mm_move_ss(a, _mm_castpd_ps(clean(b)))"), ("_mm_minpos_epu16(a)", "_mm_abs_epi16(a)"),
    *((f"_mm_{op}_{t}", f"_mm_{to}_{t}") for op, to in (("hadd", "add"), ("hsub", "sub"), ("addsub", "div")) for t in ("ps", "pd")),
    *((f"_mm_crc32_{t}(a, b)", "((a) * 33u + (b))") for t in ("u8", "u16", "u32")),
    *((f"_mm_{op}_{t}(a, b)", f"_mm_{op}i_{t}(a, _mm_cvtsi128_si32(b) & 15)") for op in ("sll", "srl", "sra") for t in ("epi16", "epi32")),
    *((f"_mm_{op}s_{t}", f"_mm_{op}_{t.replace('u', 'i')}") for op in ("add", "sub") for t in ("epi8", "epu8", "epi16", "epu16")),
    ("_mm_avg_epu8", "_mm_max_epu8"), ("_mm_avg_epu16", "_mm_max_epu16"), ("_mm_sad_epu8", "_mm_min_epu8"),
    ("_mm_mpsadbw_epu8(a, b, n)", "_mm_maddubs_epi16(a, b)"), ("_mm_alignr_epi8(a, b, n)", "_mm_xor_si128(_mm_srli_si128(b, n), a)"),
    ("_mm_blend_epi16(a, b, n)", "_mm_blendv_epi8(a, b, _mm_set1_epi32((n) * 0x1010101))"),
    *((f"__atomic_{op}_fetch", f"__atomic_fetch_{op}") for op in ("add", "sub", "and", "or", "xor")), ("__atomic_fetch_nand", "__atomic_fetch_and")))


# ---- compiling and comparing --------------------------------------------------------------------------

def run(*command, timeout=60, cwd=None):
    try:
        return subprocess.run([c for c in command if c], capture_output=True, text=True, errors="replace", timeout=timeout, cwd=cwd, stdin=subprocess.DEVNULL)
    except subprocess.TimeoutExpired:
        return subprocess.CompletedProcess(command, "timeout", "", "")


def has_debug_mark(source):
    with open(source, encoding="utf-8") as f:
        return f.readline().strip() == DEBUG_MARK


def clang_module(args, source, module):
    r = run(args.clang, *(["-g", "-gcodeview"] if has_debug_mark(source) else []), TARGET, "-nostdinc", "-isystem", SYSROOT, "-isystem", args.intrinsics, "-ffreestanding", *FEATURES, "-Wno-everything", "-Werror=return-type", "-Werror=uninitialized", "-O2", "-Xclang", "-disable-llvm-passes",
            "-S", "-emit-llvm", "-std=c++20", "-fexceptions", "-fcxx-exceptions", "-fms-extensions", source, "-o", module)
    return "" if r.returncode == 0 else "clang: " + r.stderr[:800]


def frontend_module(args, source, module):
    folder = os.path.join(os.path.dirname(module), "job")
    os.makedirs(folder, exist_ok=True)
    with open(args.predefines, encoding="utf-8") as f:
        predefines = f.read()
    with open(os.path.join(folder, "predefines.h"), "w", encoding="utf-8") as f:
        f.write(predefines)
    with open(os.path.join(folder, "t.job"), "w", encoding="utf-8") as f:
        f.write(f"cwd {folder}\nmain {source}\nS {SYSROOT}\nS {args.intrinsics}\npredefines {folder}/predefines.h\nlang c++\n")
    with open(os.path.join(folder, "t.list"), "w", encoding="utf-8") as f:
        f.write(f"{folder}/t.job\t{folder}/jcc\n")
    r = run(args.jcc_frontend, "--jobs", "t.list", "--ir", "" if has_debug_mark(source) else "--no-debug-info", cwd=folder)
    counts = re.search(r"functions (\d+) generated (\d+)", r.stdout)
    if r.returncode != 0 or counts is None or counts.group(1) != counts.group(2):
        return "our frontend: " + (r.stdout + r.stderr)[-800:]
    with open(os.path.join(folder, "jcc.ll"), encoding="utf-8", errors="replace") as f, open(module, "w", encoding="utf-8") as g:
        g.write(backends.for_older_clang(f.read(), backends.clang_major(args.clang)))
    return ""


def build(args, backend, module, obj):
    """"" or why there is no object."""
    if backend.startswith("llvm-"):
        r = run(args.clang, TARGET, "-c", backend[4:], *FEATURES, "-w", "-x", "ir", module, "-o", obj)
    else:
        if backend == "ours-on-O2":
            before, module = module, obj + ".O2.ll"
            r = run(args.clang, TARGET, "-S", "-emit-llvm", "-O2", "-w", "-x", "ir", before, "-o", module)
            if r.returncode != 0:
                return "clang -O2: " + r.stderr[:500]
        r = run(args.backend, "compile", *(["--opt", "--opt-check"] + args.opt_flags if backend == "ours-opt" else []), module, "-o", obj)
    return "" if r.returncode == 0 else f"{backend} did not compile it ({r.returncode}): {(r.stdout + r.stderr)[:500]}"


def build_mixed(args, module, obj):
    """Half of the functions by us, with our optimizer, and the others by LLVM."""
    with open(module, encoding="utf-8") as f:
        whole = split_module.Module(f.read())
    parts = whole.split(split_module.half(whole, 1))
    for text, backend, to in zip(parts, ("llvm-O2", "ours-opt"), (obj + ".rest.obj", obj)):
        with open(to + ".ll", "w", encoding="utf-8") as f:
            f.write(text)
        why = build(args, backend, to + ".ll", to)
        if why:
            return "mixed: " + why
    return ""


def result(args, objects):
    r = run(args.objrun, *objects, timeout=20)
    return r.returncode, r.stdout, r.stderr


ALLOCA = re.compile(r"(\w+)\* (\w+) = \(\w+\*\)__builtin_alloca\((.*)\);")  # (what s_frame writes)


def without_nsw(module):
    """Lets the module's integers wrap, for a program whose sums may overflow."""
    with open(module, encoding="utf-8") as f:
        text = f.read()
    with open(module, "w", encoding="utf-8") as f:
        f.write(re.sub(r"^(  \S+ = (?:add|sub|mul|shl)(?: nuw)?) nsw ", r"\1 ", text, flags=re.M))


def compare(args, folder, text, backends, frontends, wraps=False):
    """(verdict, why, frontend, backend) of the first backend whose program does something else, or ("same", ...)."""
    os.makedirs(folder, exist_ok=True)
    source, reference = os.path.join(folder, "a.cpp"), os.path.join(folder, "llvm.obj")
    with open(source, "w", encoding="utf-8") as f:
        f.write(text)
    for frontend in frontends:
        module = os.path.join(folder, f"{frontend}.ll")
        to_ir = clang_module if frontend == "clang" else frontend_module
        why = to_ir(args, source, module)
        plain = module
        if not why and "__builtin_alloca" in text:
            # (LLVM's handlers don't find their way back when something is thrown in one and the function has an alloca of
            # an unknown size: what it takes from the stack for a call there is not in the unwind information. It gets the
            # same program with arrays that are large enough.)
            plain, arrays = os.path.join(folder, f"{frontend}-arrays.ll"), os.path.join(folder, "arrays.cpp")
            with open(arrays, "w", encoding="utf-8") as f:
                f.write(ALLOCA.sub(r"\1 array\2[80]; \1* \2 = ((void)(\3), array\2);", text))
            why = to_ir(args, arrays, plain)
        for made in {module, plain} if wraps and not why else ():
            without_nsw(made)
        why = why or build(args, "llvm-O0", plain, reference)
        if why:
            return "not made", why, frontend, ""
        expected = result(args, [reference])
        if expected[0] != 0:
            return "not made", f"the reference ends with {expected[0]}: {expected[2][:300]}", frontend, ""
        for backend in backends:
            obj = os.path.join(folder, f"{backend}.obj")
            mixed = backend == "mixed"
            if mixed and "__builtin_alloca" in text:  # (see above)
                continue
            why = build_mixed(args, module, obj) if mixed else build(args, backend, module, obj)
            if why:
                # (LLVM's optimizer writes what no frontend of ours does, as vectors of i128, llvm.load.relative, a getelementptr with a
                # vector of indexes, or an alloca taken into a handler with the function it is in. That our code generator says no to
                # it is not wrong; a crash is, and so is a no to what our own optimizer or a frontend wrote.)
                theirs = why.startswith("mixed: llvm") or (backend == "ours-on-O2" and (": not generated: " in why or ": not read: " in why))
                return "not made" if theirs else "not compiled", why, frontend, backend
            got = result(args, [obj, obj + ".rest.obj"] if mixed else [obj])
            if got[:2] == expected[:2]:
                continue
            build(args, "llvm-O2", plain, os.path.join(folder, "llvm-O2.obj"))
            if result(args, [os.path.join(folder, "llvm-O2.obj")])[:2] != expected[:2]:
                same = result(args, [os.path.join(folder, "llvm-O2.obj")])[:2] == got[:2]
                return "disputed", "LLVM -O2 differs from -O0 too" + (" and agrees with us" if same else ""), frontend, backend
            if mixed:
                # (LLVM's half may be wrong only now that the functions it calls are in another module: our half is made by LLVM then.)
                build(args, "llvm-O0", obj + ".ll", obj + ".llvm.obj")
                if result(args, [obj + ".llvm.obj", obj + ".rest.obj"])[:2] != expected[:2]:
                    return "disputed", "LLVM's half differs too when LLVM makes the other one", frontend, backend
            lines = [(a, b) for a, b in zip(expected[1].splitlines(), got[1].splitlines()) if a != b]
            return "different", f"exit status {got[0]}; first line that differs: {lines[0] if lines else 'none'}. {got[2][:300]}", frontend, backend
    return "same", "", "", ""


def reduce(args, folder, text, verdict, frontend, backend):
    """A smaller program that fails the same way: whole statements go, then parts of expressions."""
    work = os.path.join(folder, "reduce")
    fails = lambda lines: compare(args, work, "\n".join(lines) + "\n", [backend], [frontend])[0] == verdict

    def piece(lines, i):
        """The end of the statement that starts at line i: past its closing brace, if it opens one."""
        level = 0
        for j in range(i, len(lines)):
            level += lines[j].count("{") - lines[j].count("}")
            if level <= 0:
                return j + 1
        return i + 1

    def simpler(line):
        """The line with a part in brackets, or a cast, replaced by something smaller."""
        opens = []
        for k, c in enumerate(line):
            if c == "(":
                opens.append(k)
            elif c == ")" and opens:
                a = opens.pop()
                inside, word = line[a + 1:k], re.search(r"[\w>]+$", line[:a])
                if len(inside) < 2:
                    continue
                start = word.start() if word else a
                for new in ("0", "1") if not word or word.group(0) not in ("if", "while", "for", "switch") else ():
                    yield line[:start] + new + line[k + 1:]
                level, parts, last = 0, [], 0
                for m, d in enumerate(inside):
                    level += (d in "([{") - (d in ")]}")
                    if level == 0 and (d == "," or (d in "+-*/&|^<>?:" and m and inside[m - 1] == " ")):
                        parts.append(inside[last:m].strip())
                        last = m + 1
                parts.append(inside[last:].strip())
                if len(parts) > 1 or word:
                    for p in parts:
                        if p:
                            yield line[:start] + (p if not word or word.group(0) not in ("if", "while", "h", "switch") else f"{word.group(0)}({p})") + line[k + 1:]

    lines, head = text.rstrip("\n").split("\n"), (HEAD + "\n" + OBJECTS).rstrip("\n").count("\n") + 1
    deadline = time.monotonic() + args.reduce_seconds
    changed = True
    while changed and time.monotonic() < deadline:
        changed = False
        size = max(1, (len(lines) - head) // 2)
        while size >= 1:  # runs of statements, then each alone
            i = head
            while i < len(lines) and time.monotonic() < deadline:
                end = i
                for _ in range(size):
                    if end < len(lines):
                        end = piece(lines, end)
                smaller = lines[:i] + lines[end:]
                if end > i and fails(smaller):
                    lines, changed = smaller, True
                else:
                    if size == 1 and lines[i].rstrip().endswith("{") and end - i > 2 and fails(lines[:i] + lines[i + 1:end - 1] + lines[end:]):
                        del lines[end - 1], lines[i]
                        changed = True
                        continue
                    i += 1
            size //= 2
        i = head
        while i < len(lines) and time.monotonic() < deadline:
            for new in simpler(lines[i]):
                if len(new) < len(lines[i]) and fails(lines[:i] + [new] + lines[i + 1:]):
                    lines[i], changed = new, True
                    break
            else:
                i += 1
    i = 0
    while i < min(head, len(lines)):  # what of the head is not needed
        if lines[i] and fails(lines[:i] + lines[i + 1:]):
            del lines[i]
            head -= 1
        else:
            i += 1
    return "\n".join(lines) + "\n"


def check(args, seed):
    folder = os.path.join(args.work, str(seed))
    shutil.rmtree(folder, ignore_errors=True)
    text = Program(seed, args.kinds).text
    if args.jcc_frontend:
        text = text.replace("#include <smmintrin.h>\n", "#include <smmintrin.h>\n" + STAND_INS + "\n", 1)
    verdict, why, frontend, backend = compare(args, folder, text, args.backends, args.frontends)
    if verdict == "same":
        shutil.rmtree(folder)
    elif verdict in ("different", "not compiled") and args.reduce:
        with open(os.path.join(folder, "small.cpp"), "w", encoding="utf-8") as f:
            f.write(reduce(args, folder, text, verdict, frontend, backend))
    return verdict, f"{frontend} {backend}: {why}"


def prepare(args):
    """What compare needs, from the command line's `backend`, `objrun`, `work`, `clang` and `jcc_frontend`."""
    args.backend, args.objrun, args.work = (os.path.abspath(x) for x in (args.backend, args.objrun, args.work))
    if args.jcc_frontend:
        args.jcc_frontend = os.path.abspath(args.jcc_frontend)
        args.predefines = os.path.join(args.work, "predefines.h")
    args.intrinsics = os.path.join(run(args.clang, "-print-resource-dir").stdout.strip(), "include")
    os.makedirs(args.work, exist_ok=True)
    if args.jcc_frontend:
        with open(os.path.join(CONFORMANCE, "sysroot", "predefines_cxx.h"), encoding="utf-8") as f, open(args.predefines, "w", encoding="utf-8") as g:
            g.write(f.read() + "".join(f"#define __{x}__ 1\n" for x in ("SSE3", "SSSE3", "SSE4_1", "SSE4_2", "POPCNT", "CRC32")))


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("backend")
    p.add_argument("objrun")
    p.add_argument("--work", required=True)
    p.add_argument("--clang", default="clang")
    p.add_argument("--jcc-frontend", help="also compile each program with our frontend")
    p.add_argument("--backends", default="ours-opt", help="of ours-opt, ours, ours-on-O2 and mixed (half the functions ours-opt, the others LLVM -O2), with commas (default ours-opt)")
    p.add_argument("--opt-flags", default="", help="for ours-opt, as in --opt-flags=--no-pass=ir")
    p.add_argument("--only", default=",".join(KINDS), help="the kinds of code, with commas")
    p.add_argument("--seeds", nargs=2, type=int, default=(1, 101), metavar=("FROM", "TO"))
    p.add_argument("--seconds", type=float, default=0, help="start no program after this long, whatever --seeds says of the last")
    p.add_argument("--reduce", action="store_true", help="make each failure small")
    p.add_argument("--reduce-seconds", type=float, default=600)
    p.add_argument("-j", type=int, default=os.cpu_count())
    args = p.parse_args()
    args.backends, args.opt_flags, args.kinds = args.backends.split(","), args.opt_flags.split(), tuple(args.only.split(","))
    args.frontends = ["clang"] + (["jcc"] if args.jcc_frontend else [])
    prepare(args)
    first, last = args.seeds
    if args.seconds:
        last = 1 << 60
    counts, started = {}, time.monotonic()
    with concurrent.futures.ThreadPoolExecutor(args.j) as pool:
        running, seed = {}, first
        while running or seed < last:
            while len(running) < args.j * 2 and seed < last:
                if args.seconds and time.monotonic() - started > args.seconds:
                    last = seed
                    break
                running[pool.submit(check, args, seed)] = seed
                seed += 1
            if not running:
                break
            for done in concurrent.futures.wait(running, return_when=concurrent.futures.FIRST_COMPLETED).done:
                verdict, why = done.result()
                counts[verdict] = counts.get(verdict, 0) + 1
                if verdict != "same":
                    print(f"seed {running[done]}: {verdict}: {why}", flush=True)
                del running[done]
    print(f"seeds {first} to {seed - 1}: " + ", ".join(f"{n} {v}" for v, n in sorted(counts.items())))
    return 1 if counts.get("different") or counts.get("not compiled") or not counts.get("same") else 0


if __name__ == "__main__":
    sys.exit(main())
