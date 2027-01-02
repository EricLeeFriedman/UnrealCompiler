#!/usr/bin/env python3
"""Random loops over arrays, which the optimizer does several elements at a time (src/backend/opt_loops.cpp): right or not?

    loop_fuzz.py JCC_BACKEND JCC_OBJRUN [--seeds A B] [--seconds N] [-j N] [--clang clang] [--work DIR] [--keep]

Each program has some functions of one loop: elements of 8 to 64 bits, loaded, worked out and stored, or added up, or a flag set for some, with a
counter or an address that goes up or down to a limit. Each is called with arrays that are apart, the same, or overlap by a few
bytes, and for every number of rounds from none to more than two of the vectors' loop. All memory is added up after
each call. What LLVM makes of it without optimizing is what is right; ours is compared as it is, and with one pass less.
"""
import os
import random
import subprocess
import sys

import seeds

TARGET = "--target=x86_64-pc-windows-msvc"
PASSES = "ipfrlbudtjhwsacmkvqne"  # (docs/backend/optimizer.md)
WHOLE = {"i8": 1, "u8": 1, "i16": 2, "u16": 2, "i32": 4, "u32": 4, "i64": 8, "u64": 8}
SIZES = {**WHOLE, "f32": 4, "f64": 8}
START = """typedef signed char i8; typedef unsigned char u8; typedef short i16; typedef unsigned short u16; typedef int i32;
typedef unsigned u32; typedef long long i64; typedef unsigned long long u64; typedef float f32; typedef double f64;
extern "C" int printf(const char*, ...);
alignas(16) static u8 mem[6144]; alignas(16) static f32 mem32[1536]; alignas(16) static f64 mem64[768];
static u64 seed = 1, hash;
static u32 next() { seed = seed * 6364136223846793005ull + 1442695040888963407ull; return (u32)(seed >> 33); }
static void fill() {
    for (int i = 0; i < 6144; i++) mem[i] = (u8)(next() >> 3);
    for (int i = 0; i < 1536; i++) mem32[i] = (f32)((i32)(next() % 2001) - 1000) / 8;
    for (int i = 0; i < 768; i++) mem64[i] = (f64)((i32)(next() % 20001) - 10000) / 16;
}
static void mix(u64 v) { hash = (hash ^ v) * 1099511628211ull; }
static void look() {
    for (int i = 0; i < 6144; i++) mix(mem[i]);
    for (int i = 0; i < 1536; i++) { u32 b; __builtin_memcpy(&b, mem32 + i, 4); mix(mem32[i] != mem32[i] ? 1 : b); }
    for (int i = 0; i < 768; i++) { u64 b; __builtin_memcpy(&b, mem64 + i, 8); mix(mem64[i] != mem64[i] ? 1 : b); }
}
"""


class Program:
    def __init__(self, seed):
        self.r = random.Random(seed)

    def number(self, type):
        r = self.r
        if type[0] == "f":
            return f"({type}){r.choice([0, 1, -1, 0.5, 3, 2.25])}"
        return f"({type}){r.choice([0, 1, 2, 3, 5, 7, 26, 97, 127, 128, 255, 256, 0xDFF, 65535, -1, -3, 1 << 31])}"

    def value(self, type, deep):
        """An expression of `type`."""
        r = self.r
        if deep <= 0 or r.random() < 0.2:
            same = [k for k, t in enumerate(self.arrays) if t == type]
            if same and r.random() < 0.8:
                return self.element(r.choice(same))
            if r.random() < 0.3 and type[0] != "f" and SIZES[type] >= 4 and self.index:
                return f"({type}){self.index}"
            return r.choice([self.number(type), f"({type})k"])
        kind = r.random()
        if kind < 0.35:
            other = [k for k, t in enumerate(self.arrays) if (t[0] == "f") == (type[0] == "f")]
            if type == "f32" and r.random() < 0.3:
                return f"(f32){self.value('i32', deep - 1)}"
            if other:
                return f"({type}){self.element(r.choice(other))}"
        if kind < 0.5:
            of = type if r.random() < 0.7 else r.choice([t for t in SIZES if (t[0] == "f") == (type[0] == "f")])
            test = f"{self.value(of, deep - 1)} {r.choice(['<', '>', '==', '!=', '<=', '>='])} {self.value(of, deep - 1)}"
            if r.random() < 0.4 and type[0] != "f":
                return f"({type})({test})"
            return f"(({test}) ? {self.value(type, deep - 1)} : {self.value(type, deep - 1)})"
        if type[0] == "f":
            return f"({self.value(type, deep - 1)} {r.choice('+-*')} {self.value(type, deep - 1)})"
        if kind < 0.65:
            return f"({type})({self.value(type, deep - 1)} {r.choice(['<<', '>>'])} {r.randrange(SIZES[type] * 8)})"
        return f"({type})({self.value(type, deep - 1)} {r.choice(['+', '-', '*', '&', '|', '^', '+', '-'])} {self.value(type, deep - 1)})"

    def element(self, k, stored=False):
        near = self.near[k] if self.r.random() < 0.8 else self.r.randrange(0, 3)
        if apart := self.apart.get(k):
            if stored or self.r.random() < 0.3:
                return f"p{k}[{near}]" if self.steps else f"p{k}[i + {near}]"
            if apart == "one":
                return f"q{k}[{near}]"
            return f"q{k}[{near}]" if self.steps else f"q{k}[(i64)i * {apart} + {near}]"
        if self.steps:
            return f"p{k}[{near}]" if near else f"*p{k}"
        return f"p{k}[i + {near}]" if near else f"p{k}[i]"

    def function(self, n):
        r = self.r
        floats = r.random() < 0.3
        family = [r.choice(["f32", "f64"])] if floats else r.sample(sorted(WHOLE), r.choice([1, 1, 2, 2, 3]))
        self.arrays = [r.choice(family) for _ in range(r.randrange(1, 5))]
        if floats and r.random() < 0.3:
            self.arrays.append(r.choice(["i32", "u32"]))
        # Loads of these go elsewhere by other steps than one element: a column, a field of structs, backwards; or stay where they are.
        self.apart = {k: r.choice(["one", 2, 3, 4, 7, -1, -2]) for k, _ in enumerate(self.arrays) if r.random() < 0.3}
        self.near = [r.choice([0, 0, 0, 0, 1, 2, 5]) for _ in self.arrays]
        self.steps = r.random() < 0.25
        counter = r.choice(["i32", "i32", "u32", "u64", "i64"])
        self.index = "" if self.steps else "i"
        first = r.choice(["0", "0", "0", "1", "3", "s"])
        sums = []
        lines = []
        for _ in range(r.choice([0, 1, 1, 1, 2, 2, 3])):
            k = r.randrange(len(self.arrays))
            lines.append(f"{self.element(k, True)} = {self.value(self.arrays[k], r.randrange(3))};")
        if not lines or r.random() < 0.3:
            for _ in range(r.choice([1, 1, 2])):
                type = r.choice(["i32", "u32", "i64", "u64", "u16", "u8"])
                name = f"t{len(sums)}"
                sums.append((type, name))
                lines.insert(r.randrange(len(lines) + 1), f"{name} = ({type})({name} {r.choice('++-|&^')} {self.value(type, r.randrange(3))});")
        if r.random() < 0.25:  # (a flag that a round can only set)
            of = r.choice(self.arrays)
            sums.append(("bool", "any"))
            lines.insert(r.randrange(len(lines) + 1), f"any |= {self.value(of, r.randrange(2))} {r.choice(['<', '>', '==', '!='])} {self.value(of, 0)};")
        last = r.choice(self.arrays) if r.random() < 0.15 else ""
        if last:  # (what the last round had is wanted after the loop)
            sums.append((last, "last"))
            lines.insert(r.randrange(len(lines) + 1), f"last = {self.value(last, r.randrange(2))};")
        params = ", ".join([f"{t}* p{k}" for k, t in enumerate(self.arrays)] + [f"{self.arrays[k]}* q{k}" for k in self.apart])
        text = f"__declspec(noinline) static u64 f{n}({params}, {counter} n, {counter} s, i32 k) {{\n"
        for type, name in sums:
            text += f"    {type} {name} = ({type}){r.choice(['0', '-1', '5', 'k']) if name != 'last' else '0'};\n"
        body = once = " ".join(lines)
        below = r.choice(["<", "<", "<="])
        by = r.choice(["i++", "i++", "i++", "i++", "i += 2", "i += 4", "i += 8", "i += 3"])
        if self.steps:
            body += " " + " ".join(f"p{k}++;" for k in range(len(self.arrays)))
            body += "".join(f" q{k} += {apart};" for k, apart in self.apart.items() if apart != "one")
            head = r.choice([f"{self.arrays[0]}* e = p0 + n; while (p0 != e)", "for (; n; n--)", f"for ({counter} i = {first}; i {below} n; {by})"])
        else:
            test = r.choice(["<", "<", "!="]) if first == "0" and by == "i++" else below
            head = f"for ({counter} i = {first}; i {test} n; {by})"
            if r.random() < 0.15:  # (which goes around once whatever the limit is)
                head, body = f"{counter} i = {first}; do", f"{body} {by}; }} while (i {below} n); {{"
        if r.random() < 0.15:
            text += f"    if (n > 0) {{ {counter} m = 0; {once.replace('[i', '[m').replace(')i', ')m')} }}\n" if not self.steps else ""
        text += f"    {head} {{ {body} }}\n"
        result = " + ".join(f"(u64){name}" if type[0] != "f" else f"(u64)({name} > 0)" for type, name in sums) or "0"
        text += f"    return {result};\n}}\n"
        calls = ""
        for _ in range(3):
            places = []
            base = r.randrange(0, 200)
            for t in self.arrays:
                size = SIZES[t]
                if t[0] == "f":
                    places.append(f"mem{size * 8} + {r.choice([0, 1, 2, 4, 5, 8, 40, 44])}")
                else:
                    at = r.choice([base, base, base + r.randrange(-20, 60), r.randrange(0, 400)])
                    places.append(f"({t}*)(mem + {max(at, 0) // size * size})")
            for k, apart in self.apart.items():  # (in the middle, as a rule: 70 rounds of 8 bytes, 7 apart, do not fit)
                size = SIZES[self.arrays[k]]
                at = r.choice([0, 1, 2, 8, 30, 100]) * (size if self.arrays[k][0] == "f" else 1)
                down = -apart * 72 * size if apart != "one" and apart < 0 else 0
                where = "mem" if self.arrays[k][0] != "f" else f"mem{size * 8}"
                places.append(f"({self.arrays[k]}*)((u8*){where} + {(at + down) // size * size})")
            most = r.choice([20, 40, 70])
            calls += f"    for (int n = 0; n < {most}; n++) {{ fill(); mix(f{n}({', '.join(places)}, ({counter})n, ({counter}){r.choice([0, 1, 2, 9])}, {r.choice([0, 1, 3, -7, 1000])})); look(); }}\n"
        return text, calls + f'    printf("{n} %llx\\n", hash);\n'

    def text(self):
        parts = [self.function(n) for n in range(12)]
        return START + "".join(p[0] for p in parts) + "int main() {\n" + "".join(p[1] for p in parts) + "    return 0;\n}\n"


def run(*command):
    try:
        r = subprocess.run(command, capture_output=True, text=True, errors="replace", timeout=120)
        return r.returncode, r.stdout, r.stderr
    except subprocess.TimeoutExpired:
        return 124, "", "it does not end"


def check(args, seed):
    source, module, obj = (os.path.join(args.work, f"{seed}{e}") for e in (".cpp", ".ll", ".obj"))
    with open(source, "w", encoding="utf-8") as f:
        f.write(Program(seed).text())
    clang = (args.clang, TARGET, "-w", "-msse4.2", "-fwrapv", "-fno-strict-aliasing", "-ffp-contract=off", "-fno-exceptions")

    def verdict():
        for level, out in (("-O0", ("-c", "-o", obj)), ("-O1", ("-Xclang", "-disable-llvm-passes", "-S", "-emit-llvm", "-o", module))):
            status, _, errors = run(*clang, level, source, *out)
            if status:
                return "not made", errors[:400]
        expected = run(args.objrun, obj)
        if expected[0]:
            return "not made", expected[2][:400]
        for options in (["--opt", "--opt-check"], ["--opt", f"--no-pass={random.Random(seed).choice(PASSES)}"]):
            status, out, errors = run(args.backend, "compile", *options, module, "-o", obj)
            if status:
                return "refused", " ".join(options + [(out + errors)[:400]])
            got = run(args.objrun, obj)
            if got[:2] != expected[:2]:
                wrong = next((a.split()[0] for a, b in zip(expected[1].splitlines(), got[1].splitlines()) if a != b), "?")
                return "different", " ".join(options + [f"exit status {got[0]}, first in f{wrong}"])
        return "same", ""

    result = verdict()
    for made in (obj, module, source):
        if os.path.exists(made) and (made == obj or (result[0] == "same" and not args.keep)):
            os.remove(made)
    return result


def main():
    p = seeds.options(__doc__, 301, "loop-fuzz-work")
    p.add_argument("--keep", action="store_true", help="keep the programs that were the same too")
    args = p.parse_args()
    os.makedirs(args.work, exist_ok=True)
    counts = seeds.run(args, check)
    return 1 if set(counts) - {"same"} else 0


if __name__ == "__main__":
    sys.exit(main())
