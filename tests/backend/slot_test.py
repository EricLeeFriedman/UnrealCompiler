#!/usr/bin/env python3
"""Stack slots written in pieces and read whole, or the other way round, which our optimizer makes into values.

    slot_test.py <ucc-backend> <ucc-objrun> <work folder> [--seed N] [--functions N]

Makes a module of functions that store, load, copy and set random bytes of a few slots as numbers, addresses and
vectors, some of it on one side of a branch or in a loop, and add up what they read. What each must give is worked
out here, byte by byte.
"""
import argparse
import os
import platform
import random
import subprocess
import sys

SIZES = {"i8": 1, "i16": 2, "i32": 4, "i64": 8, "i24": 3, "i40": 5, "i48": 6, "i56": 7, "float": 4, "double": 8, "ptr": 8, "<2 x float>": 8, "<4 x i8>": 4, "<2 x double>": 16,
         "<4 x float>": 16, "<2 x i64>": 16, "<4 x i32>": 16, "<8 x i16>": 16, "<16 x i8>": 16}
MASK = (1 << 64) - 1
DATA = bytes(random.Random(5).randrange(256) for _ in range(256))
ROUNDS = 3


class Maker:
    """One function: its text, and what it does as a list of steps for `run`."""

    def __init__(self, rng, index):
        self.rng, self.index, self.names = rng, index, 0
        self.slots = [rng.choice([8, 12, 16, 16, 24, 32, 48]) for _ in range(rng.choice([1, 1, 2, 3]))]
        # (With fewer types there are more slots that become values.)
        self.types = rng.sample(list(SIZES), rng.choice([2, 3, 4, 8]))

    def name(self):
        self.names += 1
        return f"%v{self.names}"

    def address(self, out, slot, at):
        if at == 0 and self.rng.random() < 0.8:
            return f"%s{slot}"
        p = self.name()
        out.append(f"  {p} = getelementptr i8, ptr %s{slot}, i64 {at}")
        return p

    def data(self, out, size):
        at, p = self.rng.randrange(len(DATA) - size), self.name()
        out.append(f"  {p} = getelementptr i8, ptr @data, i64 {at}")
        return at, p

    def place(self, size):
        """A slot and an offset for `size` bytes, most often where such a member would be."""
        fits = [s for s, n in enumerate(self.slots) if n >= size]
        if not fits:
            return None
        slot = self.rng.choice(fits)
        if size in (3, 5, 6, 7):
            step = self.rng.choice([1, 2, 4, 8])
            return slot, self.rng.randrange((self.slots[slot] - size) // step + 1) * step
        step = 1 if self.rng.random() < 0.1 else min(size, 8) if self.rng.random() < 0.3 else size
        return slot, self.rng.randrange((self.slots[slot] - size) // step + 1) * step

    def store(self, out, steps, slot, at, t):
        size = SIZES[t]
        if t.startswith("i") and self.rng.random() < 0.4:
            n = self.rng.choice([0, 1, self.rng.randrange(1 << 8 * size)])
            bytes_ = n.to_bytes(size, "little")
            value = str(n - (1 << 8 * size) if n >> (8 * size - 1) else n)
        else:
            from_, p = self.data(out, size)
            value = self.name()
            out.append(f"  {value} = load {t}, ptr {p}, align 1")
            bytes_ = DATA[from_:from_ + size]
        out.append(f"  store {t} {value}, ptr {self.address(out, slot, at)}, align 1")
        steps.append(("put", slot, at, bytes_))

    def add(self, out, steps, slot, at, t):
        size, v = SIZES[t], self.name()
        out.append(f"  {v} = load {t}, ptr {self.address(out, slot, at)}, align 1")
        words = [v]
        if size == 16:
            if t != "<2 x i64>":
                w = self.name()
                out.append(f"  {w} = bitcast {t} {v} to <2 x i64>")
                v = w
            words = [self.name(), self.name()]
            for k in range(2):
                out.append(f"  {words[k]} = extractelement <2 x i64> {v}, i32 {k}")
        elif t == "ptr":
            words = [self.name()]
            out.append(f"  {words[0]} = ptrtoint ptr {v} to i64")
        elif t != "i64":
            if not t.startswith("i"):
                w = self.name()
                out.append(f"  {w} = bitcast {t} {v} to i{8 * size}")
                v = w
            words = [v]
            if size < 8:
                words = [self.name()]
                out.append(f"  {words[0]} = zext i{8 * size} {v} to i64")
        for w in words:
            a, b, c = self.name(), self.name(), self.name()
            out.append(f"  {a} = load i64, ptr %sum\n  {b} = mul i64 {a}, 1000003\n  {c} = xor i64 {b}, {w}\n  store i64 {c}, ptr %sum")
        steps.append(("sum", slot, at, size))

    def step(self, out, steps):
        kind = self.rng.random()
        if kind < 0.75:
            t = self.rng.choice(self.types)
            where = self.place(SIZES[t])
            if where:
                (self.store if kind < 0.4 else self.add)(out, steps, *where, t)
        elif kind < 0.8:
            slot, at = self.place(1)
            v, b, w, x, q = (self.name() for _ in range(5))
            limit = self.rng.randrange(256)
            from_, p = self.data(out, 1)
            out.append(f"  {v} = load i8, ptr {p}\n  {b} = icmp ult i8 {v}, {limit - 256 if limit > 127 else limit}")
            a = self.address(out, slot, at)
            out.append(f"  store i1 {b}, ptr {a}\n  {w} = load i1, ptr {a}\n  {x} = zext i1 {w} to i64\n  {q} = load i64, ptr %sum")
            c = self.name()
            out.append(f"  {c} = add i64 {q}, {x}\n  store i64 {c}, ptr %sum")
            steps += [("put", slot, at, bytes([DATA[from_] < limit])), ("bool", slot, at)]
        elif kind < 0.95:
            size = self.rng.choice([1, 2, 4, 8, 8, 12, 16, 16, 24, 32])
            to, from_ = self.place(size), self.place(size)
            if not to or (to[0] == from_[0]):
                return
            a, b = self.address(out, *to), self.address(out, *from_)
            out.append(f"  call void @llvm.memcpy.p0.p0.i64(ptr {a}, ptr {b}, i64 {size}, i1 false)")
            steps.append(("copy", *to, *from_, size))
        else:
            size = self.rng.choice([1, 2, 4, 8, 16, 24])
            to, value = self.place(size), self.rng.choice([0, 0, 1, 255, 90])
            if to:
                a = self.address(out, *to)
                out.append(f"  call void @llvm.memset.p0.i64(ptr {a}, i8 {value}, i64 {size}, i1 false)")
                steps.append(("put", *to, bytes([value]) * size))

    def steps(self, out, most):
        steps = []
        for _ in range(self.rng.randrange(1, most + 1)):
            self.step(out, steps)
        return steps

    def make(self):
        rng, n = self.rng, self.index
        out = [f"define i64 @f.{n}(i64 %way) noinline {{", "entry:", "  %sum = alloca i64", "  store i64 0, ptr %sum"]
        out += [f"  %s{k} = alloca [{size} x i8], align 16" for k, size in enumerate(self.slots)]
        first = []
        for slot, size in enumerate(self.slots):
            if rng.random() < 0.4:
                at, p = self.data(out, size)
                out.append(f"  call void @llvm.memcpy.p0.p0.i64(ptr %s{slot}, ptr {p}, i64 {size}, i1 false)")
                first.append(("put", slot, 0, DATA[at:at + size]))
                continue
            at = 0
            while at < size:
                t = rng.choice([t for t in SIZES if at % min(SIZES[t], 8) == 0 and at + SIZES[t] <= size])
                self.store(out, first, slot, at, t)
                at += SIZES[t]
        first += self.steps(out, 6)
        out.append("  %w = and i64 %way, 1\n  %c = icmp eq i64 %w, 0\n  br i1 %c, label %then, label %else\nthen:")
        yes = self.steps(out, 4)
        out.append("  br label %join\nelse:")
        no = self.steps(out, 4) if rng.random() < 0.5 else []
        out.append("  br label %join\njoin:")
        middle = self.steps(out, 4)
        out.append("  br label %loop\nloop:\n  %i = phi i64 [ 0, %join ], [ %i2, %loop ]")
        body = self.steps(out, 5)
        out.append(f"  %i2 = add i64 %i, 1\n  %more = icmp ult i64 %i2, %way\n  br i1 %more, label %loop, label %end\nend:")
        last = self.steps(out, 6)
        for slot, size in enumerate(self.slots):
            for at in range(0, size, 4):
                self.add(out, last, slot, at, "i32")
        out.append("  %r = load i64, ptr %sum\n  ret i64 %r\n}")
        self.parts = first, yes, no, middle, body, last
        return "\n".join(out)

    def run(self, way):
        slots, total = [bytearray(n) for n in self.slots], 0
        first, yes, no, middle, body, last = self.parts
        for step in first + (no if way & 1 else yes) + middle + body * max(way, 1) + last:
            if step[0] == "put":
                _, slot, at, data = step
                slots[slot][at:at + len(data)] = data
            elif step[0] == "copy":
                _, to, to_at, from_, from_at, size = step
                slots[to][to_at:to_at + size] = slots[from_][from_at:from_at + size]
            elif step[0] == "bool":
                total = (total + slots[step[1]][step[2]]) & MASK
            else:
                _, slot, at, size = step
                for k in range(0, size, 8):
                    word = int.from_bytes(slots[slot][at + k:at + min(k + 8, size)], "little")
                    total = (total * 1000003 & MASK) ^ word
        return total


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("backend")
    parser.add_argument("objrun")
    parser.add_argument("work")
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--functions", type=int, default=600)
    args = parser.parse_args()
    if not sys.platform.startswith("linux") or platform.machine() not in ("x86_64", "AMD64"):
        print("SKIPPED: ucc-objrun runs objects on Linux x86-64 only")
        return 0
    os.makedirs(args.work, exist_ok=True)
    rng = random.Random(args.seed)
    out = ['target triple = "x86_64-pc-windows-msvc"', "declare i32 @printf(ptr, ...)", "declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)",
           "declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)", '@said = constant [22 x i8] c"function %d is wrong\\0A\\00"',
           f"@data = global [{len(DATA)} x i8] [{', '.join(f'i8 {b - 256 if b > 127 else b}' for b in DATA)}]"]
    ask = ["define i32 @main() {", "entry:"]
    for n in range(args.functions):
        maker = Maker(rng, n)
        out.append(maker.make())
        for way in range(ROUNDS + 1):
            value = maker.run(way)
            value = value - (1 << 64) if value >> 63 else value
            before = "entry" if n == way == 0 else f"next.{n * (ROUNDS + 1) + way}"
            k = n * (ROUNDS + 1) + way + 1
            ask.append(f"""  %x.{k} = call i64 @f.{n}(i64 {way})
  %c.{k} = icmp eq i64 %x.{k}, {value}
  br i1 %c.{k}, label %next.{k}, label %say.{k}
say.{k}:
  call i32 (ptr, ...) @printf(ptr @said, i32 {n})
  br label %next.{k}
next.{k}:
  %b.{k} = phi i32 [ {'0' if k == 1 else f'%b.{k - 1}'}, %{before} ], [ 1, %say.{k} ]""")
    ask.append(f"  ret i32 %b.{args.functions * (ROUNDS + 1)}\n}}")
    module, obj, printed = (os.path.join(args.work, name) for name in ("slots.ll", "slots.obj", "slots.opt.ll"))
    with open(module, "w", encoding="utf-8") as f:
        f.write("\n".join(out + ask) + "\n")
    failed = 0
    for flags in ([], ["--opt", "--opt-check"]):
        for command in ([args.backend, "compile", *flags, module, "-o", obj], [args.objrun, obj]):
            r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=300)
            if r.returncode != 0:
                print(f"{' '.join(command)}: exit status {r.returncode}\n{r.stdout[:2000]}{r.stderr[-800:]}")
                failed += 1
                break
    # Of many functions nothing is left on the stack.
    subprocess.run([args.backend, "opt", module, "-o", printed], check=True)
    with open(printed, encoding="utf-8") as f:
        free = sum(" alloca " not in body for body in f.read().split("\ndefine ") if "@f." in body.split("(")[0])
    if free * 4 < args.functions:
        print(f"only {free} of {args.functions} functions are left with no slot")
        failed += 1
    print(f"{args.functions} functions, {free} left with no slot, {failed} failures")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
