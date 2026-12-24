#!/usr/bin/env python3
"""Loops whose number of rounds is known (opt_unroll.cpp), and jumps of about 128 bytes (shorten_jumps in codegen.cpp).

    loop_test.py <ucc-backend> <ucc-objrun> <work folder>

Makes loops of many kinds, each twice: once with its limit in the code, and once with the limit loaded from memory,
which leaves it a loop. Both must do the same rounds in the same order, and the program says which do not. In their
bodies are stores that take from none to some hundred bytes, so that jumps over them are just short enough for the
form of two bytes, and just not. It is run with and without the optimizer. The optimized module must have loops
left only where it should.
"""
import os
import platform
import random
import re
import subprocess
import sys


def loop(name, limit, t, start, predicate, by, step, kind, filler, inner):
    """A function that goes around and returns a number that depends on every round."""
    bound = str(limit)
    first = []
    if limit is None:
        first = [f"  %limit = load volatile {t}, ptr @{name.rsplit('.', 1)[0]}.limit"]
        bound = "%limit"
    fill = "\n".join(f"  store volatile i{(8, 32)[k % 3 == 0]} {k}, ptr @filled" for k in range(filler))
    out = [f"define i32 @{name}(i32 %x) noinline {{", "entry:", f"  %i = alloca {t}", "  %sum = alloca i32", "  %j = alloca i32", *first,
           "  store i32 %x, ptr %sum", f"  store {t} {start}, ptr %i", "  br label %cond", "cond:", f"  %i1 = load {t}, ptr %i",
           f"  %in = icmp {predicate} {t} %i1, {bound}"]
    if kind == "and":
        # for (...; i < limit && sum != 77; ...)
        out += ["  br i1 %in, label %rhs, label %decide", "rhs:", "  %s1 = load i32, ptr %sum", "  %m = and i32 %s1, 31", "  %other = icmp ne i32 %m, 7", "  br label %decide",
                "decide:", "  %go = phi i1 [ false, %cond ], [ %other, %rhs ]", "  br i1 %go, label %body, label %end"]
    elif kind == "not":
        # The same with the sides of the branch turned around.
        out += ["  br i1 %in, label %rhs, label %decide", "rhs:", "  %s1 = load i32, ptr %sum", "  %m = and i32 %s1, 31", "  %other = icmp eq i32 %m, 7", "  br label %decide",
                "decide:", "  %stop = phi i1 [ true, %cond ], [ %other, %rhs ]", "  br i1 %stop, label %end, label %body"]
    else:
        out += ["  br i1 %in, label %body, label %end"]
    out += ["body:", f"  %i2 = load {t}, ptr %i", f"  %w = {'add i32 %i2, 0' if t == 'i32' else f'trunc {t} %i2 to i32' if t == 'i64' else f'zext {t} %i2 to i32'}",
            "  %s2 = load i32, ptr %sum", "  %s3 = mul i32 %s2, 31", "  %s4 = add i32 %s3, %w", "  store i32 %s4, ptr %sum", fill]
    if kind == "break":
        out += ["  %odd = and i32 %s4, 15", "  %leave = icmp eq i32 %odd, 3", "  br i1 %leave, label %left, label %rest", "rest:"]
    if kind == "if":
        out += ["  %odd = and i32 %s4, 1", "  %is = icmp eq i32 %odd, 1", "  br i1 %is, label %then, label %rest", "then:", "  %s5 = xor i32 %s4, 85", "  store i32 %s5, ptr %sum",
                "  br label %rest", "rest:", "  %either = phi i32 [ 1, %body ], [ 2, %then ]", "  %s6 = load i32, ptr %sum", "  %s7 = add i32 %s6, %either", "  store i32 %s7, ptr %sum"]
    if inner:
        out += ["  store i32 0, ptr %j", "  br label %cond2", "cond2:", "  %j1 = load i32, ptr %j", f"  %in2 = icmp ult i32 %j1, {inner}", "  br i1 %in2, label %body2, label %end2",
                "body2:", "  %t1 = load i32, ptr %sum", "  %j2 = load i32, ptr %j", "  %t2 = mul i32 %t1, 7", "  %t3 = add i32 %t2, %j2", "  store i32 %t3, ptr %sum",
                "  %j3 = add i32 %j2, 1", "  store i32 %j3, ptr %j", "  br label %cond2", "end2:"]
    out += ["  br label %again", "again:", f"  %i3 = load {t}, ptr %i", f"  %i4 = {by} {t} %i3, {step}", f"  store {t} %i4, ptr %i", "  br label %cond"]
    ways = ["decide" if kind in ("and", "not") else "cond"]
    if kind == "break":
        out += ["left:", "  %l = load i32, ptr %sum", "  br label %end"]
    out += ["end:"]
    if kind == "break":
        out += [f"  %how = phi i32 [ 1000, %{ways[0]} ], [ %l, %left ]", "  %e = load i32, ptr %sum", "  %e2 = add i32 %e, %how"]
    else:
        out += ["  %e2 = load i32, ptr %sum"]
    # (What the counter is in the end counts too.)
    out += [f"  %c = load {t}, ptr %i", f"  %c2 = {'add i32 %c, 0' if t == 'i32' else f'trunc {t} %c to i32' if t == 'i64' else f'zext {t} %c to i32'}", "  %e3 = xor i32 %e2, %c2",
            "  ret i32 %e3", "}"]
    return "\n".join(out)


def rounds_of(bits, start, predicate, limit, by, step):
    top = 1 << bits
    signed = lambda n: (n % top) - top if n % top >= top // 2 else n % top
    look = signed if predicate[0] == "s" else lambda n: n % top
    does = {"lt": lambda a, b: a < b, "le": lambda a, b: a <= b, "gt": lambda a, b: a > b, "ge": lambda a, b: a >= b, "ne": lambda a, b: a != b}[predicate[-2:]]
    n = 0
    while does(look(start), look(limit)) and n < 100:
        start += step if by == "add" else -step
        n += 1
    return n


def main():
    if not sys.platform.startswith("linux") or platform.machine() not in ("x86_64", "AMD64"):
        print("SKIPPED: ucc-objrun runs objects on Linux x86-64 only")
        return 0
    backend, objrun, work = sys.argv[1:4]
    os.makedirs(work, exist_ok=True)
    rng = random.Random(1)
    out = ['target triple = "x86_64-pc-windows-msvc"', "declare i32 @printf(ptr, ...)",
           '@said = constant [28 x i8] c"loop %d, begun with %d: %d\\0A\\00"', "@filled = global i32 0"]
    calls = []
    written = 0
    while len(calls) < 400:
        n = len(calls)
        bits = rng.choice((8, 16, 32, 32, 32, 64))
        by, step = rng.choice((("add", 1), ("add", 1), ("add", 2), ("add", 3), ("add", -1), ("sub", 1), ("sub", 5), ("add", 100)))
        predicate = rng.choice(("ult", "slt", "ule", "sle", "ne", "ugt", "sgt", "sge", "uge"))
        start, limit = rng.choice((0, 0, 0, 1, 5, 12, -3, 120, 127)), rng.choice((0, 1, 2, 3, 4, 6, 8, 15, 16, 17, 40, -4, -100, 126))
        rounds = rounds_of(bits, start, predicate, limit, by, step)
        if rounds == 100:
            continue
        kind = rng.choice(("plain", "plain", "and", "not", "break", "if"))
        filler, inner = rng.choice((0, 0, rng.randrange(0, 40), rng.randrange(8, 24))), rng.choice((0, 0, 0, 2, 3))
        name = f"f{n}"
        out.append(f"@{name}.limit = global i{bits} {limit}")
        shape = (f"i{bits}", start, predicate, by, step, kind, filler, inner)
        out += [loop(f"{name}.known", limit, *shape), loop(f"{name}.loaded", None, *shape)]
        written += 1 <= rounds <= 16 and rounds * (20 + filler) < 160 and not inner
        calls.append((name, 1 <= rounds <= 16 and rounds * (20 + filler) < 160 and not inner))
    out.append("define i32 @main() {")
    bad = "0"
    for n, (name, _) in enumerate(calls):
        for x in (0, 7, 1234567):
            v = f"{n}.{x}"
            out.append(f"  %a{v} = call i32 @{name}.known(i32 {x})\n  %b{v} = call i32 @{name}.loaded(i32 {x})\n  %c{v} = icmp ne i32 %a{v}, %b{v}\n"
                       f"  %z{v} = zext i1 %c{v} to i32\n  %d{v} = add i32 {bad}, %z{v}\n  br i1 %c{v}, label %say{v}, label %on{v}\nsay{v}:\n"
                       f"  %p{v} = call i32 (ptr, ...) @printf(ptr @said, i32 {n}, i32 {x}, i32 %a{v})\n  br label %on{v}\non{v}:")
            bad = f"%d{v}"
    out.append(f"  %failed = icmp ne i32 {bad}, 0\n  %status = zext i1 %failed to i32\n  ret i32 %status\n}}")
    module, obj, optimized = (os.path.join(work, "loops" + end) for end in (".ll", ".obj", ".opt.ll"))
    with open(module, "w", encoding="utf-8") as f:
        f.write("\n".join(out) + "\n")
    failed = 0
    for flags in ([], ["--opt", "--opt-check"], ["--opt", "--opt-check", "--no-pass=t"], ["--opt", "--opt-check", "--no-pass=pfrlbjh"]):
        for command in ([backend, "compile", *flags, module, "-o", obj], [objrun, obj]):
            r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=300)
            if r.returncode:
                print(f"{' '.join(flags)}: {os.path.basename(command[0])}: exit status {r.returncode}\n{r.stdout[-1500:]}{r.stderr[-800:]}")
                failed += 1
                break
    subprocess.run([backend, "opt", module, "-o", optimized], check=True, timeout=300)
    with open(optimized, encoding="utf-8") as f:
        text = f.read()
    for name, expected in calls:
        body = text[text.index(f"@{name}.known("):]
        body = body[:body.index("\n}")]
        # A jump back: to a block that comes before the one it is in.
        seen, back = set(), False
        for line in body.splitlines():
            if m := re.match(r"(b\d+):", line):
                seen.add(m[1])
            elif line.startswith("  br "):
                back |= any(b in seen for b in re.findall(r"label %(b\d+)", line))
        if back and expected:
            print(f"{name}.known is still a loop ({optimized})")
            failed += 1
    print(f"{len(calls)} loops, {written} of which must be written out, {failed} failures")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
