#!/usr/bin/env python3
"""Debug information in our backend's objects: every case of tests/ir/cases, written by the frontend with
and without it, and compiled with our optimizer and without it. The object of the first must be the object of the second plus .debug$S, .debug$T and .debug$H
sections, and what is in those must hold together and describe every function (docs/backend/codegen.md, "Debug information").

    debug_info_test.py <jcc-frontend> <jcc-backend> <work dir> [<folder of C or C++ files>]

With a folder, those of its files that the frontend compiles with no flags and no headers are tried as well.

Whether it says the right thing is for tools/backend/compare_debug_info.py, which has LLVM to compare with.
"""
import concurrent.futures
import os
import pathlib
import re
import struct
import subprocess
import sys

REPO = pathlib.Path(__file__).resolve().parents[2]
sys.path[:0] = [str(REPO / "tests/ir"), str(REPO / "tools/backend")]
import compare_debug_info  # noqa: E402
import compare_objects  # noqa: E402
import debug_info_test as modules  # noqa: E402

DEBUG_SECTIONS = (".debug$S", ".debug$T", ".debug$H")
DESCRIBED = re.compile(r"^define .* !dbg !\d+", re.M)
MARKED = re.compile(r"^!llvm\.dbg\.cu = ", re.M)


def without_debug_info(obj):
    """Everything in the object but its debug information, with section numbers and symbol indexes made names."""
    left = [s for s in obj.sections[1:] if s.name not in DEBUG_SECTIONS]
    number = {s.number: i for i, s in enumerate(left)}
    place = lambda section: number.get(section, "gone") if section > 0 else section
    symbols = [y for y in obj.symbols.values() if y.section <= 0 or y.section in number]
    index = {y.index: i for i, y in enumerate(symbols)}

    def aux(y):
        if y.cls == 105:   # (weak: the symbol that stands in for it)
            return index[int.from_bytes(y.aux[:4], "little")], y.aux[4:]
        return b"" if y.is_section else y.aux

    return ([(s.name, s.flags, s.align, s.size, s.data, s.selection, place(s.partner) if s.selection == 5 else 0,
              [(at, index[symbol], kind) for at, symbol, kind in s.relocs]) for s in left],
            [(y.name, y.value, place(y.section), y.type, y.cls, aux(y)) for y in symbols])


def check(backend, base, optimize=False):
    """(whether it compiled, functions described, what is wrong or None) of one case"""
    flags = ["--opt"] if optimize else []
    objects = []
    for kind in ("debug", "plain"):
        obj = pathlib.Path(f"{base}.{kind}.obj")
        ran = subprocess.run([backend, "compile", *flags, f"{base}.{kind}.ll", "-o", str(obj)], capture_output=True, text=True, timeout=60)
        objects.append((ran.returncode, obj.read_bytes() if ran.returncode == 0 else b"", ran.stderr.strip()))
    debug, plain = objects
    if debug[0] or plain[0]:
        return False, 0, None if debug[0] == plain[0] else "with debug information: " + (debug[2] or "compiles, and without it: " + plain[2])
    text = pathlib.Path(f"{base}.debug.ll").read_text(encoding="utf-8")
    try:
        info, bare = compare_debug_info.DebugInfo(debug[1], True), compare_objects.Object(plain[1])
    except compare_objects.BadObject as error:
        return True, 0, str(error)
    if any(s.name.startswith(".debug") for s in bare.sections[1:]):
        return True, 0, "debug information nobody asked for"
    if without_debug_info(info.object) != without_debug_info(bare):
        return True, 0, "debug information changes the rest of the object"
    wanted = len(DESCRIBED.findall(text))
    # (A coroutine is one function of the module, and more of the object.)
    # (The optimizer drops functions that nothing calls any more.)
    if (len(info.functions) < wanted and not optimize) or (MARKED.search(text) and info.compiler is None):
        return True, 0, f"{len(info.functions)} functions are described, of {wanted}"
    for f in info.functions.values():
        if f.lines and f.lines[0][0] != 0:
            return True, 0, f"{f.symbol} starts before its first line"
    return True, len(info.functions), None


def many_variables(frontend, backend, work):
    """What is wrong with a module that is little but variables, each in a COMDAT and with a section of debug information, or None."""
    (work / "many.cpp").write_text("".join(f"inline int number{i} = {i};\n" for i in range(500)) + "int* first() { return &number0; }\n"
                                   + "int* all[] = {" + ", ".join(f"&number{i}" for i in range(500)) + "};\n", encoding="utf-8", newline="\n")
    (work / "many.job").write_text(f"cwd {work}\nmain many.cpp\npredefines {work / 'predefines.h'}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n",
                                   encoding="utf-8", newline="\n")
    for kind, flags in (("debug", []), ("plain", ["--no-debug-info"])):
        (work / "many.list").write_text(f"{work / 'many.job'}\t{work / f'many.{kind}'}\n", encoding="utf-8", newline="\n")
        subprocess.run([frontend, "--jobs", str(work / "many.list"), "--ir", *flags], stdout=subprocess.DEVNULL, timeout=60, check=True)
    ok, _, wrong = check(backend, work / "many")
    if wrong or not ok:
        return wrong or "it does not compile"
    alone = sum(variable[5] for variable in compare_debug_info.DebugInfo((work / "many.debug.obj").read_bytes(), True).globals)
    return None if alone == 500 else f"{alone} variables are described with their COMDAT, not 500"


CONSTANTS = """\
enum class Color : unsigned char { red, green = 200 };
namespace n {
constexpr int small = 12;
inline constexpr int below = -3;
inline constexpr unsigned long long large = 1ull << 40;
inline constexpr unsigned short middle = 50000;
constexpr Color color = Color::green;
constexpr int list[2] = {1, 2};
constexpr double real = 1.5;
inline const int asked = 9;
}
int f() { return n::small + n::below + n::list[0]; }
const int* g() { return &n::asked; }
"""


def constants(frontend, backend, work):
    """What is wrong with the numbers the optimizer leaves no variable for, or None: they still have a name and a value."""
    modules.module_of(frontend, work, "constants", CONSTANTS)
    subprocess.run([backend, "compile", "--opt", str(work / "constants.ll"), "-o", str(work / "constants.obj")], timeout=60, check=True)
    info = compare_debug_info.DebugInfo((work / "constants.obj").read_bytes(), True)
    found = {name: value for name, _, value in info.constants}
    placed = [variable[0] for variable in info.globals]
    # (The frontend writes no variable for the constants of this file alone, `small` and `color`.)
    if found != {"n::below": -3, "n::large": 1 << 40, "n::middle": 50000} or placed != ["n::asked"]:
        return f"{found} and {placed}"
    return None


# In the function, then, in a list, in each block of it that has code; a handler and what is in it are code of a funclet's.
BLOCKS_TREE = ["n", "total", "array", ["i", ["square"]], ["i", ["k", ["inner"], ["never"]]], ["after", ["deep"]], ["tried"],
               ["q", ["one"]], ["x"], ["value"], ["p", ["seen"]]]


def blocks(frontend, backend, work):
    """What is wrong with the blocks of a function that has many (tests/ir/debug_info_test.py), or None."""
    modules.module_of(frontend, work, "blocks", modules.BLOCKS)
    subprocess.run([backend, "compile", str(work / "blocks.ll"), "-o", str(work / "blocks.obj")], timeout=60, check=True)
    f, = compare_debug_info.DebugInfo((work / "blocks.obj").read_bytes(), True).functions.values()
    inner = f.blocks
    names = [name for name, _, _ in f.locals]
    nested = str(inner)
    found = [name for name in names if f"'{name}'" not in nested] + inner
    return None if found == BLOCKS_TREE else f"{found}, not {BLOCKS_TREE}"


LAST_CALL = "int leaf(int);\nint go(int n) {\n    int k = n + 1;\n    int m = k * 2;\n    return leaf(m);\n}\n"


def last_call(frontend, backend, work):
    """What is wrong with the variables of a function that ends in a call, not optimized, or None. While that call runs, a debugger looks for them
    where it returns to, which is the epilogue."""
    modules.module_of(frontend, work, "last_call", LAST_CALL)
    subprocess.run([backend, "compile", str(work / "last_call.ll"), "-o", str(work / "last_call.obj")], timeout=60, check=True)
    f, = compare_debug_info.DebugInfo((work / "last_call.obj").read_bytes(), True).functions.values()
    returns_to = f.code.data[f.start:f.start + f.size].rindex(b"\xe8") + 5
    ends = {name: places[-1][3] for (name, *_), places in zip(f.locals, f.places)}
    return None if set(ends) == {"n", "k", "m"} and min(ends.values()) > returns_to else f"the call returns to {returns_to}, the variables end at {ends}"


def coroutine(backend, base):
    """What is wrong with the variables of the coroutine of a case, not optimized, or None. The code that goes on after a suspension has a handler,
    which wants the address of the coroutine's frame too, and still that has to be in a register, as the variables are found by it."""
    obj = pathlib.Path(f"{base}.coroutine.obj")
    subprocess.run([backend, "compile", f"{base}.debug.ll", "-o", str(obj)], timeout=60, check=True)
    f, = (f for symbol, f in compare_debug_info.DebugInfo(obj.read_bytes(), True).functions.items() if symbol.endswith(".resume"))
    found = {name: bool(places) for (name, *_), places in zip(f.locals, f.places)}
    return None if found == {"n": True, "i": True} else f"which have a place: {found}"


LOOPS = """\
int g(int);
void h();
int work(int* p, int n) {
    int total = 0;
    int i = 0;
    while (i < n) {
        int v = p[i];       // 7
        total += g(v);
        if (total > 100) {
            h();
            total -= 5;
        }
        i++;                // 13
    }
    for (int k = 0; k < n; k++)
        total ^= p[k];      // 16
    return total;
}
"""


def loops(frontend, backend, work):
    """What is wrong with the lines of optimized loops, or None: a breakpoint goes to a line's first code, and one inside a loop is to stop in
    every round, so what the optimizer puts before the loop, and what aligns it, must be of another line."""
    modules.module_of(frontend, work, "loops", LOOPS)
    subprocess.run([backend, "compile", "--opt", str(work / "loops.ll"), "-o", str(work / "loops.obj")], timeout=60, check=True)
    f, = compare_debug_info.DebugInfo((work / "loops.obj").read_bytes(), True).functions.values()
    found = [(line, at) for at, _, line in f.lines if line in (7, 8, 9, 10, 11, 13, 16)]
    # (The last block of the first loop may have been moved to its start: place_code in cg_layout.cpp.)
    first = min((at for line, at in found if line != 16), default=1)
    aligned = first % 16 == 0 and all(at % 16 == 0 for line, at in found if line == 16)
    return None if sorted(line for line, _ in found) == [7, 8, 9, 10, 11, 13, 16] and aligned else f"their lines are at {found}"


TURNED = """\
void use(int);
int g(int);
int turned(int n) {
    int result = 0;
    for (int i = 0; i < n; i++) {
        int twice = g(i);
        result += twice;
    }
    use(result);
    return result;
}
"""


def turned(frontend, backend, work):
    """What is wrong with the variables of a loop whose test the optimizer moved to its end, or None: they are to be known in all of it."""
    modules.module_of(frontend, work, "turned", TURNED)
    subprocess.run([backend, "compile", "--opt", str(work / "turned.ll"), "-o", str(work / "turned.obj")], timeout=60, check=True)
    f, = compare_debug_info.DebugInfo((work / "turned.obj").read_bytes(), True).functions.values()
    call = min(at for at, _, line in f.lines if line == 6)
    after = min(at for at, _, line in f.lines if line == 9)
    for (name, *_), places in zip(f.locals, f.places):
        if name not in ("result", "i"):
            continue
        # (Between a new value and the instruction that is its last, a byte or two are of neither.)
        known = sum(max(0, min(end, after) - max(start, call)) for _, _, start, end in places)
        if known < (after - call) - 4:
            return f"{name} is known in {known} of the {after - call} bytes of its loop"
    return None


COMPARED = """\
int g(int);
int h(int, int);
int compared(int v, int n, int m) {
    int kept = v;
    int k = g(n);
    bool small = k < 28;
    if (g(small)) {
        v = g(3);
        g(v);
        if (m)
            g(n);
        else
            h(n, v);
        if (small)
            g(14);           // 14
    }
    return h(kept, v) + k;
}
"""


def compared(frontend, backend, work):
    """What is wrong with the variables where a compare is made again for a later branch, or None: what they were where it was first
    made is not what they are there."""
    modules.module_of(frontend, work, "compared", COMPARED)
    subprocess.run([backend, "compile", "--opt", str(work / "compared.ll"), "-o", str(work / "compared.obj")], timeout=60, check=True)
    f, = compare_debug_info.DebugInfo((work / "compared.obj").read_bytes(), True).functions.values()
    call = min(at for at, _, line in f.lines if line == 14)
    # (Of the bytes of its line only the first is sure to be before the call.)
    found = {name: {(kind, header) for kind, header, start, end in places if start <= call < end} for (name, *_), places in zip(f.locals, f.places)}
    return f"where v and kept are different: {found}" if not found["v"] or found["v"] & found["kept"] else None


EARLY = """\
void g(int);
void twice(int i) {
    if (i == 12)
        return;
    if (i != 17) {
        if (i == 15)
            return;
        g(i);
        g(i + 1);
    }
}
"""


def early(frontend, backend, work):
    """What is wrong with the lines of a function that returns before its prologue in two places, which are one in the code, or None."""
    modules.module_of(frontend, work, "early", EARLY)
    subprocess.run([backend, "compile", "--opt", str(work / "early.ll"), "-o", str(work / "early.obj")], timeout=60, check=True)
    try:
        f, = compare_debug_info.DebugInfo((work / "early.obj").read_bytes(), True).functions.values()
    except compare_debug_info.BadObject as e:
        return str(e)
    asked = [line for _, _, line in f.lines]
    return None if {3, 6, 8, 9} <= set(asked) else f"has only the lines {asked}"


IN_A_ROW = """\
int ask(int);
static inline bool step(int i, int n) {
    bool found = false;
    int seen = n;
    if (ask(i)) {
        found = true;
        seen = i;
    } else if (ask(i + 1)) {
        seen = 3;
        found = true;
    } else if (ask(i + 2)) {
        found = false;
    }
    bool also = found;
    int before = seen;
    return also;
}
bool all(int n) {
    bool fine = true;
""" + "".join(f"    fine = fine && step({i}, n);\n" for i in range(60)) + """\
    return fine;
}
"""


def in_a_row(frontend, backend, work):
    """What is wrong with a row of tests that each go on to the next, or None: what is said of the variables of those the optimizer takes away
    is once said to be unknown after them, not once for each way through all of them, which are more than any memory holds."""
    modules.module_of(frontend, work, "in_a_row", IN_A_ROW)
    ran = subprocess.run([backend, "compile", "--opt", str(work / "in_a_row.ll"), "-o", str(work / "in_a_row.obj")], timeout=60, capture_output=True, text=True)
    return f"exit status {ran.returncode}: {ran.stderr.strip()[:300]}" if ran.returncode else None


FOLDED = """\
static const float table[] = {0.5f, 1.5f, 2.5f};
float taken(float x) { return table[0] * x + table[2]; }
"""


def empty(frontend, backend, work):
    """What is wrong with the symbols of a module whose one variable the optimizer takes away, or None: a subsection with nothing in it, for
    which link.exe leaves out the debug information of the whole object (LNK4209)."""
    modules.module_of(frontend, work, "folded", FOLDED)
    ran = subprocess.run([backend, "compile", "--opt", str(work / "folded.ll"), "-o", str(work / "folded.obj")], timeout=60, capture_output=True, text=True)
    if ran.returncode:
        return f"exit status {ran.returncode}: {ran.stderr.strip()[:300]}"
    data = (work / "folded.obj").read_bytes()
    count, optional = struct.unpack_from("<H", data, 2)[0], struct.unpack_from("<H", data, 16)[0]
    seen = 0
    for i in range(count):
        header = 20 + optional + 40 * i
        size, at = struct.unpack_from("<II", data, header + 16)
        if data[header:header + 8] != b".debug$S":
            continue
        place = 4
        while place < size:
            kind, length = struct.unpack_from("<II", data, at + place)
            seen += 1
            if not length:
                return f"an empty subsection of kind {kind:#x}"
            place += 8 + (length + 3) // 4 * 4
    return None if seen else "no symbols"


INLINED = """\
int g(int);
struct Pair {
    int a, b;
    __forceinline Pair(int x) : a(x), b(g(x)) {}
    __forceinline int sum() const {
        return a + g(b);
    }
};
__forceinline int leaf(int x) {
    int doubled = g(x);
    if (doubled > 100)
        doubled = g(100);
    return doubled;
}
__forceinline int middle(int a) {
    Pair pair(a);
    return leaf(pair.a) + pair.sum();
}
int top(int n) {
    int r = middle(n);
    for (int i = 0; i < n; i++)
        r += leaf(i);
    return r;
}
"""
# What each call of g is in, with the line, the innermost first.
INLINED_CALLS = [[("Pair", 4), ("middle", 16), ("top", 20)], [("leaf", 10), ("middle", 17), ("top", 20)], [("leaf", 12), ("middle", 17), ("top", 20)],
                 [("sum", 6), ("middle", 17), ("top", 20)], [("leaf", 10), ("top", 22)], [("leaf", 12), ("top", 22)]]
INLINED_VARIABLES = {"Pair": {"this", "x"}, "sum": {"this"}, "leaf": {"x", "doubled"}, "middle": {"a", "pair"}}


def inlined(frontend, backend, work):
    """What is wrong with what is said of functions the optimizer inlined, or None."""
    modules.module_of(frontend, work, "inlined", INLINED)
    subprocess.run([backend, "compile", "--opt", str(work / "inlined.ll"), "-o", str(work / "inlined.obj")], timeout=60, check=True)
    info = compare_debug_info.DebugInfo((work / "inlined.obj").read_bytes(), True)
    top = info.functions["?top@@YAHH@Z"]
    name = lambda number: info.types[number - compare_debug_info.FIRST_TYPE][1][8:].split(b"\0")[0].decode()   # (two types, then the name)

    def around(at, sites):
        for site in sites:
            for start, size, _, line in site.code:
                if start <= at < start + size:
                    return around(at, site.sites) + [(name(site.function), line)]
        return []

    def variables(sites):
        for site in sites:
            yield name(site.function), {v[0] for v in site.locals}
            yield from variables(site.sites)

    calls = []
    for at, symbol, kind in sorted(top.code.relocs):
        at -= top.start
        if kind == compare_debug_info.REL32 and 0 < at < top.size and info.object.symbols[symbol].name == "?g@@YAHH@Z":
            line = [line for start, _, line in top.lines if start < at][-1]
            calls.append(around(at, top.sites) + [(top.name, line)])
    if sorted(calls) != sorted(INLINED_CALLS):
        return f"the calls of g are in {calls}, not {INLINED_CALLS}"
    wrong = [(function, found) for function, found in variables(top.sites) if found != INLINED_VARIABLES[function]]
    return f"variables of inlined functions: {wrong}" if wrong else None


def modules_of(frontend, work, folder):
    """The modules of a folder's files, each written with and without debug information."""
    work.mkdir(exist_ok=True)
    (work / "predefines.h").write_text("")
    files = sorted(p for p in folder.rglob("*") if p.suffix in (".c", ".cpp"))
    for index, path in enumerate(files):
        (work / f"{index}.job").write_text(f"cwd {path.parent}\nmain {path.name}\npredefines {work / 'predefines.h'}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n",
                                           encoding="utf-8", newline="\n")
    for kind, flags in (("debug", []), ("plain", ["--no-debug-info"])):
        (work / kind).write_text("".join(f"{work / f'{i}.job'}\t{work / f'{i}.{kind}'}\n" for i in range(len(files))), encoding="utf-8", newline="\n")
        subprocess.run([frontend, "--jobs", str(work / kind), "--ir", *flags], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=600)
    return [(path.name, str(work / str(i))) for i, path in enumerate(files) if all((work / f"{i}.{kind}.ll").exists() for kind in ("debug", "plain"))]


def main():
    frontend, backend, work = sys.argv[1], sys.argv[2], pathlib.Path(sys.argv[3]).resolve()
    cases, failed = modules.write_modules(frontend, work, [])
    failures, compiled, described = int(failed), 0, 0
    tried = [(case["name"], str(work / str(i))) for i, case in enumerate(cases)]
    if len(sys.argv) > 4:
        more = modules_of(frontend, work / "more", pathlib.Path(sys.argv[4]).resolve())
        failures += not more
        tried += more
    with concurrent.futures.ProcessPoolExecutor(min(os.cpu_count() or 1, 60)) as pool:
        for optimize in (False, True):
            results = pool.map(check, [backend] * len(tried), [base for _, base in tried], [optimize] * len(tried), chunksize=16)
            for (name, _), (ok, functions, wrong) in zip(tried, results):
                compiled += ok and not optimize
                described += functions if not optimize else 0
                if wrong:
                    failures += 1
                    print(f"case {name}{', optimized' if optimize else ''}: {wrong}")
    for what, wrong in (("many variables", many_variables(frontend, backend, work)), ("blocks", blocks(frontend, backend, work)),
                        ("coroutine", coroutine(backend, next(base for name, base in tried if name == "a_generator_coroutine_yields_by_its_promise"))),
                        ("constants", constants(frontend, backend, work)), ("loops", loops(frontend, backend, work)), ("a turned loop", turned(frontend, backend, work)),
                        ("a compare made again", compared(frontend, backend, work)),
                        ("early returns", early(frontend, backend, work)),
                        ("tests in a row", in_a_row(frontend, backend, work)), ("a variable taken away", empty(frontend, backend, work)),
                        ("a call at the end", last_call(frontend, backend, work)),
                        ("inlined calls", inlined(frontend, backend, work))):
        if wrong:
            failures += 1
            print(f"{what}: {wrong}")
    print(f"{len(tried)} modules, {compiled} compiled, {described} functions described, {failures} failures")
    return 1 if failures or not compiled or not described else 0


if __name__ == "__main__":
    sys.exit(main())
