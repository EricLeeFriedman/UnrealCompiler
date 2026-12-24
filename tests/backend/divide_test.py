#!/usr/bin/env python3
"""Division by constants, which our code generator does by multiplying (cg_scalar.cpp).

    divide_test.py <ucc-backend> <ucc-objrun> <work folder>

Makes a module that divides numbers near every edge by constants, and by the same numbers loaded from
memory, which the processor's own instruction divides. The program says how many differ.
"""
import os
import platform
import random
import subprocess
import sys


def divisors(bits, sign):
    top = 1 << (bits - 1 if sign else bits)
    found = {3, 5, 6, 7, 9, 10, 11, 12, 13, 14, 25, 60, 100, 125, 127, 255, 625, 641, 1000, 3600, 10000, 1000000, 6700417, 1000000007, 10**10, top - 1, top - 2,
             1 << 31, 1 << 32, 1 << 40, top // 2, top // 2 + 1, top // 2 - 1, top // 3, top // 3 + 1, 1, 2, 4, 8, 64}
    rng = random.Random(bits * 2 + sign)
    found |= {rng.getrandbits(rng.randrange(2, bits)) for _ in range(20)}
    found = {d for d in found if 0 < d < top}
    return sorted(found | ({-d for d in found} | {-top} if sign else set()))


def main():
    if not sys.platform.startswith("linux") or platform.machine() not in ("x86_64", "AMD64"):
        print("SKIPPED: ucc-objrun runs objects on Linux x86-64 only")
        return 0
    backend, objrun, work = sys.argv[1:4]
    os.makedirs(work, exist_ok=True)
    rng = random.Random(1)
    out, calls, cases = ['target triple = "x86_64-pc-windows-msvc"', "declare i32 @printf(ptr, ...)",
                         '@said = constant [28 x i8] c"i%d by %lld: %lld is wrong\\0A\\00"'], [], 0
    for bits in (8, 16, 32, 64):
        t, top = f"i{bits}", 1 << bits
        for sign in (False, True):
            name = f"{t}{'s' if sign else 'u'}"
            by = divisors(bits, sign)
            numbers = {0, 1, 2, top - 1, top - 2, top // 2, top // 2 - 1, top // 2 + 1} | {rng.getrandbits(rng.randrange(1, bits + 1)) for _ in range(40)}
            for d in by:
                k = rng.randrange(1, max(2, top // abs(d)))
                numbers |= {(n * abs(d) + e) % top for n in (1, k, top // abs(d) // 2, top // abs(d)) for e in (-1, 0, 1)}
            numbers = sorted(numbers)
            signed = lambda n: n - top if n >= top // 2 else n
            out.append(f"@{name} = global [{len(numbers)} x {t}] [{', '.join(f'{t} {signed(n)}' for n in numbers)}]")
            for k, d in enumerate(by):
                # (The most negative number by -1 does not fit, and is not divided.)
                div, rem, value = ("sdiv", "srem", d) if sign else ("udiv", "urem", signed(d))
                cases += 2 * len(numbers)
                out.append(f"""@{name}.{k} = global {t} {value}
define i32 @{name}.by.{k}() noinline {{
entry:
  %y = load volatile {t}, ptr @{name}.{k}
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i2, %next ]
  %bad = phi i32 [ 0, %entry ], [ %bad4, %next ]
  %p = getelementptr {t}, ptr @{name}, i64 %i
  %x = load {t}, ptr %p
  %least = icmp eq {t} %x, {signed(top // 2)}
  %fits = {f"xor i1 %least, true" if sign and d == -1 else "or i1 %least, true"}
  br i1 %fits, label %divide, label %next
divide:
  %q = {div} {t} %x, {value}
  %r = {rem} {t} %x, {value}
  %q2 = {div} {t} %x, %y
  %r2 = {rem} {t} %x, %y
  %same = icmp eq {t} %q, %q2
  %same2 = icmp eq {t} %r, %r2
  %both = and i1 %same, %same2
  %one = zext i1 %both to i32
  %bad2 = add i32 %bad, 1
  %bad3 = sub i32 %bad2, %one
  br i1 %both, label %next, label %say
say:
  %wide = {f"sext {t} %x to i64" if bits < 64 else "add i64 %x, 0"}
  %said = call i32 (ptr, ...) @printf(ptr @said, i32 {bits}, i64 {value}, i64 %wide)
  br label %next
next:
  %bad4 = phi i32 [ %bad, %loop ], [ %bad3, %divide ], [ %bad3, %say ]
  %i2 = add i64 %i, 1
  %more = icmp ult i64 %i2, {len(numbers)}
  br i1 %more, label %loop, label %end
end:
  ret i32 %bad4
}}""")
                calls.append(f"@{name}.by.{k}")
    out.append("define i32 @main() {")
    for n, f in enumerate(calls):
        out.append(f"  %c{n} = call i32 {f}()\n  %s{n + 1} = add i32 {'0' if n == 0 else f'%s{n}'}, %c{n}")
    out.append(f"  %any = icmp ne i32 %s{len(calls)}, 0\n  %r = zext i1 %any to i32\n  ret i32 %r\n}}")
    module, obj = os.path.join(work, "divide.ll"), os.path.join(work, "divide.obj")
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
    print(f"{len(calls)} divisors, {cases} divisions, {failed} failures")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
