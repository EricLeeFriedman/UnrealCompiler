#!/usr/bin/env python3
"""Numbers that the optimizer packs into vectors are what they are without that.

    pack_fuzz.py <ucc-frontend> <ucc-backend> <ucc-objrun> <work folder> [--seed N] [--programs N]

Makes C++ programs that work on small vectors, as a game's code does: three doubles or four floats, passed by reference, where
two may be the same or lie across each other, returned, changed member by member and in loops. Each program prints all of its
memory after each call, and has to print the same when it is not optimized, when it is, and when all but the packing is done.
"""
import argparse
import concurrent.futures
import os
import pathlib
import platform
import random
import subprocess
import sys

HEAD = """\
extern "C" int printf(const char*, ...);
template <class T> struct Three {
    T X, Y, Z;
    Three() {}
    Three(T x, T y, T z) : X(x), Y(y), Z(z) {}
    __forceinline Three operator+(const Three& v) const { return Three(X + v.X, Y + v.Y, Z + v.Z); }
    __forceinline Three operator-(const Three& v) const { return Three(X - v.X, Y - v.Y, Z - v.Z); }
    __forceinline Three operator*(const Three& v) const { return Three(X * v.X, Y * v.Y, Z * v.Z); }
    __forceinline Three operator/(const Three& v) const { return Three(X / v.X, Y / v.Y, Z / v.Z); }
    __forceinline Three operator*(T s) const { return Three(X * s, Y * s, Z * s); }
    __forceinline Three operator-() const { return Three(-X, -Y, -Z); }
    __forceinline Three operator^(const Three& v) const { return Three(Y * v.Z - Z * v.Y, Z * v.X - X * v.Z, X * v.Y - Y * v.X); }
    __forceinline T operator|(const Three& v) const { return X * v.X + Y * v.Y + Z * v.Z; }
    __forceinline Three operator+=(const Three& v) { X += v.X; Y += v.Y; Z += v.Z; return *this; }
};
template <class T> struct Four {
    T X, Y, Z, W;
    Four() {}
    Four(T x, T y, T z, T w = T(1)) : X(x), Y(y), Z(z), W(w) {}
    __forceinline Four operator+(const Four& v) const { return Four(X + v.X, Y + v.Y, Z + v.Z, W + v.W); }
    __forceinline Four operator-(const Four& v) const { return Four(X - v.X, Y - v.Y, Z - v.Z, W - v.W); }
    __forceinline Four operator*(const Four& v) const { return Four(X * v.X, Y * v.Y, Z * v.Z, W * v.W); }
    __forceinline Four operator/(const Four& v) const { return Four(X / v.X, Y / v.Y, Z / v.Z, W / v.W); }
    __forceinline Four operator*(T s) const { return Four(X * s, Y * s, Z * s, W * s); }
    __forceinline Four operator-() const { return Four(-X, -Y, -Z, -W); }
    __forceinline Four operator^(const Four& v) const { return Four(Y * v.Z - Z * v.Y, Z * v.X - X * v.Z, X * v.Y - Y * v.X, W * v.X); }
    __forceinline T operator|(const Four& v) const { return X * v.X + Y * v.Y + Z * v.Z + W * v.W; }
    __forceinline Four operator+=(const Four& v) { X += v.X; Y += v.Y; Z += v.Z; W += v.W; return *this; }
};
int calls;
__declspec(noinline) void touch() { calls++; }
"""


class Maker:
    def __init__(self, seed):
        self.rng = rng = random.Random(seed)
        self.number = rng.choice(["double", "double", "float"])
        self.members = "XYZ" if rng.random() < (0.7 if self.number == "double" else 0.2) else "XYZW"
        self.type = f"{'Three' if len(self.members) == 3 else 'Four'}<{self.number}>"
        self.names, self.out, self.made = 0, [], []

    def name(self, prefix):
        self.names += 1
        return f"{prefix}{self.names}"

    def constant(self):
        return f"{self.number}({self.rng.choice(['0', '1', '2', '-1', '0.5', '3', '-0.25', '1.5', '-0.0'])})"

    def scalar(self, vectors, scalars, depth=0):
        rng, what = self.rng, self.rng.random()
        if what < 0.3 and scalars:
            return rng.choice(scalars)
        if what < 0.55 or depth > 2:
            return f"{rng.choice(vectors)}.{rng.choice(self.members)}"
        if what < 0.65:
            return self.constant()
        if what < 0.8:
            return f"({self.vector(vectors, scalars, depth + 1)} | {self.vector(vectors, scalars, depth + 1)})"
        return f"({self.scalar(vectors, scalars, depth + 1)} {rng.choice('+-*')} {self.scalar(vectors, scalars, depth + 1)})"

    def vector(self, vectors, scalars, depth=0):
        rng, what = self.rng, self.rng.random()
        if what < 0.3 or depth > 2:
            return rng.choice(vectors)
        one = self.vector(vectors, scalars, depth + 1)
        if what < 0.45:
            return f"({one} * {self.scalar(vectors, scalars, depth + 1)})"
        if what < 0.5:
            return f"(-{one})"
        if what < 0.57:
            return f"{self.type}({', '.join(self.scalar(vectors, scalars, depth + 1) for _ in self.members)})"
        if what < 0.62 and self.made:
            return f"{rng.choice(self.made)}({one}, {rng.choice(vectors)}, {self.scalar(vectors, scalars, depth + 1)})"
        return f"({one} {rng.choice(['+', '-', '*', '^', '+', '-', '/'])} {self.vector(vectors, scalars, depth + 1)})"

    def block(self, vectors, scalars, places, indent, depth):
        rng, vectors, scalars, places = self.rng, list(vectors), list(scalars), list(places)
        for _ in range(rng.randrange(2, 7)):
            what = rng.random()
            if what < 0.2:
                name = self.name("v")
                self.out.append(f"{indent}{self.type} {name} = {self.vector(vectors, scalars)};")
                vectors.append(name)
                places.append(name)
            elif what < 0.3:
                name = self.name("s")
                self.out.append(f"{indent}{self.number} {name} = {self.scalar(vectors, scalars)};")
                scalars.append(name)
            elif what < 0.55:
                self.out.append(f"{indent}{rng.choice(places)} {rng.choice(['=', '=', '+='])} {self.vector(vectors, scalars)};")
            elif what < 0.7:
                self.out.append(f"{indent}{rng.choice(places)}.{rng.choice(self.members)} {rng.choice(['=', '+=', '*='])} {self.scalar(vectors, scalars)};")
            elif what < 0.75:
                # Members in any order, some from each other.
                place, other = rng.choice(places), rng.choice(vectors)
                members = list(self.members)
                rng.shuffle(members)
                for m in members:
                    self.out.append(f"{indent}{place}.{m} = {other}.{rng.choice(self.members)} {rng.choice('+-*')} {self.scalar(vectors, scalars, 2)};")
            elif what < 0.8:
                self.out.append(f"{indent}touch();")
            elif what < 0.9 and depth < 2:
                self.out.append(f"{indent}if ({self.scalar(vectors, scalars)} < {self.scalar(vectors, scalars)}) {{")
                self.block(vectors, scalars, places, indent + "    ", depth + 1)
                self.out.append(f"{indent}}}")
            elif depth < 2:
                name = self.name("i")
                self.out.append(f"{indent}for (int {name} = 0; {name} < {rng.randrange(1, 6)}; {name}++) {{")
                self.block(vectors, scalars, places, indent + "    ", depth + 1)
                self.out.append(f"{indent}}}")

    def program(self):
        rng = self.rng
        for _ in range(rng.randrange(2, 6)):
            name = self.name("f")
            self.out.append(f"{rng.choice(['__declspec(noinline)', '__forceinline', ''])} {self.type} {name}(const {self.type}& a, {self.type}& b, {self.number} t) {{")
            # (Not in loops of the calls that it makes: what is in `a` and `b` may be the same.)
            self.block(["a", "b"], ["t"], ["b"], "    ", 0)
            self.out.append(f"    return {self.vector(['a', 'b'], ['t'])};\n}}")
            self.made.append(name)
            self.out.append(f"__declspec(noinline) void to_{name}({self.type}* p, {self.number} t, {self.number}* q) {{ p[1] = {name}(p[0], p[rng() % 3], t); q[0] = q[1] * t + q[2]; q[1] = q[2] * t + q[3]; }}")
        self.out.insert(0, "static unsigned rng_state = 1; static unsigned rng() { return rng_state = rng_state * 1103515245 + 12345 & 0x7fffffff; }")
        words, size = ("long long", 8) if self.number == "double" else ("int", 4)
        count = 24
        self.out.append(f"{self.number} memory[{count}];")
        self.out.append("static void show() {\n    unsigned long long h = 0;")
        self.out.append(f"    for (int i = 0; i < {count}; i++) {{ {self.number} x = memory[i]; h = h * 1099511628211ull + (x == x ? *({words}*)&x : 77); if (!(x < 1e6 && x > -1e6)) memory[i] = {self.number}(i) / 4; }}")
        self.out.append('    printf("%llx\\n", h);\n}')
        self.out.append("int main() {")
        self.out.append(f"    for (int i = 0; i < {count}; i++) memory[i] = {self.number}(i * 7 % 11) / 4 - 1;")
        for _ in range(12):
            name = rng.choice(self.made)
            # (Vectors that lie across each other, by a member or two.)
            self.out.append(f"    to_{name}(({self.type}*)(memory + {rng.randrange(count - 12)}), {rng.choice(['0.5', '1.25', '-2', '3'])}, memory + {rng.randrange(count - 4)}); show();")
        for _ in range(4):
            name = rng.choice(self.made)
            at = [rng.randrange(count - 4) for _ in range(3)]
            if abs(at[1] - at[2]) < 4:   # (one may not be assigned to another that it lies across)
                at[2] = at[1]
            self.out.append(f"    *({self.type}*)(memory + {at[0]}) = {name}(*({self.type}*)(memory + {at[1]}), *({self.type}*)(memory + {at[2]}), memory[{rng.randrange(count)}]); show();")
        self.out.append('    printf("%d\\n", calls);\n    return 0;\n}')
        return HEAD + "\n".join(self.out) + "\n"


BUILDS = (("not optimized", []), ("optimized", ["--opt", "--opt-check", "--twice"]), ("optimized but for the packing", ["--opt", "--no-pass=q"]))


def check(job):
    tools, work, seed = job
    path = work / f"p{seed}"
    path.with_suffix(".cpp").write_text(Maker(seed).program(), encoding="utf-8", newline="\n")
    path.with_suffix(".job").write_text(f"cwd {work}\nmain p{seed}.cpp\npredefines {work / 'predefines.h'}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n", encoding="utf-8", newline="\n")
    path.with_suffix(".list").write_text(f"{path.with_suffix('.job')}\t{path}\n", encoding="utf-8", newline="\n")
    module, made, printed, sizes = path.with_suffix(".ll"), path.with_suffix(".obj"), [], []
    module.unlink(missing_ok=True)
    try:
        said = subprocess.run([tools.frontend, "--jobs", str(path.with_suffix(".list")), "--ir", "--no-debug-info"], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=60).stdout
        if not module.exists():
            return f"program {seed} is not compiled: {said.decode(errors='replace')[:2000]}", False
        for how, flags in BUILDS:
            done = subprocess.run([tools.backend, "compile", *flags, str(module), "-o", str(made)], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=60)
            if done.returncode:
                return f"program {seed}, {how}: {done.stdout.decode(errors='replace')[:2000]}", False
            sizes.append(made.read_bytes())
            ran = subprocess.run([tools.objrun, str(made)], stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=60)
            printed.append((ran.returncode, ran.stdout))
            if printed[-1] != printed[0]:
                lines = [p[1].splitlines() for p in (printed[0], printed[-1])]
                first = next((n for n, (x, y) in enumerate(zip(*lines)) if x != y), min(map(len, lines)))
                return f"program {seed}, {how}: line {first + 1} is another (ends with {ran.returncode}, not {printed[0][0]})", False
    except subprocess.SubprocessError as error:
        return f"program {seed}: {error}", False
    for suffix in (".cpp", ".job", ".list", ".ll", ".obj"):
        path.with_suffix(suffix).unlink(missing_ok=True)
    return None, sizes[1] != sizes[2]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("frontend")
    parser.add_argument("backend")
    parser.add_argument("objrun")
    parser.add_argument("work")
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--programs", type=int, default=300)
    args = parser.parse_args()
    if platform.system() != "Linux" or platform.machine().lower() not in ("x86_64", "amd64"):
        print("SKIPPED: ucc-objrun runs on Linux x86-64 only")
        return 0
    work = pathlib.Path(args.work).resolve()
    work.mkdir(parents=True, exist_ok=True)
    args.frontend, args.backend, args.objrun = (os.path.abspath(p) for p in (args.frontend, args.backend, args.objrun))
    (work / "predefines.h").write_text("", encoding="utf-8")
    with concurrent.futures.ProcessPoolExecutor(min(os.cpu_count() or 1, 60)) as pool:
        results = list(pool.map(check, [(args, work, seed) for seed in range(args.seed, args.seed + args.programs)], chunksize=4))
    wrong = [w for w, _ in results if w]
    for w in wrong[:20]:
        print(w)
    packed = sum(p for _, p in results)
    print(f"{len(results)} programs, {len(wrong)} wrong; numbers were packed in {packed}")
    return 1 if wrong or not packed else 0


if __name__ == "__main__":
    sys.exit(main())
