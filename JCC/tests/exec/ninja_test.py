#!/usr/bin/env python3
"""Tests of jcc-ninja, which runs a build.ninja with our scheduler (docs/ninja.md).

The commands of the build files here are runs of one small Python script, which notes that it ran and writes
the hash of what it read. Where Ninja is installed, random build files and random edits are run by both, which
have to run the same commands and leave the same files; where CMake is, it builds a small project with jcc-ninja
as its CMAKE_MAKE_PROGRAM.

Works on Windows and Linux. Run through build.py test, or directly:
  python ninja_test.py --jcc-ninja path/to/jcc-ninja
"""

import argparse
import os
import random
import shutil
import subprocess
import sys
import tempfile
import time
import unittest
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

JCC_NINJA = None
NINJA = shutil.which("ninja")
CMAKE = shutil.which("cmake")
WINDOWS = os.name == "nt"

# argv: outputs, then "--in" and inputs, with options between: --keep leaves an output alone that would not change,
# --dep FILE writes a depfile and --show prints /showIncludes lines, both naming the files that the first input
# includes ("include x" lines).
TOOL = r'''
import hashlib, os, sys, time
args = sys.argv[1:]
outs, ins, keep, dep, show, fail, say = [], [], False, None, False, False, None
to = outs
while args:
    a = args.pop(0)
    if a == "--in": to = ins
    elif a == "--keep": keep = True
    elif a == "--dep": dep = args.pop(0)
    elif a == "--show": show = True
    elif a == "--fail": fail = True
    elif a == "--say": say = args.pop(0)
    else: to.append(a)
# (One at a time: on Windows, two processes that append to one file at once can write over each other.)
for _ in range(20000):
    try:
        os.close(os.open("ran.lock", os.O_CREAT | os.O_EXCL))
        break
    except OSError:  # there, or on Windows still being deleted
        time.sleep(0.001)
else: sys.exit("ran.lock is never free")
with open("ran.txt", "a") as f:
    f.write(outs[0] + "\n")
while True:
    try:
        os.remove("ran.lock")
        break
    except PermissionError:  # on Windows, while another process looks at it
        time.sleep(0.001)
h = hashlib.sha1()
included = []
def read(name):
    with open(name) as f:
        text = f.read()
    h.update(text.encode())
    return text
for i, name in enumerate(ins):
    if name.startswith("@"):
        for inner in read(name[1:]).split():
            read(inner)
        continue
    text = read(name)
    if dep or show:
        included += [l.split()[1] for l in text.splitlines() if l.startswith("include ")]
for name in included:
    read(name)
if show:
    print("main.cpp")
    for name in included:
        print("Note: including file:   " + os.path.abspath(name))
    print("a warning")
if say: print(say)
if dep:
    with open(dep, "w") as f:
        f.write(outs[0] + ": " + " \\\n  ".join(ins + included) + "\n" + "".join("\n" + n + ":\n" for n in included))
for name in outs:
    text = h.hexdigest() + "\n"
    if fail: text = "partial"
    if keep and os.path.exists(name) and open(name).read() == text: continue
    with open(name, "w") as f: f.write(text)
if fail:
    print("error: it failed")
    sys.exit(3)
'''


class Build:
    """A directory with a build file, and what running it did."""

    def __init__(self, program=None):
        self.dir = Path(tempfile.mkdtemp(prefix="jcc_ninja_"))
        self.program = program or JCC_NINJA
        self.write("tool.py", TOOL)

    def __enter__(self):
        return self

    def __exit__(self, *_):
        shutil.rmtree(self.dir, ignore_errors=True)

    def write(self, name, text):
        path = self.dir / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, newline="\n")

    def read(self, name):
        return (self.dir / name).read_text()

    def exists(self, name):
        return (self.dir / name).exists()

    def ninja(self, text):
        self.write("build.ninja", "python = %s\n%s" % (sys.executable.replace("\\", "/"), text))

    def run(self, *args):
        """Runs the build. Returns the exit code, the outputs of the commands that ran, and what it printed."""
        ran = self.dir / "ran.txt"
        ran.unlink(missing_ok=True)
        p = subprocess.run([self.program, *args], cwd=self.dir, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=120)
        names = ran.read_text().split() if ran.exists() else []
        return p.returncode, names, p.stdout.decode("utf-8", "replace").replace("\r\n", "\n")


RULES = """
rule make
  command = $python tool.py $out $opt --in $in
  description = MAKE $out
rule keep
  command = $python tool.py $out --keep $opt --in $in
  restat = 1
rule cc
  command = $python tool.py $out --dep $out.d $opt --in $in
  depfile = $out.d
  deps = gcc
rule msvc
  command = $python tool.py $out --show $opt --in $in
  deps = msvc
rule custom
  command = $python tool.py $out --keep --dep $out.d --in $in
  depfile = $out.d
  restat = 1
rule list
  command = $python tool.py $out --in @$out.rsp
  rspfile = $out.rsp
  rspfile_content = $in_newline
"""


def tick():
    """Lets the clock move on, so that a file written next is newer than those there are."""
    time.sleep(0.02)


class NinjaTest(unittest.TestCase):
    def check(self, build, expected, *args, code=0):
        got = build.run(*args)
        self.assertEqual(got[0], code, got[2])
        self.assertEqual(sorted(got[1]), sorted(expected), got[2])
        tick()
        return got[2]

    def test_builds_what_changed(self):
        with Build() as b:
            b.ninja(RULES + "build a: make x\nbuild b: make a\nbuild c: make y\ndefault b c\n")
            b.write("x", "1")
            b.write("y", "1")
            text = self.check(b, ["a", "b", "c"], "-j1")
            self.assertIn("[1/3] MAKE a\n", text)
            self.assertIn("no work to do", self.check(b, []))
            b.write("x", "2")
            self.check(b, ["a", "b"])
            (b.dir / "c").unlink()
            self.check(b, ["c"])
            b.ninja(RULES + "build a: make x\nbuild b: make a\nbuild c: make y\n  opt = --say hello\ndefault b c\n")
            self.assertIn("hello", self.check(b, ["c"]))  # another command
            self.check(b, [])

    def test_unchanged_outputs_stop_the_build(self):
        with Build() as b:
            b.ninja(RULES + "build h: keep x\nbuild p: phony h\nbuild o: make y | p\nbuild e: make o\n")
            b.write("x", "1")
            b.write("y", "1")
            self.check(b, ["h", "o", "e"])
            b.write("x", "1")
            text = self.check(b, ["h"])
            self.assertIn("[1/3]", text)
            self.check(b, [])  # h is older than x and good
            b.write("x", "2")
            self.check(b, ["h", "o", "e"])

    def test_order_only_inputs(self):
        with Build() as b:
            b.ninja(RULES + "build h: make x\nbuild p: phony || h\nbuild o: make y || p\nbuild e: make o\n")
            b.write("x", "1")
            b.write("y", "1")
            self.assertEqual(b.run("-j4")[1], ["h", "o", "e"])
            tick()
            b.write("x", "2")
            self.check(b, ["h"])
            b.write("x", "3")
            b.write("y", "3")
            self.assertEqual(b.run("-j4")[1], ["h", "o", "e"])  # in this order

    def headers(self, rule):
        with Build() as b:
            b.ninja(RULES + "build inc/made.h: make x\nbuild all_h: phony inc/made.h\nbuild o: %s a.cpp || all_h\nbuild o2: %s b.cpp\n" % (rule, rule))
            b.write("x", "1")
            b.write("own.h", "1")
            b.write("a.cpp", "include own.h\ninclude inc/made.h\n")
            b.write("b.cpp", "include own.h\n")
            text = self.check(b, ["inc/made.h", "o", "o2"])
            self.assertNotIn("including file", text)
            self.assertNotIn("main.cpp", text)
            self.assertEqual(text.count("a warning"), 2 if rule == "msvc" else 0)
            self.assertFalse(b.exists("o.d"))
            self.check(b, [])
            b.write("own.h", "2")
            self.check(b, ["o", "o2"])
            b.write("x", "2")  # known only from the compiler's list, by its full path for msvc
            self.check(b, ["inc/made.h", "o"])
            b.write("b.cpp", "")
            self.check(b, ["o2"])
            b.write("own.h", "3")
            self.check(b, ["o"])
            (b.dir / "own.h").unlink()
            b.write("a.cpp", "include inc/made.h\n")
            self.check(b, ["o"])
            deps = b.run("-t", "deps", "o")[2]
            self.assertIn("inc/made.h", deps)
            self.assertNotIn("own.h", deps)
            b.write("o", "something else wrote this")
            self.check(b, ["o"])

    def test_headers_from_a_depfile(self):
        self.headers("cc")

    def test_headers_from_show_includes(self):
        self.headers("msvc")

    def test_depfile_that_stays(self):
        with Build() as b:
            b.ninja(RULES + "build o: custom a.td\n")
            b.write("a.td", "include b.td\n")
            b.write("b.td", "1")
            self.check(b, ["o"])
            self.assertTrue(b.exists("o.d"))
            self.check(b, [])
            b.write("b.td", "2")
            self.check(b, ["o"])
            (b.dir / "o.d").unlink()
            self.check(b, ["o"])

    def test_failure(self):
        with Build() as b:
            text = RULES + "build a: make x\n  opt = --fail\nbuild b: make a\nbuild c: make x\nbuild d: make c\n"
            b.ninja(text)
            b.write("x", "1")
            out = self.check(b, ["a"], "-j1", code=1)
            self.assertIn("FAILED: a\n", out)
            self.assertIn("error: it failed", out)
            self.assertIn("exit code 3", out)
            self.assertFalse(b.exists("a"))
            self.check(b, ["a", "c", "d"], "-k", "0", code=1)
            b.ninja(text.replace("--fail", ""))
            self.check(b, ["a", "b"])

    def test_response_file(self):
        with Build() as b:
            b.ninja(RULES + "build a: list x y\n")
            b.write("x", "1")
            b.write("y", "1")
            self.check(b, ["a"], "-d", "keeprsp")
            self.assertEqual(b.read("a.rsp"), "x\ny")
            b.write("z", "1")
            b.ninja(RULES + "build a: list x y z\n")
            self.check(b, ["a"])  # the command is the same, its file is not
            self.assertFalse(b.exists("a.rsp"))

    def test_scopes_and_syntax(self):
        with Build() as b:
            b.write("sub.ninja", "say = inner\nbuild s: talk x\ninclude inc.ninja\n")
            b.write("inc.ninja", "say = included\n")
            b.ninja("say = outer\nrule talk\n  command = $python tool.py $out --say \"${say} $own $$ $\n      joined\" --in $in\n  own = rule\n"
                    "# a comment\n\nsubninja sub.ninja\nbuild a$ b | extra$:: talk ./x  # not a comment\n" .replace("  # not a comment", "") +
                    "  own = edge\nbuild out/dir/f: talk x\n  say = f\ninclude inc.ninja\n")
            b.write("x", "1")
            code, _, text = b.run("-j1", "-v", "s", "out/dir/f")
            self.assertEqual(code, 0, text)
            self.assertIn("\nincluded rule $ joined\n", text)
            self.assertIn("\nf rule $ joined\n", text)
            commands = b.run("-t", "commands", "a b")[2]
            self.assertIn('"included edge $ joined"', commands)
            self.assertIn('"a b"' if WINDOWS else "'a b'", commands)

    def test_errors(self):
        cases = [("build a: nothing x\n", "build.ninja:2: unknown rule 'nothing'"),
                 (RULES + "build a: make x\nbuild a: make y\n", "two build statements make 'a'"),
                 (RULES + "build a: make missing\n", "nothing makes it: 'missing'"),
                 (RULES + "build a: make b\nbuild b: make a\n", "in a circle"),
                 ("rule r\n  command = x\n  dyndep = d\nbuild a: r\n", "not supported yet"),
                 ("what is this\n", "unknown statement 'what'"),
                 ("include no.ninja\n", "cannot read 'no.ninja'"),
                 (RULES + "build a: make x\n  pool = p\n", "unknown pool 'p'")]
        for text, message in cases:
            with self.subTest(message), Build() as b:
                b.ninja(text)
                b.write("x", "1")
                code, _, out = b.run()
                self.assertEqual(code, 1)
                self.assertIn(message, out)
        with Build() as b:
            b.ninja(RULES + "build a: make x\n")
            self.assertIn("unknown target 'zz'", b.run("zz")[2])
            self.assertEqual(b.run("-Q")[0], 1)

    def test_pools(self):
        with Build() as b:
            b.write("wait.py", "import os,sys,time\n"
                    "n=sys.argv[1]\nopen(n+'.on','w').close()\ntime.sleep(0.1)\n"
                    "c=len([f for f in os.listdir('.') if f.endswith('.on') and f[0]==n[0]])\nos.remove(n+'.on')\n"
                    "open(n,'w').write(str(c))\nprint('done '+n)\n")
            b.ninja("pool two\n  depth = 2\nrule w\n  command = $python wait.py $out\n" +
                    "".join("build p%d: w\n  pool = two\n" % i for i in range(6)) +
                    "".join("build c%d: w\n  pool = console\n" % i for i in range(2)))
            code, _, text = b.run("-j8")
            self.assertEqual(code, 0, text)
            self.assertLessEqual(max(int(b.read("p%d" % i)) for i in range(6)), 2)
            self.assertEqual([b.read("c0"), b.read("c1")], ["1", "1"])
            self.assertEqual(text.count("done "), 8)

    def test_build_file_is_made_again(self):
        with Build() as b:
            b.write("gen.py", "import sys\nn=open('n').read().split()\n"
                    "open('build.ninja','w').write(open('head').read()+''.join('build %s: make x\\n'%i for i in n))\n"
                    "open('ran.txt','a').write('gen\\n')\n")
            b.write("head", "python = %s\n" % sys.executable.replace("\\", "/") + RULES +
                    "rule gen\n  command = $python gen.py\n  generator = 1\n  pool = console\nbuild build.ninja: gen | n head\n")
            b.write("n", "a b")
            b.write("x", "1")
            subprocess.run([sys.executable, "gen.py"], cwd=b.dir, check=True)
            tick()
            self.check(b, ["a", "b"])
            b.write("n", "b c")
            self.check(b, ["gen", "c"])
            self.assertTrue(b.exists("a"))
            self.assertEqual(b.run("-t", "cleandead")[0], 0)
            self.assertFalse(b.exists("a"))
            self.check(b, [])
            self.check(b, [], "-t", "clean")
            self.assertTrue(b.exists("build.ninja"))
            self.assertFalse(b.exists("c"))
            self.check(b, ["b"], "b")

    def test_log_that_was_cut_short(self):
        with Build() as b:
            b.ninja(RULES + "build a: make x\nbuild b: make a\nbuild o: cc b.cpp\n")
            for name in ("x", "b.cpp"):
                b.write(name, "1")
            self.check(b, ["a", "b", "o"], "-j1")
            log = (b.dir / ".jcc_ninja_log").read_bytes()
            for size in range(0, len(log), 23):
                (b.dir / ".jcc_ninja_log").write_bytes(log[:size])
                code, _, text = b.run()
                self.assertEqual(code, 0, text)
                self.assertEqual(b.run()[1], [])
            tick()
            self.assertEqual(b.run("-t", "recompact")[0], 0)
            self.check(b, [])

    def test_dry_run_and_explain(self):
        with Build() as b:
            b.ninja(RULES + "build a: make x\nbuild b: make a\n")
            b.write("x", "1")
            self.assertIn("[2/2] MAKE b", self.check(b, [], "-n"))
            self.check(b, ["a", "b"])
            b.write("x", "2")
            text = self.check(b, ["a", "b"], "-d", "explain")
            self.assertIn("a is made: x is newer", text)
            self.assertIn("b may be made: a is made again", text)

    @unittest.skipUnless(NINJA, "Ninja is not installed")
    def test_same_as_ninja(self):
        with ThreadPoolExecutor(8) as pool:
            for error in pool.map(compare_with_ninja, range(24)):
                self.assertIsNone(error)

    @unittest.skipUnless(CMAKE and not WINDOWS, "CMake is not installed")
    def test_cmake(self):
        with Build() as b:
            b.write("src/CMakeLists.txt", "cmake_minimum_required(VERSION 3.16)\nproject(p CXX)\nadd_executable(gen gen.cpp)\n"
                    "add_custom_command(OUTPUT made.h COMMAND gen made.h DEPENDS gen)\nadd_custom_target(made DEPENDS made.h)\n"
                    "add_library(a STATIC a.cpp)\nadd_dependencies(a made)\ntarget_include_directories(a PRIVATE ${CMAKE_BINARY_DIR})\n"
                    "add_executable(m main.cpp)\ntarget_link_libraries(m a)\n")
            b.write("src/gen.cpp", "#include <stdio.h>\nint main(int, char** v) { fputs(\"#define MADE 5\\n\", fopen(v[1], \"w\")); }\n")
            b.write("src/a.cpp", "#include \"made.h\"\nint h() { return MADE; }\n")
            b.write("src/main.cpp", "int h();\nint main() { return h(); }\n")

            def cmake(*args):
                p = subprocess.run([CMAKE, *args], cwd=b.dir, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, timeout=120)
                self.assertEqual(p.returncode, 0, p.stdout)
                return p.stdout

            cmake("-G", "Ninja", "-S", "src", "-B", "b", "-DCMAKE_MAKE_PROGRAM=" + JCC_NINJA)
            cmake("--build", "b")
            self.assertEqual(subprocess.run([b.dir / "b/m"]).returncode, 5)
            self.assertIn("no work to do", cmake("--build", "b"))
            tick()
            b.write("src/gen.cpp", b.read("src/gen.cpp").replace("5", "6"))
            cmake("--build", "b")
            self.assertEqual(subprocess.run([b.dir / "b/m"]).returncode, 6)
            b.write("src/CMakeLists.txt", b.read("src/CMakeLists.txt") + "\n")
            self.assertIn("Re-running CMake", cmake("--build", "b"))
            self.assertIn("no work to do", cmake("--build", "b"))
            cmake("--build", "b", "--target", "clean")
            self.assertFalse(b.exists("b/m"))


def compare_with_ninja(seed):
    """Runs one random build file and random edits with both. Returns what differs, or None."""
    rng = random.Random(seed)
    with Build() as ours, Build(NINJA) as theirs:
        both = (ours, theirs)
        sources = ["s%d" % i for i in range(5)]
        headers = ["h%d" % i for i in range(3)]

        def write(name, text):
            for b in both:
                b.write(name, text)

        def source_text():
            made = [e[1] for e in edges if e[0] == "keep"]
            names = rng.sample(headers + made, rng.randint(0, 2))
            return "".join("include %s\n" % n for n in names) + "text %d\n" % rng.randint(0, 3)

        edges = []  # rule, output, inputs, implicit, order-only, option
        names = list(sources)
        for i in range(rng.randint(5, 11)):
            rule = rng.choice(["make", "keep", "keep", "cc", "cc", "custom", "phony", "list"])
            pick = lambda low, high, of: rng.sample(of, min(len(of), rng.randint(low, high)))
            files = [n for n in names if n not in [e[1] for e in edges if e[0] == "phony"]]  # there is none of a phony name
            ins = pick(1, 1, sources) if rule in ("cc", "custom") else pick(1, 3, names if rule == "phony" else files)
            # (Ninja 1.11 runs a `restat` command that reads a phony name once more than it has to: it looks for a file
            # of that name when it notes how new the command's inputs were.)
            implicit = pick(0, 1, files if rule in ("keep", "custom") else names)
            edges.append([rule, "o%d" % i, ins, implicit, pick(0, 2, names), ""])
            names.append("o%d" % i)

        def write_file():
            text = RULES
            for rule, out, ins, implicit, order, opt in edges:
                text += "build %s: %s %s" % (out, rule, " ".join(ins))
                text += " | " + " ".join(implicit) if implicit else ""
                text += " || " + " ".join(order) if order else ""
                text += "\n" + ("  opt = %s\n" % opt if opt else "")
            for b in both:
                b.ninja(text)

        for name in headers:
            write(name, str(rng.randint(0, 3)))
        write_file()
        # (Sources of a compile may include a header only an earlier edge makes, if that comes first: it is
        # named as an order-only input.)
        for name in sources:
            write(name, "text\n")
        for e in edges:
            if e[0] in ("cc", "custom"):
                made = [x[1] for x in edges[:edges.index(e)] if x[0] == "keep"]
                e[4] = made
        write_file()

        def includes(name):
            users = [i for i, e in enumerate(edges) if e[0] in ("cc", "custom") and name in e[2]]
            made = [e[1] for e in edges[:min(users, default=0)] if e[0] == "keep"]
            chosen = rng.sample(headers + made, rng.randint(0, 2))
            return "".join("include %s\n" % n for n in chosen) + "text %d\n" % rng.randint(0, 2)

        for step in range(9):
            tick()
            for _ in range(rng.randint(0, 2) if step else 0):
                kind = rng.randint(0, 5)
                if kind <= 1:
                    name = rng.choice(sources)
                    write(name, includes(name))
                elif kind == 2:
                    write(rng.choice(headers), str(rng.randint(0, 3)))
                elif kind == 3:
                    name = rng.choice(edges)[1]
                    for b in both:
                        (b.dir / name).unlink(missing_ok=True)
                elif kind == 4:
                    e = rng.choice(edges)
                    if e[0] in ("make", "keep", "cc"):
                        e[5] = "" if e[5] else "--say x"
                    write_file()
                else:
                    name = rng.choice(sources + headers)
                    for b in both:
                        os.utime(b.dir / name)
            tick()
            targets = [] if rng.random() < 0.8 else [rng.choice(edges)[1]]
            results = [b.run(*targets) for b in both]
            if results[0][0] != results[1][0] or sorted(results[0][1]) != sorted(results[1][1]):
                return "\nseed %d step %d: ours ran %s\nNinja ran %s\n%s\n%s" % (seed, step, results[0][1], results[1][1],
                                                                             ours.read("build.ninja")[len(RULES) + 30:], results[0][2] + "--- Ninja:\n" + results[1][2])
            for e in edges:
                texts = [b.read(e[1]) if b.exists(e[1]) else None for b in both]
                if texts[0] != texts[1]:
                    return "seed %d step %d: %s differs" % (seed, step, e[1])
    return None


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jcc-ninja", required=True)
    args, rest = parser.parse_known_args()
    JCC_NINJA = str(Path(args.jcc_ninja).resolve())
    unittest.main(argv=[sys.argv[0], *rest])
