#!/usr/bin/env python3
"""jcc-build's workers (src/server/worker.h): one process of our compiler for many compiles.

Builds the same files with and without them, through the real driver and our backend, and compares
everything that is left: objects, dependency files, precompiled headers, the log, exit codes. Some files
have errors, one needs LLVM (the fake compiler), so workers end and are replaced on the way. A
stand-in for the compiler then dies and hangs in the middle of compiles (not on Windows).

    python worker_test.py --jcc-build jcc-build --shim jcc-shim --compiler jcc_fake_compiler
"""

import argparse
import json
import os
import re
import shutil
import stat
import subprocess
import sys
import tempfile
import time
from pathlib import Path

WINDOWS = os.name == "nt"
EXE = ".exe" if WINDOWS else ""
PREDEFINES = Path(__file__).resolve().parents[2] / "tests/conformance/sysroot/predefines_cxx.h"
COUNT = 130  # more than kWorkerMinCompiles
WITH_ERROR = (17, 90)
FOR_LLVM = 40

HEADER = """#pragma once
template <class T> struct Box { T v; T get() const { return v; } template <class U> U as() const { return static_cast<U>(v); } };
inline int counted() { static int n = 0; return ++n; }
struct Base { virtual ~Base() {} virtual int id() const { return 1; } };
"""


def unit(i):
    if i in WITH_ERROR:
        return "int broken() { return no_such_name; }\n"
    if i == FOR_LLVM:
        return 'int needs_llvm() { __asm__ volatile("vzeroall"); return 2; }\n'
    # (Sizes differ, so that a later compile finds what a larger one before it left, if it left anything.)
    body = "".join("double g%d_%d(double x) { return x * %d.5 + Box<int>{%d}.as<double>(); }\n" % (i, k, k, k) for k in range(i * 7 % 60))
    return ('#include "local%d.h"\nstruct D%d : Base { int id() const override { return LOCAL + counted(); } };\n'
            "const char* name%d() { return __FILE__; }\nBase* make%d() { return new D%d; }\n%s" % (i % 3, i, i, i, i, body))


def wait(condition, seconds):
    deadline = time.monotonic() + seconds
    while not (met := condition()) and time.monotonic() < deadline:
        time.sleep(0.02)
    return met


class Fixture:
    def __init__(self, args, root):
        self.args, self.root, self.failures = args, root, 0
        self.bin = root / "bin"
        self.bin.mkdir()
        self.shim = self.bin / ("jcc" + EXE)

    def check(self, ok, what):
        if not ok:
            self.failures += 1
            print("  FAILED: " + what, flush=True)

    def remove_shim(self):
        """(On Windows a virus scanner may hold a program for a moment after the last process of it has ended.)"""
        try:
            self.shim.unlink(missing_ok=True)
            return True
        except PermissionError:
            return False

    def configure(self, log, extra=()):
        (self.bin / "jcc.cfg").write_text("\n".join([
            "real_compiler = %s" % self.args.compiler, "clang = %s" % self.args.compiler, "frontend = 1",
            "frontend_log = %s" % log, *extra]) + "\n", encoding="utf-8")

    def build(self, name, compiles, *options, backend="ours"):
        """Runs `compiles`, a list of (source, object, response file lines, prerequisites, more outputs), in the folder src."""
        src = self.root / "src"
        actions = [{
            "Id": i, "Type": "Compile", "WorkingDirectory": str(src), "CommandPath": str(self.shim),
            "CommandArguments": '@"%s"' % rsp, "ResponseFileContents": rsp.read_text(encoding="utf-8").splitlines(),
            "CommandDescription": "Compile [x64]", "StatusDescription": source, "bShouldOutputStatusDescription": True, "bShouldOutputLog": True,
            "PrerequisiteActions": after, "ProducedItems": outputs} for i, (source, rsp, after, outputs) in enumerate(compiles)]
        path = self.root / (name + ".json")
        path.write_text(json.dumps({"Environment": {}, "Actions": actions}), encoding="utf-8")
        env = {k: v for k, v in os.environ.items() if not k.startswith("JCC_")}
        env.update(JCC_TEST_PREDEFINES=str(PREDEFINES), SOURCE_DATE_EPOCH="0")
        if backend:
            env.update(JCC_BACKEND=backend)
        report = self.root / (name + ".report.json")
        r = subprocess.run([str(self.args.jcc_build), "run", str(path), "--jobs", "4", "--report", str(report), *options],
                           env=env, capture_output=True, text=True, timeout=280)
        states = {a["status"]: a["state"] for a in json.loads(report.read_text(encoding="utf-8"))["action_list"]}
        return r, states


def real(t):
    src, out = t.root / "src", t.root / "out"
    src.mkdir()
    (src / "PCH.h").write_text(HEADER, encoding="utf-8")
    (src / "PCH.cpp").write_text('#include "PCH.h"\n', encoding="utf-8")
    for k in range(3):
        (src / ("local%d.h" % k)).write_text("#pragma once\n#define LOCAL %d\n" % (k + 10), encoding="utf-8")
    for i in range(COUNT):
        (src / ("unit%d.cpp" % i)).write_text(unit(i), encoding="utf-8")

    def compiles():
        rsp = t.root / "PCH.rsp"
        pch = out / "PCH.h"
        rsp.write_text('"PCH.cpp"\n/nologo /c /std:c++20\n/Yc"%s"\n/Fp"%s.pch"\n/Fo"%s.obj"\n/FI"%s"\n' % (pch, pch, pch, pch), encoding="utf-8")
        yield "PCH.cpp", rsp, [], ["%s.obj" % pch, "%s.pch" % pch]
        for i in range(COUNT):
            obj = out / ("unit%d.obj" % i)
            rsp = t.root / ("unit%d.rsp" % i)
            text = '"unit%d.cpp"\n/nologo /c /std:c++20\n/Fo"%s"\n/clang:-MD /clang:-MF"%s.d"\n' % (i, obj, obj)
            if i % 4:
                text += '/FI"%s"\n/Yu"%s"\n/Fp"%s.pch"\n' % (pch, pch, pch)
            else:
                text += '/FI"PCH.h"\n'
            rsp.write_text(text, encoding="utf-8")
            yield "unit%d.cpp" % i, rsp, [0], [str(obj)]

    results = {}
    for name, options in (("alone", ["--no-workers"]), ("workers", [])):
        if out.exists():
            shutil.rmtree(out)
        out.mkdir()
        (out / "PCH.h").write_text('#include "%s"\n' % (src / "PCH.h").as_posix(), encoding="utf-8")
        log = t.root / (name + ".log")
        t.configure(log)
        r, states = t.build(name, list(compiles()), *options)
        files = {p.name: p.read_bytes() for p in out.iterdir() if p.suffix in (".obj", ".d")}
        lines = sorted("\t".join(l.split("\t")[:1] + l.split("\t")[2:]) for l in log.read_text(encoding="utf-8").splitlines())
        results[name] = (r, states, files, lines, sorted(p.name for p in out.iterdir()))
    alone, workers = results["alone"], results["workers"]
    print("- %d files, %d of them with errors, one for LLVM" % (COUNT, len(WITH_ERROR)), flush=True)
    t.check(alone[1] == workers[1], "the same compiles succeed: %s" % sorted(set(alone[1].items()) ^ set(workers[1].items())))
    t.check(sum(s == "ok" for s in alone[1].values()) >= COUNT - 1, "and that is nearly all: %s\n%s" % (alone[1], alone[0].stdout[-2000:]))
    t.check(alone[4] == workers[4], "the same files are left: %s" % sorted(set(alone[4]) ^ set(workers[4])))
    differ = [n for n in alone[2] if alone[2][n] != workers[2].get(n)]
    t.check(not differ, "the same bytes in each: %s" % differ)
    t.check(sum(o[:2] == b"\x64\x86" for n, o in workers[2].items() if n.endswith(".obj")) >= COUNT - 3, "our backend made the objects: %s" % workers[3][:4])
    t.check(alone[3] == workers[3], "the same lines in the log: %s" % sorted(set(alone[3]) ^ set(workers[3])))
    t.check("compiles in" not in alone[0].stdout, "--no-workers uses none")
    m = re.search(r"jcc-build: (\d+) compiles in (\d+) processes that stayed for the next; (\d+) ran on their own after all", workers[0].stdout)
    t.check(m is not None, "it says what the workers did: %s" % workers[0].stdout[-600:])
    if m:
        bad = len(WITH_ERROR)
        t.check(int(m[1]) >= COUNT - bad - 1 and int(m[2]) <= 4 + bad + 1, "nearly all compiles, in few processes: %s" % m[0])
    r, _ = t.build("llvm", list(compiles()), backend="llvm")
    t.check("processes that stayed" not in r.stdout, "none with LLVM")
    t.configure(t.root / "auto.log", ["backend = auto"])
    r, _ = t.build("auto", list(compiles()), backend=None)
    t.check("processes that stayed" in r.stdout, "with `backend` in jcc.cfg too: %s" % r.stdout[-600:])
    r, _ = t.build("few", list(compiles())[:20])
    t.check("processes that stayed" not in r.stdout, "none in a small build")


def cut_short(t):
    """Kills jcc-build, then what it was told is its parent, while its workers compile."""
    print("- a build that is cut short", flush=True)
    src = t.root / "src"
    (src / "long.h").write_text("".join("double g%d(double x) { double y = x; for (int i = 0; i < %d; ++i) y = y * x + i; return y; }\n" % (i, i)
                                        for i in range(200000 if WINDOWS else 20000)), encoding="utf-8")
    actions = []
    for i in range(COUNT):
        (src / ("long%d.cpp" % i)).write_text('#include "long.h"\n', encoding="utf-8")
        rsp = t.root / ("long%d.rsp" % i)
        rsp.write_text('"long%d.cpp"\n/nologo /c /std:c++20\n/Fo"%s"\n' % (i, t.root / ("long%d.obj" % i)), encoding="utf-8")
        actions.append({"Id": i, "Type": "Compile", "WorkingDirectory": str(src), "CommandPath": str(t.shim), "CommandArguments": '@"%s"' % rsp,
                        "ResponseFileContents": rsp.read_text(encoding="utf-8").splitlines(), "PrerequisiteActions": [], "ProducedItems": []})
    path = t.root / "long.json"
    path.write_text(json.dumps({"Environment": {}, "Actions": actions}), encoding="utf-8")
    env = {k: v for k, v in os.environ.items() if not k.startswith("JCC_")}
    env.update(JCC_TEST_PREDEFINES=str(PREDEFINES), JCC_BACKEND="ours")

    def in_use():  # a program some process runs cannot be opened for writing
        try:
            with open(t.shim, "r+b"):
                return False
        except OSError:
            return True

    for who in ("jcc-build", "its parent"):
        t.check(not in_use(), "no worker before")
        parent = subprocess.Popen([sys.executable, "-c", "import time; time.sleep(600)"])
        build = subprocess.Popen([str(t.args.jcc_build), "run", str(path), "--jobs", "3", "--parent", str(parent.pid)],
                                 env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        t.check(wait(in_use, 60), "workers run")
        time.sleep(1)
        t.check(build.poll() is None and in_use(), "and are at work")
        killed = build if who == "jcc-build" else parent
        killed.kill()
        killed.wait()
        t.check(wait(lambda: build.poll() is not None, 10), "jcc-build ends with %s" % who)
        # (Windows ends them at once, in the middle of a compile of some seconds, whose object is then not written: that
        # tells an end from a worker that finishes, and not the time, as a busy machine may take seconds to take a
        # process down. Elsewhere a worker finishes the one it has: sanitizers make it many times slower.)
        objects = {(p.name, p.stat().st_mtime_ns) for p in t.root.glob("long*.obj")}
        t.check(wait(lambda: not in_use(), 60), "its workers end with %s" % who)
        later = {(p.name, p.stat().st_mtime_ns) for p in t.root.glob("long*.obj")} - objects
        t.check(not WINDOWS or not later, "in the middle of a compile: %s" % sorted(later))
        parent.kill()
        parent.wait()


FAKE = r'''#!%s
import os, struct, sys, time
REPLY = 0x3179707264637563
def words(rsp):
    return open(rsp).read().strip().split("|")
def compile(rsp, who):
    source, obj = words(rsp)[:2]
    open(obj, "w").write(who + " " + source)
if "--jcc-worker" in sys.argv:
    out, inp = sys.stdout.buffer, sys.stdin.buffer
    out.write(struct.pack("<QiIQ", REPLY, 2, 0, 0)); out.flush()
    while True:
        head = inp.read(16)
        if len(head) < 16: sys.exit(0)
        _, cwd, args = struct.unpack("<QII", head)
        os.chdir(inp.read(cwd).decode())
        rsp = inp.read(args).split(b"\0")[0].decode()[1:]
        i = int(words(rsp)[2])
        if i == 30: os.kill(os.getpid(), 9)
        if i == 31: out.write(b"partial output"); out.flush(); sys.exit(3)
        if i == 32: time.sleep(1000)
        if i == 33: out.write(struct.pack("<QiIQ", REPLY, 70, 0, 0)); out.flush(); continue
        compile(rsp, "worker")
        # (Output longer than a pipe holds, with what looks like the start of a reply in it.)
        out.write(b"said %%d\n" %% i + struct.pack("<Q", REPLY) + b"x" * (200000 if i == 50 else 0) + b"\nend %%d\n" %% i)
        out.write(struct.pack("<QiIQ", REPLY, 0, 0, 1000)); out.flush()
compile(sys.argv[1][1:], "alone")
'''


def stand_in(t):
    print("- workers that die, hang and decline", flush=True)
    t.shim.unlink()
    t.shim.write_text(FAKE % sys.executable, encoding="utf-8")
    t.shim.chmod(t.shim.stat().st_mode | stat.S_IXUSR)
    out = t.root / "fake"
    out.mkdir()
    compiles = []
    for i in range(COUNT):
        rsp = out / ("u%d.rsp" % i)
        rsp.write_text("u%d.cpp|%s/u%d.obj|%d\n" % (i, out, i, i), encoding="utf-8")
        compiles.append(("u%d.cpp" % i, rsp, [], ["%s/u%d.obj" % (out, i)]))
    r, states = t.build("fake", compiles)
    t.check(r.returncode == 0 and set(states.values()) == {"ok"}, "every compile succeeds: %s" % r.stdout[-600:])
    who = {i: (out / ("u%d.obj" % i)).read_text(encoding="utf-8") for i in range(COUNT)}
    for i in range(COUNT):
        want = "%s u%d.cpp" % ("alone" if 30 <= i <= 33 else "worker", i)
        t.check(who[i] == want, "u%d.cpp: %r, not %r" % (i, who[i], want))
        t.check(("said %d\n" % i in r.stdout and "end %d\n" % i in r.stdout) == (not 30 <= i <= 33), "the output of u%d.cpp" % i)
    t.check("partial output" not in r.stdout, "nothing a worker said before it died")
    t.check("; 4 ran on their own after all" in r.stdout, "it says so: %s" % r.stdout[-300:])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--jcc-build", required=True)
    ap.add_argument("--shim", required=True)
    ap.add_argument("--compiler", required=True)
    args = ap.parse_args()
    args.jcc_build, args.compiler = os.path.abspath(args.jcc_build), os.path.abspath(args.compiler)
    with tempfile.TemporaryDirectory(prefix="jcc worker ") as temp:
        # (Resolved: a short 8.3 name on Windows is in no directory listing, where our frontend finds files.)
        t = Fixture(args, Path(temp).resolve())
        shutil.copy2(args.shim, t.shim)
        real(t)
        cut_short(t)
        if not WINDOWS:
            stand_in(t)
        t.check(wait(t.remove_shim, 60), "nobody holds the compiler at the end")
        print("%d failure(s)" % t.failures)
        return 1 if t.failures else 0


if __name__ == "__main__":
    sys.exit(main())
