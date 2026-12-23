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


def globals_described(frontend, work):
    """What is wrong with the descriptions of GLOBALS' variables, or None."""
    (work / "globals.cpp").write_text(GLOBALS, encoding="utf-8", newline="\n")
    (work / "globals.job").write_text(f"cwd {work}\nmain globals.cpp\npredefines {work / 'predefines.h'}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n",
                                      encoding="utf-8", newline="\n")
    (work / "globals.list").write_text(f"{work / 'globals.job'}\t{work / 'globals'}\n", encoding="utf-8", newline="\n")
    subprocess.run([frontend, "--jobs", str(work / "globals.list"), "--ir"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=60)
    text = (work / "globals.ll").read_text(encoding="utf-8")
    nodes = dict(re.findall(r"^(!\d+) = (.*)$", text, re.M))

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
    print(f"{len(cases)} modules, {described} variables described, {failures} failures")
    return 1 if failures or not described else 0


if __name__ == "__main__":
    sys.exit(main())
