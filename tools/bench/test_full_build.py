"""Tests for full_build.py that run anywhere (no engine, compilers or builds needed).

    python -m unittest discover -s tools/bench -p "test_full*"
"""
from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import full_build  # noqa: E402


def action(id_, type_, command, args, produced, prereqs=()):
    return {"Id": id_, "Type": type_, "CommandPath": command, "CommandArguments": args, "WorkingDirectory": "D:/E/Engine/Source",
            "ProducedItems": produced, "PrerequisiteActions": list(prereqs), "StatusDescription": produced[0].split("/")[-1]}


CLANG_CL = "C:/Program Files/LLVM/bin/clang-cl.exe"


class PlanTests(unittest.TestCase):
    def test_compiles_split_others_kept(self):
        actions = [
            action(1, "Compile", CLANG_CL, "/c /YcSharedPCH.h Core.cpp /FoX/SharedPCH.h.obj", ["X/SharedPCH.h.obj", "X/SharedPCH.h.pch"]),
            action(2, "Compile", CLANG_CL, "/c /YuSharedPCH.h A.cpp /FoX/A.cpp.obj", ["X/A.cpp.obj"], [1]),
            action(3, "Compile", CLANG_CL, "/c b.c /FoX/b.c.obj", ["X/b.c.obj"]),
            action(4, "Link", "lld-link.exe", "@X/Mod.dll.rsp", ["X/Mod.dll"], [1, 2, 3]),
        ]
        written = []

        def fake_job(clang, a, job_file, jobs_dir, predefines):
            written.append(job_file)
            Path(job_file).write_text("main A.cpp\n")
            return True

        with tempfile.TemporaryDirectory() as tmp:
            planned = full_build.plan_actions(actions, Path(tmp), "sema_dump.exe", "clang.exe", write_job=fake_job)
            out = planned["actions"]
            self.assertEqual(len(written), 1)
            self.assertEqual(planned["kept_compiles"], 2)  # (the PCH and the C file)
            self.assertEqual([a["Id"] for a in out], [1, 5, 2, 3, 4])
            front, back = out[1], out[2]
            self.assertEqual(front["CommandPath"], "sema_dump.exe")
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

    def test_frontend_pass_keeps_generated_headers_not_pchs(self):
        actions = [
            action(1, "Compile", CLANG_CL, "/c /YcSharedPCH.h Core.cpp", ["X/SharedPCH.h.obj"]),
            action(2, "Compile", "cmd.exe", "/C ispc A.ispc", ["X/A.ispc.generated.dummy.h"]),
            action(3, "BuildProject", "cmd.exe", "/C copy dummy.h", ["X/A.ispc.generated.h"], [2]),
            action(5, "Compile", "sema_dump.exe", "--jobs a.txt --ir", ["ll/A.ll"], [1, 3]),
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


if __name__ == "__main__":
    unittest.main()
