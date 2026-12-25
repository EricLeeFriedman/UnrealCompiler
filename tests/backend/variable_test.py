#!/usr/bin/env python3
"""The values that a debugger shows for the variables of optimized code: each is what the variable really is.

    variable_test.py <ucc-frontend> <ucc-backend> <ucc-objrun> <work folder> [--seed N] [--programs N] [--placed PERCENT]

Makes C++ programs that change variables in blocks, loops and inlined functions, with a call of `stop(n)` in many places.
In one build, not optimized, a stop also prints what the variables are. In three others, one of them optimized and one told not to be,
it prints the registers and the top of the stack, and here each variable that the debug information has a place for is read
from there, as a debugger does. In the optimized one a variable may have no place,
or be said to be a constant. One that is shown with another value is an error.
"""
import argparse
import concurrent.futures
import os
import pathlib
import platform
import random
import struct
import subprocess
import sys

REPO = pathlib.Path(__file__).resolve().parents[2]
sys.path[:0] = [str(REPO / "tools" / "backend"), str(REPO / "tests" / "ir")]
import compare_debug_info  # noqa: E402

STACK = 160   # words of the stack that a stop prints
# Prints which stop it is, where it returns to, the registers a function finds again after a call, and the stack from there.
STOP = """\
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.40.33811"
@state = global [32 x i64] zeroinitializer, align 16
declare void @print_stop(ptr, ptr)
define void @stop(i32 %n) naked noinline {
  call void asm sideeffect "leaq state(%rip), %rax\\0A\\09movq %rcx, 0(%rax)\\0A\\09movq %rbx, 8(%rax)\\0A\\09movq %rbp, 16(%rax)\\0A\\09movq %rsi, 24(%rax)\\0A\\09movq %rdi, 32(%rax)\\0A\\09movq %r12, 40(%rax)\\0A\\09movq %r13, 48(%rax)\\0A\\09movq %r14, 56(%rax)\\0A\\09movq %r15, 64(%rax)\\0A\\09movups %xmm6, 80(%rax)\\0A\\09movups %xmm7, 96(%rax)\\0A\\09movups %xmm8, 112(%rax)\\0A\\09movups %xmm9, 128(%rax)\\0A\\09movups %xmm10, 144(%rax)\\0A\\09movups %xmm11, 160(%rax)\\0A\\09movups %xmm12, 176(%rax)\\0A\\09movups %xmm13, 192(%rax)\\0A\\09movups %xmm14, 208(%rax)\\0A\\09movups %xmm15, 224(%rax)\\0A\\09movq %rax, %rcx\\0A\\09movq %rsp, %rdx\\0A\\09subq $$40, %rsp\\0A\\09callq print_stop\\0A\\09addq $$40, %rsp\\0A\\09retq", "~{memory}"()
  unreachable
}
"""
# CodeView's numbers of the registers, by their size; and where `stop` puts them.
REGISTERS = {}
for word, numbers in {1: (4, 12, 20, 329), 2: (326, 14, 22, 334), 3: (324, 15, 23, 332), 4: (325, 16, 24, 333), 5: (348, 356, 364, 340),
                      6: (349, 357, 365, 341), 7: (350, 358, 366, 342), 8: (351, 359, 367, 343)}.items():
    REGISTERS.update((number, 8 * word) for number in numbers)
REGISTERS.update({154 + r: 80 + 16 * (r - 6) for r in (6, 7)})
REGISTERS.update({252 + r - 8: 80 + 16 * (r - 6) for r in range(8, 16)})
RSP, RBP = 335, 334

HEAD = """\
extern "C" int printf(const char*, ...);
extern "C" void stop(int n);
struct Pair { int a; double b; long long c; };
struct Small { short x, y; };
static long long bits(int v) { return v; }
static long long bits(bool v) { return v; }
static long long bits(short v) { return v; }
static long long bits(unsigned char v) { return v; }
static long long bits(long long v) { return v; }
static long long bits(double v) { return *(long long*)&v; }
static long long bits(float v) { return *(int*)&v; }
int calls;
__declspec(noinline) int mix(int x) { return (x * 7 + ++calls) & 1023; }
"""
PRINT_STOP = """\
extern "C" void print_stop(long long* state, long long* stack) {
    printf("S");
    for (int i = 0; i < 30; i++) printf(" %%llx", state[i]);
    for (int i = 0; i < %d; i++) printf(" %%llx", stack[i]);
    printf("\\n");
}
""" % STACK
TYPES = {"int": "<i", "bool": "<B", "short": "<h", "unsigned char": "<B", "long long": "<q", "double": "<d", "float": "<f"}
MEMBERS = {"Pair": (("a", "int", 0), ("b", "double", 8), ("c", "long long", 16)), "Small": (("x", "short", 0), ("y", "short", 2))}


class Maker:
    """One program. Its stops are macros: the one build and the other have something else for them."""

    def __init__(self, seed):
        self.rng, self.stops, self.names, self.functions = random.Random(seed), 0, 0, []
        self.out, self.kinds = [], {}   # `kinds`: the type of each variable

    def name(self, kind, prefix="v"):
        self.names += 1
        self.kinds[f"{prefix}{self.names}"] = kind
        return f"{prefix}{self.names}"

    def value(self, scope, depth=0):
        """An integer expression."""
        rng = self.rng
        numbers = [place for name, kind in scope for place in ([f"{name}.{m[0]}" for m in MEMBERS[kind]] if kind in MEMBERS else [name])]
        if depth > 2 or rng.random() < 0.35:
            return f"(int){rng.choice(numbers)}" if numbers and rng.random() < 0.8 else str(rng.randrange(-9, 100))
        x, y = self.value(scope, depth + 1), self.value(scope, depth + 1)
        return rng.choice([f"({x} + {y})", f"({x} - {y})", f"({x} ^ {y})", f"(({x} & 1023) * 3)", f"mix({x})", f"({x} < {y} ? {x} : {y})", f"(({x} & 4095) >> 2)"])

    def stop(self, scope, indent):
        self.stops += 1
        shown = "".join(f' printf(" {name}.{m[0]}=%llx", bits({name}.{m[0]}));' for name, kind in scope if kind in MEMBERS for m in MEMBERS[kind])
        shown += "".join(f' printf(" {name}=%llx", bits({name}));' for name, kind in scope if kind not in MEMBERS)
        self.out.append(f'{indent}STOP({self.stops},{shown})')

    def made(self, kind, scope):
        return f"{self.value(scope)} > {self.value(scope)}" if kind == "bool" else f"({kind})({self.value(scope)} & 1023)"

    def block(self, scope, indent, depth, in_loop):
        rng, scope = self.rng, list(scope)
        for _ in range(rng.randrange(2, 7)):
            what = rng.random()
            changeable = [(name, kind) for name, kind in scope if not name.startswith("i")]
            if what < 0.3 or not changeable:
                kind = rng.choice([*TYPES, "int", "int", "Pair", "Small"])
                name = self.name(kind)
                if kind in MEMBERS:
                    self.out.append(f"{indent}{kind} {name} = {{{', '.join(f'({m[1]})({self.value(scope)} & 1023)' for m in MEMBERS[kind])}}};")
                else:
                    self.out.append(f"{indent}{kind} {name} = {self.made(kind, scope)};")
                scope.append((name, kind))
            elif what < 0.55:
                name, kind = rng.choice(changeable)
                if kind in MEMBERS:
                    member = rng.choice(MEMBERS[kind])
                    name, kind = f"{name}.{member[0]}", member[1]
                self.out.append(f"{indent}{name} = {self.made(kind, scope)};")
            elif what < 0.7:
                self.stop(scope, indent)
            elif what < 0.8 and depth < 3:
                self.out.append(f"{indent}if ({self.value(scope)} > {self.value(scope)}) {{")
                self.block(scope, indent + "    ", depth + 1, in_loop)
                if rng.random() < 0.6:
                    self.out.append(f"{indent}}} else {{")
                    self.block(scope, indent + "    ", depth + 1, in_loop)
                self.out.append(f"{indent}}}")
            elif what < 0.88 and depth < 2:
                name = self.name("int", "i")
                self.out.append(f"{indent}for (int {name} = {rng.randrange(3)}; {name} < {rng.randrange(3, 6)}; {name}++) {{")
                self.block([*scope, (name, "int")], indent + "    ", depth + 1, True)
                self.out.append(f"{indent}}}")
            elif what < 0.92 and in_loop:
                self.out.append(f"{indent}if ({self.value(scope)} == {rng.randrange(9)}) {rng.choice(['break', 'continue'])};")
            elif self.functions:
                name, count = rng.choice(self.functions)
                self.out.append(f"{indent}calls += {name}({', '.join(self.value(scope) for _ in range(count))});")
        if rng.random() < 0.6:
            self.stop(scope, indent)

    def program(self):
        inlined = self.rng.randrange(1, 4)
        for f in range(inlined + 3):
            kinds = [self.rng.choice(["int", "int", "double", "long long", "short", "bool"]) for _ in range(self.rng.randrange(1, 9))]
            scope = [(self.name(kind), kind) for kind in kinds]
            name = f"f{f}"
            how = "__forceinline" if f < inlined else "__declspec(noinline)"
            self.out.append(f"{how} int {name}({', '.join(f'{kind} {v}' for v, kind in scope)}) {{")
            self.block(scope, "    ", 0, False)
            self.out.append(f"    return {self.value(scope)};\n}}")
            self.functions.append((name, len(kinds)))
        self.out.append("int main() {\n    int sum = 0;")
        for name, _ in self.functions:
            self.out.append(f'    printf("F ?{name}@ %llx\\n", (long long)&{name});')
        for name, count in self.functions[inlined:]:
            self.out.append(f"    sum += {name}({', '.join(str(self.rng.randrange(-5, 300)) for _ in range(count))});")
        self.out.append('    printf("end %d %d\\n", sum, calls);\n    return 0;\n}')
        return "\n".join(self.out) + "\n"


def build(tools, work, name, source, flags):
    """What the program prints, and its object."""
    (work / f"{name}.cpp").write_text(source, encoding="utf-8", newline="\n")
    (work / f"{name}.job").write_text(f"cwd {work}\nmain {name}.cpp\npredefines {work / 'predefines.h'}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n", encoding="utf-8", newline="\n")
    (work / f"{name}.list").write_text(f"{work / f'{name}.job'}\t{work / name}\n", encoding="utf-8", newline="\n")
    module, made = work / f"{name}.ll", work / f"{name}.obj"
    module.unlink(missing_ok=True)
    said = subprocess.run([tools.frontend, "--jobs", str(work / f"{name}.list"), "--ir"], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=60).stdout
    if not module.exists():
        raise RuntimeError(f"{name}.cpp is not compiled: {said.decode(errors='replace')[:2000]}")
    subprocess.run([tools.backend, "compile", *flags, str(module), "-o", str(made)], check=True, timeout=60)
    ran = subprocess.run([tools.objrun, str(made), str(work / "stop.obj")], stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=60)
    if ran.returncode:
        raise RuntimeError(f"{name} ends with {ran.returncode}: {ran.stderr.decode(errors='replace')[:500]}")
    return ran.stdout.decode().splitlines(), made


def read(kind, header, state, stack):
    """The bytes a debugger reads by the record of a place, and which of the variable's they are; None if a stop does not have them."""
    if kind == compare_debug_info.S_CONSTANT:
        form, = struct.unpack_from("<H", header)
        value = form if form < 0x8000 else int.from_bytes(header[2:], "little", signed=form in (0x8000, 0x8001, 0x8003, 0x8009))
        return "constant", 0, struct.pack("<Q", value & 0xFFFFFFFFFFFFFFFF)
    if kind in (0x1141, 0x1143):
        register, = struct.unpack_from("<H", header)
        at = struct.unpack_from("<I", header, 4)[0] & 0xFFF if kind == 0x1143 else 0
        width = 16 if register >= 154 and register < 162 or 252 <= register < 260 else 1 if register < 9 or 324 <= register < 328 or 344 <= register < 352 else \
            2 if register < 17 or 352 <= register < 360 else 4 if register < 25 or 360 <= register < 368 else 8
        if register not in REGISTERS:
            return "volatile", register, None
        return "register", at, state[REGISTERS[register]:][:width]
    if kind == 0x1142:
        offset, at = struct.unpack("<i", header)[0], 0
    else:
        base, flags, offset = struct.unpack("<HHi", header)
        at = flags >> 4 if flags & 1 else 0
        if base != RSP:
            return "other", at, None
    # (The stack as `stop` sees it starts with where it returns to.)
    return "frame", at, stack[8 + offset:][:64]


def check(job):
    """(what is wrong, how many values were looked at, how many of them had a place in the optimized program)"""
    tools, work, seed = job
    maker = Maker(seed)
    source = maker.program()
    try:
        truth, _ = build(tools, work, f"t{seed}", HEAD + PRINT_STOP + "#define STOP(n, ...) { printf(\"T %d\", n); __VA_ARGS__ printf(\"\\n\"); }\n" + source, [])
        stopping = HEAD + PRINT_STOP + "#define STOP(n, ...) stop(n);\n" + source
        # (Told not to be, code is not optimized in an optimized module either: UE_DISABLE_OPTIMIZATION. A __forceinline function still is.)
        plain = "#pragma clang optimize off\n" + stopping.replace("__forceinline", "__declspec(noinline)")
        for how, name, program, flags in (("not optimized", "d", stopping, []), ("told not to be optimized", "n", plain, ["--opt"])):
            wrong, looked, placed = compare(seed, maker, truth, *build(tools, work, f"{name}{seed}", program, flags))
            if wrong or looked != placed:
                return f"{how}, {wrong or f'program {seed}: {looked - placed} values have no place'}", 0, 0
        return compare(seed, maker, truth, *build(tools, work, f"o{seed}", stopping, ["--opt"]))
    except (RuntimeError, subprocess.SubprocessError) as error:
        return f"program {seed}: {error}", 0, 0


def compare(seed, maker, truth, lines, made):
    """As check's, of one of the builds that stop."""
    if truth[-1] != lines[-1]:
        return f"program {seed}: it prints {lines[-1]}, else {truth[-1]}", 0, 0
    info = compare_debug_info.DebugInfo(made.read_bytes(), True)
    functions = sorted((int(line.split()[2], 16), next(f for s, f in info.functions.items() if s.startswith(line.split()[1]))) for line in lines if line.startswith("F "))
    stops = [line.split()[1:] for line in lines if line.startswith("S ")]
    wanted = [line.split()[1:] for line in truth if line.startswith("T ")]
    if len(stops) != len(wanted):
        return f"program {seed}: {len(stops)} stops, not {len(wanted)}", 0, 0
    looked = placed = 0
    for words, (number, *values) in zip(stops, wanted):
        data = [int(w, 16) for w in words]
        state, stack = struct.pack("<30Q", *data[:30]), struct.pack(f"<{STACK}Q", *data[30:])
        if data[0] & 0xFFFFFFFF != int(number):
            return f"program {seed}: stop {data[0] & 0xFFFFFFFF} is not {number}", looked, placed
        address = data[30]
        start, function = [f for f in functions if f[0] <= address][-1]
        at = address - start - 1   # (in the call)
        values = {k: int(v, 16) for k, v in (value.split("=") for value in values)}
        looked += len(values)

        missing = set(values)

        def is_in(site):
            return any(start <= at < start + (size or 0) for start, size, *_ in site.code) or any(map(is_in, site.sites))

        def scopes(inside):
            # (Of the calls that were inlined a debugger shows the variables of those whose code this is.)
            yield inside
            for site in filter(is_in, inside.sites):
                yield from scopes(site)

        def runs(site):   # (what it is made of is running: a constant is only said of all of it)
            return site is function or any(start <= at < start + size for start, size, *_ in site.code) or any(map(runs, site.sites))

        for scope in scopes(function):
            for (name, *_), places in zip(scope.locals, scope.places):
                for kind, header, low, high in places:
                    if not low <= at < high or (kind == compare_debug_info.S_CONSTANT and not runs(scope)):
                        continue
                    where, first, found = read(kind, header, state, stack)
                    part = kind == 0x1143 or (kind == 0x1145 and header[2] & 1)
                    if where == "volatile":
                        return f"program {seed}: at stop {number} `{name}` is said to be in register {first}, which a call changes", looked, placed
                    for key, value in values.items():
                        if key.split(".")[0] != name or found is None:
                            continue
                        kind_of = maker.kinds[name]
                        type_name, offset = kind_of, 0
                        if kind_of in MEMBERS:
                            type_name, offset = next((m[1], m[2]) for m in MEMBERS[kind_of] if m[0] == key.split(".")[1])
                        size = struct.calcsize(TYPES[type_name])
                        # (How many bytes of a part are in the frame, or in an xmm register, is not said: those of one member at least.)
                        if (part and len(found) > 8 and first != offset) or not first <= offset or offset + size > first + len(found):
                            continue
                        placed += key in missing
                        missing.discard(key)
                        is_now = found[offset - first:][:size]
                        should = struct.pack("<Q", value)[:size]
                        if is_now != should:
                            return (f"program {seed}: at stop {number}, {at:#x} in {function.name}, `{key}` is {should.hex()}, but its {where} "
                                    f"({kind:#x} {header.hex()}) has {is_now.hex()}"), looked, placed
    return None, looked, placed


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("frontend")
    parser.add_argument("backend")
    parser.add_argument("objrun")
    parser.add_argument("work")
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--programs", type=int, default=100)
    parser.add_argument("--placed", type=int, default=0, help="fail when fewer than this many percent of the values had a place")
    args = parser.parse_args()
    if platform.system() != "Linux" or platform.machine().lower() not in ("x86_64", "amd64"):
        print("SKIPPED: ucc-objrun runs on Linux x86-64 only")
        return 0
    work = pathlib.Path(args.work).resolve()
    work.mkdir(parents=True, exist_ok=True)
    args.frontend, args.backend, args.objrun = (os.path.abspath(p) for p in (args.frontend, args.backend, args.objrun))
    (work / "predefines.h").write_text("", encoding="utf-8")
    (work / "stop.ll").write_text(STOP, encoding="utf-8", newline="\n")
    subprocess.run([args.backend, "compile", str(work / "stop.ll"), "-o", str(work / "stop.obj")], check=True, timeout=60)
    with concurrent.futures.ProcessPoolExecutor(min(os.cpu_count() or 1, 60)) as pool:
        results = list(pool.map(check, [(args, work, seed) for seed in range(args.seed, args.seed + args.programs)]))
    wrong = [w for w, _, _ in results if w]
    for w in wrong[:20]:
        print(w)
    looked, placed = sum(r[1] for r in results), sum(r[2] for r in results)
    print(f"{len(results)} programs, {len(wrong)} wrong; {placed} of {looked} values had a place")
    if placed * 100 < looked * args.placed:
        print(f"that is less than {args.placed}%: something that moves values does not say where they are")
        return 1
    return 1 if wrong or not placed else 0


if __name__ == "__main__":
    sys.exit(main())
