#!/usr/bin/env python3
"""End-to-end test of ucc-build, the build scheduler.

Writes action files in the format of UBT's -WriteOutdatedActions, whose tools are small Python
scripts, and runs the real ucc-build on them. Covers: order by dependency, captured output,
working directory, quoting, UBT's environment block, failures (outputs deleted, dependents
skipped, exit code), --stop-on-error, the JSON report, --history, and the `ubt` mode with a stand-in for
UnrealBuildTool.

Works on Windows and Linux. Run through build.py test, or directly:
  python end_to_end_test.py --ucc-build path/to/ucc-build
"""

import argparse
import json
import os
import shutil
import subprocess
import sys
import tempfile
import unittest
import uuid
from pathlib import Path

UCC_BUILD = None
UCC_SERVER = None

# The one tool every action runs. argv: mode, then mode-specific arguments.
TOOL = r'''
import os, sys, time
mode = sys.argv[1]
if mode == "write":            # write <file> <text>: create a file, say so
    with open(sys.argv[2], "w") as f:
        f.write(sys.argv[3])
    print("wrote " + os.path.basename(sys.argv[2]))
elif mode == "join":           # join <out> <in>...: needs every input to exist
    with open(sys.argv[2], "w") as out:
        for name in sys.argv[3:]:
            with open(name) as f:
                out.write(f.read())
elif mode == "fail":           # fail <code> <file>: leave a partial output, complain, exit
    with open(sys.argv[3], "w") as f:
        f.write("partial")
    sys.stdout.write("to stdout\n")
    sys.stdout.flush()
    sys.stderr.write("error: it failed\n")
    sys.exit(int(sys.argv[2]))
elif mode == "env":            # env <out> <name>: record a variable and the working directory
    with open(sys.argv[2], "w") as f:
        f.write(os.environ.get(sys.argv[3], "<unset>") + "\n" + os.getcwd())
elif mode == "who":            # who <out> <name>: record which program ran and a variable
    with open(sys.argv[2], "w") as f:
        f.write(os.path.basename(sys.executable) + "\n" + os.environ.get(sys.argv[3], "<unset>"))
elif mode == "args":           # args <out> <anything>...: record the arguments, one per line
    with open(sys.argv[2], "w", encoding="utf-8") as f:
        f.write("\n".join(sys.argv[3:]))
elif mode == "sleep":          # sleep <seconds> <out>
    time.sleep(float(sys.argv[2]))
    with open(sys.argv[3], "w") as f:
        f.write("slept")
elif mode == "quiet":
    pass
'''

# Stands in for UnrealBuildTool: copies a prepared action file to where it is told.
FAKE_UBT = r'''
import shutil, sys
target = [a for a in sys.argv if a.startswith("-WriteOutdatedActions=")]
print("fake UBT planning: " + " ".join(a for a in sys.argv[2:] if not a.startswith("-WriteOutdatedActions=")))
sys.stdout.flush()
if "-Fail" in sys.argv:
    sys.exit(6)
shutil.copyfile(sys.argv[1], target[0].split("=", 1)[1])
'''


def quote(arg: str) -> str:
    """Quote one argument the way Windows programs expect; ucc-build splits by the same rules."""
    return subprocess.list2cmdline([arg])


class Build:
    """An action file under construction."""

    def __init__(self, root: Path):
        self.root = root
        self.tool = root / "tool.py"
        self.tool.write_text(TOOL)
        self.actions = []
        self.env = {}

    def add(self, mode_args, *, after=(), outputs=(), status=None, cwd=None, delete_on_error=False,
            show_status=True, show_log=True):
        args = " ".join(quote(str(a)) for a in [self.tool] + list(mode_args))
        action = {
            "Id": len(self.actions),
            "Type": "Compile",
            "WorkingDirectory": str(cwd or self.root),
            "CommandPath": sys.executable,
            "CommandArguments": args,
            "ResponseFileContents": [],
            "CommandDescription": "Test",
            "StatusDescription": status or f"action{len(self.actions)}",
            "bDeleteProducedItemsOnError": delete_on_error,
            "bShouldOutputStatusDescription": show_status,
            "bShouldOutputLog": show_log,
            "Weight": 1,
            "PrerequisiteActions": list(after),
            "ProducedItems": [str(o) for o in outputs],
        }
        self.actions.append(action)
        return action["Id"]

    def write(self, name="actions.json") -> Path:
        path = self.root / name
        # UBT writes a byte order mark; so does this.
        path.write_text(json.dumps({"Environment": self.env, "Actions": self.actions}, indent=1), encoding="utf-8-sig")
        return path


def ucc_build(*args, cwd=None, env=None):
    return subprocess.run([str(UCC_BUILD)] + [str(a) for a in args], cwd=cwd, stdout=subprocess.PIPE,
                          stderr=subprocess.PIPE, text=True, timeout=100, env=env)


class EndToEnd(unittest.TestCase):
    def setUp(self):
        self._temp = tempfile.TemporaryDirectory(prefix="ucc build test ")  # a space, on purpose
        self.root = Path(self._temp.name)

    def tearDown(self):
        self._temp.cleanup()

    def test_reports_parallelism(self):
        b = Build(self.root)
        b.add(["write", self.root / "a.txt", "A"], status="a")
        b.add(["write", self.root / "b.txt", "B"], status="b")
        result = ucc_build("run", b.write(), "--jobs", "8", "--memory-limit", "100")
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        # No more slots than actions, and no memory brake to mention.
        self.assertIn("ucc-build: running up to 2 actions at once, one per action of this build (8 otherwise, as --jobs asks)\n",
                      result.stdout.replace("\r\n", "\n"))
        result = ucc_build("run", b.write(), "--jobs", "1")
        self.assertIn("ucc-build: running up to 1 action at once, as --jobs asks; no new action starts while 90% or more of memory is in use",
                      result.stdout)
        result = ucc_build("run", b.write(), "--quiet")
        self.assertNotIn("running up to", result.stdout)

    def test_runs_in_dependency_order(self):
        b = Build(self.root)
        # Listed last-first, so file order alone would fail.
        b.add(["join", self.root / "all.txt", self.root / "a.txt", self.root / "b.txt"], after=[1, 2], status="all")
        b.add(["write", self.root / "a.txt", "A"], status="a")
        b.add(["write", self.root / "b.txt", "B"], status="b")
        report = self.root / "report.json"
        result = ucc_build("run", b.write(), "--jobs", "3", "--report", report)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertEqual((self.root / "all.txt").read_text(), "AB")
        self.assertIn("ucc-build: 3 actions (3 compile, 0 link, 0 other), longest chain 2", result.stdout)
        self.assertIn("ucc-build: 3 succeeded, 0 failed, 0 skipped", result.stdout)
        self.assertIn("/3] Test a\nwrote a.txt\n", result.stdout.replace("\r\n", "\n"))
        self.assertIn("[3/3] Test all", result.stdout)
        # The machine and how much of it the run uses, as UBT's own executors report it.
        self.assertRegex(result.stdout, r"ucc-build: CPU (\d+ physical cores, )?\d+ logical cores")
        self.assertIn("ucc-build: running up to 3 actions at once, as --jobs asks", result.stdout)
        self.assertRegex(result.stdout, r"\(\d+\.\d+ CPU s, 3 jobs, \d+\.\d running on average, [1-3] at most\)")

        data = json.loads(report.read_text(encoding="utf-8"))
        self.assertEqual(data["actions"], 3)
        self.assertEqual(data["run"]["succeeded"], 3)
        by_id = {a["id"]: a for a in data["action_list"]}
        self.assertEqual(by_id[0]["sequence"], 3)
        self.assertEqual({a["state"] for a in data["action_list"]}, {"ok"})
        self.assertGreater(by_id[1]["priority"], by_id[0]["priority"])

    def test_output_flags(self):
        b = Build(self.root)
        b.add(["write", self.root / "a.txt", "A"], status="hidden-status", show_status=False)
        b.add(["write", self.root / "b.txt", "B"], status="hidden-log", show_log=False)
        result = ucc_build("run", b.write())
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertNotIn("hidden-status", result.stdout)
        self.assertIn("wrote a.txt", result.stdout)
        self.assertIn("Test hidden-log", result.stdout)
        self.assertNotIn("wrote b.txt", result.stdout)

        quiet = ucc_build("run", b.write(), "--quiet")
        self.assertEqual(quiet.returncode, 0)
        self.assertNotIn("wrote", quiet.stdout)
        self.assertNotIn("Test", quiet.stdout)
        self.assertIn("2 succeeded", quiet.stdout)

    def test_environment_working_directory_and_quoting(self):
        work = self.root / "work dir"
        work.mkdir()
        b = Build(self.root)
        b.env = {"UCC_E2E_VAR": 'from "UBT" \\ here', "UCC_E2E_OTHER": "x"}
        b.add(["env", self.root / "env.txt", "UCC_E2E_VAR"], cwd=work)
        odd = ["plain", "two words", 'quo"te', "back\\slash\\", "trailing space\\", "", "caf\u00e9"]
        b.add(["args", self.root / "args.txt"] + odd)
        result = ucc_build("run", b.write())
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        value, cwd = (self.root / "env.txt").read_text().split("\n")
        self.assertEqual(value, 'from "UBT" \\ here')
        self.assertEqual(Path(cwd).resolve(), work.resolve())
        self.assertEqual((self.root / "args.txt").read_text(encoding="utf-8").split("\n"), odd)

    def test_failure(self):
        b = Build(self.root)
        partial = self.root / "partial.obj"
        kept = self.root / "kept.obj"
        ok = b.add(["write", self.root / "ok.txt", "ok"], status="ok")
        bad = b.add(["fail", "3", partial], outputs=[partial], delete_on_error=True, status="bad")
        b.add(["fail", "4", kept], outputs=[kept], status="bad-kept")
        b.add(["write", self.root / "never.txt", "x"], after=[bad], status="after-bad")
        b.add(["write", self.root / "never2.txt", "x"], after=[3, ok], status="after-after-bad")
        b.add(["write", self.root / "fine.txt", "x"], after=[ok], status="after-ok")
        report = self.root / "report.json"
        result = ucc_build("run", b.write(), "--jobs", "2", "--report", report)
        out = result.stdout.replace("\r\n", "\n")
        self.assertEqual(result.returncode, 1, out + result.stderr)
        self.assertFalse(partial.exists())  # deleted: UBT asked for that
        self.assertTrue(kept.exists())      # not asked for
        self.assertFalse((self.root / "never.txt").exists())
        self.assertFalse((self.root / "never2.txt").exists())
        self.assertTrue((self.root / "fine.txt").exists())
        self.assertIn("to stdout\nerror: it failed\nucc-build: bad failed with exit code 3\n", out)
        self.assertIn("ucc-build: bad-kept failed with exit code 4", out)
        self.assertIn("2 succeeded, 2 failed, 2 skipped", out)
        states = {a["status"]: a["state"] for a in json.loads(report.read_text(encoding="utf-8"))["action_list"]}
        self.assertEqual(states, {"ok": "ok", "bad": "failed", "bad-kept": "failed", "after-bad": "skipped",
                                  "after-after-bad": "skipped", "after-ok": "ok"})

    def test_failure_output_shown_when_quiet(self):
        b = Build(self.root)
        b.add(["fail", "2", self.root / "x.obj"], status="bad", show_status=False, show_log=False)
        result = ucc_build("run", b.write(), "--quiet")
        self.assertEqual(result.returncode, 1)
        # (As UBT's ActionLogger: without its own status line, the output's first line stands in.)
        self.assertIn("[1/1] Test to stdout\nerror: it failed\n", result.stdout)
        self.assertIn("ucc-build: bad failed with exit code 2", result.stdout)

    def test_every_action_has_a_progress_line(self):
        # A compiler that names its input first (cl, and so ucc.exe) gets the line UBT gives it:
        # "[n/total] <description> <that first line>", the line not printed again after it.
        b = Build(self.root)
        b.add(["write", self.root / "a.txt", "a"], status="a.cpp", show_status=False, show_log=True)
        b.add(["write", self.root / "b.txt", "b"], status="b.cpp", show_status=True, show_log=True)
        result = ucc_build("run", b.write())
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        lines = [line[line.index("]") + 2:] if line.startswith("[") else line
                 for line in result.stdout.splitlines() if not line.startswith("ucc-build:")]
        self.assertCountEqual(lines, ["Test wrote a.txt", "Test b.cpp", "wrote b.txt"], result.stdout)

    def test_stop_on_error(self):
        b = Build(self.root)
        first = b.add(["fail", "5", self.root / "x.obj"], status="first")
        b.add(["write", self.root / "chained.txt", "x"], after=[first])
        for i in range(6):
            b.add(["write", self.root / f"later{i}.txt", "x"])
        result = ucc_build("run", b.write(), "--jobs", "1", "--stop-on-error")
        self.assertEqual(result.returncode, 1)
        self.assertIn("0 succeeded, 1 failed, 7 skipped", result.stdout)
        self.assertEqual(list(self.root.glob("later*.txt")), [])

    def test_command_that_does_not_exist(self):
        b = Build(self.root)
        b.add(["quiet"])
        b.actions[0]["CommandPath"] = str(self.root / "no-such-compiler")
        result = ucc_build("run", b.write())
        self.assertEqual(result.returncode, 1)
        self.assertIn("ucc-build: could not start", result.stdout)
        self.assertIn("0 succeeded, 1 failed", result.stdout)

    def test_runs_in_parallel(self):
        b = Build(self.root)
        for i in range(4):
            b.add(["sleep", "2", self.root / f"s{i}.txt"], show_status=False)
        report = self.root / "report.json"
        result = ucc_build("run", b.write(), "--jobs", "4", "--report", report)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        run = json.loads(report.read_text(encoding="utf-8"))["run"]
        self.assertEqual(run["peak_running"], 4)
        self.assertEqual(run["jobs"], 4)
        # Four two-second sleeps one after another would take eight seconds. The margin
        # covers starting the helper processes on a busy CI machine, which has taken
        # nearly three seconds on Windows runners.
        self.assertLess(run["wall_ms"], 6000)

    def test_creates_output_directories(self):
        b = Build(self.root)
        out = self.root / "new dir" / "deeper" / "out.txt"
        b.add(["write", out, "made"], outputs=[out])
        b.add(["write", out.with_name("second.txt"), "made"], outputs=[out.with_name("second.txt")])
        result = ucc_build("run", b.write())
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertEqual(out.read_text(), "made")
        self.assertTrue(out.with_name("second.txt").exists())

    def test_history_reorders_the_next_run(self):
        b = Build(self.root)
        quick = b.add(["quiet"], outputs=[self.root / "quick.txt"], status="quick")
        slow = b.add(["sleep", "0.6", self.root / "slow.txt"], outputs=[self.root / "slow.txt"], status="slow")
        actions = b.write()
        history = self.root / "history.txt"
        report = self.root / "report.json"

        def sequences():
            listed = json.loads(report.read_text(encoding="utf-8"))["action_list"]
            return {a["id"]: a for a in listed}

        # First run: nothing is known, so the actions start in file order.
        result = ucc_build("run", actions, "--jobs", "1", "--history", history, "--report", report)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertNotIn("times from earlier runs", result.stdout)
        self.assertEqual(sequences()[quick]["sequence"], 1)
        lines = history.read_text().splitlines()
        self.assertEqual(lines[0], "ucc-build history 1")
        self.assertEqual(len(lines), 3)
        times = sorted(int(line.split()[1]) for line in lines[1:])
        self.assertGreaterEqual(times[1], 500)

        # Second run: the slow action is known to be the longer one and goes first.
        result = ucc_build("run", actions, "--jobs", "1", "--history", history, "--report", report)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("times from earlier runs for 2 actions", result.stdout)
        by_id = sequences()
        self.assertEqual(by_id[slow]["sequence"], 1)
        self.assertGreaterEqual(by_id[slow]["cost_ms"], 500)
        self.assertEqual(len(history.read_text().splitlines()), 3)

    def test_large_output_is_complete(self):
        b = Build(self.root)
        script = self.root / "big.py"
        script.write_text("import sys\nfor i in range(20000):\n    sys.stdout.write('line %06d of output\\n' % i)\n")
        b.add(["quiet"], status="big")
        b.actions[0]["CommandArguments"] = quote(str(script))
        result = ucc_build("run", b.write())
        self.assertEqual(result.returncode, 0, result.stderr)
        lines = [l for l in result.stdout.splitlines() if l.startswith("line ")]
        self.assertEqual(len(lines), 20000)
        self.assertEqual(lines[0], "line 000000 of output")
        self.assertEqual(lines[-1], "line 019999 of output")

    def test_analyze_runs_nothing(self):
        b = Build(self.root)
        b.add(["write", self.root / "a.txt", "A"])
        report = self.root / "report.json"
        result = ucc_build("analyze", b.write(), "--report", report)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertFalse((self.root / "a.txt").exists())
        self.assertIn("ucc-build: 1 actions", result.stdout)
        data = json.loads(report.read_text(encoding="utf-8"))
        self.assertNotIn("run", data)
        self.assertNotIn("state", data["action_list"][0])

    def test_nothing_to_do(self):
        b = Build(self.root)
        result = ucc_build("run", b.write())
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("ucc-build: 0 actions", result.stdout)

    def test_uba_unavailable_builds_here(self):
        # Without UbaHost.dll in the --uba folder, the build runs on this machine as usual.
        b = Build(self.root)
        b.add(["write", self.root / "a.txt", "A"], status="a")
        result = ucc_build("run", b.write(), "--uba", self.root / "no uba here", "--uba-agents", "helper")
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertEqual((self.root / "a.txt").read_text(), "A")
        self.assertIn("cannot load", result.stderr)
        self.assertIn("building on this machine only", result.stderr)
        self.assertNotIn("Unreal Build Accelerator:", result.stdout)

    def test_uba_options_need_uba(self):
        b = Build(self.root)
        for option in (["--uba-horde"], ["--uba-agents", "helper"], ["--uba-remote", "8"], ["--uba-port", "1"],
                       ["--uba-root", self.root]):
            self.assertEqual(ucc_build("run", b.write(), *option).returncode, 2, option)
        self.assertEqual(ucc_build("run", b.write(), "--uba", self.root, "--uba-port", "70000").returncode, 2)
        self.assertEqual(ucc_build("run", b.write(), "--uba", self.root, "--uba-remote", "0").returncode, 2)

    def test_bad_input(self):
        self.assertEqual(ucc_build().returncode, 2)
        self.assertEqual(ucc_build("frobnicate", "x").returncode, 2)
        self.assertEqual(ucc_build("run").returncode, 2)
        missing = ucc_build("run", self.root / "missing.json")
        self.assertEqual(missing.returncode, 2)
        self.assertIn("cannot read", missing.stderr)
        broken = self.root / "broken.json"
        broken.write_text('{"Actions": [{"Id": 0, "Type": "Compile"')
        result = ucc_build("run", broken)
        self.assertEqual(result.returncode, 2)
        self.assertIn("is not a UBT action file", result.stderr)
        cycle = self.root / "cycle.json"
        cycle.write_text('{"Actions": [{"Id": 0, "PrerequisiteActions": [1]}, {"Id": 1, "PrerequisiteActions": [0]}]}')
        result = ucc_build("run", cycle)
        self.assertEqual(result.returncode, 2)
        self.assertIn("cycle", result.stderr)

    def test_ubt_mode(self):
        b = Build(self.root)
        b.add(["write", self.root / "built.txt", "built"], status="built")
        prepared = b.write("prepared.json")
        fake_ubt = self.root / "fake_ubt.py"
        fake_ubt.write_text(FAKE_UBT)
        actions = self.root / "from ubt.json"

        result = ucc_build("ubt", "--actions", actions, "--jobs", "2", "--", sys.executable, fake_ubt, prepared,
                           "BlankCppEditor", "Win64", "-Project=C:\\some dir\\X.uproject")
        out = result.stdout.replace("\r\n", "\n")
        self.assertEqual(result.returncode, 0, out + result.stderr)
        self.assertIn("fake UBT planning: BlankCppEditor Win64 -Project=C:\\some dir\\X.uproject\n", out)
        self.assertIn("[1/1] Test built", out)
        self.assertLess(out.index("fake UBT planning"), out.index("[1/1] Test built"))
        self.assertEqual((self.root / "built.txt").read_text(), "built")
        self.assertFalse(actions.exists())  # deleted afterwards

        kept = ucc_build("ubt", "--actions", actions, "--keep-actions", "--", sys.executable, fake_ubt, prepared)
        self.assertEqual(kept.returncode, 0, kept.stdout + kept.stderr)
        self.assertTrue(actions.exists())

        # Without --actions the file goes to the temporary directory and is cleaned up.
        default = ucc_build("ubt", "--", sys.executable, fake_ubt, prepared)
        self.assertEqual(default.returncode, 0, default.stdout + default.stderr)
        self.assertIn("1 succeeded", default.stdout)

        # UBT's own failure is passed on and nothing runs, even with a stale action file around.
        (self.root / "built.txt").unlink()
        failed = ucc_build("ubt", "--actions", actions, "--", sys.executable, fake_ubt, prepared, "-Fail")
        self.assertEqual(failed.returncode, 6)
        self.assertFalse((self.root / "built.txt").exists())

    def stand_in(self, path: Path) -> Path:
        """A program at `path` that is this Python under another name."""
        path.parent.mkdir(parents=True, exist_ok=True)
        if sys.platform != "win32":
            os.symlink(sys.executable, path)
            return path
        # Windows loads a program's DLLs from the folder it is in, not from a link's target, and a
        # python.exe that cannot find its DLL stops at a system error box. So: a copy, with the
        # DLLs beside it, and PYTHONHOME (set by frontend_env) for its standard library.
        path = path.with_suffix(".exe")
        shutil.copy2(sys.executable, path)
        for dll in Path(sys.executable).parent.glob("*.dll"):
            shutil.copy2(dll, path.parent / dll.name)
        return path

    @staticmethod
    def frontend_env() -> dict:
        env = {k: v for k, v in os.environ.items() if not k.startswith("UCC_")}
        if sys.platform == "win32":
            env["PYTHONHOME"] = sys.base_prefix
        return env

    def test_frontend_route(self):
        clang_cl = self.stand_in(self.root / "llvm" / "clang-cl")
        shim = self.stand_in(self.root / "package" / "ucc-shim")
        b = Build(self.root)
        first = b.add(["who", self.root / "a.txt", "UCC_REAL_COMPILER"], status="a")
        second = b.add(["who", self.root / "b.txt", "UCC_REAL_COMPILER"], status="b")
        b.add(["who", self.root / "cl.txt", "UCC_REAL_COMPILER"], status="cl")  # another compiler
        link = b.add(["who", self.root / "link.txt", "UCC_REAL_COMPILER"], status="link")
        for i in (first, second, link):
            b.actions[i]["CommandPath"] = str(clang_cl)
        b.actions[link]["Type"] = "Link"
        env = self.frontend_env()
        result = ucc_build("run", b.write(), "--frontend", shim, env=env)
        out = result.stdout.replace("\r\n", "\n")
        self.assertEqual(result.returncode, 0, out + result.stderr)
        self.assertIn(f"ucc-build: our frontend: 2 of 3 compiles go to it, with {clang_cl} for what it cannot compile\n", out)
        for name in ("a.txt", "b.txt"):
            self.assertEqual((self.root / name).read_text().split("\n"), [shim.name, str(clang_cl)])
        # Not a clang-cl compile: run as written, and the variable reaches it too.
        self.assertEqual((self.root / "cl.txt").read_text().split("\n")[0], Path(sys.executable).name)
        self.assertEqual((self.root / "link.txt").read_text().split("\n")[0], clang_cl.name)

        # A clang-cl with ucc.cfg beside it is our shim already (install-toolchain.ps1): left alone.
        (clang_cl.parent / "ucc.cfg").write_text("frontend = 1\n")
        result = ucc_build("run", b.write(), "--frontend", shim, env=env)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("ucc-build: our frontend: the build's clang-cl is already our shim\n", result.stdout)
        self.assertEqual((self.root / "a.txt").read_text().split("\n"), [clang_cl.name, "<unset>"])

        # No clang-cl compiles at all (an MSVC build): nothing goes to the shim, and it says why.
        for action in b.actions:
            action["CommandPath"] = sys.executable
        result = ucc_build("run", b.write(), "--frontend", shim, env=env)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("our frontend: not used, this build does not compile with clang-cl", result.stdout)

    def test_compile_server(self):
        if UCC_SERVER is None:
            self.skipTest("no --ucc-server given")
        windows = sys.platform == "win32"
        endpoint = (rf"\\.\pipe\ucc-build-test-{os.getpid()}-{uuid.uuid4().hex[:8]}" if windows
                    else str(self.root / "ucc.sock"))
        env = {k: v for k, v in os.environ.items() if not k.startswith("UCC_")}
        env["UCC_ENDPOINT"] = endpoint
        work = self.root / "work dir"
        work.mkdir()
        b = Build(self.root)
        b.env = {"UCC_E2E_VAR": 'from "UBT"'}
        b.add(["write", self.root / "a.txt", "A"], status="a")
        b.add(["env", self.root / "env.txt", "UCC_E2E_VAR"], cwd=work, status="env")
        odd = ["two words", 'quo"te', "back\\slash\\", "caf\u00e9"]
        b.add(["args", self.root / "args.txt"] + odd, status="args")
        b.add(["join", self.root / "all.txt", self.root / "a.txt"], after=[0], status="join")
        b.add(["fail", "3", self.root / "bad.obj"], status="bad")
        link = b.add(["write", self.root / "link.txt", "L"], status="link")
        b.actions[link]["Type"] = "Link"
        try:
            report = self.root / "report.json"
            result = ucc_build("run", b.write(), "--server", UCC_SERVER, "--report", report, env=env)
            out = result.stdout.replace("\r\n", "\n")
            self.assertEqual(result.returncode, 1, out + result.stderr)
            self.assertIn("5 succeeded, 1 failed, 0 skipped", out)
            self.assertEqual((self.root / "all.txt").read_text(), "A")
            self.assertTrue((self.root / "link.txt").exists())
            value, cwd = (self.root / "env.txt").read_text().split("\n")
            self.assertEqual(value, 'from "UBT"')
            self.assertEqual(Path(cwd).resolve(), work.resolve())
            self.assertEqual((self.root / "args.txt").read_text(encoding="utf-8").split("\n"), odd)
            # Output still arrives with its action, a failure's included.
            self.assertIn("] Test a\nwrote a.txt\n", out)
            self.assertIn("to stdout\nerror: it failed\nucc-build: bad failed with exit code 3\n", out)
            if windows:
                # Every compile went through the server; the link did not.
                self.assertIn("ucc-build: the compile server ran 5 actions\n", out)
                stats = subprocess.run([str(UCC_SERVER), "--endpoint", endpoint, "--stats"], capture_output=True,
                                       text=True, timeout=60)
                self.assertIn("compiles=5", stats.stdout.split(), stats.stdout + stats.stderr)
                # The server sends back the CPU time each compiler used.
                cpu = {a["status"]: a["cpu_ms"] for a in json.loads(report.read_text(encoding="utf-8"))["action_list"]}
                # (A compile this short can take less than one tick of Windows' CPU clock, 15.6
                # ms, and be reported as 0: that it is reported is what is checked.)
                self.assertTrue(all(isinstance(ms, int) and ms >= 0 for ms in cpu.values()), cpu)
            else:
                self.assertIn("the compile server ran 0 actions; 5 ran here because it could not take them", out)
        finally:
            subprocess.run([str(UCC_SERVER), "--endpoint", endpoint, "--stop"], capture_output=True, timeout=60)


def main() -> int:
    global UCC_BUILD, UCC_SERVER
    parser = argparse.ArgumentParser()
    parser.add_argument("--ucc-build", required=True)
    parser.add_argument("--ucc-server")
    args, rest = parser.parse_known_args()
    UCC_BUILD = Path(args.ucc_build).resolve()
    UCC_SERVER = Path(args.ucc_server).resolve() if args.ucc_server else None
    return 0 if unittest.main(argv=[sys.argv[0]] + rest, exit=False).result.wasSuccessful() else 1


if __name__ == "__main__":
    sys.exit(main())
