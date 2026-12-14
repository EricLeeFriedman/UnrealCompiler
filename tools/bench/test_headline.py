"""Tests for headline.py that run anywhere: the commands of each row, in a dry run.

    python -m unittest discover -s tools/bench -p "test_headline*"
"""
from __future__ import annotations

import argparse
import contextlib
import io
import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import headline  # noqa: E402


def dry_run(row: str, *extra: str) -> dict:
    """The results.json of a dry run of one row."""
    with tempfile.TemporaryDirectory() as results:
        with contextlib.redirect_stdout(io.StringIO()):
            code = headline.main(["--engine", "/E", "--results", results, "--dry-run", "run", row, *extra])
        assert code == 0
        (out,) = Path(results).glob(f"*-{row}/results.json")
        return json.loads(out.read_text(encoding="utf-8"))


class RowTests(unittest.TestCase):
    def test_stock_rows_are_one_ubt_build(self):
        for row, compiler in (("msvc", []), ("clang-cl", ["-Compiler=Clang"]), ("drop-in", ["-Compiler=ClangCustom"])):
            (rep,) = dry_run(row)["reps"]
            (step,) = rep["steps"]
            command = step["command"]
            self.assertEqual(step["step"], "build")
            self.assertEqual(command[1:4], ["BlankCppEditor", "Win64", "Development"])
            for flag in ["-NoDebugInfo", "-MaxParallelActions=12", *compiler]:
                self.assertIn(flag, command, row)
            self.assertNotIn("-DisableUnity", command)
            self.assertNotIn("-Timing", command)
        self.assertNotIn("-Compiler=Clang", dry_run("msvc")["reps"][0]["steps"][0]["command"])

    def test_ours_times_export_plan_and_build(self):
        result = dry_run("ours")
        steps = result["reps"][0]["steps"]
        self.assertEqual([s["step"] for s in steps], ["export", "plan", "build"])
        export, plan, build = (s["command"] for s in steps)
        self.assertTrue(any(a.startswith("-WriteOutdatedActions=") for a in export))
        self.assertIn("-NoDebugInfo", export)
        self.assertIn("plan", plan)
        for flag in ("--pch", "--stub-pch", "--share-inline", "--debug-info"):
            self.assertNotIn(flag, plan)
        self.assertEqual(build[build.index("build"):][:4], ["build", "--jobs", "12", "--fallback"])
        self.assertNotIn("--history", build)
        self.assertFalse(result["history"])

    def test_history_only_when_asked(self):
        build = dry_run("ours", "--history")["reps"][0]["steps"][-1]["command"]
        self.assertTrue(build[build.index("--history") + 1].endswith("ucc-build-history.txt"))

    def test_jobs_and_repeat(self):
        with tempfile.TemporaryDirectory() as results:
            with contextlib.redirect_stdout(io.StringIO()):
                headline.main(["--engine", "/E", "--results", results, "--jobs", "8", "--dry-run", "run", "msvc", "--repeat", "3"])
            result = json.loads(next(Path(results).glob("*-msvc/results.json")).read_text(encoding="utf-8"))
        self.assertEqual(len(result["reps"]), 3)
        self.assertIn("-MaxParallelActions=8", result["reps"][0]["steps"][0]["command"])

    def test_all_interleaves_rows(self):
        out = io.StringIO()
        with tempfile.TemporaryDirectory() as results:
            with contextlib.redirect_stdout(out):
                self.assertEqual(headline.main(["--engine", "/E", "--results", results, "--dry-run", "run", "all", "--repeat", "2"]), 0)
            self.assertEqual(sorted(p.name.split("-", 2)[2] for p in Path(results).iterdir()), sorted(headline.ROWS))
        order = [line.split(",")[0] for line in out.getvalue().splitlines() if "clean (not timed)" in line]
        self.assertEqual(order, headline.ROWS * 2)


class CheckTests(unittest.TestCase):
    def test_check_runs_core_tests_and_smoke_filter(self):
        out = io.StringIO()
        with tempfile.TemporaryDirectory() as results, contextlib.redirect_stdout(out):
            self.assertEqual(headline.main(["--engine", "/E", "--results", results, "--dry-run", "check"]), 0)
        line = out.getvalue()
        self.assertIn("--tests System.Core", line)
        self.assertIn("--filters Smoke", line)


class FullBuildOptionTests(unittest.TestCase):
    def test_history_args(self):
        import full_build
        self.assertEqual(full_build.history_args(argparse.Namespace(history=None)), [])
        self.assertEqual(full_build.history_args(argparse.Namespace(history="h.txt")), ["--history", "h.txt"])


if __name__ == "__main__":
    unittest.main()
