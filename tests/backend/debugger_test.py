#!/usr/bin/env python3
"""A session in the Windows debugger (cdb) with a program whose objects our backend made: a breakpoint by
source line, steps, call stacks with function names and lines, a handler, a function of a COMDAT, and the
values of variables, which are in registers or in the frame, in a function and in its handler, and of global, static
and thread-local ones, of a coroutine's, and of two variables with one name in two blocks. And in
another program, which our optimizer has been over, the call stack through functions that were inlined and the variables of
each that are still needed. And in a third, containers like Unreal's seen through a natvis file.

    debugger_test.py --ucc UCC.exe --clang-cl CLANG_CL.exe --work DIR [--cdb CDB.exe] [--visual-studio]

Runs in a developer prompt. UCC.exe is ucc-shim.exe of a build, with ucc-frontend.exe beside it. The
session is run on LLVM's object of the same module first, not optimized: what fails there is wrong with the
session, not with our backend. Ours is linked three ways: by lld-link, by lld-link /debug:ghash and by Microsoft's
link.exe. cdb comes with the Windows SDK's Debugging Tools.

--visual-studio also stops the programs in Visual Studio's debugger (visual_studio.ps1), and reads the same variables there.
"""
import argparse
import os
import pathlib
import re
import shutil
import subprocess
import sys

# A comment names the line it is on.
SOURCE = """\
#include <coroutine>
#include <stdio.h>

struct Counter {
    static int made;
    int total;
    int add(int amount);
};
int Counter::made = 3;

namespace world {
struct Point { int x, y; };
Point origin = {11, 22};
static const char* title = "planet";
template <class T> inline T spare = T(77);
thread_local int depth = 5;
}

static int leaf(int x) {      // leaf
    int doubled = x * 2;      // leaf-first
    if (doubled > 100)        // leaf-if
        doubled = 100;        // leaf-not-taken
    return doubled;           // leaf-return
}                             // leaf-end

int Counter::add(int amount) {
    total = total + leaf(amount);  // add-call
    return total;             // add-return
}

template <class T> T twice(T value) {
    Counter c;
    c.total = 0;
    T once = c.add(value);    // twice-call
    return c.add(value) + once - 9;
}

struct Problem { int code; };

static void fail(int code) {
    throw Problem{code};
}

static int guarded(int code) {
    static int visits = 40;
    visits++;
    world::depth += world::spare<int>;
    int seen = world::title[0] - 'p' + world::origin.x - 11;
    try {
        fail(code);           // guarded-call
    } catch (const Problem& problem) {
        seen = leaf(problem.code);  // handler-call
    }
    return seen;              // guarded-after
}

struct Numbers {
    struct promise_type {
        int value;
        Numbers get_return_object() { return {std::coroutine_handle<promise_type>::from_promise(*this)}; }
        std::suspend_never initial_suspend() { return {}; }
        std::suspend_always final_suspend() noexcept { return {}; }
        std::suspend_always yield_value(int v) { value = v; return {}; }
        void return_void() {}
        void unhandled_exception() {}
    };
    std::coroutine_handle<promise_type> handle;
};

static int noted(int i) {
    return i;                 // noted-return
}

static Numbers sums(int limit) {
    Counter running = {0};
    for (int i = 1; i <= limit; i++) {
        co_yield running.total;   // sums-yield
        running.total += noted(i);  // sums-add
    }
}

static int nested(int n) {
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += leaf(i);       // nested-first
    for (int i = 10; i < 12; i++) {
        int sum = leaf(i);
        noted(sum);           // nested-inner
        noted(sum + i);
    }
    return sum;
}

int main() {
    int result = twice<int>(5);     // main-twice
    result += guarded(200);   // main-guarded
    Numbers numbers = sums(7);
    while (!numbers.handle.done()) numbers.handle.resume();
    result += numbers.handle.promise().value - 21;
    numbers.handle.destroy();
    result += nested(3) - 6;
    printf("result %d\\n", result);  // main-print
    return result == 121 ? 0 : 1;
}
"""
MAIN_RESULT = "result 121"
# Compiled by our optimizer: a call stack through functions that are inlined into each other, with variables in registers.
INLINED = """\
#include <stdio.h>
__declspec(noinline) int stop(int x) {
    const int always = 7;
    x += always - 7;
    return x + printf("at %d\\n", x);  // stop-here
}
struct Holder {
    int kept;
    __forceinline int inner(int a, int step) {
        int twice = a * 2 + kept + step - 4;
        return stop(twice) + 1;  // inner-call
    }
};
__forceinline int outer(int a) {
    Holder holder = {a};
    int made = holder.inner(a + 1, 4);  // outer-call
    return made + a + 2;     // outer-return
}
int main(int argc, char**) {
    int result = 0;
    for (int i = 0; i < 2; i++)
        result += outer(argc + i);  // main-outer
    printf("result %d\\n", result);
    return result == 32 ? 0 : 1;
}
"""
INLINED_RESULT = "result 32"
# Containers of the kinds Unreal has, and views of them that ask for what its natvis file asks for: a type by its whole
# name, a default argument and an enumerator's number in it; the element's type by its name in the class; constants
# that have no storage.
VIEWED = """\
#include <stdio.h>
enum class Mode : unsigned char { NotSafe, Safe };
template <int Bits> struct Sized { struct Storage { void* data; }; };
template <class T, class A = Sized<32>> struct List {
    typedef T Element;
    typename A::Storage storage;
    int count;
};
template <class T, Mode M = Mode::Safe> struct Shared { T* object; };
struct NameView {
    static constexpr unsigned Stride = 8;
    static constexpr unsigned OffsetBits = 16;
    static constexpr unsigned OffsetMask = (1 << OffsetBits) - 1;
    char** blocks() const;
};
struct Name { unsigned index; };
struct Actor {
    int health;
    template <class F> __declspec(noinline) int call(F f) { return f(health + 1); }
    int heal(int bonus) {
        int healed = 3;
        call([this, bonus, &healed](int given) {
            healed += given + bonus + health;
            return healed;  // in-lambda
        });
        return healed;
    }
};
static char block[64] = "none\\0\\0\\0\\0velocity";
static char* table[2] = {nullptr, block};
char** AllBlocks = table;
char** NameView::blocks() const { return AllBlocks; }
int main() {
    int numbers[3] = {10, 20, 30};
    List<int> list = {{numbers}, 3};
    Name names[2] = {{1 << 16}, {(1 << 16) + 1}};
    List<Name> named = {{names}, 2};
    Shared<int> shared = {&numbers[1]};
    Actor actor = {40};
    if (actor.heal(5) != 89) return 1;
    printf("seen %d\\n", list.count + named.count + *shared.object + (NameView().blocks()[1] == block));  // views-seen
    return 0;
}
"""
VIEWED_RESULT = "seen 26"
VIEWS = """\
<?xml version="1.0" encoding="utf-8"?>
<AutoVisualizer xmlns="http://schemas.microsoft.com/vstudio/debugger/natvis/2010">
  <Type Name="List&lt;*,*&gt;">
    <DisplayString>Num={count}</DisplayString>
    <Expand><ArrayItems><Size>count</Size><ValuePointer>(Element*)storage.data</ValuePointer></ArrayItems></Expand>
  </Type>
  <Type Name="Shared&lt;*,1&gt;"><DisplayString>Safe={*object}</DisplayString></Type>
  <Type Name="Name">
    <DisplayString>{AllBlocks[index &gt;&gt; NameView::OffsetBits] + NameView::Stride * (index &amp; NameView::OffsetMask),sb}</DisplayString>
  </Type>
</AutoVisualizer>
"""
LINE = {m.group(1): n for source in (SOURCE, INLINED, VIEWED) for n, text in enumerate(source.split("\n"), 1) for m in [re.search(r"// ([a-z-]+)$", text)] if m}


def find_cdb():
    for root in (os.environ.get("WindowsSdkDir"), r"C:\Program Files (x86)\Windows Kits\10", r"C:\Program Files\Windows Kits\10"):
        path = os.path.join(root or "", "Debuggers", "x64", "cdb.exe")
        if root and os.path.exists(path):
            return path
    return shutil.which("cdb")


def run(command, **options):
    done = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL, timeout=300, **options)
    return done.returncode, done.stdout.decode("utf-8", "replace")


class Session:
    """What cdb said after each step of the script."""

    def __init__(self):
        self.commands, self.names = [], []

    def step(self, name, *commands):
        self.names.append(name)
        self.commands += [f".echo ==={name}===", *commands]

    def run(self, cdb, folder):
        (folder / "session.txt").write_text("\n".join([*self.commands, ".echo ===end===", "q", ""]), encoding="ascii")
        env = {k: v for k, v in os.environ.items() if k.upper() not in ("_NT_SYMBOL_PATH", "_NT_ALT_SYMBOL_PATH")}
        code, out = run([cdb, "-lines", "-y", str(folder), "-srcpath", str(folder), "-cf", "session.txt", "prog.exe"], cwd=folder, env=env)
        parts = re.split(r"^(?:\d+:\d+> )*===([a-z-]+)===\s*$", out, flags=re.M)
        return out, dict(zip(parts[1::2], parts[2::2]))


FRAME = re.compile(r"\bprog!([^\r\n\[]*?)(?:\+0x[0-9a-f]+)? \[([^\r\n]*?) @ (\d+)\]")


def frames(text):
    """[(function, line)] of a call stack, the innermost first; only the program's own frames with a line."""
    return [(name, int(line)) for name, path, line in FRAME.findall(text) if path.lower().endswith("prog.cpp")]


def microsofts_linker():
    path = os.path.join(os.environ.get("VCToolsInstallDir", ""), "bin", "Hostx64", "x64", "link.exe")
    if not os.path.exists(path):
        raise SystemExit("link.exe is not there: this needs a developer prompt")
    return path


# Name, backend, linker ("" for lld-link beside clang-cl), how it is told to make a PDB.
BUILDS = (("llvm", "llvm", "", "/debug"), ("ours", "ours-only", "", "/debug"), ("ours-ghash", "ours-only", "", "/debug:ghash"), ("ours-link", "ours-only", "link", "/debug"))


def make(args, folder, backend, linker, debug, source=SOURCE, result=MAIN_RESULT):
    folder.mkdir(parents=True)
    (folder / "prog.cpp").write_text(source, encoding="ascii", newline="\n")
    env = dict(os.environ, UCC_REAL_COMPILER=args.clang_cl, UCC_CLANG=os.path.join(os.path.dirname(args.clang_cl), "clang.exe"),
               UCC_FRONTEND_LOG=str(folder / "frontend.log"), UCC_CACHE_DIR=str(folder / "cache"), UCC_DISABLE="1", UCC_BACKEND=backend, UCC_KEEP_IR="1")
    # (The runner's STL may ask for a newer clang than the pinned one: a static_assert of its headers, which our checks report as clang-cl does.)
    code, out = run([args.ucc, "/nologo", "/c", "/Od", "/Z7", "/EHsc", "/MD", "/std:c++20", "/D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", "prog.cpp", "/Foprog.obj"],
                    cwd=folder, env=env)
    log = (folder / "frontend.log").read_text(encoding="utf-8", errors="replace") if (folder / "frontend.log").exists() else ""
    if code or not log.startswith("ours") and "\tours" not in log and "ours\t" not in log:
        raise SystemExit(f"prog.cpp was not compiled by our frontend: {code}\n{out}\n{log}")
    if backend == "ours-only" and "backend: ours" not in log:
        raise SystemExit("the object is not our backend's: " + log)
    if backend == "llvm":
        # (The shim has LLVM optimize whatever /O says, and then there is no call of leaf to step out of.)
        code, out = run([env["UCC_CLANG"], "--target=x86_64-pc-windows-msvc", "-O0", "-w", "-c", "-x", "ir", "prog.obj.ucc.ll", "-o", "prog.obj"], cwd=folder)
        if code:
            raise SystemExit(f"LLVM does not take the module: {out}")
    if backend != "llvm" and source is INLINED:
        optimizer = os.path.join(os.path.dirname(args.ucc), "ucc-backend.exe")
        code, out = run([optimizer, "compile", "--opt", "prog.obj.ucc.ll", "-o", "prog.obj"], cwd=folder)
        if code:
            raise SystemExit(f"our optimizer does not take the module: {out}")
    views = []
    if source is VIEWED:
        (folder / "views.natvis").write_text(VIEWS, encoding="utf-8", newline="\n")
        views = ["/natvis:views.natvis"]
    linker = microsofts_linker() if linker else os.path.join(os.path.dirname(args.clang_cl), "lld-link.exe")
    code, out = run([linker, "/nologo", debug, "/incremental:no", "/opt:noref", "/subsystem:console", *views, "/out:prog.exe", "/pdb:prog.pdb", "prog.obj"], cwd=folder)
    if code:
        raise SystemExit(f"the program does not link: {out}")
    if out.strip():
        print(f"{folder.name}: the linker says {out.strip()}")
    code, out = run([str(folder / "prog.exe")], cwd=folder)
    if code or result not in out:
        raise SystemExit(f"the program does not do what it should: {code} {out}")


def session():
    s = Session()
    s.step("start", ".lines -e", "l+t", "l-s", f"bp `prog!prog.cpp:{LINE['leaf-first']}`", "bl")
    s.step("in-leaf", "g", "k")
    s.step("step-if", "p", "k 1")
    s.step("step-return", "p", "k 1", "dv", "?? doubled + 1")
    s.step("step-out", "gu", "k 2")
    s.step("step-over", "bd *", "p", "k 1", "?? this->total", "?? amount", "dt this")
    s.step("in-handler", f"bp `prog!prog.cpp:{LINE['handler-call']}`", "g", "k", "?? problem->code", "dt problem", "?? seen")  # (a reference is a pointer to cdb)
    s.step("leaf-of-handler", f"bp `prog!prog.cpp:{LINE['leaf-return']}`", "g", "k")
    s.step("after-handler", f"bp `prog!prog.cpp:{LINE['guarded-after']}`", "g", "k", "?? seen", "?? code")
    s.step("globals", "?? Counter::made", "?? prog!world::origin.y", "dt prog!world::origin", "?? prog!world::title", "x prog!world::spare*", "?? prog!world::depth", "?? visits")
    # The third call, with 1 and 2 added already. (A coroutine's line is in several of its parts, and cdb takes no breakpoint on such a one.)
    s.step("coroutine", f"bp `prog!prog.cpp:{LINE['noted-return']}`", "g", "g", "g", "gu", "k 1", "?? limit", "?? i", "?? running.total", "dt running")
    s.step("blocks", "bc *", f"bp `prog!prog.cpp:{LINE['nested-inner']}`", "g", "k 2", "dv", "?? i")  # (`?? sum` is ambiguous to cdb, with one around the other)
    s.step("names", "x prog!leaf", "x prog!Counter::add", "x prog!main")
    s.step("to-the-end", "bc *", "g")
    return s


def judge(out, parts, backend):
    """What is wrong with a session."""
    wrong = []

    def expect(step, wanted):
        # A name is the start of the one shown: a template's may have its arguments, a handler's a suffix.
        got = frames(parts.get(step, ""))
        ok = len(got) >= len(wanted) and all(g[0].startswith(name) and g[1] in lines for g, (name, lines) in zip(got, wanted))
        if not ok:
            wrong.append(f"{step}: {got}, not {wanted}")

    at = lambda *names: tuple(LINE[n] for n in names)
    below = [("Counter::add", at("add-call")), ("twice", at("twice-call")), ("main", at("main-twice"))]
    expect("in-leaf", [("leaf", at("leaf-first")), *below])
    expect("step-if", [("leaf", at("leaf-if"))])
    expect("step-return", [("leaf", at("leaf-return"))])
    expect("step-out", below[:2])
    expect("step-over", [("Counter::add", at("add-return"))])
    handler = frames(parts.get("in-handler", ""))
    if not handler or handler[0][1] != LINE["handler-call"] or handler[-1] != ("main", LINE["main-guarded"]):
        wrong.append(f"in-handler: {handler}")
    called = frames(parts.get("leaf-of-handler", ""))
    if len(called) < 3 or called[0] != ("leaf", LINE["leaf-return"]) or called[1][1] != LINE["handler-call"] or called[-1] != ("main", LINE["main-guarded"]):
        wrong.append(f"leaf-of-handler: {called}")
    expect("after-handler", [("guarded", at("guarded-after")), ("main", at("main-guarded"))])
    expect("coroutine", [("sums", at("sums-add"))])
    expect("blocks", [("nested", at("nested-inner"))])
    if len(re.findall(r"^\s*i = ", parts.get("blocks", ""), re.M)) != 1:
        wrong.append("blocks: the `i` of the other loop is shown, or none")
    # (LLVM does not say where they are: at -O0 the address of the coroutine's frame is in memory.)
    for value in (r"int 0n7\b", r"int 0n3\b", r"\+0x000 total\s+: 0n3\b") if backend != "llvm" else ():
        if not re.search(value, parts.get("coroutine", "")):
            wrong.append(f"coroutine: a variable is not {value}")
    for name in ("leaf", "Counter::add", "main"):
        if f"prog!{name}" not in parts.get("names", ""):
            wrong.append(f"the debugger does not know {name}")
    for step, values in (("step-return", (r"x = 0n5\b", r"doubled = 0n10\b", r"int 0n11\b")), ("step-over", (r"int 0n10\b", r"int 0n5\b", r"\+0x000 total\s+: 0n10\b")),
                         ("in-handler", (r"\b0n200\b", r"int 0n0\b")), ("after-handler", (r"int 0n100\b", r"int 0n200\b")),
                         ("blocks", (r"int 0n10\b", r"\bsum = 0n20\b")),
                         ("globals", (r"int 0n3\b", r"int 0n22\b", r"\+0x000 x\s+: 0n11\b", r'"planet"', r"prog!world::spare\S* = 0n77\b", r"int 0n82\b", r"int 0n41\b"))):
        for value in values:
            if not re.search(value, parts.get(step, "")):
                wrong.append(f"{step}: a variable is not {value}")
    if MAIN_RESULT not in out:
        wrong.append("the program did not run to its end")
    return wrong


# Where Visual Studio stops, in the order the program gets there, and what each expression is there.
STOPS = (
    ("in-leaf", "leaf-return", {"x": "5", "doubled": "10", "doubled + 1": "11"}),
    ("in-handler", "handler-call", {"problem.code": "200", "seen": "0"}),
    ("after-handler", "guarded-after", {"seen": "100", "code": "200", "visits": "41", "Counter::made": "3", "world::origin.y": "22", "world::depth": "82",
                                        "world::title[0]": "'p'"}),   # (Of a string its automation gives only the address.)
    ("coroutine", "sums-yield", {"limit": "7", "i": "1", "running.total": "0"}),
    ("resumed", "sums-add", {"limit": "7", "i": "1", "running.total": "0"}),
    ("resumed-again", "sums-add", {"limit": "7", "i": "2", "running.total": "1"}),
    ("condition", "nested-first?i == 2", {"n": "3", "i": "2", "sum": "2"}),  # (Visual Studio reads some registers wrong for this)
    ("in-blocks", "nested-inner", {"n": "3", "i": "10", "sum": "20"}),
)


# And in the optimized program.
# The stop is in the function that is called: Visual Studio puts a breakpoint on a line of an inlined function at the start of
# the caller (with LLVM's object as well), or never stops at it (cl.exe's). And what it is asked for a value in an inlined
# function's frame it looks up in the caller, cl.exe's object or ours: those values are for cdb to read.
INLINED_STOPS = (
    ("in-stop", "stop-here", {"x": "5", "always": "7"}),
)
# (A view's text is the value; one of its elements is asked for by the expression the view has for them.)
VIEWED_STOPS = (
    ("in-lambda", "in-lambda", {"given": "41", "bonus": "5", "healed": "89", "this->health": "40", "health": "40"}),
    ("views", "views-seen", {"list": "Num=3", "named": "Num=2", "shared": "Safe=20", "names[0]": "none", "names[1]": "velocity", "((List<int,Sized<32> >::Element*)list.storage.data)[2]": "30"}),
)
INLINED_STACK = "stop < [Inline Frame] Holder::inner < [Inline Frame] outer < main < "


def visual_studio(folders, all_stops, out, stack=""):
    """What is wrong with what Visual Studio shows of each program; each call stack is to start with `stack`."""
    script = pathlib.Path(__file__).with_name("visual_studio.ps1")
    # (A line, and the condition to stop there after a "?".)
    stops = ";".join(f"{name}:{LINE[line.split('?')[0]]}{line[len(line.split('?')[0]):]}:{'|'.join(values)}" for name, line, values in all_stops)
    command = ["powershell", "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", str(script), "-Folders", ",".join(map(str, folders)), "-Stops", stops, "-Out", str(out)]
    said = ""
    try:
        done = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL, timeout=900)
        said = done.stdout.decode("utf-8", "replace")
    except subprocess.TimeoutExpired:
        said = "Visual Studio did not finish in 15 minutes"
    text = out.read_text(encoding="utf-8-sig") if out.exists() else ""
    rows = [line.split("\t") for line in text.splitlines()]
    if said.startswith("Visual Studio did not") and rows and rows[0][0] == "process":
        subprocess.run(["taskkill", "/T", "/F", "/PID", rows[0][1]], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    print(f"---- what Visual Studio showed\n{text}\n{said}\n----", flush=True)
    seen = {tuple(row[:3]): row[4] for row in rows if len(row) == 5}
    wrong = []
    for folder in folders:
        for name, _, values in all_stops:
            if folder.name == "llvm" and name in ("coroutine", "resumed", "resumed-again"):
                values = {}   # (see judge)
            if (folder.name, name, "stack") not in seen:
                wrong.append(f"{folder.name}: {name}: it does not stop there")
                continue
            if not seen[folder.name, name, "stack"].startswith(stack):
                wrong.append(f"{folder.name}: {name}: the call stack is {seen[folder.name, name, 'stack']}, not {stack}")
            wrong += [f"{folder.name}: {name}: {what} is {seen.get((folder.name, name, what))}, not {value}" for what, value in values.items()
                      if value not in (seen.get((folder.name, name, what)) or "").split()[-1:]]
    return wrong


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--ucc", required=True)
    parser.add_argument("--clang-cl", required=True)
    parser.add_argument("--work", required=True)
    parser.add_argument("--cdb", default=None)
    parser.add_argument("--visual-studio", action="store_true")
    args = parser.parse_args()
    args.ucc, args.clang_cl = os.path.abspath(args.ucc), os.path.abspath(args.clang_cl)
    cdb = args.cdb or find_cdb()
    if not cdb and not args.visual_studio:
        raise SystemExit("cdb.exe is not there: it comes with the Windows SDK's Debugging Tools")
    work = pathlib.Path(args.work).resolve()
    if work.exists():
        raise SystemExit(f"{work} exists")
    (pathlib.Path(args.ucc).parent / "ucc.cfg").write_text(f"real_compiler = {args.clang_cl}\nfrontend = 1\nfrontend_debug_info = 1\n", encoding="utf-8")
    failed = False
    for name, backend, linker, debug in BUILDS:
        make(args, work / name, backend, linker, debug)
        if not cdb:
            print(f"{name}: there is no cdb here, so only Visual Studio looks at it", flush=True)
            continue
        out, parts = session().run(cdb, work / name)
        wrong = judge(out, parts, backend)
        print(f"{name}: " + ("the session is as it should be" if not wrong else "\n  ".join(["not as it should be", *wrong])), flush=True)
        if wrong:
            failed = True
            print("---- what cdb said\n" + out + "\n----", flush=True)
    for name, backend, linker, debug in BUILDS:
        make(args, work / f"inlined-{name}", backend, linker, debug, INLINED, INLINED_RESULT)
        if not cdb:
            continue
        s = Session()
        s.step("inlined", f"bp `prog!prog.cpp:{LINE['stop-here']}`", "g", "k", "g", "k")
        s.step("in-inner", ".frame 1", "dv")
        s.step("in-outer", ".frame 2", "dv", "dt holder")
        s.step("in-main", ".frame 3", "dv")
        s.step("to-the-end", "bc *", "g")
        out, parts = s.run(cdb, work / f"inlined-{name}")
        got = [(function.split("::")[-1], line) for function, line in frames(parts.get("inlined", ""))]
        wanted = [("stop", LINE["stop-here"]), ("inner", LINE["inner-call"]), ("outer", LINE["outer-call"]), ("main", LINE["main-outer"])] * 2
        wrong = [] if got == wanted else [f"{got}, not {wanted}"]
        for step, value in (("in-inner", r"\bstep = 0n4\b"), ("in-outer", r"\ba = 0n2\b"), ("in-outer", r"\+0x000 kept\s+: 0n2\b"), ("in-main", r"\bi = 0n1\b"), ("in-main", r"\bresult = 0n14\b")) if backend != "llvm" else ():
            if not re.search(value, parts.get(step, "")):
                wrong.append(f"{step}: a variable is not {value}")
        if INLINED_RESULT not in out:
            wrong.append("the program did not run to its end")
        print(f"inlined-{name}: " + ("the session is as it should be" if not wrong else "\n  ".join(["not as it should be", *wrong])), flush=True)
        if wrong:
            failed = True
            print("---- what cdb said\n" + out + "\n----", flush=True)
    for name, backend, linker, debug in BUILDS:
        make(args, work / f"viewed-{name}", backend, linker, debug, VIEWED, VIEWED_RESULT)
        if not cdb:
            continue
        s = Session()
        s.step("in-lambda", f"bp `prog!prog.cpp:{LINE['in-lambda']}`", "g", "k 3", "dv", "?? this->health", "?? given")
        s.step("viewed", ".nvload views.natvis", f"bp `prog!prog.cpp:{LINE['views-seen']}`", "g", "dx list", "dx named", "dx shared", "dx names[1]", "g")
        out, parts = s.run(cdb, work / f"viewed-{name}")
        wrong = [f"nothing fits {wanted}" for wanted in (r"list\s*: Num=3\b", r"\[2\]\s*: 30\b", r"named\s*: Num=2\b", r"\[0\]\s*: none\b", r"\[1\]\s*: velocity\b",
                                                         r"shared\s*: Safe=20\b", r"names\[1\]\s*: velocity\b") if not re.search(wanted, parts.get("viewed", ""))]
        if backend != "llvm":
            stack = [function for function, _ in frames(parts.get("in-lambda", ""))]
            wrong += [] if [name.split("::", 1)[0] for name in stack] == ["Actor"] * 3 and "heal::<lambda_1>::operator()" in stack[0] else [f"the lambda's call stack is {stack}"]
            wrong += [f"in the lambda nothing fits {wanted}" for wanted in (r"int 0n40\b", r"int 0n41\b", r"\bgiven = 0n41\b", r"\bbonus = ", r"\bhealed = ")
                      if not re.search(wanted, parts.get("in-lambda", ""))]
        print(f"viewed-{name}: " + ("the views are as they should be" if not wrong else "\n  ".join(["not as it should be", *wrong])), flush=True)
        if wrong:
            failed = True
            print("---- what cdb said\n" + out + "\n----", flush=True)
    if args.visual_studio:
        wrong = visual_studio([work / name for name, *_ in BUILDS], STOPS, work / "visual-studio.txt")
        wrong += visual_studio([work / f"inlined-{name}" for name, backend, *_ in BUILDS if backend != "llvm"], INLINED_STOPS, work / "visual-studio-inlined.txt", INLINED_STACK)
        wrong += visual_studio([work / f"viewed-{name}" for name, *_ in BUILDS], VIEWED_STOPS, work / "visual-studio-viewed.txt")
        print("Visual Studio: " + ("everything is as it should be" if not wrong else "\n  ".join(["not as it should be", *wrong])), flush=True)
        failed = failed or bool(wrong)
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
