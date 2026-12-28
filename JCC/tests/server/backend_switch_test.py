#!/usr/bin/env python3
"""JCC_BACKEND: who makes the object from our frontend's module (src/server/cc_compile.h).

The shim compiles real C++ with our frontend and our backend. LLVM is the fake compiler, whose
"objects" say that they are LLVM's, so the test needs no LLVM and sees at once who made what.
On Linux x86-64 the object our backend makes is also loaded and run (jcc-objrun).

    python backend_switch_test.py --shim jcc-shim --compiler jcc_fake_compiler --objrun jcc-objrun
"""

import argparse
import json
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

WINDOWS = os.name == "nt"
EXE = ".exe" if WINDOWS else ""
REPO = Path(__file__).resolve().parents[2]
PREDEFINES = REPO / "tests/conformance/sysroot/predefines_cxx.h"
FAILURE = 125  # the shim's own

GOOD = '''#include "twice.h"
extern "C" int printf(const char*, ...);
int main() { Twice<int> t{21}; printf("answer %d\\n", t.get()); return t.get() - 42; }
'''
HEADER = "#pragma once\ntemplate <class T> struct Twice { T v; T get() { return v * 2; } };\n"
# (Inline assembly with text in it: our backend has no assembler, so it stays refused.)
UNUSED_AUTO = """
struct A { template<class T> static void* make() { return new T(); } };
struct Lite { virtual void clear() = 0; };
template<class T> struct Handler { static auto get() { return A::make<T>; } static int size() { return 4; } };
int main() { return Handler<Lite>::size() - 4; }
"""
REFUSED = '''int fine() { return 1; }
int needs_llvm() { __asm__ volatile("vzeroall"); return 2; }
'''


# (cl.exe returns this in a register of 256 bits whatever /arch says, so the frontend gives the function AVX, and our backend
# has no such register. One that only takes it is passed it in memory without AVX.)
WIDE = '''typedef float Wide __attribute__((vector_size(32)));
Wide half(Wide x) { return x; }
'''
WIDE_TAKEN = '''typedef float Wide __attribute__((vector_size(32)));
float first(Wide x) { return x[0]; }
'''


class Test:
    def __init__(self, args, root):
        self.args, self.root, self.failures, self.checks = args, root, 0, 0
        self.bin = root / "bin"
        self.bin.mkdir()
        self.shim = self.bin / ("clang-cl" + EXE)
        shutil.copy2(args.shim, self.shim)
        self.log = root / "frontend.log"
        self.configure()

    def configure(self, *settings):
        (self.bin / "jcc.cfg").write_text("\n".join([
            "real_compiler = %s" % self.args.compiler, "clang = %s" % self.args.compiler, "frontend = 1",
            "frontend_log = %s" % self.log, *settings]) + "\n", encoding="utf-8")

    def check(self, ok, what):
        self.checks += 1
        if not ok:
            self.failures += 1
            print("  FAILED: " + what, flush=True)

    def compile(self, folder, source, *flags, backend=None, **env):
        """(exit code, stderr, the object or None, the log's lines as lists of fields)"""
        work = self.root / folder
        work.mkdir(exist_ok=True)
        (work / "twice.h").write_text(HEADER, encoding="utf-8")
        (work / "unit.cpp").write_text(source, encoding="utf-8")
        if self.log.exists():
            self.log.unlink()
        e = {k: v for k, v in os.environ.items() if not k.startswith(("JCC_", "UCC_"))}
        e.update(JCC_TEST_PREDEFINES=str(PREDEFINES))
        if backend is not None:
            e["JCC_BACKEND"] = backend
        # (The fake compiler lists the predefined macros of a file, which /D has to be added to.)
        defined = "".join("#define %s\n" % f[2:].replace("=", " ") for f in flags if f.startswith("/D"))
        if defined:
            e["JCC_TEST_PREDEFINES"] = str(work / "predefines.h")
            (work / "predefines.h").write_text(PREDEFINES.read_text(encoding="utf-8") + defined, encoding="utf-8")
        e.update(env)
        flags = list(flags) or ["/Ox"]
        r = subprocess.run([str(self.shim), *(f for f in flags if f.startswith("--")), "/nologo", "/c", "/std:c++20", "unit.cpp", "/Founit.obj",
                            *(f for f in flags if not f.startswith("--"))], cwd=str(work), env=e, capture_output=True, timeout=120)
        obj = work / "unit.obj"
        lines = self.log.read_text(encoding="utf-8").splitlines() if self.log.exists() else []
        self.stdout = r.stdout.decode(errors="replace")
        return r.returncode, r.stderr.decode(errors="replace"), obj.read_bytes() if obj.exists() else None, [l.split("\t") for l in lines]

    def run(self):
        ours = lambda o: o is not None and o[:2] == b"\x64\x86"
        llvm = lambda o: o is not None and o.startswith(b"LLVM's object")

        print("- off by default", flush=True)
        for value in (None, "", "0", "llvm"):
            code, err, obj, log = self.compile("off", GOOD, backend=value)
            self.check(code == 0 and llvm(obj), "JCC_BACKEND %r: LLVM makes the object: %d %s" % (value, code, err))
            self.check([l[0] for l in log] == ["ours"] and log[0][3] == "", "JCC_BACKEND %r: the log line is as ever: %s" % (value, log))

        print("- ours", flush=True)
        code, err, first, log = self.compile("ours", GOOD, "/Ox", "/clang:-MD", "/clang:-MFunit.d", backend="ours")
        self.check(code == 0 and ours(first), "our backend makes the object: %d %s" % (code, err))
        self.check(first is not None and first[4:8] == bytes(4), "the object has no time stamp")
        self.check(len(log) == 1 and log[0][0] == "ours" and log[0][2:] == ["unit.cpp", "backend: ours"], "the log says so: %s" % log)
        left = sorted(p.name for p in (self.root / "ours").iterdir())
        self.check(left == ["twice.h", "unit.cpp", "unit.d", "unit.obj"], "nothing else is left beside it: %s" % left)
        depfile = (self.root / "ours" / "unit.d").read_text(encoding="utf-8")
        self.check("unit.cpp" in depfile and "twice.h" in depfile, "the dependency file lists what was read: %s" % depfile)
        (self.root / "ours" / "unit.d").unlink()
        code, err, obj, log = self.compile("ours", GOOD, "/O2", "-clang:-MD", "-clang:-MTunit.obj", "-clang:-MFunit.d", backend="ours")
        written = (self.root / "ours" / "unit.d").read_text(encoding="utf-8") if (self.root / "ours" / "unit.d").exists() else ""
        self.check(code == 0 and written == depfile, "the same dependency file with clang's flags written with a dash: %d %s %s" % (code, err, written))
        code, err, obj, log = self.compile("ours", GOOD, "/O2", "/showIncludes", backend="ours")
        notes = self.stdout.splitlines()
        self.check(code == 0 and ours(obj) and len(notes) == 1 and notes[0].startswith("Note: including file: ") and notes[0].endswith("twice.h"),
                   "/showIncludes lists what was included: %d %s %s" % (code, err, notes))
        code, _, again, _ = self.compile("ours", GOOD, "/Od", backend="ours")
        self.check(code == 0 and again == first, "the same bytes again, whatever /O says")
        if sys.platform.startswith("linux") and os.uname().machine == "x86_64":
            r = subprocess.run([self.args.objrun, str(self.root / "ours" / "unit.obj")], capture_output=True, text=True, timeout=60)
            self.check((r.returncode, r.stdout) == (0, "answer 42\n"), "the program runs: %d %r %r" % (r.returncode, r.stdout, r.stderr))

        print("- /Gy and /Gw", flush=True)
        sections = lambda o: int.from_bytes(o[2:4], "little") if ours(o) else 0
        for flags, more, what in ((["/Ox", "/Gy", "/Gw"], True, "a section for each function and variable"), (["/O2"], True, "/O2 has /Gy in it"),
                                  (["/O2", "/Gy-"], False, "/Gy- takes it away")):
            code, err, obj, _ = self.compile("sections", GOOD, *flags, backend="ours")
            self.check(code == 0 and (sections(obj) > sections(first)) == more, "%s: %d sections, %d without: %s" % (what, sections(obj), sections(first), err))
            if sys.platform.startswith("linux") and os.uname().machine == "x86_64":
                r = subprocess.run([self.args.objrun, str(self.root / "sections" / "unit.obj")], capture_output=True, text=True, timeout=60)
                self.check((r.returncode, r.stdout) == (0, "answer 42\n"), "%s: which does the same: %d %r %r" % (what, r.returncode, r.stdout, r.stderr))

        print("- the optimizer", flush=True)
        code, err, smaller, log = self.compile("optimized", GOOD, backend="ours", JCC_BACKEND_OPT="1")
        self.check(code == 0 and ours(smaller) and smaller != first and log[0][3] == "backend: ours", "JCC_BACKEND_OPT=1: other code: %d %s %s" % (code, err, log))
        if sys.platform.startswith("linux") and os.uname().machine == "x86_64":
            r = subprocess.run([self.args.objrun, str(self.root / "optimized" / "unit.obj")], capture_output=True, text=True, timeout=60)
            self.check((r.returncode, r.stdout) == (0, "answer 42\n"), "which does the same: %d %r %r" % (r.returncode, r.stdout, r.stderr))
        for flags, setting, same, what in ((["/O2", "/Od"], "1", True, "not with /Od"), (["/Od", "/O2"], "1", False, "but when /O2 comes after it"),
                                           ([], "0", True, "not when it is 0"), ([], "--opt-limit=1 --opt-check", False, "with flags of its own")):
            code, err, obj, _ = self.compile("optimized", GOOD, *flags, backend="ours", JCC_BACKEND_OPT=setting)
            self.check(code == 0 and ours(obj) and (obj == first) == same, "%s: %d %s" % (what, code, err))
        code, err, obj, _ = self.compile("typo", GOOD, backend="ours", JCC_BACKEND_OPT="yes")
        self.check(code == FAILURE and obj is None and "JCC_BACKEND_OPT" in err, "a value that means nothing is an error: %d %r" % (code, err))

        print("- /arch", flush=True)
        for name, source, flags, want in (("wide", WIDE, ["/O2"], llvm), ("wide", WIDE, ["/arch:AVX2"], llvm), ("taken", WIDE_TAKEN, ["/O2"], ours),
                                          ("taken", WIDE_TAKEN, ["/arch:SSE4.2"], ours), ("taken", WIDE_TAKEN, ["/arch:AVX"], llvm), ("taken", WIDE_TAKEN, ["-mavx2"], llvm)):
            code, err, obj, log = self.compile(name, source, *flags, backend="ours")
            self.check(code == 0 and want(obj), "%s %s: %d %s %s" % (name, flags, code, err, log))

        print("- auto", flush=True)
        shipping = GOOD.replace("int main", "#ifndef UE_BUILD_SHIPPING\n#define UE_BUILD_SHIPPING 0\n#endif\nint main")
        _, _, optimized, _ = self.compile("auto", shipping, backend="ours", JCC_BACKEND_OPT="1")
        _, _, plain, _ = self.compile("auto", shipping, "/Od", backend="ours")
        for config, env in ((None, "auto"), ("backend = auto", None)):
            self.configure(*([config] if config else []))
            for flags, want, what in (([], optimized, "optimized"), (["/DUE_BUILD_DEVELOPMENT=1"], optimized, "Development"), (["/Od", "/DUE_BUILD_DEBUG=1"], plain, "Debug"),
                                      (["/DUE_BUILD_SHIPPING=0"], optimized, "a macro that is 0")):
                code, err, obj, log = self.compile("auto", shipping, *flags, backend=env)
                self.check(code == 0 and obj == want and log[0][3] == "backend: ours", "%s: ours: %d %s %s" % (what, code, err, log))
            for flags in (["/DUE_BUILD_SHIPPING=1"], ["/DUE_BUILD_TEST=1"]):
                code, err, obj, log = self.compile("auto", shipping, *flags, backend=env)
                self.check(code == 0 and llvm(obj) and log[0][3] == "backend: LLVM: a Shipping or Test build", "%s: LLVM: %d %s %s" % (flags, code, err, log))
                self.compile("auto", shipping, "--jcc-stage=ir", *flags, backend=env)
                code, err, obj, log = self.compile("auto", shipping, "--jcc-stage=llvm", *flags, backend=env)
                self.check(code == 0 and llvm(obj) and log[0][3] == "backend: LLVM: a Shipping or Test build", "%s, split: LLVM: %d %s %s" % (flags, code, err, log))
            self.compile("auto", shipping, "--jcc-stage=ir", backend=env)
            code, err, obj, log = self.compile("auto", shipping, "--jcc-stage=llvm", backend=env)
            self.check(code == 0 and obj == optimized and log[0][3] == "backend: ours", "split: ours: %d %s %s" % (code, err, log))
        # The macro comes from the precompiled header, as Unreal's does.
        header = '#define UE_BUILD_SHIPPING 1\n#include "twice.h"\n'
        (self.root / "autopch").mkdir()
        (self.root / "autopch" / "all.h").write_text(header, encoding="utf-8")
        code, err, obj, log = self.compile("autopch", '#include "all.h"\n', "/Ycall.h", "/Fpall.h.pch")
        self.check(code == 0 and llvm(obj), "a Shipping build's precompiled header: LLVM: %d %s %s" % (code, err, log))
        code, err, obj, log = self.compile("autopch", GOOD, "/FIall.h", "/Yuall.h", "/Fpall.h.pch")
        self.check(code == 0 and llvm(obj) and log[0][3] == "backend: LLVM: a Shipping or Test build", "and what uses it: %d %s %s" % (code, err, log))

        print("- a precompiled header away from its .pch, as Visual Studio's projects have it", flush=True)
        work = self.root / "vs"
        (work / "obj").mkdir(parents=True)
        (work / "pch.h").write_text("#pragma once\ninline int from_header() { return 40; }\n", encoding="utf-8")
        maker = '#include "pch.h"\nint code_after_the_header() { return 2; }\n'
        code, err, obj, log = self.compile("vs", maker, "/Ycpch.h", "/Fpobj/vs.pch", "/Fo./", backend="ours", JCC_VERBOSE="1")
        self.check(code == 0 and ours(obj) and b"code_after_the_header" in obj, "the source's own code is in its object: %d %s %s" % (code, err, log))
        # (No compile of a build with a sanitizer that keeps its own memory at the image's addresses writes one.)
        images = "the image's addresses are taken" not in err
        self.check((work / "obj" / "vs.pch.img").exists() == images, "an image is beside the .pch: %s" % err)
        user = "int main() { return from_header() - 40; }\n"
        for what, source, flags, image in (
                ("a forced include", user, ["/FIpch.h"], True), ("an include that comes first", '// a comment\n/* and\nanother */ #include "pch.h"\n' + user, [], True),
                ("an include that does not come first", '#include "twice.h"\n#include "pch.h"\n' + user, [], False)):
            code, err, obj, log = self.compile("vs", source, "/Yupch.h", "/Fpobj/vs.pch", *flags, backend="ours", JCC_VERBOSE="1")
            self.check(code == 0 and ours(obj), "%s: ours: %d %s %s" % (what, code, err, log))
            self.check(("parse from the image" in err) == (image and images), "%s: %s the image: %s" % (what, "from" if image else "without", err))
        code, err, obj, log = self.compile("vs", user, "/Yupch.h", "/Fpobj/vs.pch", backend="ours")
        self.check(log and log[0][0] == "clang-cl", "a source without the header is an error, and clang-cl's to report: %s" % log)

        print("- a warning", flush=True)
        warned = "[[deprecated]] int old(); int old() { return 0; }\nint main() { return old(); }\n"
        for flags, prints in ((["/W3"], True), (["/WX", "/WX-"], True), (["/wd4996"], False), (["/w"], False)):
            code, err, obj, log = self.compile("warned", warned, *flags, backend="ours")
            self.check(code == 0 and ours(obj), "%s: a warning alone leaves the compile ours: %d %s %s" % (flags, code, err, log))
            self.check(("unit.cpp(2): warning: " in err) == prints and err.count("warning") == prints, "%s: the warning is given once, or not at all: %s" % (flags, err))
        for flags, source in ((["/WX"], warned), (["-Werror=deprecated-declarations"], warned),
                              (["/W3"], '#pragma clang diagnostic error "-Wdeprecated-declarations"\n' + warned)):
            code, err, obj, log = self.compile("warned", source, *flags, backend="ours")
            self.check(log and log[0][0] == "clang-cl", "%s: one that is an error is clang-cl's to report: %s" % (flags, log))

        for env in ("llvm", "0"):
            code, err, obj, log = self.compile("auto", shipping, backend=env)
            self.check(code == 0 and llvm(obj), "JCC_BACKEND=%s wins over jcc.cfg: %d %s" % (env, code, err))
        code, err, obj, log = self.compile("auto", shipping, JCC_BACKEND_OPT="0")
        self.check(code == 0 and obj == plain, "JCC_BACKEND_OPT=0: not optimized: %d %s" % (code, err))
        # The names from before the rename: UCC_ variables, and ucc.cfg where there is no jcc.cfg.
        code, err, obj, log = self.compile("auto", shipping, UCC_BACKEND="llvm")
        self.check(code == 0 and llvm(obj), "UCC_BACKEND=llvm: %d %s" % (code, err))
        code, err, obj, log = self.compile("auto", shipping, UCC_BACKEND="llvm", JCC_BACKEND="auto")
        self.check(code == 0 and obj == optimized, "JCC_BACKEND wins over UCC_BACKEND: %d %s" % (code, err))
        os.replace(self.bin / "jcc.cfg", self.bin / "ucc.cfg")
        code, err, obj, log = self.compile("auto", shipping)
        self.check(code == 0 and obj == optimized, "ucc.cfg: %d %s" % (code, err))
        self.configure("backend = llvm")
        code, err, obj, log = self.compile("auto", shipping)
        self.check(code == 0 and llvm(obj), "jcc.cfg wins over ucc.cfg: %d %s" % (code, err))
        (self.bin / "ucc.cfg").unlink()
        self.configure("backend = our")
        code, err, obj, _ = self.compile("typo", GOOD)
        self.check(code == FAILURE and obj is None and "jcc.cfg" in err, "a value in jcc.cfg that means nothing is an error: %d %r" % (code, err))
        self.configure()

        print("- a module our backend does not compile", flush=True)
        _, _, plain, _ = self.compile("refused", REFUSED)
        code, err, obj, log = self.compile("refused", REFUSED, backend="ours")
        self.check(code == 0 and llvm(obj) and obj == plain, "LLVM makes the same object as with the switch off: %d %s" % (code, err))
        self.check(err == "", "quietly: %r" % err)
        self.check(len(log) == 1 and log[0][0] == "ours" and log[0][3].startswith("backend: LLVM: not generated: ") and "needs_llvm" in log[0][4],
                   "the log says why, and in which function: %s" % log)
        self.check(not (self.root / "refused" / "unit.obj.jcc.ll").exists(), "the module given to LLVM is deleted")
        (self.root / "refused" / "unit.obj").unlink()
        code, err, obj, log = self.compile("refused", REFUSED, backend="ours-only")
        self.check(code == 1 and obj is None, "ours-only: it is an error: %d" % code)
        self.check("unit.cpp" in err and "not generated" in err and "needs_llvm" in err, "which says why: %r" % err)
        self.check(len(log) == 1 and log[0][0] == "error" and log[0][3].startswith("backend: not generated: "), "in the log too: %s" % log)
        code, err, obj, log = self.compile("only", GOOD, backend="ours-only")
        self.check(code == 0 and obj == first and log[0][3] == "backend: ours", "ours-only compiles what ours does: %d %s %s" % (code, err, log))

        print("- a value that means nothing", flush=True)
        code, err, obj, _ = self.compile("typo", GOOD, backend="our")
        self.check(code == FAILURE and obj is None and "JCC_BACKEND" in err, "is an error: %d %r" % (code, err))

        print("- a split compile", flush=True)
        for source, what in ((GOOD, ours), (REFUSED, llvm)):
            work = self.root / "split"
            shutil.rmtree(work, ignore_errors=True)
            code, err, obj, log = self.compile("split", source, "--jcc-stage=ir", backend="ours")
            self.check(code == 0 and obj is None and (work / "unit.obj.jcc.ll").exists(), "the first half writes the module: %d %s" % (code, err))
            self.check(len(log) == 1 and log[0][3] == "", "and its log line names no backend: %s" % log)
            code, err, obj, log = self.compile("split", source, "--jcc-stage=llvm", backend="ours")
            self.check(code == 0 and what(obj), "the second half makes the object: %d %s" % (code, err))
            self.check(source != GOOD or obj == first, "the same as a compile that is not split")
            self.check(len(log) == 1 and log[0][3].startswith("backend: "), "and the log says who: %s" % log)
            self.check(not (work / "unit.obj.jcc.ll").exists() and not (work / "unit.obj.jcc.share").exists(), "the first half's files are deleted")

        print("- a precompiled header", flush=True)
        code, err, obj, log = self.compile("pch", '#include "twice.h"\n', "/Yctwice.h", "/Fptwice.h.pch", backend="ours")
        self.check(code == 0 and ours(obj) and (self.root / "pch" / "twice.h.pch").exists(), "its object is ours: %d %s" % (code, err))
        code, err, obj, log = self.compile("pch", GOOD, "/FItwice.h", "/Yutwice.h", "/Fptwice.h.pch", backend="ours")
        self.check(code == 0 and ours(obj) and log[0][3] == "backend: ours", "so is that of a compile that uses it: %d %s %s" % (code, err, log))

        print("- debug info", flush=True)
        self.configure("frontend_debug_info = 1")
        code, err, obj, log = self.compile("debug", GOOD, "/Z7", backend="ours")
        self.check(code == 0 and ours(obj) and log[0][3] == "backend: ours", "the object is ours: %d %s %s" % (code, err, log))
        self.check(obj is not None and b".debug$S" in obj and b"unit.cpp\0" in obj, "and names the source file")
        # (Debug information asks what each member function returns, which is no use of what the function calls.)
        code, err, obj, log = self.compile("debug", UNUSED_AUTO, "/Z7", backend="ours")
        self.check(code == 0 and ours(obj) and log[0][3] == "backend: ours", "a function that nothing calls is not checked for it: %d %s %s" % (code, err, log))
        _, _, plain, _ = self.compile("debug", REFUSED, "/Z7", JCC_KEEP_IR="1")
        module = (self.root / "debug" / "unit.obj.jcc.ll").read_bytes()
        (self.root / "debug" / "unit.obj.jcc.ll").unlink()
        self.compile("debug", REFUSED, "/Z7", backend="ours", JCC_KEEP_IR="1")
        self.check((self.root / "debug" / "unit.obj.jcc.ll").read_bytes() == module and b"!DICompileUnit" in module, "LLVM gets the module with it")
        self.configure()

        print("- the phase record", flush=True)
        self.compile("profile", GOOD, backend="ours", JCC_PROFILE="1")
        self.compile("profile", REFUSED, backend="ours", JCC_PROFILE="1")
        self.compile("profile", GOOD, JCC_PROFILE="1")
        records = [json.loads(l) for l in (self.root / "profile" / "unit.obj.jcc.prof").read_text(encoding="utf-8").splitlines()]
        records = [r for r in records if r["stage"] == "whole"]
        self.check([r.get("backend") for r in records] == ["ours", "llvm", None], "says who made the object: %s" % records)
        self.check(records[0]["backend_us"] > 0 and records[0]["llvm_us"] == 0 and records[0]["object_bytes"] == len(first), "with our backend's time: %s" % records[0])


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    for name in ("shim", "compiler", "objrun"):
        parser.add_argument("--" + name, required=True, type=lambda p: str(Path(p).resolve()))
    args = parser.parse_args()
    root = Path(tempfile.mkdtemp(prefix="jcc-backend-switch-")).resolve()
    test = Test(args, root)
    try:
        test.run()
    finally:
        shutil.rmtree(root, ignore_errors=True)
    print("%d/%d checks passed" % (test.checks - test.failures, test.checks))
    return 1 if test.failures else 0


if __name__ == "__main__":
    sys.exit(main())
