#!/usr/bin/env python3
"""Debug information in our backend's objects: every case of tests/ir/cases, written by the frontend with
and without it, and compiled with our optimizer and without it. The object of the first must be the object of the second plus .debug$S, .debug$T and .debug$H
sections, and what is in those must hold together and describe every function (docs/backend/codegen.md, "Debug information").

    debug_info_test.py <ucc-frontend> <ucc-backend> <work dir>

Whether it says the right thing is for tools/backend/compare_debug_info.py, which has LLVM to compare with.
"""
import concurrent.futures
import os
import pathlib
import re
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


def main():
    frontend, backend, work = sys.argv[1], sys.argv[2], pathlib.Path(sys.argv[3]).resolve()
    cases, failed = modules.write_modules(frontend, work, [])
    failures, compiled, described = int(failed), 0, 0
    with concurrent.futures.ProcessPoolExecutor(min(os.cpu_count() or 1, 60)) as pool:
        bases = [str(work / str(i)) for i in range(len(cases))]
        for optimize in (False, True):
            results = pool.map(check, [backend] * len(cases), bases, [optimize] * len(cases), chunksize=16)
            for case, (ok, functions, wrong) in zip(cases, results):
                compiled += ok and not optimize
                described += functions if not optimize else 0
                if wrong:
                    failures += 1
                    print(f"case {case['name']}{', optimized' if optimize else ''}: {wrong}")
    for what, wrong in (("many variables", many_variables(frontend, backend, work)), ("blocks", blocks(frontend, backend, work))):
        if wrong:
            failures += 1
            print(f"{what}: {wrong}")
    print(f"{len(cases)} modules, {compiled} compiled, {described} functions described, {failures} failures")
    return 1 if failures or not compiled or not described else 0


if __name__ == "__main__":
    sys.exit(main())
