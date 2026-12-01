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


ENG = "D:\\UE\\Engine"
BUILD = ENG + "\\Intermediate\\Build\\Win64\\x64\\UnrealEditorNU\\Development"


def fake_action(aid, kind, desc, rsp, produced, pre=()):
    return {"Id": aid, "Type": kind, "StatusDescription": desc, "WorkingDirectory": ENG + "\\Source",
            "CommandPath": "C:\\VS\\cl.exe", "CommandArguments": f'@"../Intermediate/Build/Win64/x64/UnrealEditorNU/Development/{desc}.rsp" ',
            "ResponseFileContents": rsp, "PrerequisiteActions": list(pre),
            "ProducedItems": [BUILD + "\\" + p for p in produced]}


def fake_export():
    return {"Actions": [
        fake_action(1, "BuildProject", "Gen.h", [], ["Core\\Gen.h"]),
        fake_action(2, "Compile", "PCH.Core.cpp", ['"../Intermediate/Build/Win64/x64/UnrealEditorNU/Development/Core/PCH.Core.cpp"', '/Yc"PCH.Core.h"'],
                    ["Core\\PCH.Core.h.pch"], pre=[1]),
        fake_action(3, "Compile", "A.cpp", ['"Runtime/Core/Private/A.cpp"'], ["Core\\A.cpp.obj"], pre=[2]),
        fake_action(4, "Compile", "B.cpp", ['"Runtime/Core/Private/B.cpp"'], ["Core\\B.cpp.obj"], pre=[2, 1]),
        fake_action(5, "Compile", "Unused.cpp", ['"Runtime/Core/Private/Unused.cpp"'], ["Core\\Unused.cpp.obj"]),
        fake_action(6, "Link", "Core.dll", [], ["Core\\Core.dll"], pre=[3, 4, 5]),
    ]}


SAMPLE = [("{engine}/Engine/Source/Runtime/Core/Private/B.cpp", ENG + "\\Source\\Runtime\\Core\\Private\\B.cpp"),
          ("{engine}/Engine/Source/Runtime/Core/Private/A.cpp", ENG + "/Source/Runtime/Core/Private/a.cpp")]


class QuickPathTests(unittest.TestCase):
    def rewrite(self, text):
        refs = []
        return bench.quick.rewrite_text(text, ENG + "\\Source", bench.quick.PathMap("D:\\cache\\t"), refs), refs

    def test_relative_and_absolute_paths_are_redirected(self):
        out, refs = self.rewrite('/I "Runtime/Core/Public"\n'
                                 '/Fo"../Intermediate/Build/Win64/x64/UnrealEditorNU/Development/Core/A.cpp.obj"\n'
                                 '/FI"D:/Proj/Intermediate/Build/Win64/x64/UnrealEditorNU/Development/Game/Definitions.h"\n'
                                 '/I "../Intermediate/Build/Win64/UnrealEditor/Inc/Core/UHT"')
        lines = out.split("\n")
        self.assertEqual(lines[0], '/I "Runtime/Core/Public"')
        self.assertEqual(lines[1], '/Fo"D:/cache/t/Engine/UnrealEditorNU/Development/Core/A.cpp.obj"')
        self.assertEqual(lines[2], '/FI"D:/cache/t/Proj/UnrealEditorNU/Development/Game/Definitions.h"')
        # UHT output is not under x64 and stays in the engine tree.
        self.assertEqual(lines[3], '/I "../Intermediate/Build/Win64/UnrealEditor/Inc/Core/UHT"')
        self.assertEqual(refs[0], (BUILD + "\\Core\\A.cpp.obj", "D:\\cache\\t\\Engine\\UnrealEditorNU\\Development\\Core\\A.cpp.obj"))

    def test_cmd_copy_keeps_backslashes(self):
        out, refs = self.rewrite(f'/C "copy /Y "{BUILD}\\Core\\a.dummy.h" "{BUILD}\\Core\\a.h" 1>nul"')
        self.assertEqual(out, '/C "copy /Y "D:\\cache\\t\\Engine\\UnrealEditorNU\\Development\\Core\\a.dummy.h" '
                              '"D:\\cache\\t\\Engine\\UnrealEditorNU\\Development\\Core\\a.h" 1>nul"')
        self.assertEqual(len(refs), 2)

    def test_unquoted_build_path_is_refused(self):
        with self.assertRaises(bench.quick.QuickError):
            self.rewrite("/Fo../Intermediate/Build/Win64/x64/UnrealEditorNU/Development/Core/A.cpp.obj")

    def test_two_owners_with_one_name_are_refused(self):
        pmap = bench.quick.PathMap("D:\\cache\\t")
        pmap.map("D:\\A\\Game\\Intermediate\\Build\\Win64\\x64\\T\\Development\\M\\x.obj")
        with self.assertRaises(bench.quick.QuickError):
            pmap.map("D:\\B\\Game\\Intermediate\\Build\\Win64\\x64\\T\\Development\\M\\x.obj")
        with self.assertRaises(bench.quick.QuickError):
            bench.quick.PathMap(BUILD + "\\cache")


class QuickSelectTests(unittest.TestCase):
    def test_sample_order_and_dependencies(self):
        setup, picked = bench.quick.select_actions(fake_export(), SAMPLE)
        # Manifest order, matched without regard to case or slash style.
        self.assertEqual([a["StatusDescription"] for a in picked], ["B.cpp", "A.cpp"])
        self.assertEqual([a["Source"] for a in picked], [s for s, _ in SAMPLE])
        # Dependencies first, deepest last; nothing the sample does not need.
        self.assertEqual([(a["StatusDescription"], a["Level"]) for a in setup], [("Gen.h", 0), ("PCH.Core.cpp", 1)])

    def test_missing_file_is_an_error(self):
        with self.assertRaises(bench.quick.QuickError) as ctx:
            bench.quick.select_actions(fake_export(), SAMPLE + [("{engine}/Nope.cpp", ENG + "\\Nope.cpp")])
        self.assertIn("{engine}/Nope.cpp", str(ctx.exception))

    def test_action_source(self):
        export = fake_export()
        self.assertEqual(bench.quick.action_source(export["Actions"][0]), None)
        self.assertTrue(bench.quick.action_source(export["Actions"][2]).endswith("a.cpp"))

    @unittest.skipUnless(os.name == "nt", "copies real files with Windows paths")
    def test_capture_copies_and_rewrites(self):
        with tempfile.TemporaryDirectory() as d:
            eng = os.path.join(d, "UE", "Engine")
            build = os.path.join(eng, "Intermediate", "Build", "Win64", "x64", "UnrealEditorNU", "Development")
            os.makedirs(os.path.join(build, "Core"))
            export = json.loads(json.dumps(fake_export()).replace(json.dumps(ENG)[1:-1], json.dumps(eng)[1:-1]))
            for a in export["Actions"]:
                Path(build, a["StatusDescription"] + ".rsp").write_text("\n".join(a["ResponseFileContents"]))
            Path(build, "A.cpp.rsp").write_text(
                '"Runtime/Core/Private/A.cpp"\n@"../Intermediate/Build/Win64/x64/UnrealEditorNU/Development/Core/Core.Shared.rsp"\n'
                '/Fo"../Intermediate/Build/Win64/x64/UnrealEditorNU/Development/Core/A.cpp.obj"')
            Path(build, "Core", "Core.Shared.rsp").write_text(
                '/FI"../Intermediate/Build/Win64/x64/UnrealEditorNU/Development/Core/Definitions.h"')
            Path(build, "Core", "Definitions.h").write_text("#define X 1\n")
            Path(build, "Core", "PCH.Core.cpp").write_text('#include "PCH.Core.h"\n')
            sample = [(s, p.replace(ENG, eng)) for s, p in SAMPLE]
            scratch = os.path.join(d, "cache", "t")
            cap = bench.quick.build_capture(export, sample, scratch)
            again = bench.quick.build_capture(export, sample, scratch)
            self.assertEqual(cap["command_hash"], again["command_hash"])
            self.assertEqual([a["desc"] for a in cap["setup"]], ["Gen.h", "PCH.Core.cpp"])
            self.assertEqual([a["desc"] for a in cap["sample"]], ["B.cpp", "A.cpp"])
            out = os.path.join(scratch, "Engine", "UnrealEditorNU", "Development")
            a = cap["sample"][1]
            self.assertEqual(a["outputs"], [os.path.join(out, "Core", "A.cpp.obj")])
            self.assertIn(os.path.join(out, "A.cpp.rsp").replace("\\", "/"), a["args"])
            rsp = Path(out, "A.cpp.rsp").read_text()
            self.assertIn(os.path.join(out, "Core", "A.cpp.obj").replace("\\", "/"), rsp)
            self.assertNotIn("../Intermediate", rsp)
            # Files reached through a nested response file come along; outputs do not.
            self.assertIn("cache/t/Engine", Path(out, "Core", "Core.Shared.rsp").read_text().replace("\\", "/"))
            self.assertEqual(Path(out, "Core", "Definitions.h").read_text(), "#define X 1\n")
            self.assertTrue(Path(out, "Core", "PCH.Core.cpp").is_file())
            self.assertFalse(Path(out, "Core", "A.cpp.obj").exists())
            self.assertFalse(Path(out, "Unused.cpp.rsp").exists())


class QuickStatsTests(unittest.TestCase):
    def test_spread(self):
        s = bench.quick.spread([100.0, 102.0, 98.0])
        self.assertEqual((s["n"], s["mean"], s["min"], s["max"], s["stdev"], s["cv_pct"], s["range_pct"]),
                         (3, 100.0, 98.0, 102.0, 2.0, 2.0, 4.0))
        self.assertEqual(bench.quick.spread([5.0])["cv_pct"], 0.0)
        self.assertEqual(bench.quick.spread([]), {"n": 0})

    def test_summarize_counts_only_good_measured_reps(self):
        rows = [{"toolchain": "msvc", "kind": k, "rep": r, "exit_code": e, "wall_s": w, "cpu_s": c, "machine_cpu_s": None}
                for k, r, e, w, c in [("setup", 0, 0, 500.0, 900.0), ("warmup", 1, 0, 70.0, 410.0),
                                      ("measured", 1, 0, 60.0, 400.0), ("measured", 2, 0, 62.0, 404.0),
                                      ("measured", 3, 1, 10.0, 50.0)]]
        stats = bench.quick.summarize(rows)["msvc"]
        self.assertEqual(stats["reps"], 2)
        self.assertEqual(stats["wall_s"]["mean"], 61.0)
        self.assertEqual(stats["cpu_s"]["mean"], 402.0)
        self.assertNotIn("machine_cpu_s", stats)
        info = {"actions": 2, "jobs": 4, "sample_hash": "abc", "command_hashes": {"msvc": "def"}}
        md = bench.quick.summary_markdown("T", info, rows, {"msvc": stats})
        self.assertIn("| msvc | 2 | 0 | 61.0 |", md)
        self.assertIn("`def`", md)


    def test_repetitions_with_outside_load_are_left_out(self):
        # CPU the machine spent outside our compilers, per second of wall time: 3, 3.5 and 16 cores.
        rows = [{"toolchain": "clang", "kind": "measured", "rep": r, "exit_code": 0, "wall_s": w, "cpu_s": c,
                 "machine_cpu_s": m} for r, w, c, m in [(1, 100.0, 600.0, 900.0), (2, 104.0, 610.0, 974.0),
                                                        (3, 300.0, 900.0, 5700.0)]]
        rows.append({"toolchain": "clang", "kind": "warmup", "rep": 1, "exit_code": 0, "wall_s": 100.0,
                     "cpu_s": 600.0, "machine_cpu_s": 2600.0})
        bench.quick.mark_noisy(rows, 2.0)
        self.assertEqual([r["other_cores"] for r in rows], [3.0, 3.5, 16.0, 20.0])
        self.assertEqual([r["noisy"] for r in rows], [False, False, True, False])  # warm-ups are not judged
        stats = bench.quick.summarize(rows)["clang"]
        self.assertEqual((stats["reps"], stats["noisy"], stats["wall_s"]["mean"]), (2, 1, 102.0))
        self.assertIn("| clang | measured | 3 | 0 | 300.0 | 900.0 | 5700.0 | 16.0 | yes |",
                      bench.quick.summary_markdown("T", {"actions": 1, "jobs": 6, "affinity": "0xfff", "sample_hash": "s",
                                                         "command_hashes": {}}, rows, {"clang": stats}))

    def test_core_selection(self):
        hybrid = [(1, 0x3), (1, 0xC), (0, 0x10), (0, 0x20)]
        self.assertEqual(bench.quick.pick_cores(hybrid, True), (2, 0xF))
        self.assertEqual(bench.quick.pick_cores(hybrid, False), (4, 0x3F))
        uniform = [(0, 0x3), (0, 0xC)]
        self.assertEqual(bench.quick.pick_cores(uniform, True), bench.quick.pick_cores(uniform, False))
        self.assertEqual(bench.quick.pick_cores([], True)[1], 0)


class QuickConfigTests(unittest.TestCase):
    def test_sample_and_config(self):
        cfg = bench.load_config(None)
        q = cfg["quick"]
        self.assertIn(q["project"], cfg["projects"])
        self.assertTrue(set(q["toolchains"]) <= set(cfg["toolchains"]))
        files = bench.quick.load_sample(Path(q["sample"].replace("{repo}", str(bench.REPO_ROOT))))
        self.assertTrue(50 <= len(files) <= 100, len(files))
        self.assertTrue(all(f.startswith(("{engine}/", "{repo}/")) and f.endswith(".cpp") for f in files))
        self.assertFalse(any("/Intermediate/" in f for f in files))
        self.assertEqual(len(bench.quick.sample_hash(files)), 16)
        self.assertNotEqual(bench.quick.sample_hash(files), bench.quick.sample_hash(files[::-1]))

    def test_dry_run_prints_the_capture_command(self):
        with tempfile.TemporaryDirectory() as d:
            buf = io.StringIO()
            with redirect_stdout(buf):
                code = bench.main(["quick", "--dry-run", "--engine", os.path.join(d, "UE"), "--results", d,
                                   "--toolchains", "msvc,ucc"])
            log = buf.getvalue()
            self.assertEqual(code, 0)
            self.assertEqual(log.count("-WriteOutdatedActions="), 2)
            self.assertIn("BlankCppEditor Win64 Development", log)
            self.assertIn("-DisableUnity", log)
            # Captured commands are the plain build's: no timing flags.
            self.assertNotIn("/Bt+", log)
            self.assertNotIn("-Timing", log)
            self.assertIn("-Compiler=ClangCustom", log)
            self.assertIn("LLVM_CUSTOM_PATH=", log)
            self.assertTrue(next(Path(d).glob("*-quick-dryrun")).joinpath("summary.md").is_file())

    def test_wrong_compiler_is_reported(self):
        sample = [{"exe": r"C:\Program Files\LLVM\bin\clang-cl.exe"}, {"exe": "c:/program files/llvm/bin/CLANG-CL.exe"}]
        self.assertEqual(bench.quick.unexpected_compilers(sample, "C:/Program Files/LLVM/bin/clang-cl.exe"), [])
        self.assertEqual(bench.quick.unexpected_compilers(sample[:1], r"D:\ucc-toolchain\bin\clang-cl.exe"),
                         [r"C:\Program Files\LLVM\bin\clang-cl.exe"])

    def test_server_toolchains(self):
        cfg = bench.load_config(None)
        v = bench.Vars(Path("UE"))
        self.assertIsNone(bench.server_commands(cfg, v, "clang-custom"))
        srv = bench.server_commands(cfg, v, "ucc")
        self.assertTrue(srv["run"][0].endswith("ucc-server.exe") and "{repo}" not in srv["run"][0])
        self.assertEqual(srv["stop"][-1], "--stop")
        # Both go through the same clang-cl name, so each must say which one it expects.
        for tc in ("clang-custom", "ucc"):
            self.assertTrue(cfg["toolchains"][tc]["compiler_exe"].endswith("/bin/clang-cl.exe"))


class MakefileTests(unittest.TestCase):
    def test_forget_makefiles_deletes_only_the_target(self):
        cfg = bench.load_config(None)
        with tempfile.TemporaryDirectory() as d:
            build = Path(d) / "Intermediate" / "Build" / "Win64"
            keep = build / "x64" / "OtherEditor" / "Development" / "Makefile.bin"
            gone = [build / "x64" / "BlankCppEditorNU" / "Development" / "Makefile.bin",
                    build / "BlankCppEditor" / "Development" / "Makefile.bin"]
            for p in gone + [keep]:
                p.parent.mkdir(parents=True)
                p.write_bytes(b"")
            bench.forget_makefiles(cfg, cfg["projects"]["blank"], bench.Vars(Path(d), Path(d)),
                                   bench.Runner(False, True))
            self.assertFalse(any(p.exists() for p in gone))
            self.assertTrue(keep.exists())


if __name__ == "__main__":
    unittest.main()
