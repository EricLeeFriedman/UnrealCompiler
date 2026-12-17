"""Tests for editor_speed.py that run anywhere: the comparison, and a run of a stand-in workload.

    python -m unittest discover -s tools/backend -p "test_*.py"
"""
from __future__ import annotations

import io
import os
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import editor_speed  # noqa: E402

NAMES = "EVENTS,FrameTime,GameThreadTime,RenderThreadTime"


def recorded(game_thread_times, names_at_end=True):
    """A file as the CSV profiler writes it."""
    lines = [NAMES]
    for index, value in enumerate(game_thread_times):
        lines.append("%s,33.33,%s,5.0" % ("Start;Loaded" if index == 0 else "", value))
    if names_at_end:
        lines.append(NAMES)
    lines.append("[Platform],Windows,[Config],Development,[BuildVersion],x")
    return "\n".join(lines) + "\n"


def write_results(folder, builds):
    for label, runs in builds.items():
        os.makedirs(os.path.join(folder, label))
        for index, times in enumerate(runs):
            Path(folder, label, "run-%d.csv" % (index + 1)).write_text(recorded(times), encoding="utf-8")


class ReadFrames(unittest.TestCase):
    def test_reads_one_value_a_frame_and_nothing_else(self):
        with tempfile.TemporaryDirectory() as folder:
            path = os.path.join(folder, "a.csv")
            Path(path).write_text(recorded([10, 11.5, 12]), encoding="utf-8")
            self.assertEqual(editor_speed.read_frames(path), [10.0, 11.5, 12.0])
            self.assertEqual(editor_speed.read_frames(path, "FrameTime"), [33.33] * 3)
            Path(path).write_text(recorded([10, 12], names_at_end=False), encoding="utf-8")
            self.assertEqual(editor_speed.read_frames(path), [10.0, 12.0])

    def test_a_file_without_the_metric_is_an_error(self):
        with tempfile.TemporaryDirectory() as folder:
            path = os.path.join(folder, "a.csv")
            Path(path).write_text("A,B\n1,2\n", encoding="utf-8")
            with self.assertRaises(ValueError):
                editor_speed.read_frames(path)


class Compare(unittest.TestCase):
    def report(self, builds, **options):
        with tempfile.TemporaryDirectory() as folder:
            write_results(folder, builds)
            return editor_speed.compare(editor_speed.read_results(folder, warmup=2), "llvm-O2", **options)

    def test_warm_up_frames_are_not_counted(self):
        report = self.report({"llvm-O2": [[500, 500, 10, 10, 10], [500, 500, 10, 10, 10]]})
        self.assertEqual(report["labels"]["llvm-O2"]["median"], 10.0)
        self.assertEqual(report["noise"], 0.0)

    def test_ratio_noise_and_the_bar(self):
        builds = {"llvm-O2": [[0, 0, 10, 10, 10], [0, 0, 10.2, 10.2, 10.2]],
                  "ours": [[0, 0, 12, 12, 12], [0, 0, 12, 12, 12]],
                  "slow": [[0, 0, 14, 14, 14], [0, 0, 14, 14, 14]]}
        report = self.report(builds, candidate="ours")
        self.assertAlmostEqual(report["labels"]["ours"]["ratio"], 12 / 10.1)
        self.assertAlmostEqual(report["noise"], 0.02)
        self.assertTrue(report["pass"])
        self.assertFalse(self.report(builds, candidate="slow")["pass"])
        self.assertTrue(self.report(builds, candidate="slow", bar=1.5)["pass"])

    def test_a_workload_must_separate_two_levels_by_more_than_its_noise(self):
        quiet = {"llvm-O2": [[0, 0, 10, 10], [0, 0, 10.1, 10.1]], "llvm-O1": [[0, 0, 11, 11], [0, 0, 11, 11]]}
        self.assertTrue(self.report(quiet, separates="llvm-O1")["pass"])
        noisy = {"llvm-O2": [[0, 0, 10, 10], [0, 0, 12, 12]], "llvm-O1": [[0, 0, 11.5, 11.5], [0, 0, 11.5, 11.5]]}
        self.assertFalse(self.report(noisy, separates="llvm-O1")["pass"])
        one_run = {"llvm-O2": [[0, 0, 10, 10]], "llvm-O1": [[0, 0, 11, 11]]}
        self.assertFalse(self.report(one_run, separates="llvm-O1")["pass"])

    def test_missing_builds_are_errors(self):
        with self.assertRaises(ValueError):
            self.report({"msvc": [[0, 0, 10]]})
        with self.assertRaises(ValueError):
            self.report({"llvm-O2": [[0, 0, 10]]}, candidate="ours")

    def test_the_printed_table(self):
        out = io.StringIO()
        editor_speed.print_report(self.report({"llvm-O2": [[0, 0, 10, 10]] * 2, "ours": [[0, 0, 13, 13]] * 2}, candidate="ours"), "GameThreadTime", out)
        self.assertIn("| ours | 2 | 13.00 | 13.00 | 1.30x | 0.0% |", out.getvalue())
        self.assertIn("FAIL: ours is within 1.25x of llvm-O2", out.getvalue())


class Run(unittest.TestCase):
    def test_runs_a_stand_in_workload_and_keeps_what_it_records(self):
        with tempfile.TemporaryDirectory() as folder:
            csv_dir = os.path.join(folder, "Saved")
            workload = os.path.join(folder, "workload.py")
            Path(workload).write_text(
                "import os, sys, time\n"
                "frames = int([a for a in sys.argv if a.startswith('-csvCaptureFrames=')][0].split('=')[1])\n"
                "os.makedirs(%r, exist_ok=True)\n"
                "open(os.path.join(%r, 'Profile(%%d).csv' %% time.time_ns()), 'w').write(\n"
                "    'EVENTS,GameThreadTime\\n' + ',20\\n' * frames + '[Platform],Windows\\n')\n" % (csv_dir, csv_dir), encoding="utf-8")
            out = os.path.join(folder, "results")
            arguments = ["run", "--label", "msvc", "--exe", sys.executable, "--csv-dir", csv_dir, "--out", out, "--frames", "30", "--warmup", "10"]
            self.assertEqual(editor_speed.main(arguments + ["--", workload]), 0)
            self.assertEqual(sorted(os.listdir(os.path.join(out, "msvc"))), ["run-1.csv", "run-2.csv"])
            self.assertEqual(editor_speed.read_results(out, warmup=10)["msvc"][0]["frames"], 20)
            # A run that records fewer frames than the warm-up is refused.
            self.assertEqual(editor_speed.main(arguments[:-4] + ["--frames", "5", "--warmup", "10", "--", workload]), 1)
            # A run that records nothing is refused.
            self.assertEqual(editor_speed.main(arguments + ["--", "-c", "pass"]), 1)


if __name__ == "__main__":
    unittest.main()
