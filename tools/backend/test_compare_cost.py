#!/usr/bin/env python3
"""Tests of compare_cost.py: the frame sizes read from unwind codes, and the report made of them. With
ucc-backend ($UCC_BACKEND_EXE) and a clang 20 ($UCC_CLANG20 or ~/llvm20/bin/clang), a whole run too."""
import io
import json
import os
import struct
import sys
import tempfile
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compare_cost  # noqa: E402

CLANG = os.environ.get("UCC_CLANG20") or os.path.expanduser("~/llvm20/bin/clang")
BACKEND = os.environ.get("UCC_BACKEND_EXE", "")

MODULE = '''target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"
declare void @use(ptr)
define void @big() {
  %a = alloca [100000 x i8], align 16
  call void @use(ptr %a)
  ret void
}
define void @small() {
  %a = alloca [40 x i8], align 8
  call void @use(ptr %a)
  ret void
}
define i32 @leaf(i32 %x) {
  ret i32 %x
}
'''


def unwind(flags, *slots):
    return struct.pack("<4B%dH" % len(slots), 1 | flags << 3, 0, len(slots), 0, *slots)


def code(op, info=0):
    return op << 8 | info << 12


class Frames(unittest.TestCase):
    def test_unwind_codes(self):
        frame = lambda *slots: compare_cost.unwind_frame(unwind(0, *slots), 0)[0]
        self.assertEqual(frame(), 0)
        self.assertEqual(frame(code(2, 3), code(0, 3), code(0, 5)), 32 + 16)
        self.assertEqual(frame(code(1, 0), 512, code(0, 5)), 4096 + 8)
        self.assertEqual(frame(code(1, 1), 0x86A8, 0x1), 0x186A8)
        # (Registers saved with a move are in the space allocated.)
        self.assertEqual(frame(code(8, 6), 2, code(4, 3), 9, code(9, 7), 1, 0, code(3), code(2, 14)), 120)
        self.assertEqual(compare_cost.unwind_frame(unwind(4, code(2, 0)), 0), (8, 4))

    def test_report(self):
        rows = [(40, 40, "same", "m"), (80, 40, "twice", "m"), (24, 0, "ours", "m"), (0, 0, "leaf", "m"), (8, 40, "less", "m"), (400, 40, "much", "m")]
        r = compare_cost.frame_report(rows, "O2", 2)
        self.assertEqual((r["functions"], r["with_a_frame"], r["ours_total"], r["llvm_total"]), (6, 5, 552, 160))
        self.assertEqual({k: v for k, v in r["distribution"].items() if v},
                         {"the same": 1, "up to 2 times": 1, "only ours has one": 1, "under half": 1, "over 4 times": 1})
        self.assertEqual([w["function"] for w in r["worst"]], ["much", "twice"])

    @unittest.skipUnless(os.path.exists(BACKEND) and os.path.exists(CLANG) and hasattr(os, "wait4"), "no ucc-backend or no clang 20")
    def test_run(self):
        with tempfile.TemporaryDirectory() as folder:
            module, bad, results = (os.path.join(folder, n) for n in ("m.ll", "bad.ll", "r.json"))
            with open(module, "w") as f:
                f.write(MODULE)
            with open(bad, "w") as f:
                f.write("this is not a module\n")
            out = io.StringIO()
            status = compare_cost.main(["--clang", CLANG, "--backend", BACKEND, "--repeat", "1", "--json", results, module, bad], out)
            self.assertEqual(status, 0, out.getvalue())
            data = json.load(open(results))
            self.assertEqual((len(data["modules"]), len(data["refused"])), (1, 1), out.getvalue())
            m = data["modules"][0]
            for f in (m["frames"], m["llvm"]["O0"]["frames"], m["llvm"]["O2"]["frames"]):
                self.assertTrue(100000 <= f["big"] < 100200 and 40 <= f["small"] < 200, f)
            self.assertEqual(m["llvm"]["O2"]["frames"]["leaf"], 0)
            self.assertGreater(data["summary"]["ours_ms"], 0)
            # (A gate nothing can meet.)
            self.assertEqual(compare_cost.main(["--clang", CLANG, "--backend", BACKEND, "--repeat", "1", "--min-speedup", "1e9", module], out), 1)


if __name__ == "__main__":
    unittest.main()
