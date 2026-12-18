"""Tests for profile_build.py, and through it for the phase records of our frontend's compiles
(UCC_PROFILE, cc_compile.cpp) and ucc-build --profile.

The pure tests run anywhere:
    python -m unittest discover -s tools/profile

The end-to-end test needs the built shim and ucc-build (build.py test passes them in UCC_TEST_SHIM
and UCC_TEST_BUILD) and a real LLVM: clang-cl and clang from UCC_TEST_LLVM_BIN, or else
C:\\Program Files\\LLVM\\bin on Windows and clang on the PATH elsewhere. Without them it is skipped.
"""
from __future__ import annotations

import copy
import io
import json
import os
import shutil
import sys
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import profile_build as pb  # noqa: E402

WINDOWS = os.name == "nt"
EXE = ".exe" if WINDOWS else ""


def record(stage="whole", **phases):
    r = {"v": 1, "stage": stage, "exit": 0, "total_us": 0, "module_bytes": 1000, "functions": 3, "generated": 3, "from_image": 0}
    for p in pb.RECORD_PHASES:
        r[p + "_us"] = phases.get(p, 0) * 1000
    r["total_us"] = phases.get("total", sum(phases.values())) * 1000
    return r


def report():
    """A ucc-build report of four actions: two compiles of ours, one that fell back, a link."""
    return {
        "run": {"jobs": 2, "succeeded": 4, "failed": 0, "skipped": 0, "wall_ms": 1000, "cpu_ms": 1700},
        "groups": [{"index": 1, "label": "Core"}],
        "action_list": [
            {"id": 1, "type": "Compile", "status": "a.cpp", "source": "d:/e/core/a.cpp", "group": 1, "state": "ok", "wall_ms": 500,
             "cpu_ms": 480, "start_ms": 0, "object": "d:/e/obj/Core/a.cpp.obj",
             "profile": [record(preprocess=50, parse=40, sema_ir=100, llvm=250, total=450),
                         {"v": 1, "stage": "route", "route": "ours", "why": "", "exit": 0, "frontend_us": 460000}]},
            {"id": 2, "type": "Compile", "status": "b.cpp", "source": "d:/e/core/b.cpp", "group": 1, "state": "ok", "wall_ms": 300,
             "cpu_ms": 290, "start_ms": 0, "object": "d:/e/obj/Core/b.cpp.obj",
             "profile": [record(preprocess=30, parse=20, sema_ir=50, llvm=150)]},
            {"id": 3, "type": "Compile", "status": "bad.cpp", "source": "d:/e/engine/bad.cpp", "group": 0, "state": "ok", "wall_ms": 400,
             "cpu_ms": 390, "start_ms": 300, "object": "d:/e/obj/Engine/bad.cpp.obj",
             "profile": [dict(record(preprocess=10, parse=5, total=20), exit=73),
                         {"v": 1, "stage": "route", "route": "clang-cl", "why": "our frontend reported errors", "exit": 73,
                          "frontend_us": 25000}]},
            {"id": 4, "type": "Link", "status": "Core.dll", "state": "ok", "wall_ms": 200, "cpu_ms": 190, "start_ms": 800},
            {"id": 5, "type": "Compile", "status": "never.cpp", "state": "skipped"},
        ],
    }


class PhaseTests(unittest.TestCase):
    def test_phases_modules_and_files(self):
        p = pb.build_profile(report())
        phases = {x["phase"]: x["ms"] for x in p["phases"]}
        self.assertEqual(phases["llvm"], 400)
        self.assertEqual(phases["sema_ir"], 150)
        self.assertEqual(phases["preprocess"], 90)
        self.assertEqual(phases["link"], 200)
        self.assertEqual(phases["frontend_other"], 10 + 5)    # a.cpp's total less its phases, bad.cpp's too
        # What the frontend's own record does not cover: a.cpp's process start and the rest of its
        # action, all of b.cpp's beyond its record (no route line), bad.cpp's process start.
        self.assertEqual(phases["shim"], (460 - 450) + (500 - 460) + (300 - 250) + (25 - 20))
        self.assertEqual(phases["clang_cl_fallback"], 400 - 25)
        self.assertNotIn("clang_cl", phases)
        self.assertEqual(p["phases"][0]["phase"], "llvm")  # ranked
        self.assertEqual(sum(x["ms"] for x in p["phases"]), p["build"]["slot_ms"])
        self.assertEqual(p["build"]["recorded_compiles"], 3)
        modules = {m["module"]: m for m in p["modules"]}
        self.assertEqual(modules["Core"]["actions"], 2)
        self.assertEqual(modules["(none)"]["ms"], 200)  # the link: no folder in its status
        self.assertEqual(modules["Engine"]["ms"], 400)
        bad = next(a for a in p["actions"] if a["source"].endswith("bad.cpp"))
        self.assertEqual((bad["route"], bad["why"], bad["frontend_exit"]), ("clang-cl", "our frontend reported errors", 73))
        md = pb.markdown(p, 10)
        self.assertIn("| llvm | 0.4 |", md)
        self.assertIn("our frontend reported errors", md)

    def test_compile_without_records_is_clang_cl(self):
        r = report()
        del r["action_list"][1]["profile"]
        phases = {x["phase"]: x["ms"] for x in pb.build_profile(r)["phases"]}
        self.assertEqual(phases["clang_cl"], 300)

    def test_no_records_is_an_error(self):
        r = report()
        for a in r["action_list"]:
            a.pop("profile", None)
        out = Path(tempfile.mkdtemp(prefix="ucc-prof-"))
        try:
            (out / "r.json").write_text(json.dumps(r), encoding="utf-8")
            with redirect_stdout(io.StringIO()):
                self.assertEqual(pb.main(["report", str(out / "r.json"), "--out", str(out / "p")]), 3)
            self.assertTrue((out / "p" / "profile.md").exists())  # (written all the same)
        finally:
            shutil.rmtree(out, ignore_errors=True)

    def test_analysis_only_report_is_refused(self):
        with self.assertRaises(SystemExit):
            pb.build_profile({"action_list": []})


class CompareTests(unittest.TestCase):
    def test_same_profile_passes(self):
        p = pb.build_profile(report())
        regressed, lines = pb.compare(p, p, 10, 0)
        self.assertFalse(regressed, "\n".join(lines))

    def test_slower_phase_fails_and_names_the_file(self):
        base = pb.build_profile(report())
        r = report()
        r["action_list"][0]["profile"][0]["llvm_us"] *= 2
        r["action_list"][0]["wall_ms"] += 250
        cur = pb.build_profile(r)
        regressed, lines = pb.compare(base, cur, 10, 100)
        text = "\n".join(lines)
        self.assertTrue(regressed, text)
        self.assertRegex(text, r"llvm .*REGRESSION")
        self.assertIn("d:/e/core/a.cpp", text)
        # Under the noise floor it passes.
        self.assertFalse(pb.compare(base, cur, 10, 10000)[0])

    def test_only_common_actions_count(self):
        base = pb.build_profile(report())
        r = report()
        extra = copy.deepcopy(r["action_list"][0])
        extra.update(id=9, source="d:/e/core/new.cpp", status="new.cpp")
        r["action_list"].append(extra)  # a file the baseline did not build is not a regression
        self.assertFalse(pb.compare(base, pb.build_profile(r), 10, 0)[0])


PERF_SCRIPT = """clang 1234/1234 100.0:     250000 cpu-clock:
\t    55aa01 llvm::SelectionDAG::Combine+0x1f (/usr/bin/clang)
\t    55aa02 llvm::codegen+0x10 (/usr/bin/clang)
\t    55aa03 main+0x5 (/usr/bin/clang)

clang 1235/1235 100.1:     250000 cpu-clock:
\t    55aa01 llvm::SelectionDAG::Combine+0x2f (/usr/bin/clang)
\t    55aa02 llvm::codegen+0x10 (/usr/bin/clang)
\t    55aa03 main+0x5 (/usr/bin/clang)

ucc-shim 99/99 100.2:     250000 cpu-clock:
\t    1000 uc::sema_resolve+0x1 (/b/ucc-shim)
\t    2000 [unknown] (/b/ucc-shim)

"""

XPERF_DUMP = """SampledProfile,  TimeStamp,     Process Name ( PID),   ThreadID,           PrgrmCtr,  CPU,       ThreadStartImage!Function,             Image!Function,  Count, SampledProfile type
Stack,  TimeStamp,   ThreadID,   No.,   Address,   Image!Function
SampledProfile,  1000, clang.exe (4321), 77, 0x1, 0, clang.exe!mainCRTStartup, clang.exe!llvm::Combine, 1, Unbatched
Stack, 1000, 77, 1, 0x1, clang.exe!llvm::Combine
Stack, 1000, 77, 2, 0x2, clang.exe!main
SampledProfile,  1001, explorer.exe (8), 5, 0x1, 0, explorer.exe!x, explorer.exe!y, 1, Unbatched
Stack, 1001, 5, 1, 0x1, explorer.exe!y
SampledProfile,  1002, ucc.exe (99), 12, 0x1, 1, ucc.exe!start, ucc.exe!uc::parse, 1, Unbatched
Stack, 1002, 12, 1, 0x1, ucc.exe!uc::parse
Stack, 1002, 12, 2, 0x1, ucc.exe!main
"""


class SampleTests(unittest.TestCase):
    def test_perf_script_folds_by_process(self):
        folded = pb.fold_perf_script(PERF_SCRIPT)
        self.assertEqual(folded["clang;main;llvm::codegen;llvm::SelectionDAG::Combine"], 2)
        self.assertEqual(folded["ucc-shim;[ucc-shim];uc::sema_resolve"], 1)
        self.assertEqual(pb.fold_perf_script(iter(PERF_SCRIPT.splitlines(keepends=True))), folded)
        hot = pb.hot_functions(folded, 5)
        self.assertEqual((hot[0]["process"], hot[0]["function"], hot[0]["self_samples"]), ("clang", "llvm::SelectionDAG::Combine", 2))
        self.assertEqual(pb.by_process(folded)[0], {"process": "clang", "samples": 2, "share": round(2 / 3, 4)})

    def test_xperf_dump_keeps_the_builds_processes(self):
        folded = pb.fold_xperf_dump(XPERF_DUMP, pb.DEFAULT_PROCESSES)
        self.assertEqual(folded, {"clang;clang.exe!main;clang.exe!llvm::Combine": 1, "ucc;ucc.exe!main;ucc.exe!uc::parse": 1})
        # Read a line at a time, as from a file of tens of GB.
        self.assertEqual(pb.fold_xperf_dump(iter(XPERF_DUMP.splitlines(keepends=True)), pb.DEFAULT_PROCESSES), folded)

    def test_xperf_dump_details(self):
        dump = XPERF_DUMP + (
            "SampledProfile,  1003, claude.exe (5), 9, 0x1, 0, a, b, 1, Unbatched\n"
            "Stack, 1003, 9, 1, 0x1, claude.exe!x\n"
            "SampledProfile,  1004, clang-cl.exe (6), 3, 0x1, 0, a, b, 1, Unbatched\n"
            "Stack, 1004, 3, 1, 0x1, clang-cl.exe!0x00007ff610b9b67f\n"
            "Stack, 1004, 3, 2, 0x1, !0x00007ff60eb22192\n"
            "Stack, 1004, 3, 3, 0x1, clang-cl.exe!f<int, char>\n")
        folded = pb.fold_xperf_dump(dump, pb.DEFAULT_PROCESSES)
        self.assertNotIn("claude", ";".join(folded))  # "cl" is the compiler, not every name starting with it
        # Addresses without symbols add up per module; a function name keeps its commas.
        self.assertEqual(folded["clang-cl;clang-cl.exe!f<int, char>;?;clang-cl.exe!?"], 1)

    def test_folded_round_trip_and_flame_graph(self):
        folded = pb.fold_perf_script(PERF_SCRIPT)
        text = "".join(f"{k} {v}\n" for k, v in folded.items())
        self.assertEqual(pb.read_folded(text), folded)
        svg = pb.flame_svg(folded, "t")
        self.assertTrue(svg.startswith("<svg"))
        self.assertIn("llvm::SelectionDAG::Combine (2 samples, 66.67%)", svg)

    def test_profile_with_samples(self):
        out = Path(tempfile.mkdtemp(prefix="ucc-prof-"))
        try:
            (out / "perf.txt").write_text(PERF_SCRIPT, encoding="utf-8")
            (out / "r.json").write_text(json.dumps(report()), encoding="utf-8")
            with redirect_stdout(io.StringIO()):
                self.assertEqual(pb.main(["report", str(out / "r.json"), "--samples", str(out / "perf.txt"), "--out", str(out / "p")]), 0)
            p = json.loads((out / "p" / "profile.json").read_text())
            self.assertEqual(p["samples"]["total"], 3)
            self.assertTrue((out / "p" / "flame.svg").exists() and (out / "p" / "stacks.folded").exists())
            self.assertIn("Hottest functions", (out / "p" / "profile.md").read_text())
        finally:
            shutil.rmtree(out, ignore_errors=True)

    def test_profile_options_go_after_the_subcommand(self):
        self.assertEqual(pb.with_profile_options(["ucc-build", "ubt", "--jobs", "4", "--", "UBT", "run"], Path("r.json")),
                         ["ucc-build", "ubt", "--profile", "--report", "r.json", "--jobs", "4", "--", "UBT", "run"])
        with self.assertRaises(SystemExit):
            pb.with_profile_options(["make", "all"], Path("r.json"))


def find_llvm():
    """(clang-cl, clang) of a real LLVM, or None."""
    given = os.environ.get("UCC_TEST_LLVM_BIN")
    if given:
        return str(Path(given) / f"clang-cl{EXE}"), str(Path(given) / f"clang{EXE}")
    if WINDOWS:
        bin_dir = Path(os.environ.get("ProgramFiles", r"C:\Program Files")) / "LLVM" / "bin"
        if (bin_dir / "clang-cl.exe").exists() and (bin_dir / "clang.exe").exists():
            return str(bin_dir / "clang-cl.exe"), str(bin_dir / "clang.exe")
        return None
    clang = shutil.which("clang")
    return (clang, clang) if clang else None


LLVM = find_llvm()


@unittest.skipUnless(os.environ.get("UCC_TEST_SHIM") and os.environ.get("UCC_TEST_BUILD") and LLVM,
                     "needs the built shim and ucc-build (run via build.py test) and a real clang-cl and clang")
class EndToEndTests(unittest.TestCase):
    def test_a_profiled_build(self):
        """ucc-build --profile through the shim's frontend route: every compile of ours records its
        phases, the one that falls back says why, and the profile ranks them."""
        root = Path(tempfile.mkdtemp(prefix="ucc-prof-")).resolve()
        try:
            clang_cl, clang = LLVM
            if not WINDOWS:
                llvm = root / "llvm"
                llvm.mkdir()
                os.symlink(clang_cl, llvm / "clang-cl")
                os.symlink(clang, llvm / "clang")
                clang_cl, clang = str(llvm / "clang-cl"), str(llvm / "clang")
            bin_dir = root / "toolchain" / "bin"
            bin_dir.mkdir(parents=True)
            shim = bin_dir / f"clang-cl{EXE}"
            shutil.copy2(os.environ["UCC_TEST_SHIM"], shim)
            (bin_dir / "ucc.cfg").write_text(f"real_compiler = {clang_cl}\nclang = {clang}\nfrontend = 1\n", encoding="utf-8")
            src, out = root / "src", root / "out" / "Things"
            src.mkdir()
            out.mkdir(parents=True)
            sources = {"a.cpp": "template <class T> T twice(T x) { return x + x; }\nint f(int v) { return twice(v) + twice(1L); }\n",
                       "b.cpp": "struct S { int x; int get() const { return x * 3; } };\nint g(S s) { return s.get(); }\n",
                       "bad.cpp": "int broken( { return 0; }\n"}
            actions = []
            for i, (name, text) in enumerate(sources.items()):
                (src / name).write_text(text, encoding="utf-8")
                (src / f"{name}.rsp").write_text(f'"{name}"\n/MD\n/O2\n/c\n/Fo"{out / (name + ".obj")}"\n', encoding="utf-8")
                actions.append({"Id": i + 1, "Type": "Compile", "CommandPath": str(shim), "CommandArguments": f'@"{src / (name + ".rsp")}"',
                                "WorkingDirectory": str(src), "ProducedItems": [str(out / f"{name}.obj")], "StatusDescription": name})
            # A record an earlier run left must not be taken for this one's.
            (out / "a.cpp.obj.ucc.prof").write_text('{"v":1,"stage":"whole","exit":0,"total_us":999999999,"llvm_us":999999999}\n')
            actions_file = root / "actions.json"
            actions_file.write_text(json.dumps({"Actions": actions}), encoding="utf-8")
            env_before = os.environ.copy()
            os.environ.update(UCC_DISABLE="1")
            try:
                buf = io.StringIO()
                with redirect_stdout(buf):
                    code = pb.main(["run", "--out", str(root / "prof"), "--", os.environ["UCC_TEST_BUILD"], "run", "--jobs", "2",
                                    str(actions_file)])
            finally:
                os.environ.clear()
                os.environ.update(env_before)
            self.assertEqual(code, 1, buf.getvalue())  # bad.cpp fails in clang-cl too
            self.assertFalse(list(out.glob("*.ucc.prof")), "ucc-build deletes the records it gathered")
            report = json.loads((root / "prof" / "ucc-build-report.json").read_text())
            by_status = {a["status"]: a for a in report["action_list"]}
            a_records = by_status["a.cpp"]["profile"]
            self.assertEqual(sorted(r["stage"] for r in a_records), ["route", "whole"])
            whole = next(r for r in a_records if r["stage"] == "whole")
            self.assertLess(whole["total_us"], 999999999)
            self.assertGreater(whole["llvm_us"], 0)
            self.assertGreater(whole["module_bytes"], 0)
            self.assertEqual(whole["functions"], whole["generated"])
            route = next(r for r in by_status["bad.cpp"]["profile"] if r["stage"] == "route")
            self.assertEqual((route["route"], route["why"]), ("clang-cl", "our frontend reported errors"))
            profile = json.loads((root / "prof" / "profile.json").read_text())
            phases = {p["phase"] for p in profile["phases"]}
            self.assertTrue({"preprocess", "parse", "sema_ir", "llvm", "clang_cl_fallback"} <= phases, phases)
            self.assertEqual(profile["build"]["recorded_compiles"], 3)
            self.assertEqual(profile["modules"][0]["module"], "Things")
            # The check passes against itself.
            self.assertEqual(pb.main(["compare", str(root / "prof" / "profile.json"), str(root / "prof" / "profile.json")]), 0)
        finally:
            shutil.rmtree(root, ignore_errors=True)


if __name__ == "__main__":
    unittest.main()
