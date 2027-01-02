#!/usr/bin/env python3
"""Every case of tests/ir/cases written with debug information is the module written without it,
plus the debug information: what is left once that is taken out must be the same text. And the
global variables of one program (GLOBALS) are described as they are declared, and the types of another (TYPES)
as clang describes them.

    debug_info_test.py <jcc-frontend> <work dir> [case ...]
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
    if not any('name: "Calls<&Made::make,&g>"' in n for n in nodes.values()):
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


# Types as a natvis file asks for them: by the whole name of a template's instance, with the types and the constants in it.
TYPES = """\
enum class Mode : unsigned char { NotSafe, Safe };
enum Plain { P0, P1 };
struct S { int m; void run(); };
class C {};
int target;
void call(int);
namespace N { struct Q {}; enum class E { X = 3 }; inline namespace V1 { struct Iv {}; } namespace { struct Hidden {}; } }
template <int Bits> struct Sized {};
template <class T, class A = Sized<32>> struct List {
    typedef T Element;
    using Pointer = T*;
    enum { Inline = 4 };
    enum class State { Empty };
    struct Node { T value; Node* next; };
    static constexpr unsigned Stride = sizeof(T);
    template <class U> struct Other {};
    T* data;
};
template <class T, Mode M> struct Shared { T* p; };
template <Plain P> struct OfPlain { int x; };
template <bool B, char Ch, unsigned long long U, long long I> struct Numbers { int x; };
template <class... A> struct Pack { int n; };
template <template <class> class T> struct OfTemplate { int n; };
template <class T> struct Wrap { T t; };
template <int* P> struct OfPointer { int n; };
template <void (*F)(int)> struct OfFunction { int n; };
template <int S::*M> struct OfMember { int n; };
template <class F> struct Fn { F* f; };
struct Constants {
    static constexpr unsigned Mask = ~0u << 3;
    static const int Below = -7;
    static constexpr Mode Which = Mode::Safe;
    static constexpr bool On = true;
    static constexpr float Half = 0.5f;
    static constexpr double Tenth = 0.1;
    static constexpr long long Far = -5000000000;
    static int Variable;
    static constexpr const char* Text = "x";
    typedef struct { int q; } Named;
    struct { int z; } held;
    int value;
};
int use(Constants& k) {
    List<S> a; List<C*, Sized<-1>> b; List<List<int>> c; List<N::Q>::Node d; Shared<S, Mode::Safe> e; Shared<S, (Mode)7> f; OfPlain<P1> g;
    Numbers<true, 'a', 5, -7> h; Numbers<false, '\\n', ~0ull, 0> i; Pack<> j; Pack<int, const S*, Mode> k1; OfTemplate<Wrap> l; OfPointer<&target> m;
    OfPointer<nullptr> n; OfFunction<&call> o; OfMember<&S::m> p; Fn<int(S, const C&, ...)> q; Fn<void() noexcept> r; List<int S::*> t; List<int[4]> u;
    List<const char* const> v; List<N::Hidden> w; List<N::Iv> x; List<N::E> y; Constants::Named z; List<decltype(nullptr)> z1; List<bool> z2;
    return k.value;
}
int sink(int);
struct Actor {
    int health;
    template <class F> int call(F f) { return f(health); }
    template <class... A> int heal(int bonus, A... more) {
        int healed = 3;
        return call([this, bonus, &healed, more...](int given) { auto in = [=](auto x) { return x + bonus; }; return in(healed) + given + health + sink(more...); });
    }
};
int run(Actor& a) { return a.heal(1, 2) + [](S by_value) { return by_value.m; }(S()); }
"""
# A lambda's function, the variables it has, and what its class has. (The class's members are found from the function by "this".)
LAMBDAS = {"heal::<lambda_1>::operator()": ("Actor", ["bonus", "given", "healed", "in", "more", "this"], ["__this", "bonus", "healed", "more"]),
           "heal::<lambda_1>::operator()::<lambda_1>::operator()": ("Actor", ["bonus", "x"], ["bonus"]),
           "run::<lambda_1>::operator()": (None, ["by_value"], [])}
# What clang calls them (clang++ --target=x86_64-pc-windows-msvc -g -gcodeview).
TYPE_NAMES = """List<S,Sized<32> >|List<C *,Sized<-1> >|List<List<int,Sized<32> >,Sized<32> >|Shared<S,1>|Shared<S,7>|OfPlain<1>|Numbers<1,'a',5,-7>
Numbers<0,'\\n',18446744073709551615,0>|Pack<>|Pack<int,const S *,Mode>|OfTemplate<Wrap>|OfPointer<&target>|OfPointer<nullptr>|OfFunction<&call>|OfMember<&S::m>
Fn<int (S, const C &, ...)>|Fn<void () noexcept>|List<int S::*,Sized<32> >|List<int[4],Sized<32> >|List<const char *const,Sized<32> >
List<N::(anonymous namespace)::Hidden,Sized<32> >|List<N::V1::Iv,Sized<32> >|List<N::E,Sized<32> >|Named|<unnamed-type-held>|List<std::nullptr_t,Sized<32> >
List<bool,Sized<32> >""".replace("\n", "|").split("|")
TYPE_CONSTANTS = {"Mask": "i32 -8", "Below": "i32 -7", "Which": "i8 1", "On": "i1 true", "Half": "float 0x3FE0000000000000", "Tenth": "double 0x3FB999999999999A",
                  "Far": "i64 -5000000000", "Variable": None, "Text": None}


def types_described(frontend, work):
    """What is wrong with the descriptions of TYPES' types, or None."""
    text, nodes = module_of(frontend, work, "types", TYPES)

    def field(node, key):
        found = re.search(key + r': (?:"([^"]*)"|([^,)]+(?: [^,)]+)?))', nodes[node])
        return found and (found.group(1) if found.group(1) is not None else found.group(2)).replace("\\5C", "\\")

    classes = {field(node, "name"): node for node, line in nodes.items() if "!DICompositeType(" in line and "DIFlagFwdDecl" not in line}
    missing = [name for name in TYPE_NAMES if name not in classes]
    if missing:
        return f"no type is named {missing}; there are {sorted(name for name in classes if name)}"

    def inside(name):
        return re.findall(r"!\d+", re.search(r"elements: !\{(.*?)\}", nodes[classes[name]]).group(1))

    members = {field(node, "name"): node for node in inside("List<S,Sized<32> >")}
    for name in ("Element", "Pointer", None, "State", "Node", "Stride"):
        if name not in members:
            return f"List<S> has no {name or 'unnamed enum'}, only {sorted(str(name) for name in members)}"
    if field(field(members["Element"], "baseType"), "name") != "S" or "Other" in members:
        return "List<S>::Element is not S, or a template is among List<S>'s types"
    if field(members["Stride"], "extraData") != "i32 4":
        return f"List<S>::Stride is {field(members['Stride'], 'extraData')}, not 4"
    around = {field(field(node, "scope"), "name") for node, line in nodes.items() if "!DICompositeType(" in line and field(node, "name") == "Node"}
    if "List<N::Q,Sized<32> >" not in around or "List" in around:
        return f"Node is in {sorted(around)}, not in the instances of List"
    values = {field(node, "name"): field(node, "extraData") for node in inside("Constants") if "DIFlagStaticMember" in nodes[node]}
    if values != TYPE_CONSTANTS:
        return f"the constants of a class are {values}, not {TYPE_CONSTANTS}"
    for name, (around, variables, captured) in LAMBDAS.items():
        function = next((node for node, line in nodes.items() if "!DISubprogram(" in line and field(node, "name") == name), None)
        if function is None:
            return f"no function is named {name}"
        scope = field(function, "scope")
        if (field(scope, "name") if "!DICompositeType(" in nodes[scope] else None) != around:
            return f"{name} is in {nodes[scope]}, not {around}"
        found = sorted(field(node, "name") for node, line in nodes.items() if "!DILocalVariable(" in line and f"scope: {function}," in line)
        if found != variables:
            return f"{name} has the variables {found}, not {variables}"
        found = sorted(field(node, "name") for node in inside(name.removesuffix("::operator()"))) if captured else []
        if found != captured:
            return f"the class of {name} has {found}, not {captured}"
    return None


def write_modules(frontend, work, only):
    """The cases, whose modules are now <work>/<index>.debug.ll and .plain.ll, and whether a run failed."""
    shutil.rmtree(work, ignore_errors=True)
    work.mkdir(parents=True)
    (work / "predefines.h").write_text("")  # (module_of's)
    cases = gen_ir_cases.read_cases(str(REPO / "tests/ir/cases"), only)
    listing = {"debug": [], "plain": []}
    for index, case in enumerate(cases):
        name = case["name"]
        main_file = f"{index}{gen_ir_cases.main_file_of(name)}"
        predefines = work / f"{index}.predefines.h"
        predefines.write_text(gen_ir_cases.predefines_of(name), encoding="utf-8", newline="\n")
        (work / main_file).write_text(case["text"], encoding="utf-8", newline="\n")
        job = work / f"{index}.job"
        job.write_text(f"cwd {work}\nmain {main_file}\npredefines {predefines}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n", encoding="utf-8", newline="\n")
        for kind, lines in listing.items():
            lines.append(f"{job}\t{work / f'{index}.{kind}'}\n")
    runs = []
    for kind, lines in listing.items():
        (work / kind).write_text("".join(lines), encoding="utf-8", newline="\n")
        flags = [] if kind == "debug" else ["--no-debug-info"]
        runs.append(subprocess.Popen([frontend, "--jobs", str(work / kind), "--ir", *flags], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL))
    codes = [run.wait(timeout=600) for run in runs]
    return cases, any(codes)


def refused_by_llvm(text):
    """What LLVM drops a module's debug information for, or merges in it, or None."""
    nodes = dict(re.findall(r"^(!\d+) = (?:distinct )?(.*)$", text, re.M))
    seen = set()
    for node, line in nodes.items():
        if line.startswith("!DILocalVariable(") and nodes.get(re.search(r"type: (!\d+)", line).group(1), "").startswith("!DISubroutineType("):
            return f"a variable is a function: {line}"
        if "tag: DW_TAG_member, name: " in line and "DIFlagStaticMember" not in line:
            member = re.search(r'name: "([^"]*)"', line).group(1), re.search(r"scope: (!\d+)", line).group(1)
            if member in seen:
                return f"two members of a class have one name: {line}"
            seen.add(member)
    return None


GIVEN = """\
struct Part { int* p; Part(); Part(const Part&); Part& operator=(const Part&); ~Part(); };
struct Base { Part part; virtual ~Base(); };
struct Derived : Base { Part more; };
namespace n { template <class T> struct __declspec(dllexport) Box { T held; Part part; virtual ~Box() = default; }; }
int run(Base* base) { Derived d; delete base; n::Box<int> box, other(box); box = other; return 0; }
"""
# What is generated though nobody wrote it: each one's name, the class it is in, its symbol and its line.
GIVEN_NAMES = {("~Base", "Base", "??_GBase@@UEAAPEAXI@Z", 2), ("~Derived", "Derived", "??_GDerived@@UEAAPEAXI@Z", 3), ("~Box", "Box<int>", "??_G?$Box@H@n@@UEAAPEAXI@Z", 4),
               ("Box", "Box<int>", "??0?$Box@H@n@@QEAA@XZ", 4), ("Box", "Box<int>", "??0?$Box@H@n@@QEAA@AEBU01@@Z", 4),
               ("operator=", "Box<int>", "??4?$Box@H@n@@QEAAAEAU01@AEBU01@@Z", 4)}


def given_described(frontend, work):
    """What is wrong with how the functions of GIVEN are described that a class is given, or None."""
    text, nodes = module_of(frontend, work, "given", GIVEN)
    unnamed = re.findall(r"^define (?!.*!dbg).*$", text, re.M)
    if unnamed:
        return f"a function has no name for a debugger: {unnamed}"
    found = set()
    for node in nodes.values():
        m = re.search(r'distinct !DISubprogram\(name: "([^"]*)", linkageName: "([^"]*)", scope: (!\d+), .*?line: (\d+)', node)
        if m:
            around = re.search(r'name: "([^"]*)"', nodes[m.group(3)])
            found.add((m.group(1), around.group(1) if around else None, m.group(2), int(m.group(4))))
    missing = GIVEN_NAMES - found
    return f"not described: {missing}, but {found - GIVEN_NAMES}" if missing else None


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
        wrong = refused_by_llvm(debug)
        if wrong:
            failures += 1
            print(f"case {case['name']}: {wrong}")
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
        wrong = given_described(frontend, work)
        if wrong:
            failures += 1
            print("what a class is given: " + wrong)
        wrong = types_described(frontend, work)
        if wrong:
            failures += 1
            print("types: " + wrong)
    print(f"{len(cases)} modules, {described} variables described, {failures} failures")
    return 1 if failures or not described else 0


if __name__ == "__main__":
    sys.exit(main())
