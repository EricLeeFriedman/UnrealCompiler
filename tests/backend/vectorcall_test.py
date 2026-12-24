#!/usr/bin/env python3
"""__vectorcall between our own code generator and LLVM's, both ways round.

    vectorcall_test.py <ucc-backend> <ucc-objrun> <work folder> [first seed] [seeds]

Makes C functions with random parameters and results (numbers, vectors, homogeneous vector
aggregates, other structs) that check every argument, and a program that calls each and checks what
comes back. The same for vectors of odd sizes with the C calling convention, in modules written here: LLVM passes
most of them an element at a time. clang makes LLVM IR of both at -O0 and -O2; both backends compile it, and the four pairs
of objects are run.

clang is of LLVM 20 or later: $UCC_LLVM_CLANG, ~/llvm20/bin/clang, or clang-20 or clang on PATH;
without one the test is skipped.
"""
import os
import platform
import random
import re
import shutil
import subprocess
import sys

FUNCTIONS = 80
TARGET = ["-target", "x86_64-pc-windows-msvc"]
PRELUDE = """
typedef float v4f __attribute__((vector_size(16)));
typedef double v2d __attribute__((vector_size(16)));
typedef long long v2i __attribute__((vector_size(16)));
typedef struct { float a, b; } F2;
typedef struct { float a, b, c; } F3;
typedef struct { double a, b, c, d; } D4;
typedef struct { double a; } D1;
typedef struct { v4f a, b; } V2;
typedef struct { v4f a, b, c; } V3;
typedef struct { v4f a[4]; } V4;
typedef struct { v2d a; } V1;
typedef struct { int a, b, c; } I3;
typedef struct { int a; } I1;
typedef struct { F2 x; float y; } FF;
int memcmp(const void *, const void *, unsigned long long);
void *memcpy(void *, const void *, unsigned long long);
int printf(const char *, ...);
extern int bad;
"""
# Each type's value, as an initializer: "f" is a number with a fraction, "i" a small integer, "l" a large one.
TYPES = {
    "int": "i", "long long": "l", "char": "i", "short": "i", "void *": "(void *)l", "float": "f", "double": "f", "v4f": "{f,f,f,f}", "v2d": "{f,f}",
    "v2i": "{i,i}", "F2": "{f,f}", "F3": "{f,f,f}", "D4": "{f,f,f,f}", "D1": "{f}", "V2": "{{f,f,f,f},{f,f,f,f}}",
    "V3": "{{f,f,f,f},{f,f,f,f},{f,f,f,f}}", "V4": "{{{f,f,f,f},{f,f,f,f},{f,f,f,f},{f,f,f,f}}}", "V1": "{{f,f}}", "I3": "{i,i,i}", "I1": "{i}",
    "FF": "{{f,f},f}",
}


def find_clang():
    for name in (os.environ.get("UCC_LLVM_CLANG"), os.path.expanduser("~/llvm20/bin/clang"), "clang-20", "clang"):
        found = name and shutil.which(name)
        version = found and re.search(r"clang version (\d+)", subprocess.run([found, "--version"], capture_output=True, encoding="utf-8").stdout)
        if version and int(version.group(1)) >= 20:
            return found
    return None


def value(rng, kind):
    numbers = {"f": lambda: f"{rng.randint(-99, 99)}.5", "i": lambda: str(rng.randint(-99, 99)), "l": lambda: f"{rng.randint(1, 2 ** 60)}ll"}
    return re.sub(r"\b[fil]\b", lambda m: numbers[m.group()](), TYPES[kind])


def sources(rng):
    callee, declared, calls = [PRELUDE], [PRELUDE], []
    for k in range(FUNCTIONS):
        types = [rng.choice(list(TYPES)) if rng.random() < 0.8 else rng.choice(["float", "v4f", "V2", "F2"]) for _ in range(rng.randint(0, 14))]
        result = rng.choice(list(TYPES))
        head = f"{result} __vectorcall f{k}({', '.join(f'{t} a{j}' for j, t in enumerate(types)) or 'void'})"
        values = [value(rng, t) for t in types]
        returned = f"static const {result} result = {value(rng, result)};"
        checks = "".join(f"  static const {t} e{j} = {v};\n  if (memcmp(&a{j}, &e{j}, sizeof(a{j}))) bad++, printf(\"f{k}: argument {j}, {t}\\n\");\n"
                         for j, (t, v) in enumerate(zip(types, values)))
        callee.append(f"{head} {{\n{checks}  {returned}\n  return result;\n}}")
        declared.append(head + ";")
        makes = "".join(f"    static volatile {t} e{j} = {v};\n    {t} b{j};\n    memcpy(&b{j}, (void *)&e{j}, sizeof(b{j}));\n" for j, (t, v) in enumerate(zip(types, values)))
        calls.append(f"  {{\n{makes}    {returned}\n    {result} got = f{k}({', '.join(f'b{j}' for j in range(len(types)))});\n"
                     f"    if (memcmp(&got, &result, sizeof(got))) bad++, printf(\"f{k}: the result, {result}\\n\");\n  }}")
    return {"callee": "\n".join(callee), "caller": "\n".join(declared + ["int bad;", "int main(void) {"] + calls + ["  return bad != 0;", "}"])}


def one_seed(seed, backend, objrun, clang, work):
    """What went wrong, or None. (Seed 0: the odd vectors.)"""
    def run(*command):
        r = subprocess.run(command, capture_output=True, encoding="utf-8", errors="replace", timeout=120)
        return None if r.returncode == 0 else f"seed {seed}: {' '.join(command)}: exit status {r.returncode}\n{r.stdout[:800]}{r.stderr[:800]}"

    path = lambda name: os.path.join(work, name)
    source = ".c" if seed else ".odd.ll"
    for name, text in (sources(random.Random(seed)) if seed else odd_vectors()).items():
        with open(path(name + source), "w", encoding="utf-8") as f:
            f.write(text)
    for level in ("-O0", "-O2"):
        for name in ("callee", "caller"):
            wrong = (run(clang, *TARGET, level, "-w", "-fno-inline", "-S", "-emit-llvm", path(name + source), "-o", path(name + ".ll")) or
                     run(clang, *TARGET, "-O2", "-w", "-c", path(name + ".ll"), "-o", path(name + ".llvm.obj")) or
                     run(backend, "compile", path(name + ".ll"), "-o", path(name + ".ours.obj")))
            if wrong:
                return wrong
        for caller, callee in (("llvm", "llvm"), ("ours", "llvm"), ("llvm", "ours"), ("ours", "ours")):
            wrong = run(objrun, path(f"caller.{caller}.obj"), path(f"callee.{callee}.obj"))
            if wrong:
                return f"{level}: {wrong}"
    return None


# Result and parameters. (Of the results, those that LLVM returns in registers which we use.)
ODD = (
    ("i64", ["<3 x double>", "i32", "<3 x double>"]), ("i64", ["<3 x float>", "<3 x i32>", "<5 x float>"]), ("i64", ["<7 x i32>", "double"]),
    ("i64", ["<3 x i8>", "<5 x i8>", "<3 x i16>", "<6 x i16>"]), ("<3 x i64>", ["<3 x i64>"]), ("<3 x i16>", ["<3 x i16>"]), ("<3 x i8>", ["i32", "<3 x i8>"]),
    ("<5 x i8>", ["<5 x i8>"]), ("<3 x float>", ["<3 x float>"]), ("<5 x i32>", ["<5 x i32>"]), ("<5 x double>", ["<5 x double>"]),
)


def odd_vectors():
    """The two modules. A caller's bytes at 0 go to @out by way of the callee, and must be there the same."""
    declared = callee = calls = ""
    for k, (result, types) in enumerate(ODD):
        callee += f"define {result} @g{k}({', '.join(f'{t} %a{j}' for j, t in enumerate(types))}) {{\n"
        for j, t in enumerate(types):
            callee += f"  store {t} %a{j}, ptr getelementptr (i8, ptr @out, i64 {64 * j}), align 1\n"
            calls += f"  %a{k}.{j} = load {t}, ptr getelementptr (i8, ptr @in, i64 {64 * j}), align 1\n"
        callee += f"  %r = load {result}, ptr getelementptr (i8, ptr @in, i64 256), align 1\n  ret {result} %r\n}}\n"
        declared += f"declare {result} @g{k}({', '.join(types)})\n"
        calls += f"  %r{k} = call {result} @g{k}({', '.join(f'{t} %a{k}.{j}' for j, t in enumerate(types))})\n  store {result} %r{k}, ptr getelementptr (i8, ptr @out, i64 256), align 1\n"
        for at, t in [(64 * j, t) for j, t in enumerate(types)] + [(256, result)]:
            count, element = re.fullmatch(r"<(\d+) x (\w+)>|(\w+)", t).group(1, 2)
            size = int(count or 1) * {"i8": 1, "i16": 2, "i32": 4, "float": 4}.get(element or t, 8)
            calls += f"  call void @same(i64 {at}, i64 {size}, i32 {k + 1})\n"
    data = "".join(f"\\{1 + n * 37 % 125:02X}" for n in range(320))
    return {"caller": f"""@in = global [320 x i8] c"{data}", align 16
@out = global [320 x i8] zeroinitializer, align 16
declare i32 @memcmp(ptr, ptr, i64)
declare void @exit(i32)
{declared}define void @same(i64 %at, i64 %size, i32 %status) {{
  %x = getelementptr i8, ptr @in, i64 %at
  %y = getelementptr i8, ptr @out, i64 %at
  %d = call i32 @memcmp(ptr %x, ptr %y, i64 %size)
  %e = icmp eq i32 %d, 0
  br i1 %e, label %yes, label %no
yes:
  store [64 x i8] zeroinitializer, ptr %y
  ret void
no:
  call void @exit(i32 %status)
  unreachable
}}
define i32 @main() {{
{calls}  ret i32 0
}}
""", "callee": "@in = external global [320 x i8], align 16\n@out = external global [320 x i8], align 16\n" + callee}


def main():
    clang = find_clang()
    if not clang or not sys.platform.startswith("linux") or platform.machine() not in ("x86_64", "AMD64"):
        print("SKIPPED: no clang of LLVM 20 or later" if not clang else "SKIPPED: ucc-objrun runs objects on Linux x86-64 only")
        return 0
    backend, objrun, work = sys.argv[1:4]
    first, count = int(sys.argv[4]) if len(sys.argv) > 4 else 1, int(sys.argv[5]) if len(sys.argv) > 5 else 4
    os.makedirs(work, exist_ok=True)
    for seed in (0, *range(first, first + count)):
        wrong = one_seed(seed, backend, objrun, clang, work)
        if wrong:
            print(wrong)
            return 1
    print(f"{count * FUNCTIONS} functions called both ways round")
    return 0


if __name__ == "__main__":
    sys.exit(main())
