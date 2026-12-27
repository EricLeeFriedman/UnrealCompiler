#!/usr/bin/env python3
"""Build plans, ucc-build's own input format (docs/build-systems.md): what the document says of them, on the real ucc-build.

Also runs what is in the document: its example plans load, and its example build system (docs/examples/small_build.py)
builds a small project with our compiler, again after edits, and after an error.

  python plan_test.py --ucc-build ucc-build --shim ucc-shim --compiler ucc_fake_compiler
"""

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
DOCUMENT = REPO / "docs/build-systems.md"
EXAMPLE = REPO / "docs/examples/small_build.py"
PREDEFINES = REPO / "tests/conformance/sysroot/predefines_cxx.h"
EXE = ".exe" if os.name == "nt" else ""
ARGS = None

# What the actions run. argv: mode, then its arguments.
TOOL = r'''
import json, os, sys, time
mode, args = sys.argv[1], sys.argv[2:]
if mode == "record":      # record <out> <anything>...: the arguments, the folder and a variable
    with open(args[0], "w", encoding="utf-8") as f:
        json.dump({"args": args[1:], "cwd": os.getcwd(), "A": os.environ.get("A"), "B": os.environ.get("B")}, f)
elif mode == "join":      # join <out> <in>...
    text = "".join(open(name).read() for name in args[1:])
    open(args[0], "w").write(text)
elif mode == "fail":      # fail <out>
    open(args[0], "w").write("partial")
    sys.exit(3)
elif mode == "span":      # span <out>: when it began and ended
    begin = time.time()
    time.sleep(0.15)
    open(args[0], "w").write("%r %r" % (begin, time.time()))
'''


def ucc_build(*args, cwd=None):
    env = {k: v for k, v in os.environ.items() if k not in ("A", "B")}
    return subprocess.run([str(ARGS.ucc_build), *map(str, args)], cwd=cwd, env=env, capture_output=True, text=True, timeout=100)


class PlanTest(unittest.TestCase):
    def setUp(self):
        self._temp = tempfile.TemporaryDirectory(prefix="ucc plan test ")  # a space, on purpose
        self.root = Path(self._temp.name).resolve()
        (self.root / "tool.py").write_text(TOOL)

    def tearDown(self):
        self._temp.cleanup()

    def action(self, *arguments, **keys):
        return {"program": sys.executable, "arguments": [str(self.root / "tool.py"), *map(str, arguments)], **keys}

    def write(self, actions, **keys):
        path = self.root / "plan.json"
        path.write_text(json.dumps({"version": 1, "directory": str(self.root), "actions": actions, **keys}, indent=1), encoding="utf-8")
        return path

    def run_plan(self, actions, *options, **keys):
        return ucc_build("run", *options, self.write(actions, **keys))

    def record(self, name):
        return json.loads((self.root / name).read_text(encoding="utf-8"))

    def assertRan(self, result):
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

    def test_paths_start_at_the_directory(self):
        (self.root / "sub").mkdir()
        result = self.run_plan([
            self.action("record", "new folder/a.txt", outputs=["new folder/a.txt"]),
            self.action("record", "b.txt", directory="sub", outputs=["b.txt"]),
            self.action("join", "c.txt", "new folder/a.txt", "sub/b.txt", outputs=["c.txt"], after=[0, 1]),
        ])
        self.assertRan(result)
        self.assertEqual(Path(self.record("new folder/a.txt")["cwd"]).resolve(), self.root)
        self.assertEqual(Path(self.record("sub/b.txt")["cwd"]).resolve(), self.root / "sub")
        self.assertTrue((self.root / "c.txt").exists())
        # What is shown for an action without a description is its first output.
        self.assertRegex(result.stdout, r"\[3/3\] c\.txt\r?\n")

    def test_without_a_directory_paths_start_where_it_was_started(self):
        path = self.write([self.action("record", "a.txt", outputs=["a.txt"])])
        plan = json.loads(path.read_text(encoding="utf-8"))
        del plan["directory"]
        path.write_text(json.dumps(plan), encoding="utf-8")
        self.assertRan(ucc_build("run", path, cwd=self.root))
        self.assertTrue((self.root / "a.txt").exists())

    def test_arguments(self):
        hard = ["two words", 'a "quoted" one', "back\\slash\\", "ends in one \\", "", "ünï", "/DNAME=\"x y\""]
        result = self.run_plan([
            self.action("record", "list.txt", *hard, outputs=["list.txt"]),
            {"program": sys.executable, "arguments": subprocess.list2cmdline([str(self.root / "tool.py"), "record", "string.txt", *hard]),
             "outputs": ["string.txt"]},
        ])
        self.assertRan(result)
        self.assertEqual(self.record("list.txt")["args"], hard)
        self.assertEqual(self.record("string.txt")["args"], hard)

    def test_response_file(self):
        result = self.run_plan([{"program": str(ARGS.compiler), "arguments": ["/out:my program.exe", "a b.obj", "/debug"],
                                 "response_file": "deep/er/my program.rsp", "outputs": ["my program.exe"], "kind": "link"}])
        self.assertRan(result)
        self.assertEqual((self.root / "my program.exe").read_text().splitlines(), ["/out:my program.exe", "a b.obj", "/debug"])
        self.assertTrue((self.root / "deep/er/my program.rsp").exists())  # it stays, for running the command again

    def test_environment(self):
        result = self.run_plan(
            [self.action("record", "x64.txt", environment="x64", outputs=["x64.txt"]),
             self.action("record", "arm.txt", environment="arm", outputs=["arm.txt"]),
             self.action("record", "all.txt", outputs=["all.txt"])],
            environment={"A": "for all"}, environments={"x64": {"B": "64 bits"}, "arm": {"A": "its own", "B": ""}})
        self.assertRan(result)
        got = {n: (self.record(n + ".txt")["A"], self.record(n + ".txt")["B"] or None) for n in ("x64", "arm", "all")}
        self.assertEqual(got, {"x64": ("for all", "64 bits"), "arm": ("its own", None), "all": ("for all", None)})

    def test_pool(self):
        names = ["s%d.txt" % i for i in range(5)]
        result = self.run_plan([self.action("span", n, outputs=[n], pool="links") for n in names], "--jobs", "5", pools={"links": 1})
        self.assertRan(result)
        spans = sorted(tuple(map(float, (self.root / n).read_text().split())) for n in names)
        self.assertTrue(all(a[1] <= b[0] for a, b in zip(spans, spans[1:])), spans)

    def test_failure(self):
        report = self.root / "report.json"
        result = self.run_plan([
            self.action("fail", "gone.txt", outputs=["gone.txt"], id=10),
            self.action("fail", "kept.txt", outputs=["kept.txt"], id=11, keep_outputs_on_error=True),
            self.action("record", "after.txt", outputs=["after.txt"], id=12, after=[10]),
            self.action("record", "other.txt", outputs=["other.txt"], id=13),
        ], "--report", report)
        self.assertEqual(result.returncode, 1, result.stdout + result.stderr)
        self.assertEqual([(self.root / n).exists() for n in ("gone.txt", "kept.txt", "after.txt", "other.txt")], [False, True, False, True])
        data = json.loads(report.read_text(encoding="utf-8"))
        self.assertEqual(data["version"], 1)
        self.assertEqual({a["id"]: (a["state"], a.get("exit_code")) for a in data["action_list"]},
                         {10: ("failed", 3), 11: ("failed", 3), 12: ("skipped", None), 13: ("ok", 0)})

    def test_what_is_wrong_is_said(self):
        good = self.action("record", "a.txt", outputs=["a.txt"])
        for want, actions, keys in [
            ("an action has no such key at line", [dict(good, output=["a.txt"])], {}),
            ("a plan has no such key at line", [good], {"pool": {}}),
            ("reads version 1", [good], {"version": 2}),
            ("no \"program\"", [{"arguments": []}], {}),
            ("a kind is", [dict(good, kind="Compile")], {}),
            ("a whole number", [dict(good, id=-1)], {}),
            ("a whole number", [dict(good, after=[0.5])], {}),
            ("arguments\" that are a list", [dict(good, arguments="a b", response_file="x.rsp")], {}),
            ("at least 1", [good], {"pools": {"links": 0}}),
            ("listed already (action 1)", [good, dict(good)], {}),
            ("a pool that \"pools\" does not have (action 7)", [dict(good, pool="links", id=7)], {}),
            ("an environment that \"environments\" does not have (action 0)", [dict(good, environment="x64")], {}),
            ("prerequisite that is not in the file (action 0)", [dict(good, after=[5])], {}),
            ("cycle", [dict(good, after=[0])], {}),
            ("the same Id", [dict(good, id=1), self.action("record", "b.txt", id=1)], {}),
        ]:
            result = self.run_plan(actions, **keys)
            self.assertEqual(result.returncode, 2, (want, result.stdout))
            self.assertIn(want, result.stderr)
            self.assertFalse((self.root / "a.txt").exists())
        for text, want in (('{"version": 1}', 'needs "actions"'), ('{"actions": []}', 'needs "version"'), ("", "expected an object")):
            (self.root / "x.json").write_text(text)
            result = ucc_build("run", self.root / "x.json")
            self.assertEqual(result.returncode, 2, text)
            self.assertIn(want, result.stderr)
        result = ucc_build("run", "--jobs=2", self.root / "x.json")
        self.assertEqual(result.returncode, 2)
        self.assertIn("cannot use --jobs=2", result.stderr)

    def test_analyze_finds_a_missing_dependency(self):
        compile_ = {"kind": "compile", "program": "cc", "arguments": ["/c", "a.cpp", "/Foout/a.obj"], "outputs": ["out/a.obj"]}
        link = {"kind": "link", "program": "ld", "arguments": ["/out:a.exe", "out/../out/a.obj"], "outputs": ["a.exe"]}
        stamp = {"program": "touch", "arguments": ["stamp"], "outputs": ["stamp"], "after": [0]}
        for link_after, found in (([], True), ([0], False), ([2], False)):
            result = ucc_build("analyze", self.write([compile_, dict(link, after=link_after), stamp]))
            self.assertEqual(result.returncode, int(found), result.stdout + result.stderr)
            line = "action 1 (a.exe) uses out/../out/a.obj and does not wait for what makes it, action 0 (a.obj)"
            self.assertEqual(line in result.stdout, found, result.stdout)

    def toolchain(self):
        folder = self.root / "toolchain"
        folder.mkdir()
        compiler = folder / ("ucc" + EXE)
        shutil.copy(ARGS.shim, compiler)
        self.log = self.root / "frontend.log"
        (folder / "ucc.cfg").write_text("real_compiler = %s\nclang = %s\nfrontend = 1\nbackend = auto\nfrontend_log = %s\n"
                                        % (ARGS.compiler, ARGS.compiler, self.log), encoding="utf-8")
        return compiler

    def test_analyze_says_what_goes_to_clang_cl(self):
        compiler = self.toolchain()
        good = {"kind": "compile", "program": str(compiler), "arguments": ["/c", "/Foa.obj", "--", "a.cpp"], "outputs": ["a.obj"]}
        folder = {"kind": "compile", "program": str(compiler), "arguments": ["/c", "/Foout\\", "--", "b.cpp"], "outputs": ["out/b.obj"]}
        result = ucc_build("analyze", self.write([good, folder]))
        self.assertRan(result)
        self.assertIn('1 of 2 compiles by our compiler go to clang-cl because of their arguments ("writes no /Fo<file>.obj"), '
                      "the first of them action 1 (b.obj)", result.stdout)

    def test_the_plans_in_the_document(self):
        blocks = re.findall(r"```json\n(.*?)```", DOCUMENT.read_text(encoding="utf-8"), re.S)
        plans = [b for b in blocks if '"version": 1' in b and '"action_list"' not in b]
        self.assertTrue(plans)
        for text in plans:
            path = self.root / "document.json"
            path.write_text(text, encoding="utf-8")
            self.assertRan(ucc_build("analyze", path))

    def test_the_build_system_in_the_document(self):
        compiler = self.toolchain()
        project = self.root / "my game"
        (project / "src").mkdir(parents=True)
        (project / "src/twice.h").write_text("int twice(int);\n")
        (project / "src/twice.cpp").write_text('#include "twice.h"\nint twice(int x) { return 2 * x; }\n')
        (project / "src/main.cpp").write_text('#include "twice.h"\nint main() { return twice(21); }\n')
        env = dict({k: v for k, v in os.environ.items() if not k.startswith("UCC_")}, UCC_TEST_PREDEFINES=str(PREDEFINES),
                   UCC_TEST_ERROR="1")  # (what our frontend finds an error in goes to the fake compiler)

        def build(*flags):
            """What was built, and the exit code."""
            r = subprocess.run([sys.executable, str(EXAMPLE), str(project), "--compiler", str(compiler), "--linker", str(ARGS.compiler),
                                "--scheduler", str(ARGS.ucc_build), *flags], env=env, capture_output=True, text=True, timeout=100)
            self.output = r.stdout + r.stderr
            time.sleep(0.05)  # (so that an edit after this is newer)
            return sorted(re.findall(r"^\[\d+/\d+\] (.*?)\r?$", r.stdout, re.M)), r.returncode

        everything = ["main.cpp", "my game.exe", "twice.cpp"]
        self.assertEqual(build(), (everything, 0), self.output)
        self.assertEqual((project / "build/main.obj").read_bytes()[:2], b"\x64\x86")
        self.assertEqual({line.split("\t")[0] for line in self.log.read_text(encoding="utf-8").splitlines()}, {"ours"})
        self.assertEqual(build(), ([], 0), self.output)
        self.assertIn("nothing to do", self.output)
        (project / "src/twice.h").write_text("int twice(int);\nint more();\n")
        self.assertEqual(build(), (everything, 0), self.output)
        (project / "src/twice.cpp").write_text("int twice(int x) { return x + x; }\n")
        self.assertEqual(build(), (["my game.exe", "twice.cpp"], 0), self.output)
        (project / "src/main.cpp").write_text("int main() { return nothing_of_this_name; }\n")
        self.assertEqual(build()[1], 1, self.output)
        self.assertEqual(build()[1], 1, self.output)
        (project / "src/main.cpp").write_text("int main() { return 0; }\n")
        self.assertEqual(build(), (["main.cpp", "my game.exe"], 0), self.output)
        self.assertEqual(build("--cflag=/DX=1"), (everything, 0), self.output)


def main() -> int:
    global ARGS
    parser = argparse.ArgumentParser()
    parser.add_argument("--ucc-build", type=Path, required=True)
    parser.add_argument("--shim", type=Path, required=True)
    parser.add_argument("--compiler", type=Path, required=True)
    ARGS, rest = parser.parse_known_args()
    for name in ("ucc_build", "shim", "compiler"):
        setattr(ARGS, name, getattr(ARGS, name).resolve())
    return 0 if unittest.main(argv=[sys.argv[0], *rest], exit=False).result.wasSuccessful() else 1


if __name__ == "__main__":
    sys.exit(main())
