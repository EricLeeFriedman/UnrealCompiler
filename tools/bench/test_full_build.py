"""Tests for full_build.py that run anywhere (no engine, compilers or builds needed).

    python -m unittest discover -s tools/bench -p "test_full*"
"""
from __future__ import annotations

import json
import os
import struct
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import coff  # noqa: E402
import full_build  # noqa: E402
import incremental  # noqa: E402
import share_inline  # noqa: E402


def action(id_, type_, command, args, produced, prereqs=()):
    return {"Id": id_, "Type": type_, "CommandPath": command, "CommandArguments": args, "WorkingDirectory": "D:/E/Engine/Source",
            "ProducedItems": produced, "PrerequisiteActions": list(prereqs), "StatusDescription": produced[0].split("/")[-1]}


CLANG_CL = "C:/Program Files/LLVM/bin/clang-cl.exe"


class PlanTests(unittest.TestCase):
    def test_c_files_and_other_cpp_extensions_are_ours_too(self):
        self.assertTrue(full_build.is_our_compile(action(1, "Compile", CLANG_CL, "/c b.c /FoX/b.c.obj", ["X/b.c.obj"])))
        self.assertTrue(full_build.is_our_compile(action(2, "Compile", CLANG_CL, "/c b.cc /FoX/b.cc.obj", ["X/b.cc.obj"])))
        self.assertTrue(full_build.is_our_compile(action(3, "Compile", CLANG_CL, "/c b.cxx /FoX/b.cxx.obj", ["X/b.cxx.obj"])))
        self.assertFalse(full_build.is_our_compile(action(4, "Compile", CLANG_CL, "/c b.m /FoX/b.m.obj", ["X/b.m.obj"])))

    def test_compiles_split_others_kept(self):
        actions = [
            action(1, "Compile", CLANG_CL, "/c /YcSharedPCH.h Core.cpp /FoX/SharedPCH.h.obj", ["X/SharedPCH.h.obj", "X/SharedPCH.h.pch"]),
            action(2, "Compile", CLANG_CL, "/c /YuSharedPCH.h A.cpp /FoX/A.cpp.obj", ["X/A.cpp.obj"], [1]),
            action(3, "Compile", CLANG_CL, "/c b.m /FoX/b.m.obj", ["X/b.m.obj"]),
            action(4, "Link", "lld-link.exe", "@X/Mod.dll.rsp", ["X/Mod.dll"], [1, 2, 3]),
        ]
        written = []

        def fake_job(clang, a, job_file, jobs_dir, predefines):
            written.append(job_file)
            Path(job_file).write_text("main A.cpp\n")
            return True

        with tempfile.TemporaryDirectory() as tmp:
            planned = full_build.plan_actions(actions, Path(tmp), "ucc-frontend.exe", "clang.exe", write_job=fake_job)
            out = planned["actions"]
            self.assertEqual(len(written), 1)
            self.assertEqual(planned["kept_compiles"], 2)  # (the PCH and the .m file)
            self.assertEqual([a["Id"] for a in out], [1, 5, 2, 3, 4])
            front, back = out[1], out[2]
            self.assertEqual(front["CommandPath"], "ucc-frontend.exe")
            self.assertEqual(front["PrerequisiteActions"], [1])
            self.assertTrue(front["ProducedItems"][0].endswith(".ll"))
            self.assertEqual(back["CommandPath"], "clang.exe")
            self.assertEqual(back["PrerequisiteActions"], [5])
            self.assertEqual(back["ProducedItems"], ["X/A.cpp.obj"])
            self.assertIn("-O2", back["CommandArguments"])
            self.assertEqual(out[4]["PrerequisiteActions"], [1, 2, 3])  # (the link waits on the object as before)
            listing = Path(tmp) / "jobs" / (planned["ours"][0]["name"] + ".txt")
            self.assertEqual(listing.read_text().split("\t")[1].strip() + ".ll", front["ProducedItems"][0])
            json.dumps(out)

    def test_with_a_package_every_clang_cl_compile_is_ucc_exe(self):
        actions = [
            action(1, "Compile", CLANG_CL, "/c /YcSharedPCH.h Core.cpp /FoX/SharedPCH.h.obj", ["X/SharedPCH.h.obj", "X/SharedPCH.h.pch"]),
            action(2, "Compile", CLANG_CL, "/c /YuSharedPCH.h A.cpp /FoX/A.cpp.obj", ["X/A.cpp.obj"], [1]),
            action(3, "Compile", "rc.exe", "A.rc", ["X/A.res"]),
            action(4, "Link", "lld-link.exe", "@X/Mod.dll.rsp", ["X/Mod.dll"], [1, 2, 3]),
        ]
        out = full_build.plan_with_package(actions, Path("P"))
        ucc = str(Path("P") / "Win64" / "toolchain" / "bin" / "ucc.exe")
        self.assertEqual([a["CommandPath"] for a in out], [ucc, ucc, "rc.exe", "lld-link.exe"])
        self.assertEqual([dict(a, CommandPath="") for a in out], [dict(a, CommandPath="") for a in actions])

    def test_llvm_step_takes_the_compile_s_instruction_sets(self):
        sets = full_build.instruction_set_flags
        self.assertEqual(sets(["-msse4.2", "-mwaitpkg", "-Xclang", "-mno-constructor-aliases", "-mllvm", "-x", "/arch:AVX2", "-mwaitpkg"]),
                         ["-mwaitpkg", "-march=haswell"])
        self.assertEqual(sets(["/c", "/O2", "/arch:SSE2"]), [])

    def test_frontend_pass_keeps_generated_headers_not_pchs(self):
        actions = [
            action(1, "Compile", CLANG_CL, "/c /YcSharedPCH.h Core.cpp", ["X/SharedPCH.h.obj"]),
            action(2, "Compile", "cmd.exe", "/C ispc A.ispc", ["X/A.ispc.generated.dummy.h"]),
            action(3, "BuildProject", "cmd.exe", "/C copy dummy.h", ["X/A.ispc.generated.h"], [2]),
            action(5, "Compile", "ucc-frontend.exe", "--jobs a.txt --ir", ["ll/A.ll"], [1, 3]),
            action(6, "Link", "lld-link.exe", "@X/Mod.dll.rsp", ["X/Mod.dll"], [1, 5]),
        ]
        out = full_build.frontend_pass(actions, {5})
        self.assertEqual([a["Id"] for a in out], [2, 3, 5])
        self.assertEqual([a["PrerequisiteActions"] for a in out], [[], [2], [3]])

    def test_backend_or_clang_cl(self):
        back = action(2, "Compile", "C:/LLVM/clang.exe", "-c -x ir ll/A.ll -o X/A.cpp.obj", ["X/A.cpp.obj"], [])
        original = action(2, "Compile", CLANG_CL, "@X/A.cpp.obj.rsp", ["X/A.cpp.obj"], [1])
        out = full_build.backend_or_clang_cl(back, original)
        self.assertTrue(out["CommandPath"].lower().endswith("cmd.exe"))
        self.assertEqual(out["CommandArguments"],
                         '/C ""C:/LLVM/clang.exe" -c -x ir ll/A.ll -o X/A.cpp.obj || (echo ' + full_build.LLVM_REJECTED
                         + ' A.cpp.obj & "' + CLANG_CL + '" @X/A.cpp.obj.rsp)"')
        self.assertEqual(out["PrerequisiteActions"], [1])

    def test_share_inline_plans_one_share_action_per_dll(self):
        def compile_(id_, name):
            return action(id_, "Compile", CLANG_CL, f"/c {name}.cpp /FoX/{name}.cpp.obj", [f"X/{name}.cpp.obj"])

        dll = action(10, "Link", "lld-link.exe", "@X/Mod.dll.rsp", ["X/Mod.dll", "X/Mod.lib"], [1, 2, 3])
        dll["ResponseFileContents"] = ['"X/A.cpp.obj"', '"X/B.cpp.obj"', '"X/C.cpp.obj"', '/OUT:"X/Mod.dll"']
        # (UBA's import-library step, as a unity build has it: the .lib alone, no .exp.)
        imports = action(11, "Link", "UbaObjTool.exe", "/LIB @X/Mod.lib.rsp", ["X/Mod.lib"], [1, 2, 3])
        imports["ResponseFileContents"] = ['"X/A.cpp.obj"', '"X/B.cpp.obj"', '"X/C.cpp.obj"', "/DEF"]
        static = action(12, "Link", "lld-link.exe", "/lib @X/S.lib.rsp", ["X/S.lib"], [3])
        static["ResponseFileContents"] = ['"X/C.cpp.obj"']
        actions = [compile_(1, "A"), compile_(2, "B"), compile_(3, "C"), dll, imports, static]

        def fake_job(clang, a, job_file, jobs_dir, predefines):
            Path(job_file).write_text("main\n")
            return True

        with tempfile.TemporaryDirectory() as tmp:
            # (By default a link of two modules of ours does not share: too few to pay.)
            planned = full_build.plan_actions(actions, Path(tmp), "ucc-frontend.exe", "clang.exe", write_job=fake_job, share=True)
            self.assertEqual(planned["share"], [])
            self.assertNotIn("ShareInline", [a.get("Type") for a in planned["actions"]])
            planned = full_build.plan_actions(actions, Path(tmp), "ucc-frontend.exe", "clang.exe", write_job=fake_job, share=True, share_min_modules=2)
            out = {a["Id"]: a for a in planned["actions"]}
            # (C is in the static library too, so only A and B share.)
            self.assertEqual(len(planned["share"]), 1)
            group = planned["share"][0]
            self.assertEqual(group["link"], 10)
            self.assertEqual([n.split("_", 2)[2] for n in group["modules"]], ["A.cpp", "B.cpp"])
            share = out[group["action"]]
            fronts = {o["name"]: o["frontend"] for o in planned["ours"]}
            self.assertEqual(share["PrerequisiteActions"], [fronts[n] for n in group["modules"]])
            self.assertIn("--share-index", out[fronts[group["modules"][0]]]["CommandArguments"])
            self.assertEqual(out[1]["PrerequisiteActions"], [fronts[group["modules"][0]], group["action"]])
            self.assertEqual(out[3]["PrerequisiteActions"], [planned["ours"][2]["frontend"]])
            listed = (Path(tmp) / "share" / "10.txt").read_text().split()
            self.assertEqual(listed, share["PrerequisiteItems"])
            json.dumps(planned["actions"])

            # With a profile: A is the link's wave. Its LLVM step records what it inlines; then a
            # second share action writes the profile and declares in B, whose LLVM step waits on it.
            saved = share_inline.in_wave
            share_inline.in_wave = lambda module: module.endswith("_A.cpp")
            try:
                planned = full_build.plan_actions(actions, Path(tmp), "ucc-frontend.exe", "clang.exe", write_job=fake_job, share=True, share_profile=True,
                                                  share_min_modules=2)
            finally:
                share_inline.in_wave = saved
            out = {a["Id"]: a for a in planned["actions"]}
            group = planned["share"][0]
            self.assertTrue(group["profile"].endswith("10.profile.json"))
            self.assertIn("--profile", out[group["action"]]["CommandArguments"])
            self.assertEqual(group["wave"], ["00000_X_A.cpp"])
            after = out[group["after_wave"]]
            self.assertIn("--after-wave", after["CommandArguments"])
            self.assertEqual(after["PrerequisiteActions"], [group["action"], 1])
            self.assertEqual(out[1]["CommandPath"], sys.executable)
            self.assertIn("llvm_step.py", out[1]["CommandArguments"])
            self.assertIn(" clang.exe ", out[1]["CommandArguments"])
            self.assertNotIn(group["after_wave"], out[1]["PrerequisiteActions"])
            self.assertEqual(out[2]["CommandPath"], "clang.exe")
            self.assertIn(group["after_wave"], out[2]["PrerequisiteActions"])
            self.assertEqual(out[3]["CommandPath"], "clang.exe")  # (not in the group)
            self.assertEqual(len({a["Id"] for a in planned["actions"]}), len(planned["actions"]))


    def test_pch_plans_one_image_per_shared_key(self):
        # Ten compiles share Engine's PCH header (one module's Definitions.h after it differs),
        # two use Core's: only Engine's key has enough compiles for an image.
        actions = [action(1, "Compile", CLANG_CL, "/c /YcSharedPCH.Engine.h E.cpp", ["X/SharedPCH.Engine.h.obj"])]
        for i in range(12):
            actions.append(action(2 + i, "Compile", CLANG_CL, f"/c F{i}.cpp /FoX/F{i}.cpp.obj", [f"X/F{i}.cpp.obj"], [1] if i < 10 else []))

        def fake_job(clang, a, job_file, jobs_dir, predefines):
            i = int(a["ProducedItems"][0][len("X/F"):-len(".cpp.obj")])
            header = "SharedPCH.Engine.h" if i < 10 else "SharedPCH.Core.h"
            Path(job_file).write_text(f"cwd D:/E/Engine/Source\nmain F{i}.cpp\npredefines p0.h\npack 8\nI M{i % 3}\n"
                                      f"FI {header}\nFI Definitions.M{i % 3}.h\n")
            return True

        with tempfile.TemporaryDirectory() as tmp:
            planned = full_build.plan_actions(actions, Path(tmp), "ucc-frontend.exe", "clang.exe", write_job=fake_job, pch=True)
            out = {a["Id"]: a for a in planned["actions"]}
            self.assertEqual(len(planned["pch"]), 1)
            image = planned["pch"][0]
            self.assertEqual(image["jobs"], 10)
            made = out[image["action"]]
            self.assertIn("--pch-out", made["CommandArguments"])
            self.assertIn("--prefix-includes 1", made["CommandArguments"])
            self.assertEqual(made["PrerequisiteActions"], [1])  # (the first job's, so its generated headers are there)
            for o in planned["ours"]:
                front = out[o["frontend"]]
                if o["name"].endswith(("F10.cpp", "F11.cpp")):
                    self.assertNotIn("--pch", front["CommandArguments"])
                else:
                    self.assertIn("--pch " + image["image"], front["CommandArguments"])
                    self.assertIn(image["action"], front["PrerequisiteActions"])
            # The frontend pass makes the image before the frontends that read it.
            fronts = {o["frontend"] for o in planned["ours"]}
            passed = [a["Id"] for a in full_build.frontend_pass(planned["actions"], fronts)]
            self.assertIn(image["action"], passed)
            json.dumps(planned["actions"])


# A fake LLVM step: the object is a COFF header with a time stamp that changes every run, then the
# module's text. A fake linker: the output is its inputs' bytes after their headers.
def coff_object(definitions, exports=()):
    """An x64 COFF object that defines `definitions` ((name, in a COMDAT), one section each)
    and exports `exports` from its .drectve, with a long name in the string table."""
    directives = "".join(f" /EXPORT:{n}" for n in exports).encode()
    sections = [(b".text$mn", 0x60501020 if comdat else 0x60500020, b"\xc3") for _, comdat in definitions] + [(b".drectve", 0x00100A00, directives)]
    header_size = 20 + 40 * len(sections)
    body = b""
    headers = b""
    for name, flags, data in sections:
        headers += struct.pack("<8sIIIIIIHHI", name, 0, 0, len(data), header_size + len(body), 0, 0, 0, 0, flags)
        body += data
    strings = b""
    symbols = b""
    for i, (name, _) in enumerate(definitions):
        raw = name.encode()
        if len(raw) > 8:
            field = struct.pack("<II", 0, 4 + len(strings))
            strings += raw + b"\x00"
        else:
            field = raw.ljust(8, b"\x00")
        symbols += field + struct.pack("<IhHBB", 0, i + 1, 0x20, coff.SYM_CLASS_EXTERNAL, 0)
    symtab = header_size + len(body)
    head = struct.pack("<HHIIIHH", coff.MACHINE_AMD64, len(sections), 0, symtab, len(definitions), 0, 0)
    return head + headers + body + symbols + struct.pack("<I", 4 + len(strings)) + strings


class StubPchTests(unittest.TestCase):
    def plan(self, tmp, earlier, extra=()):
        obj = str(Path(tmp) / "X" / "PCH.Mod.h.obj")
        pch = str(Path(tmp) / "X" / "PCH.Mod.h.pch")
        (Path(tmp) / "X").mkdir(exist_ok=True)
        if earlier is not None:
            Path(obj).write_bytes(earlier)
        Path(pch).write_bytes(b"old")
        a_obj = str(Path(tmp) / "X" / "A.cpp.obj")
        create = action(1, "Compile", CLANG_CL, "/c /YcPCH.Mod.h PCH.Mod.cpp", [obj, pch])
        compile_a = action(2, "Compile", CLANG_CL, "/c /FIPCH.Mod.h A.cpp", [a_obj], [1])
        compile_a["PrerequisiteItems"] = ["A.cpp", pch]
        link = action(4, "Link", "lld-link.exe", "@X/Mod.dll.rsp", [str(Path(tmp) / "X" / "Mod.dll")], [1, 2])
        link["ResponseFileContents"] = [f'"{obj}"', f'"{a_obj}"']
        actions = [create, compile_a, *extra, link]

        def fake_job(clang, a, job_file, jobs_dir, predefines):
            Path(job_file).write_text("main A.cpp\n")
            return True

        return full_build.plan_actions(actions, Path(tmp) / "work", "ucc-frontend.exe", "clang.exe", write_job=fake_job, stub_pch=True), obj, pch

    def test_stub_replaces_create_and_checks_exports(self):
        with tempfile.TemporaryDirectory() as tmp:
            earlier = coff_object([("?Exported@@YAXXZ", True), ("?Inline@@YAXXZ", True)], ["?Exported@@YAXXZ"])
            planned, obj, pch = self.plan(tmp, earlier)
            out = {a["Id"]: a for a in planned["actions"]}
            self.assertEqual(len(planned["stubs"]), 1)
            self.assertEqual(planned["kept_compiles"], 0)
            stub = out[1]
            self.assertEqual(stub["Type"], "PchStub")
            self.assertEqual(stub["ProducedItems"], [obj])
            front_id = planned["ours"][0]["frontend"]
            self.assertEqual(stub["PrerequisiteActions"], [front_id])  # (it reads our module's exports)
            self.assertEqual(out[front_id]["PrerequisiteActions"], [])
            self.assertNotIn(pch, out[front_id]["PrerequisiteItems"])
            self.assertEqual(planned["ours"][0]["original"]["PrerequisiteActions"], [1])  # (back to clang-cl: after the stub)
            self.assertEqual(out[4]["PrerequisiteActions"], [1, 2])
            spec = json.loads(Path(planned["stubs"][0]["spec"]).read_text())
            self.assertEqual(spec["exports"], ["?Exported@@YAXXZ"])

            # The stub action: our module defines the export, so the empty object is written
            # and the old .pch is gone.
            ll = Path(spec["links"][0]["lls"][0])
            ll.parent.mkdir(parents=True, exist_ok=True)
            ll.write_text('define weak_odr dso_local dllexport void @"?Exported@@YAXXZ"() comdat {\n')
            stub_py = str(Path(full_build.__file__).parent / "pch_stub.py")
            r = subprocess.run([sys.executable, stub_py, planned["stubs"][0]["spec"]], capture_output=True, text=True)
            self.assertEqual(r.returncode, 0, r.stderr)
            self.assertTrue(coff.is_empty(Path(obj).read_bytes()))
            self.assertFalse(Path(pch).exists())

            # Planned again over the stub, it checks what it recorded of the real object.
            planned, _, _ = self.plan(tmp, None)
            self.assertEqual(len(planned["stubs"]), 1)
            self.assertEqual(json.loads(Path(planned["stubs"][0]["spec"]).read_text())["exports"], ["?Exported@@YAXXZ"])

            # Our module no longer defines it: the stub fails, naming it, and writes no object.
            ll.write_text('declare dllimport void @"?Exported@@YAXXZ"()\n')
            r = subprocess.run([sys.executable, stub_py, planned["stubs"][0]["spec"]], capture_output=True, text=True)
            self.assertEqual(r.returncode, 1)
            self.assertIn("?Exported@@YAXXZ", r.stderr)
            self.assertFalse(Path(obj).exists())

    def test_strong_definition_refuses(self):
        with tempfile.TemporaryDirectory() as tmp:
            with self.assertRaises(full_build.PlanError) as e:
                self.plan(tmp, coff_object([("__@@_PchSym_@00@PCHModSymbolName", False), ("?Inline@@YAXXZ", True)]))
            self.assertIn("__@@_PchSym_", str(e.exception))

    def test_kept_without_earlier_object_or_with_a_clang_cl_user(self):
        with tempfile.TemporaryDirectory() as tmp:
            planned, _, _ = self.plan(tmp, None)
            self.assertEqual(planned["stubs"], [])
            self.assertEqual(planned["kept_compiles"], 1)
        with tempfile.TemporaryDirectory() as tmp:
            # (A compile we don't take, a .m file reading the PCH: the create stays.)
            c_file = action(3, "Compile", CLANG_CL, "/c /FIPCH.Mod.h b.m", ["X/b.m.obj"], [1])
            planned, _, _ = self.plan(tmp, coff_object([("?Inline@@YAXXZ", True)]), [c_file])
            self.assertEqual(planned["stubs"], [])
            self.assertEqual({a["Id"]: a for a in planned["actions"]}[1]["Type"], "Compile")

    def test_coff_reader(self):
        data = coff_object([("short", False), ("?AVeryLongName@@YAXXZ", True)], ["?AVeryLongName@@YAXXZ", "short"])
        parsed = coff.read(data)
        self.assertEqual(coff.definitions(parsed), {"short": False, "?AVeryLongName@@YAXXZ": True})
        self.assertEqual(coff.exports(data, parsed), ["?AVeryLongName@@YAXXZ", "short"])
        self.assertTrue(coff.is_empty(coff.EMPTY))
        self.assertEqual(coff.read(coff.EMPTY), {"sections": [], "symbols": []})


FAKE_CLANG = """import sys, time
src, out = sys.argv[sys.argv.index('-x') + 2], sys.argv[sys.argv.index('-o') + 1]
data = open(src, 'rb').read()
if b'FAIL' in data:
    sys.exit(1)
stamp = int(time.time() * 1000000) & 0xffffffff
open(out, 'wb').write((0x8664).to_bytes(2, 'little') + b'\\1\\0' + stamp.to_bytes(4, 'little') + bytes(12) + data)
"""
FAKE_LINK = """import sys
out = [a[5:] for a in sys.argv[1:] if a.startswith('/OUT:')][0]
with open(out, 'wb') as f:
    for a in sys.argv[1:]:
        if a.endswith('.obj'):
            f.write(open(a, 'rb').read()[20:])
"""


class IncrementalTests(unittest.TestCase):
    """prepare, a stand-in for ucc-build, then finish, round after round."""

    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.root = Path(self.tmp.name)
        self.work = self.root / "work"
        self.work.mkdir()
        (self.root / "clang.py").write_text(FAKE_CLANG)
        (self.root / "link.py").write_text(FAKE_LINK)
        self.runs = []

    def tearDown(self):
        self.tmp.cleanup()

    def plan(self):
        r = self.root
        actions, backends = [], {}
        for i, n in enumerate(["a", "b", "c"]):
            ll, obj = str(r / f"{n}.ll"), str(r / f"{n}.obj")
            actions.append({"Id": 10 + i, "Type": "Compile", "CommandPath": sys.executable, "WorkingDirectory": str(r),
                            "CommandArguments": f"{r / 'clang.py'} -c -x ir {ll} -o {obj}", "ProducedItems": [obj], "PrerequisiteActions": []})
            backends[10 + i] = {"object": obj, "ll": ll}
        actions.append({"Id": 20, "Type": "Link", "CommandPath": sys.executable, "WorkingDirectory": str(r),
                        "CommandArguments": f"{r / 'link.py'} {r / 'a.obj'} {r / 'b.obj'} /OUT:{r / 'ab.dll'}",
                        "ProducedItems": [str(r / "ab.dll")], "PrerequisiteActions": [10, 11]})
        actions.append({"Id": 21, "Type": "Link", "CommandPath": sys.executable, "WorkingDirectory": str(r),
                        "CommandArguments": f"{r / 'link.py'} {r / 'c.obj'} /OUT:{r / 'c.dll'}",
                        "ProducedItems": [str(r / "c.dll")], "PrerequisiteActions": [12]})
        return actions, backends

    def round(self, modules):
        for n, text in modules.items():
            (self.root / f"{n}.ll").write_text(text)
        actions, backends = self.plan()
        prepared = incremental.prepare(actions, backends, self.work, str(Path(full_build.__file__)))
        report, failed, ran = [], set(), []
        for a in prepared.actions:  # (in dependency order already)
            if any(p in failed for p in a["PrerequisiteActions"]):
                failed.add(a["Id"])
                report.append({"id": a["Id"], "state": "skipped"})
                continue
            code = incremental.run_command(a["CommandPath"], a["CommandArguments"], a["WorkingDirectory"])
            ran.append(a["Id"])
            if code != 0:
                failed.add(a["Id"])
            report.append({"id": a["Id"], "state": "ok" if code == 0 else "failed", "exit_code": code})
        summary = incremental.finish(prepared, {"action_list": report}, self.work)
        return summary, ran

    def test_unchanged_round_skips_and_keeps_outputs(self):
        first, _ = self.round({"a": "A", "b": "B", "c": "C"})
        self.assertEqual((first["backend_run"], first["links_run"]), (3, 2))
        dll = (self.root / "ab.dll").read_bytes()
        second, ran = self.round({})
        self.assertEqual((second["backend_skipped"], second["backend_run"]), (3, 0))
        self.assertEqual((second["links_skipped"], second["links_run"]), (2, 0))
        self.assertEqual((self.root / "ab.dll").read_bytes(), dll)
        self.assertEqual(sorted(ran), [20, 21])  # (only the link steps, which found nothing changed)

    def test_changed_module_reruns_its_step_and_link_only(self):
        self.round({"a": "A", "b": "B", "c": "C"})
        summary, _ = self.round({"b": "B2"})
        self.assertEqual((summary["backend_skipped"], summary["backend_run"]), (2, 1))
        self.assertEqual((summary["links_skipped"], summary["links_run"]), (1, 1))
        self.assertEqual((self.root / "ab.dll").read_bytes(), b"AB2")

    def test_failed_compile_leaves_no_stale_object_or_dll(self):
        self.round({"a": "A", "b": "B", "c": "C"})
        summary, _ = self.round({"c": "FAIL"})
        self.assertFalse((self.root / "c.obj").exists())
        self.assertFalse((self.root / "c.dll").exists())
        self.assertEqual(summary["links_not_started"], 1)
        # and the next round, with the module fixed, builds both again
        summary, _ = self.round({"c": "C"})
        self.assertEqual((summary["backend_run"], summary["links_run"], summary["links_skipped"]), (1, 1, 1))
        self.assertEqual((self.root / "c.dll").read_bytes(), b"C")

    def test_changed_output_on_disk_is_not_trusted(self):
        self.round({"a": "A", "b": "B", "c": "C"})
        (self.root / "a.obj").write_bytes(b"tampered")
        (self.root / "c.dll").write_bytes(b"tampered")
        summary, _ = self.round({})
        self.assertEqual(summary["backend_run"], 1)
        # a.obj is made again with only a new time stamp, so ab.dll's inputs are unchanged; c.dll
        # did not match what its link made, so it is linked again.
        self.assertEqual((summary["links_run"], summary["links_skipped"]), (1, 1))
        self.assertEqual((self.root / "c.dll").read_bytes(), b"C")

    def test_coff_time_stamp_ignored_rest_compared(self):
        a, b, c = (self.root / n for n in ("x.obj", "y.obj", "z.obj"))
        header = (0x8664).to_bytes(2, "little") + b"\1\0"
        a.write_bytes(header + b"\1\2\3\4" + b"body")
        b.write_bytes(header + b"\x09\x09\x09\x09" + b"body")
        c.write_bytes(header + b"\1\2\3\4" + b"bodY")
        self.assertEqual(incremental.content_hash(str(a)), incremental.content_hash(str(b)))
        self.assertNotEqual(incremental.content_hash(str(a)), incremental.content_hash(str(c)))
        big = self.root / "big.obj"
        big.write_bytes(b"\0\0\xff\xff\2\0" + (0x8664).to_bytes(2, "little") + b"\5\5\5\5" + b"body")
        big2 = self.root / "big2.obj"
        big2.write_bytes(b"\0\0\xff\xff\2\0" + (0x8664).to_bytes(2, "little") + b"\6\6\6\6" + b"body")
        self.assertEqual(incremental.content_hash(str(big)), incremental.content_hash(str(big2)))
        dll = self.root / "x.dll"
        dll.write_bytes(header + b"\x09\x09\x09\x09" + b"body")
        self.assertNotEqual(incremental.content_hash(str(a)), incremental.content_hash(str(dll)))

    def test_link_inputs_from_response_file_and_libpath(self):
        r = self.root
        (r / "lib").mkdir()
        for p in ("m.obj", "lib/dep.lib", "m.def", "M.dll.rsp"):
            (r / p).write_text("x")
        (r / "M.dll.rsp").write_text('"m.obj" dep.lib kernel32.lib /DEF:m.def /LIBPATH:lib /OUT:M.dll /IMPLIB:M.lib\n')
        (r / "M.dll").write_text("old")
        (r / "M.lib").write_text("old")
        found = incremental.link_inputs({"CommandArguments": "@M.dll.rsp /NOLOGO", "WorkingDirectory": str(r)})
        self.assertEqual([os.path.relpath(p, r) for p in found],
                         ["M.dll.rsp", os.path.join("lib", "dep.lib"), "m.def", "m.obj"])


if __name__ == "__main__":
    unittest.main()
