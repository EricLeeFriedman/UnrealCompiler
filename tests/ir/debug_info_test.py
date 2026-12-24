#!/usr/bin/env python3
"""Every case of tests/ir/cases written with debug information is the module written without it,
plus the debug information: what is left once that is taken out must be the same text. And the
global variables of one program (GLOBALS) are described as they are declared.

    debug_info_test.py <ucc-frontend> <work dir> [case ...]
"""
import difflib
import pathlib
import re
import shutil
import subprocess
import sys

REPO = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "tools/ir"))
import gen_ir_cases  # noqa: E402

# (";dbgfn 3", "  ;var 7" and "  ;loc 12" are the generator's own marks, which must all have been replaced.)
MARK = re.compile(r";(dbgfn|var|loc) \d+")


GLOBALS = """\
struct Vec { float x; static int Count; inline static double Rate = 2.5; };
int Vec::Count = 3;
namespace Game { int Score = 10; static short Hidden = 4; namespace { int Anon = 1; } }
template <class T> struct Pool { static T Item; };
template <class T> T Pool<T>::Item = T(6);
thread_local int PerThread = 2;
int& Ref = Game::Score;
constexpr int Limit = 100;
const int* Where = &Limit;
extern int Elsewhere;
_Complex double Wave;
static int next() { static int calls = 0; static Vec last; last.x++; return ++calls + (int)last.x; }
int run() { return next() + Pool<int>::Item + PerThread + Game::Hidden + Game::Anon + (int)Vec::Rate + Elsewhere + *Where; }
"""
# Each one's name, the name of what it is in, and whether only this object file sees it.
DESCRIBED = {("Count", "Vec", False), ("Rate", "Vec", False), ("Score", "Game", False), ("Hidden", "Game", True), ("Anon", None, True),
             ("Item", "Pool<int>", False), ("PerThread", "", False), ("Ref", "", False), ("Limit", "", True), ("Where", "", False),
             ("Wave", "", False), ("calls", "next", True), ("last", "next", True)}


def module_of(frontend, work, name, source):
    """The text of the module made of a source file, and its numbered metadata."""
    (work / f"{name}.cpp").write_text(source, encoding="utf-8", newline="\n")
    (work / f"{name}.job").write_text(f"cwd {work}\nmain {name}.cpp\npredefines {work / 'predefines.h'}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n",
                                      encoding="utf-8", newline="\n")
    (work / f"{name}.list").write_text(f"{work / f'{name}.job'}\t{work / name}\n", encoding="utf-8", newline="\n")
    subprocess.run([frontend, "--jobs", str(work / f"{name}.list"), "--ir"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=60)
    text = (work / f"{name}.ll").read_text(encoding="utf-8")
    return text, dict(re.findall(r"^(!\d+) = (.*)$", text, re.M))


def globals_described(frontend, work):
    """What is wrong with the descriptions of GLOBALS' variables, or None."""
    text, nodes = module_of(frontend, work, "globals", GLOBALS)

    def name_of(node):
        if "!DICompileUnit(" in nodes[node]:
            return ""
        named = re.search(r'\bname: "([^"]*)"', nodes[node])
        return named.group(1) if named else None

    attached = re.findall(r'^@.*, !dbg (!\d+)$', text, re.M)
    listed = re.search(r"\bglobals: (!\d+)", nodes["!0"])
    if not listed or re.findall(r"!\d+", nodes[listed.group(1)]) != attached:
        return "the compile unit does not list the variables described"
    found = set()
    for node in attached:
        variable = nodes[re.search(r"var: (!\d+)", nodes[node]).group(1)]
        kind = re.search(r"\btype: (!\d+)", variable)
        if not kind or kind.group(1) not in nodes:
            return "no type: " + variable
        found.add((re.search(r'name: "([^"]*)"', variable).group(1), name_of(re.search(r"scope: (!\d+)", variable).group(1)), "isLocal: true" in variable))
    return None if found == DESCRIBED else f"described: {sorted(found ^ DESCRIBED, key=str)} differ"


# A call of g with a line's number is on that line, and each destructor is run on the line of the brace that ends its block. (And a
# template argument that is a function goes by its name.)
LINES_H = """\
#define TWICE(x) g(x); \\
    g(x)
#define MAKE(name, line) int name() { \\
        return g(line); \\
    }
"""
LINES = """\
#include "lines.h"
int g(int);
struct D { ~D(); };
struct R { int d[3]; int* begin(); int* end(); };
#define HERE(line) \\
    if (g(line)) \\
        g(line)
MAKE(made, 8)
int f(R& r) {
    TWICE(10);
    HERE(11);
    { D d; g(12);
    }
    for (int x : r) {
        g(15);
    }
    { D d;
        HERE(18); }
    return g(19);
}
enum Colour : unsigned char { Red, Green } colour;
enum class Wide : long long { One } wide;
enum Plain { Zero } plain;
namespace Made { template <class T> void make(void*) {} }
template <void (*F)(void*), int (*G)(int)> struct Calls { int x; };
Calls<Made::make<int>, &g> calls;
"""
ENDS = [13, 18]
STEPS = [14]
ENUMS = {"Colour": "unsigned char", "Wide": "long long", "Plain": "int"}


def lines_described(frontend, work):
    """What is wrong with the lines of LINES' statements and its enumerations' types, or None."""
    (work / "lines.h").write_text(LINES_H, encoding="utf-8", newline="\n")
    text, nodes = module_of(frontend, work, "lines", LINES)

    def line_of(instruction):
        return int(re.search(r"line: (\d+)", nodes[re.search(r"!dbg (!\d+)", instruction).group(1)]).group(1))

    found = [(int(m.group(1)), line_of(m.group())) for m in re.finditer(r"^.* call i32 @\"\?g@@YAHH@Z\"\(i32 (\d+)\).*$", text, re.M)]
    if len(found) != 10 or any(want != line for want, line in found):
        return f"calls of g, the line wanted and the line had: {found}"
    ends = [line_of(m.group()) for m in re.finditer(r"^.* call void @\"\?\?1D@@QEAA@XZ\".*$", text, re.M)]
    if ends != ENDS:
        return f"destructors are run on lines {ends}, not {ENDS}"
    steps = [line_of(m.group()) for m in re.finditer(r"^.* = getelementptr inbounds i8, ptr %t\d+, i64 4, .*$", text, re.M)]
    if steps != STEPS:
        return f"the range-based for steps on lines {steps}, not {STEPS}"
    for name, underlying in ENUMS.items():
        described = next((n for n in nodes.values() if "DW_TAG_enumeration_type" in n and f'name: "{name}"' in n), "")
        kind = re.search(r"baseType: (!\d+)", described)
        if not kind or f'name: "{underlying}"' not in nodes[kind.group(1)]:
            return f"enum {name} is not described as one of {underlying}: {described}"
    if not any('name: "Calls<&Made::make, &g>"' in n for n in nodes.values()):
        return "a class with functions for template arguments is not named as clang names it"
    return None


# Variables with one name in several blocks, in and beside each other. Each is named as BLOCKS_TREE has it.
BLOCKS = """\
int g(int);
struct P { int code; };
int f(int n) {
    int total = 0;
    for (int i = 0; i < n; i++) {
        int square = g(i);
        total += square;
    }
    for (short i = 0; i < 3; i++) {
        if (int k = g(i)) { int inner = g(k); total += inner; } else { static int never = 3; total += g(never++); }
    }
    { { int deep = g(1); total += g(deep); } int after = g(2); total += after; }
    try { int tried = g(3); total += tried; } catch (const P& p) { int seen = g(p.code); total += seen; }
    switch (int q = g(n)) { case 1: { int one = g(q); total += one; } }
    int array[3] = {1, 2, 3};
    for (int x : array) { total += g(x); }
    { g(77); }
    total += ({ int value = g(4); value + 1; });
    return total;
}
"""
# The variables of f, then, in a list, those of each block in it.
BLOCKS_TREE = ["n", "total", "array", ["i", ["square"]], ["i", ["k", ["inner"], ["never"]]], ["after", ["deep"]], ["tried"], ["p", ["seen"]],
               ["q", ["one"]], ["x"], ["value"]]


def blocks_described(frontend, work):
    """What is wrong with the blocks of BLOCKS, or None."""
    text, nodes = module_of(frontend, work, "blocks", BLOCKS)
    inside = {node: [] for node, what in nodes.items() if "!DILexicalBlock(" in what or "!DISubprogram(" in what and "DISPFlagDefinition" in what}
    top = [inside[node] for node in inside if "!DISubprogram(" in nodes[node]]
    for node, what in nodes.items():
        if "!DILocalVariable(" in what or "!DIGlobalVariable(" in what:
            inside[re.search(r"scope: (!\d+)", what).group(1)].append(re.search(r'name: "([^"]*)"', what).group(1))
    for node, what in nodes.items():
        if "!DILexicalBlock(" in what:
            inside[re.search(r"scope: (!\d+)", what).group(1)].append(inside[node])

    def in_order(tree):
        return sorted((in_order(x) if isinstance(x, list) else x for x in tree), key=lambda x: (isinstance(x, list), str(x)))

    if len(top) != 1 or in_order(top[0]) != in_order(BLOCKS_TREE):
        return f"{[in_order(tree) for tree in top]}, not {in_order(BLOCKS_TREE)}"
    # The code of a block is in it: the call that makes each variable.
    for argument, name in ((1, "deep"), (2, "after"), (3, "tried"), (4, "value"), (77, None)):
        call = re.search(rf"\(i32 {argument}\)[^!]*!dbg (!\d+)$", text, re.M)
        scope = re.search(r"scope: (!\d+)", nodes[call.group(1)]).group(1)
        if (name or "total") not in inside[scope]:
            return f"g({argument}) is in the block of {inside[scope]}"
    return None


def without_debug_info(text):
    lines = []
    for line in text.split("\n"):
        if line.startswith("  call void @llvm.dbg.declare(") or line.startswith("declare void @llvm.dbg.") or line.startswith("!"):
            continue
        lines.append(re.sub(r",? !dbg !\d+", "", line))
    return "\n".join(line for line in lines if line)


def write_modules(frontend, work, only):
    """The cases, whose modules are now <work>/<index>.debug.ll and .plain.ll, and whether a run failed."""
    shutil.rmtree(work, ignore_errors=True)
    work.mkdir(parents=True)
    (work / "predefines.h").write_text("")
    cases = gen_ir_cases.read_cases(str(REPO / "tests/ir/cases"), only)
    listing = {"debug": [], "plain": []}
    for index, case in enumerate(cases):
        name = case["name"]
        main_file = f"{index}.c" if name.endswith("_in_c") else f"{index}main23.cpp" if name.endswith("_in_cpp23") else f"{index}.cpp"
        (work / main_file).write_text(case["text"], encoding="utf-8", newline="\n")
        job = work / f"{index}.job"
        job.write_text(f"cwd {work}\nmain {main_file}\npredefines {work / 'predefines.h'}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n", encoding="utf-8", newline="\n")
        for kind, lines in listing.items():
            lines.append(f"{job}\t{work / f'{index}.{kind}'}\n")
    runs = []
    for kind, lines in listing.items():
        (work / kind).write_text("".join(lines), encoding="utf-8", newline="\n")
        flags = [] if kind == "debug" else ["--no-debug-info"]
        runs.append(subprocess.Popen([frontend, "--jobs", str(work / kind), "--ir", *flags], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL))
    codes = [run.wait(timeout=600) for run in runs]
    return cases, any(codes)


def main():
    frontend, work, only = sys.argv[1], pathlib.Path(sys.argv[2]).resolve(), sys.argv[3:]
    cases, failed = write_modules(frontend, work, only)
    failures = int(failed)
    described = 0
    for index, case in enumerate(cases):
        debug, plain = ((work / f"{index}.{kind}.ll").read_text(encoding="utf-8") for kind in ("debug", "plain"))
        described += debug.count("!DILocalVariable(")
        left, wanted = without_debug_info(debug), without_debug_info(plain)
        mark = MARK.search(debug)
        if left == wanted and not mark:
            continue
        failures += 1
        print(f"case {case['name']}: " + (f"a mark is left: {mark.group()}" if mark else "differs beyond its debug information"))
        print("\n".join(list(difflib.unified_diff(wanted.split("\n"), left.split("\n"), "without", "with", lineterm="", n=1))[:12]))
    if not only:
        wrong = globals_described(frontend, work)
        if wrong:
            failures += 1
            print("global variables: " + wrong)
        wrong = lines_described(frontend, work)
        if wrong:
            failures += 1
            print("lines and enumerations: " + wrong)
        wrong = blocks_described(frontend, work)
        if wrong:
            failures += 1
            print("blocks: " + wrong)
    print(f"{len(cases)} modules, {described} variables described, {failures} failures")
    return 1 if failures or not described else 0


if __name__ == "__main__":
    sys.exit(main())
