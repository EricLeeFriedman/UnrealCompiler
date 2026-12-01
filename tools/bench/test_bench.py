"""Tests for bench.py that run anywhere (no engine needed).

    python -m unittest discover -s tools/bench
"""
from __future__ import annotations

import io
import json
import os
import sys
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import bench  # noqa: E402

UBT_LOG = r"""
[00:00:00] Using bundled DotNet SDK version: 8.0.300
[00:00:01] Using Visual Studio 2022 14.38.33130 toolchain (C:\VS\VC\Tools\MSVC\14.38.33130) and Windows 10.0.22621.0 SDK (C:\Program Files (x86)\Windows Kits\10).
[00:00:02] [1/3] Compile [x64] Module.Core.1.cpp
time(C:\VS\bin\Hostx64\x64\c1xx.dll)=1.50000s < 1 - 2 > BB [D:\UE\Module.Core.1.cpp]
time(C:\VS\bin\Hostx64\x64\c2.dll)=0.75000s < 3 - 4 > BB [D:\UE\Module.Core.1.cpp]
[00:00:03] [2/3] Compile [x64] Actor.cpp
time(C:\VS\bin\Hostx64\x64\c1xx.dll)=0.50000s < 1 - 2 > BB [D:\UE\Actor.cpp]
time(C:\VS\bin\Hostx64\x64\c2.dll)=0.25000s < 3 - 4 > BB [D:\UE\Actor.cpp]
[00:00:04] [3/3] Link [x64] UnrealEditor-Engine.dll
[00:00:05] Total time in Unreal Build Accelerator local executor: 4.12 seconds
[00:00:05] Total execution time: 5.50 seconds
"""


class ParseTests(unittest.TestCase):
    def test_ubt_log(self):
        r = bench.parse_ubt_log(UBT_LOG)
        self.assertEqual(r["actions"], 3)
        self.assertEqual(r["ubt_total_s"], 5.5)
        self.assertIn(("Total time in Unreal Build Accelerator local executor", 4.12), r["ubt_totals"])
        self.assertEqual(r["msvc_frontend_s"], 2.0)
        self.assertEqual(r["msvc_backend_s"], 1.0)
        self.assertTrue(any("Visual Studio 2022" in l for l in r["toolchain_lines"]))

    def test_bt_from_timing_files(self):
        with tempfile.TemporaryDirectory() as d:
            f = Path(d) / "A.cpp.timing"
            f.write_text(UBT_LOG)
            r = bench.sum_bt_files([f])
            self.assertEqual((r["msvc_frontend_s"], r["msvc_backend_s"]), (2.0, 1.0))
            self.assertEqual(bench.sum_bt_files([]), {})

    def test_ubt_log_without_bt(self):
        r = bench.parse_ubt_log("Total execution time: 1.00 seconds\n")
        self.assertIsNone(r["msvc_frontend_s"])
        self.assertEqual(r["actions"], 0)

    def test_time_trace_aggregate(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            for i, (fe, be) in enumerate([(2_000_000, 1_000_000), (500_000, 250_000)]):
                (root / f"m{i}").mkdir()
                (root / f"m{i}" / "A.cpp.json").write_text(json.dumps({"traceEvents": [
                    {"name": "Total Frontend", "ph": "X", "dur": fe},
                    {"name": "Total Backend", "ph": "X", "dur": be},
                    {"name": "Source", "ph": "X", "dur": 99},
                ]}))
            files = list(bench.iter_new_files(root, "*.cpp.json", True, 0))
            res = bench.aggregate_time_traces(files, root, root / "out", keep=1)
            self.assertEqual(res["time_traces"], 2)
            self.assertEqual(res["clang_frontend_s"], 2.5)
            self.assertEqual(res["clang_backend_s"], 1.25)
            self.assertEqual(len(list((root / "out" / "slowest").rglob("*.json"))), 1)


class ConfigTests(unittest.TestCase):
    def test_deep_merge(self):
        a = {"x": {"y": 1, "z": 2}, "l": [1]}
        self.assertEqual(bench.deep_merge(a, {"x": {"z": 3}, "l": [2]}), {"x": {"y": 1, "z": 3}, "l": [2]})

    def test_default_config_is_consistent(self):
        cfg = bench.load_config(None)
        for name, proj in cfg["projects"].items():
            self.assertEqual(set(proj["touch"]), set(bench.TOUCH_TARGET.values()), name)
        for key in ("projects", "toolchains", "unity"):
            self.assertTrue(set(cfg["defaults"][key]) <= set(cfg[key]))
        self.assertTrue(set(cfg["defaults"]["scenarios"]) <= set(bench.ALL_SCENARIOS))


class ToolchainCheckTests(unittest.TestCase):
    def checks(self, toolsets):
        """toolsets: {folder name: cl.exe product version or None}"""
        with tempfile.TemporaryDirectory() as d:
            vs = Path(d) / "VS2026"
            for folder in toolsets:
                cl = vs / "VC" / "Tools" / "MSVC" / folder / "bin" / "Hostx64" / "x64" / "cl.exe"
                cl.parent.mkdir(parents=True)
                cl.write_text("")
            (Path(d) / "Windows Kits" / "10" / "Include" / "10.0.22621.0").mkdir(parents=True)
            saved = (bench.find_visual_studio, bench.cl_product_version, dict(os.environ))
            bench.find_visual_studio = lambda: [vs]
            bench.cl_product_version = lambda p: toolsets[p.parents[3].name]
            os.environ["ProgramFiles(x86)"] = d
            os.environ["ProgramFiles"] = d
            try:
                return {label: (ok, detail) for label, ok, detail in
                        bench.toolchain_checks(bench.load_config(None), {"toolchains": ["msvc"]})}
            finally:
                bench.find_visual_studio, bench.cl_product_version = saved[0], saved[1]
                os.environ.clear()
                os.environ.update(saved[2])

    LABEL = "MSVC toolset (UBT's pick)"

    def test_serviced_14_50_folder_is_picked(self):
        # VS servicing keeps the folder at 14.50.35717 but updates cl.exe; UBT bans by cl.exe.
        c = self.checks({"14.44.35207": (14, 44, 35207), "14.50.35717": (14, 50, 35739),
                         "14.52.37025": (14, 52, 37025)})
        ok, detail = c[self.LABEL]
        self.assertTrue(ok, detail)
        self.assertIn("UBT will use 14.50.35717", detail)
        self.assertIn("14.44.35207 (cl.exe 14.44.35207, banned)", detail)
        self.assertIn("14.52.37025 (cl.exe 14.52.37025, not preferred)", detail)
        self.assertTrue(c["Windows SDK >= 10.0.22621.0"][0])
        self.assertNotIn("clang-cl 20.1.8", c)

    def test_falls_back_to_serviced_14_44(self):
        ok, detail = self.checks({"14.44.35207": (14, 44, 35222), "14.50.35717": (14, 50, 35717)})[self.LABEL]
        self.assertTrue(ok)
        self.assertIn("UBT will use 14.44.35207", detail)

    def test_only_banned_or_unpreferred_fails(self):
        ok, detail = self.checks({"14.50.35717": (14, 50, 35717), "14.52.37025": (14, 52, 37025)})[self.LABEL]
        self.assertFalse(ok)
        self.assertIn("update VS 2026", detail)

    def test_falls_back_to_folder_name(self):
        self.assertTrue(self.checks({"14.50.35725": None})[self.LABEL][0])


class DistributedCheckTests(unittest.TestCase):
    def test_reports_settings_and_requires_local_flags(self):
        with tempfile.TemporaryDirectory() as d:
            xml = Path(d) / "Unreal Engine" / "UnrealBuildTool" / "BuildConfiguration.xml"
            xml.parent.mkdir(parents=True)
            xml.write_text(
                '<?xml version="1.0" encoding="utf-8" ?>'
                '<Configuration xmlns="https://www.unrealengine.com/BuildConfiguration">'
                '<BuildConfiguration><bAllowXGE>true</bAllowXGE><MaxParallelActions>8</MaxParallelActions></BuildConfiguration>'
                '<UnrealBuildAccelerator><Providers><Item>Uba.Provider.Horde</Item></Providers></UnrealBuildAccelerator>'
                '</Configuration>')
            saved = dict(os.environ)
            os.environ["APPDATA"] = d
            try:
                cfg = bench.load_config(None)
                sel = {"projects": ["blank"]}
                (label, ok, detail), = bench.distributed_checks(cfg, Path(d) / "UE", sel)
                self.assertTrue(ok, detail)
                self.assertIn("BuildConfiguration.bAllowXGE = true", detail)
                self.assertIn("UnrealBuildAccelerator.Providers", detail)
                self.assertNotIn("MaxParallelActions", detail)
                cfg["executor_args"] = []
                (_l, ok, detail), = bench.distributed_checks(cfg, Path(d) / "UE", sel)
                self.assertFalse(ok)
                self.assertIn("-UBADisableRemote", detail)
            finally:
                os.environ.clear()
                os.environ.update(saved)


class DryRunTests(unittest.TestCase):
    def run_bench(self, *argv):
        with tempfile.TemporaryDirectory() as d:
            buf = io.StringIO()
            with redirect_stdout(buf):
                code = bench.main(["run", "--dry-run", "--engine", os.path.join(d, "UE"),
                                   "--results", d, *argv])
            out = next(Path(d).glob("*-run-*dryrun"))
            commands = {str(p.relative_to(out)): p.read_text().strip() for p in out.rglob("command.txt")}
            meta = json.loads((out / "run.json").read_text())
            return code, buf.getvalue(), commands, meta

    def test_full_matrix_plan(self):
        code, log, commands, meta = self.run_bench()
        self.assertEqual(code, 0)
        self.assertTrue(meta["dry_run"])
        # 3 projects x 2 toolchains x 2 unity x (clean, full, 3 touches)
        self.assertEqual(len(commands), 3 * 2 * 2 * 5)
        full = commands[os.path.join("blank", "msvc-unity-off", "full", "command.txt")]
        self.assertIn("BlankCppEditor Win64 Development", full)
        self.assertIn("-DisableUnity", full)
        self.assertNotIn("-Compiler=", full)
        for flag in ("-NoXGE", "-NoSNDBS", "-NoFASTBuild", "-UBADisableRemote", "-UBADisableHorde", "-nocache"):
            self.assertIn(flag, full)
        # MSVC must not get UBT -Timing: it empties header dependency lists under UBA.
        self.assertNotIn("-Timing", full)
        self.assertIn("-CompilerArguments=/Bt+", full)
        lyra = commands[os.path.join("lyra", "clang-unity-on", "full", "command.txt")]
        self.assertIn("-Compiler=Clang -CompilerVersion=20.1.8", lyra)
        self.assertIn("-Timing", lyra)
        self.assertIn(os.path.join("Samples", "Games", "Lyra", "Lyra.uproject"), lyra)
        clean = commands[os.path.join("editor", "clang-unity-on", "clean", "command.txt")]
        self.assertIn("-Clean", clean)
        self.assertNotIn("-Project=", clean)
        self.assertIn("touch ", log)
        self.assertIn("collect time-trace-engine", log)

    def test_incremental_only_primes_and_repeats(self):
        code, _log, commands, _ = self.run_bench("--projects", "lyra", "--toolchains", "clang",
                                                 "--unity", "on", "--scenarios", "touch_cpp",
                                                 "--repeat", "3", "--no-timing")
        self.assertEqual(code, 0)
        keys = sorted(commands)
        self.assertEqual(len(keys), 4)
        self.assertTrue(any(os.sep + "prime" + os.sep in k for k in keys))
        self.assertTrue(all("-Timing" not in c and "CompilerArguments" not in c for c in commands.values()))

    def test_server_toolchains(self):
        code, log, commands, _ = self.run_bench("--projects", "blank", "--toolchains", "clang-custom,ucc",
                                                "--unity", "on", "--scenarios", "full")
        self.assertEqual(code, 0)
        ucc = commands[os.path.join("blank", "ucc-unity-on", "full", "command.txt")]
        base = commands[os.path.join("blank", "clang-custom-unity-on", "full", "command.txt")]
        # Both select the compiler through LLVM_CUSTOM_PATH and skip UBA; only the folder differs.
        for text in (ucc, base):
            self.assertIn("-Compiler=ClangCustom -CompilerVersion=20.1.8", text)
            self.assertIn("-NoUBA", text)
            for flag in ("-NoXGE", "-NoSNDBS", "-NoFASTBuild", "-UBADisableRemote", "-UBADisableHorde", "-nocache"):
                self.assertIn(flag, text)  # a toolchain's own flags never replace the local-only ones
            self.assertIn("set LLVM_CUSTOM_PATH=", text)
        self.assertIn(str(bench.REPO_ROOT / "ucc-toolchain"), os.path.normpath(ucc.splitlines()[0].split("=", 1)[1]))
        self.assertIn("set UCC_REQUIRE_SERVER=1", ucc)
        self.assertNotIn("UCC_REQUIRE_SERVER", base)
        self.assertEqual(ucc.splitlines()[-1].replace("ucc-unity-on", "X"),
                         base.splitlines()[-1].replace("clang-custom-unity-on", "X"))
        self.assertIn("collect time-trace-engine", log)  # clang-family collectors apply

    def test_default_matrix_has_no_uba_override(self):
        _code, _log, commands, _ = self.run_bench("--projects", "blank", "--toolchains", "clang", "--unity", "on",
                                                  "--scenarios", "full")
        text = commands[os.path.join("blank", "clang-unity-on", "full", "command.txt")]
        self.assertNotIn("-NoUBA", text)
        self.assertNotIn("set ", text)

    def test_bad_selection(self):
        with self.assertRaises(SystemExit):
            self.run_bench("--projects", "nope")


if __name__ == "__main__":
    unittest.main()
