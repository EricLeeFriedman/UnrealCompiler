#!/usr/bin/env python3
"""Two tests of one number after each other, which our optimizer makes into one (opt_clean.cpp).

    range_test.py <ucc-backend> <ucc-objrun> <work folder>

Makes a module of functions that test a number against two constants, with every pair of predicates, joined
as "and" or "or" and written as jumps or with the answer kept in a phi. Each is asked about the numbers near
every edge, and the program says which functions answer otherwise than they should.
"""
import os
import platform
import random
import subprocess
import sys

UNSIGNED = {"eq": lambda a, b: a == b, "ne": lambda a, b: a != b, "ugt": lambda a, b: a > b, "uge": lambda a, b: a >= b,
            "ult": lambda a, b: a < b, "ule": lambda a, b: a <= b}
SIGNED = {"sgt": lambda a, b: a > b, "sge": lambda a, b: a >= b, "slt": lambda a, b: a < b, "sle": lambda a, b: a <= b}
PREDICATES = list(UNSIGNED) + list(SIGNED)


def main():
    if not sys.platform.startswith("linux") or platform.machine() not in ("x86_64", "AMD64"):
        print("SKIPPED: ucc-objrun runs objects on Linux x86-64 only")
        return 0
    backend, objrun, work = sys.argv[1:4]
    os.makedirs(work, exist_ok=True)
    rng = random.Random(1)
    out = ['target triple = "x86_64-pc-windows-msvc"', "declare i32 @printf(ptr, ...)", '@said = constant [22 x i8] c"function %d is wrong\\0A\\00"']
    calls = []
    for bits in (8, 16, 32):
        top = 1 << bits
        signed = lambda n: n - top if n >= top // 2 else n
        edges = [0, 1, 2, top // 2 - 1, top // 2, top // 2 + 1, top - 2, top - 1]
        holds = lambda p, x, k: UNSIGNED[p](x, k) if p in UNSIGNED else SIGNED[p](signed(x), signed(k))
        for p in PREDICATES:
            for q in PREDICATES:
                for _ in range(3):
                    k = rng.choice(edges + [rng.randrange(top)] * 4)
                    near = (k + rng.choice([-2, -1, 0, 1, 2, 9])) % top
                    m = rng.choice([near, near, rng.choice(edges), rng.randrange(top)])
                    numbers = sorted({(n + d) % top for n in (0, top // 2, k, m) for d in (-2, -1, 0, 1, 2)} | {rng.randrange(top) for _ in range(4)})
                    is_or, kept, n = rng.random() < 0.5, rng.random() < 0.5, len(calls)
                    ways = "%yes, label %second" if is_or else "%second, label %no"
                    if kept:
                        ways = "%both, label %second" if is_or else "%second, label %both"
                        rest = (f"  br label %both\nboth:\n  %r = phi i1 [ {'true' if is_or else 'false'}, %first ], [ %b, %second ]\n"
                                "  br i1 %r, label %yes, label %no")
                    else:
                        rest = "  br i1 %b, label %yes, label %no"
                    value = 0
                    for x in numbers:
                        a, b = holds(p, x, k), holds(q, x, m)
                        value = (value * 2 + (a or b if is_or else a and b)) & 0xFFFFFFFF
                    out.append(f"""@n.{n} = constant [{len(numbers)} x i{bits}] [{', '.join(f'i{bits} {signed(x)}' for x in numbers)}]
define i32 @f.{n}(i{bits} %x) noinline {{
first:
  %a = icmp {p} i{bits} %x, {signed(k)}
  br i1 %a, label {ways}
second:
  %b = icmp {q} i{bits} %x, {signed(m)}
{rest}
yes:
  %s = phi i32 [ 1, %{'both' if kept else 'second'} ]{', [ 1, %first ]' if is_or and not kept else ''}
  ret i32 %s
no:
  ret i32 0
}}""")
                    calls.append((len(numbers), bits, value if value < 1 << 31 else value - (1 << 32)))
    for n, (count, bits, value) in enumerate(calls):
        out.append(f"""define i32 @ask.{n}() noinline {{
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i2, %loop ]
  %v = phi i32 [ 0, %entry ], [ %v3, %loop ]
  %p = getelementptr i{bits}, ptr @n.{n}, i64 %i
  %x = load i{bits}, ptr %p
  %r = call i32 @f.{n}(i{bits} %x)
  %v2 = shl i32 %v, 1
  %v3 = or i32 %v2, %r
  %i2 = add i64 %i, 1
  %more = icmp ult i64 %i2, {count}
  br i1 %more, label %loop, label %end
end:
  %good = icmp eq i32 %v3, {value}
  br i1 %good, label %out, label %say
say:
  %said = call i32 (ptr, ...) @printf(ptr @said, i32 {n})
  br label %out
out:
  %bad = phi i32 [ 0, %end ], [ 1, %say ]
  ret i32 %bad
}}""")
    out.append("define i32 @main() {")
    for n in range(len(calls)):
        out.append(f"  %c{n} = call i32 @ask.{n}()\n  %s{n + 1} = add i32 {'0' if n == 0 else f'%s{n}'}, %c{n}")
    out.append(f"  %any = icmp ne i32 %s{len(calls)}, 0\n  %r = zext i1 %any to i32\n  ret i32 %r\n}}")
    module, obj, printed = (os.path.join(work, name) for name in ("range.ll", "range.obj", "range.opt.ll"))
    with open(module, "w", encoding="utf-8") as f:
        f.write("\n".join(out) + "\n")
    failed = 0
    for flags in ([], ["--opt"]):
        for command in ([backend, "compile", *flags, module, "-o", obj], [objrun, obj]):
            r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=300)
            if r.returncode != 0:
                print(f"{' '.join(command)}: exit status {r.returncode}\n{r.stdout[:2000]}{r.stderr[-800:]}")
                failed += 1
                break
    # Most pairs are one row of numbers, or all but one, and then a single test is left.
    subprocess.run([backend, "opt", module, "-o", printed], check=True)
    with open(printed, encoding="utf-8") as f:
        single = sum(body.count(" icmp ") <= 1 for body in f.read().split("\ndefine ") if '@f.' in body.split("(")[0])
    if single * 2 < len(calls):
        print(f"only {single} of {len(calls)} functions are left with one test")
        failed += 1
    print(f"{len(calls)} functions, {single} left with one test, {failed} failures")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
