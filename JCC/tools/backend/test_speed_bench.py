"""Tests for speed_bench.py that run anywhere: the comparison, and a run of a stand-in program.

    python -m unittest discover -s tools/backend -p "test_*.py"
"""
from __future__ import annotations

import io
import json
import os
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import speed_bench  # noqa: E402

MS = 1000000


def write_results(folder, builds):
    """builds: {label: [run {kernel: milliseconds or (milliseconds, checksum)}]}"""
    for label, runs in builds.items():
        os.makedirs(os.path.join(folder, label))
        for index, run in enumerate(runs):
            kernels = []
            for name, value in run.items():
                ms, checksum = value if isinstance(value, tuple) else (value, "00aa")
                kernel = {"name": name, "checksum": checksum, "ns": [int(ms * MS * 1.5), int(ms * MS), int(ms * MS * 1.1)]}
                if isinstance(checksum, float):
                    kernel.update(checksum="", value=checksum)
                if name.startswith("tasks"):
                    kernel["threaded"] = True
                kernels.append(kernel)
            Path(folder, label, "run-%d.json" % (index + 1)).write_text(json.dumps({"benchmark": "data", "kernels": kernels}), encoding="utf-8")


class Compare(unittest.TestCase):
    def report(self, builds, **options):
        with tempfile.TemporaryDirectory() as folder:
            write_results(folder, builds)
            return speed_bench.compare(speed_bench.read_results(folder), "llvm-O2", **options)

    def test_a_kernel_is_its_fastest_repetition_averaged_over_runs(self):
        report = self.report({"llvm-O2": [{"sort": 100}, {"sort": 104}], "ours": [{"sort": 153}, {"sort": 153}]})
        self.assertEqual(report["builds"]["llvm-O2"]["sort"]["ns"], 102 * MS)
        self.assertAlmostEqual(report["builds"]["llvm-O2"]["sort"]["noise"], 0.04)
        self.assertAlmostEqual(report["builds"]["ours"]["sort"]["ratio"], 1.5)

    def test_the_bar_is_on_the_mean_and_on_each_kernel(self):
        builds = {"llvm-O2": [{"sort": 100, "hash": 100}] * 2, "ours": [{"sort": 160, "hash": 90}] * 2}
        report = self.report(builds, candidate="ours", bar=1.25)
        self.assertAlmostEqual(report["means"]["ours"], 1.2)
        self.assertEqual([v["pass"] for v in report["verdicts"]], [True, True, False, True])
        self.assertEqual(report["verdicts"][2]["kernels"], ["sort"])
        self.assertTrue(self.report(builds, candidate="ours", bar=1.6)["pass"])
        self.assertFalse(self.report(builds, candidate="ours", bar=1.1)["verdicts"][1]["pass"])

    def test_one_percent_is_the_bar(self):
        self.assertTrue(self.report({"llvm-O2": [{"sort": 1000}] * 2, "ours": [{"sort": 1009}] * 2}, candidate="ours")["pass"])
        self.assertFalse(self.report({"llvm-O2": [{"sort": 1000}] * 2, "ours": [{"sort": 1012}] * 2}, candidate="ours")["pass"])

    def test_runs_that_are_too_far_apart_or_too_few_settle_nothing(self):
        apart = {"llvm-O2": [{"sort": 1000}, {"sort": 1060}], "ours": [{"sort": 1010}, {"sort": 1050}]}
        report = self.report(apart, candidate="ours")
        self.assertEqual(report["verdicts"][-1]["kernels"], ["sort"])
        self.assertFalse(report["pass"])
        self.assertFalse(self.report({"llvm-O2": [{"sort": 1000}], "ours": [{"sort": 1000}]}, candidate="ours")["pass"])
        # The same spread over more runs is known better: twice sqrt(2) * 0.5% / sqrt(9).
        many = {"llvm-O2": [{"sort": 995}, {"sort": 1005}] * 5, "ours": [{"sort": 995}, {"sort": 1005}] * 5}
        report = self.report(many, candidate="ours")
        self.assertAlmostEqual(report["builds"]["ours"]["sort"]["within"], 2 * 2 ** 0.5 * 0.005 / 3)
        self.assertTrue(report["pass"])

    def test_a_plain_kernel_with_an_intrinsics_form_is_shown_but_not_counted(self):
        builds = {"llvm-O2": [{"cull": 100, "cull.simd": 100, "sort": 100}] * 2, "ours": [{"cull": 190, "cull.simd": 100, "sort": 100}] * 2}
        report = self.report(builds, candidate="ours")
        self.assertEqual(report["counted"], ["cull.simd", "sort"])
        self.assertAlmostEqual(report["means"]["ours"], 1.0)
        self.assertTrue(report["pass"])
        self.assertFalse(self.report(builds, candidate="ours", count_plain=True, bar=1.2)["pass"])

    def test_a_different_checksum_fails(self):
        builds = {"llvm-O2": [{"sort": (100, "00aa")}] * 2, "ours": [{"sort": (100, "00ab")}] * 2}
        report = self.report(builds, candidate="ours")
        self.assertFalse(report["pass"])
        self.assertIn("ours sort", report["verdicts"][0]["what"])

    def test_a_floating_point_answer_may_differ_in_its_last_bits(self):
        builds = {"llvm-O2": [{"math": (100, 1234.5)}] * 2, "ours": [{"math": (100, 1234.5000001)}] * 2}
        self.assertTrue(self.report(builds, candidate="ours")["pass"])
        builds["ours"] = [{"math": (100, 1234.6)}] * 2
        self.assertFalse(self.report(builds, candidate="ours")["pass"])

    def test_a_kernel_that_uses_threads_is_held_to_the_bar_by_itself(self):
        builds = {"llvm-O2": [{"sort": 100, "tasks": 100}] * 2, "ours": [{"sort": 100, "tasks": 140}] * 2}
        report = self.report(builds, candidate="ours")
        self.assertEqual(report["counted"], ["sort"])
        self.assertAlmostEqual(report["means"]["ours"], 1.0)
        self.assertFalse(report["pass"])
        self.assertEqual([v["kernels"] for v in report["verdicts"] if "threads" in v["what"]], [["tasks"]])
        builds["ours"] = [{"sort": 100, "tasks": 100.5}] * 2
        self.assertTrue(self.report(builds, candidate="ours")["pass"])

    def test_a_kernel_the_candidate_did_not_run_fails(self):
        report = self.report({"llvm-O2": [{"sort": 100, "hash": 100}] * 2, "ours": [{"sort": 100}] * 2}, candidate="ours")
        self.assertFalse(report["pass"])
        self.assertIn("not run: hash", report["verdicts"][-2]["what"])

    def test_every_kernel_must_separate_two_levels_by_more_than_its_noise(self):
        builds = {"llvm-O2": [{"sort": 100, "hash": 100}, {"sort": 101, "hash": 103}],
                  "llvm-O1": [{"sort": 120, "hash": 102}, {"sort": 120, "hash": 102}]}
        report = self.report(builds, separates="llvm-O1")
        self.assertFalse(report["pass"])
        self.assertEqual(report["verdicts"][-1]["kernels"], ["hash"])
        builds["llvm-O1"] = [{"sort": 120, "hash": 110}] * 2
        self.assertTrue(self.report(builds, separates="llvm-O1")["pass"])
        one_run = {"llvm-O2": [{"sort": 100}], "llvm-O1": [{"sort": 120}]}
        self.assertFalse(self.report(one_run, separates="llvm-O1")["pass"])

    def test_missing_builds_are_errors(self):
        with self.assertRaises(ValueError):
            self.report({"msvc": [{"sort": 100}]})
        with self.assertRaises(ValueError):
            self.report({"llvm-O2": [{"sort": 100}]}, candidate="ours")

    def test_the_printed_table(self):
        out = io.StringIO()
        builds = {"llvm-O2": [{"cull": 100, "cull.simd": 50, "sort": 100}] * 2, "ours": [{"cull": 300, "cull.simd": 60, "sort": 250}] * 2}
        speed_bench.print_report(self.report(builds, candidate="ours"), out)
        text = out.getvalue()
        self.assertIn("| (cull) | 100.0 | 3.000x ±0.0% | 0.0% |", text)
        self.assertIn("| cull.simd | 50.0 | 1.200x ±0.0% | 0.0% |", text)
        self.assertIn("| Geometric mean |  | 1.732x | |", text)
        self.assertIn("FAIL: ours is within 1.01x of llvm-O2 over the counted kernels (1.732x)", text)
        self.assertIn("FAIL: each counted kernel of ours, and each that uses threads, is within 1.01x: not cull.simd, sort\n", text)


class Run(unittest.TestCase):
    def test_runs_a_stand_in_program_and_keeps_what_it_records(self):
        with tempfile.TemporaryDirectory() as folder:
            program = os.path.join(folder, "program.py")
            Path(program).write_text(
                "import json, sys\n"
                "json.dump({'kernels': [{'name': 'sort', 'checksum': '01', 'ns': [5, 4]}]}, open(sys.argv[sys.argv.index('--json') + 1], 'w'))\n",
                encoding="utf-8")
            out = os.path.join(folder, "results")
            self.assertEqual(speed_bench.main(["run", "--label", "msvc", "--out", out, "--", sys.executable, program]), 0)
            self.assertEqual(sorted(os.listdir(os.path.join(out, "msvc"))), ["run-1.json", "run-2.json"])
            self.assertEqual(speed_bench.read_results(out)["msvc"][0], {"sort": ("01", 4, False)})
            self.assertEqual(speed_bench.main(["run", "--label", "msvc", "--out", out, "--add", "--runs", "1", "--", sys.executable, program]), 0)
            self.assertEqual(sorted(os.listdir(os.path.join(out, "msvc"))), ["run-1.json", "run-2.json", "run-3.json"])
            # A program that records nothing, or fails, is refused, and an earlier run's file does not stand in for it.
            self.assertEqual(speed_bench.main(["run", "--label", "msvc", "--out", out, "--", sys.executable, "-c", "pass"]), 1)
            self.assertFalse(os.path.exists(os.path.join(out, "msvc", "run-1.json")))
            self.assertEqual(speed_bench.main(["run", "--label", "msvc", "--out", out]), 2)


if __name__ == "__main__":
    unittest.main()
