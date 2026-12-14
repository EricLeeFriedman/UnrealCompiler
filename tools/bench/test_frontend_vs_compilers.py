"""Tests for frontend_vs_compilers.py that run anywhere (no engine, compilers or builds needed).

    python -m unittest discover -s tools/bench -p "test_frontend*"
"""
from __future__ import annotations

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import frontend_vs_compilers as fvc  # noqa: E402

JOB_LINE = ("job D:/x/000_MallocTBB.cpp.job parse 0.2681 sema 0.0409 records 0 laid_out 0 instances 0 laid_out 0 types 23094 "
            "functions 1255 generated 1254 pp 0.1595 begin 0.0027 errors 0\n")

TIME_REPORT = """===-------------------------------------------------------------------------===
                          Pass execution timing report
===-------------------------------------------------------------------------===
   0.6719 ( 20.1%)   0.0625 ( 26.7%)   0.7344 ( 20.5%)   0.6422 ( 17.0%)  InstCombinePass
===-------------------------------------------------------------------------===
                               Clang time report
===-------------------------------------------------------------------------===
  Total Execution Time: 8.2344 seconds (8.3725 wall clock)

   ---User Time---   --System Time--   --User+System--   ---Wall Time---  --- Name ---
   3.8750 ( 51.6%)   0.2656 ( 37.0%)   4.1406 ( 50.3%)   4.2627 ( 50.9%)  Optimizer
   3.3281 ( 44.3%)   0.4219 ( 58.7%)   3.7500 ( 45.5%)   3.7745 ( 45.1%)  Machine code generation
   0.3125 (  4.2%)   0.0312 (  4.3%)   0.3438 (  4.2%)   0.3353 (  4.0%)  Front end
   7.5156 (100.0%)   0.7188 (100.0%)   8.2344 (100.0%)   8.3725 (100.0%)  Total
"""


class HelperTests(unittest.TestCase):
    def test_job_line(self):
        r = fvc.parse_job_line("noise\n" + JOB_LINE)
        self.assertEqual(r["pp_s"], 0.1595)
        self.assertEqual(r["parse_s"], round(0.2681 - 0.1595, 4))
        self.assertEqual(r["sema_ir_s"], 0.0409)
        self.assertEqual((r["functions"], r["generated"], r["errors"]), (1255, 1254, 0))
        self.assertIsNone(fvc.parse_job_line("pass 0 parse 1 sema 2\n"))

    def test_time_report(self):
        self.assertEqual(fvc.parse_time_report(TIME_REPORT), {"optimize_s": 4.2627, "codegen_s": 3.7745, "read_s": 0.3353})
        self.assertEqual(fvc.parse_time_report("no report"), {})

    def test_obj_key(self):
        cache = r"D:\r\bench-results\quick-cache\clang\t\Engine\UnrealEditorNU\Development\Core\MallocTBB.cpp.obj"
        tree = '"../Intermediate/Build/Win64/x64/UnrealEditorNU/Development/Core/MallocTBB.cpp.obj"'
        self.assertEqual(fvc.obj_key(cache), fvc.obj_key(tree))
        self.assertEqual(fvc.obj_key(tree), "unrealeditornu/development/core/malloctbb.cpp.obj")

    def test_counted_and_median(self):
        runs = [{"warmup": True, "exit_code": 0, "wall_s": 9.0}, {"exit_code": 0, "wall_s": 3.0, "missing": 0},
                {"exit_code": 1, "wall_s": 1.0}, {"exit_code": 0, "wall_s": 5.0, "missing": 0}]
        self.assertEqual([r["wall_s"] for r in fvc.counted(runs)], [3.0, 5.0])
        self.assertEqual(fvc.median([3.0, None, 5.0]), 4.0)
        self.assertIsNone(fvc.median([None]))

    def test_plan_action(self):
        a = fvc.plan_action(3, [r"C:\bin\tool.exe", "-c", "a b.ll"], r"D:\r", "a.cpp", [r"D:\o.obj"], [2])
        self.assertEqual(a["CommandPath"], r"C:\bin\tool.exe")
        self.assertEqual(a["CommandArguments"], '-c "a b.ll"')
        self.assertEqual((a["Id"], a["PrerequisiteActions"], a["ProducedItems"]), (3, [2], [r"D:\o.obj"]))

    def test_frontend_debug_flag(self):
        import argparse
        job = {"name": "a", "index": 0}
        on = argparse.Namespace(ucc_frontend="ucc-frontend.exe", no_debug=False)
        off = argparse.Namespace(ucc_frontend="ucc-frontend.exe", no_debug=True)
        self.assertNotIn("--no-debug-info", fvc.frontend_command(on, Path("w"), job))
        self.assertEqual(fvc.frontend_command(off, Path("w"), job)[-1], "--no-debug-info")

    def test_our_pch(self):
        import argparse
        import tempfile
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            jobs = []
            for i, (main, opt) in enumerate([("a.cpp", "x"), ("b.cpp", "y"), ("c.cpp", "x")]):
                f = root / f"{i}.job"
                f.write_text(f"define {opt}\nmain {main}\ninclude PCH.h\n", encoding="utf-8")
                jobs.append({"name": f"{i:03d}_{main}", "index": i, "job_file": str(f), "clang": {"source": main, "exe": "cl", "args": "", "cwd": d, "outputs": []}, "msvc": {"source": main, "exe": "cl", "args": "", "cwd": d, "outputs": []}})
            self.assertEqual([[j["index"] for j in g] for g in fvc.our_pch_groups(jobs)], [[0, 2], [1]])
            args = argparse.Namespace(ucc_frontend="ucc-frontend.exe", no_debug=False, with_pch=True, clang="clang.exe")
            pchs = fvc.prepare_our_pch(args, root, jobs)
            self.assertEqual(len(pchs), 2)
            self.assertIn("--pch-out", pchs[0]["command"])
            self.assertEqual(fvc.frontend_command(args, root, jobs[2])[-3:], ["--pch", fvc.windows_path(root / "pch" / "00.pch"), "--pch-obj"])
            plans = {}
            fvc.write_plans.__globals__["save"] = lambda work, name, doc: plans.setdefault(name, doc)
            try:
                fvc.write_plans(args, root, jobs, {"clang": [], "msvc": []}, pchs)
            finally:
                fvc.write_plans.__globals__["save"] = fvc.save
            ours = {a["Id"]: a for a in plans["plans/ours.json"]["Actions"]}
            self.assertEqual((ours[0]["PrerequisiteActions"], ours[2]["PrerequisiteActions"], ours[4]["PrerequisiteActions"]), ([6], [8], [6]))

    def test_without_debug(self):
        import tempfile
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            shared = root / "Mod.Shared.rsp"
            shared.write_text("/Ox\n/Z7\n-fstandalone-debug\n/Zp8\n", encoding="utf-8")
            own = root / "a.cpp.obj.rsp"
            own.write_text(f'"a.cpp"\n@"{fvc.windows_path(shared)}"\n'
                           f'/FI"{fvc.windows_path(root / "PCH.Mod.h")}"\n'
                           '-Xclang -gcodeview-ghash\n', encoding="utf-8")
            done = {}
            args = fvc.without_debug(f'@"{fvc.windows_path(own)}" ', root / "out", done)
            self.assertEqual(len(done), 2)
            new_own = Path(args.split('"')[1])
            text = new_own.read_text(encoding="utf-8")
            self.assertNotIn("gcodeview", text)
            new_shared = Path(text.split("@")[1].split('"')[1])
            self.assertEqual(new_shared.read_text(encoding="utf-8").split(), ["/Ox", "/Zp8"])
            action = {"args": f'@"{fvc.windows_path(own)}"'}
            pch = {"outputs": [str(root / "PCH.Mod.h.obj"), str(root / "PCH.Mod.h.pch")]}
            other = {"outputs": [str(root / "PCH.Other.h.obj")]}
            self.assertTrue(fvc.uses_pch(action, pch))
            self.assertFalse(fvc.uses_pch(action, other))


if __name__ == "__main__":
    unittest.main()
