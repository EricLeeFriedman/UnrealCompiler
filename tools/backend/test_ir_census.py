"""Tests for ir_census.py that run anywhere.

    python -m unittest discover -s tools/backend -p "test_*.py"
"""
from __future__ import annotations

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import ir_census  # noqa: E402

MODULE = r'''target triple = "x86_64-pc-windows-msvc"

$"?f@@YAHH@Z" = comdat any

@"?table@@3PAHA" = dso_local global [4 x i32] zeroinitializer, align 4
@"?name@@3PEBDEB" = dso_local constant ptr @.str.1, align 8
@.str.1 = private unnamed_addr constant [6 x i8] c"a, \22b\00", align 1
@"?imported@@3HA" = external dllimport global i32, align 4
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__Ex@@YAXXZ", ptr null }]

define linkonce_odr dso_local i32 @"?f@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v1 = alloca i32, align 4
  store i32 %a0, ptr %v1, align 4
  %t0 = load i32, ptr %v1, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call zeroext i1 (ptr, ...) @"?CheckVerifyFailedImpl2@FDebug@@SA_NPEBDZZ"(ptr @.str.1)
  call void @llvm.debugtrap()
  br label %L2
L2:
  switch i32 %t0, label %L3 [
    i32 1, label %L3
    i32 2, label %L3
  ]
L3:
  %t3 = add nsw i32 %t0, 12
  ret i32 %t3
}

define internal void @"??__Ex@@YAXXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  invoke void @"?g@@YAXXZ"()
          to label %L1 unwind label %L2
L1:
  ret void
L2:
  %cl1 = cleanuppad within none []
  call void @"?h@@YAXXZ"() [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
}

declare void @llvm.debugtrap()
declare dso_local void @"?g@@YAXXZ"()
declare i32 @__CxxFrameHandler3(...)

!llvm.linker.options = !{!0}
!0 = !{!"/DEFAULTLIB:msvcprt.lib"}
'''


class Tests(unittest.TestCase):
    def test_names_and_values_are_taken_out(self):
        self.assertEqual(ir_census.normalize('  %t3 = add nsw i32 %t0, 12\n'), "  % = add nsw i32 %, N\n")
        self.assertEqual(ir_census.normalize('  store <4 x float> %"a b", ptr @"?x@@3HA", align 16\n'), "  store <4 x float> %, ptr @, align 16\n")
        self.assertEqual(ir_census.normalize("  %t = call i32 @llvm.ctlz.i32(i32 %x, i1 false)\n"), "  % = call i32 @llvm.ctlz.i32(i32 %, i1 false)\n")
        self.assertEqual(ir_census.normalize("  %v = alloca [24 x i8], align 8\nL12:\n"), "  % = alloca [N x i8], align 8\nL:\n")
        self.assertEqual(ir_census.normalize("  %t = fmul float %a, 0x3FB99999A0000000\n"), "  % = fmul float %, N\n")

    def test_type_sizes(self):
        self.assertEqual(ir_census.size_align("[6 x i8]"), (6, 1))
        self.assertEqual(ir_census.size_align("{ i32, ptr, i8 }"), (24, 8))
        self.assertEqual(ir_census.size_align("<{ i32, ptr, i8 }>"), (13, 1))
        self.assertEqual(ir_census.size_align("<4 x float>"), (16, 16))
        self.assertEqual(ir_census.size_align("[2 x { i16, i64 }]"), (32, 8))
        self.assertEqual(ir_census.size_align("i128"), (16, 16))

    def test_a_module(self):
        c = ir_census.census_module(MODULE)
        t = c["total"]
        self.assertEqual(t["functions"], 2)
        self.assertEqual(t["instructions"], 16)
        self.assertEqual(t["blocks"], 7)
        self.assertEqual(c["fn.linkage.instructions"], {"linkonce_odr": 11, "internal": 5})
        self.assertEqual(c["switch.cases"], {2: 1})
        self.assertEqual(c["personality"], {"__CxxFrameHandler3": 1})
        self.assertEqual(c["md.string"], {"/DEFAULTLIB": 1})
        self.assertEqual(c["global.special"], {"llvm.global_ctors": 1})
        # Data: [4 x i32] of zeros, a pointer constant that holds an address, a 6-byte string
        # (whose text has a comma and a quote), and the constructors' table.
        self.assertEqual(t["global: declarations"], 1)
        self.assertEqual(t["global: zero bytes"], 16)
        self.assertEqual(t["global: constant bytes"], 8 + 6)
        self.assertEqual(t["global: definitions that hold addresses"], 2)
        # Cold code: the debugtrap's block, the cleanup pad, the start-up function.
        self.assertEqual(t["cold: calls of llvm.debugtrap"], 1)
        self.assertEqual(t["cold: instructions in blocks that call llvm.debugtrap"], 3)
        self.assertEqual(t["cold: instructions in cleanup pads"], 3)
        self.assertEqual(t["cold: instructions in start-up functions"], 5)
        self.assertEqual(c["call.cold"], {"CheckVerifyFailedImpl2": 1})
        self.assertEqual(c["call.c"], {"llvm.debugtrap": 1})
        self.assertEqual(c["shapes"]["  % = load i32, ptr %, align 4"], 1)
        self.assertEqual(len(c["dups"]), 16)  # (one linkonce_odr function)

    def test_shapes_are_read(self):
        def facts(line):
            return set(ir_census.read_shape(line))
        f = facts("  % = add nsw i32 %, N")
        self.assertIn(("opcode", "add"), f)
        self.assertIn(("arithmetic", "add nsw i32"), f)
        self.assertIn(("arithmetic: with a constant operand", "add"), f)
        f = facts("  % = call zeroext i1 (ptr, ...) @(ptr sret([N x i8]) align 8 %, i32 N)")
        self.assertIn(("calls: kind", "call, direct"), f)
        self.assertIn(("calls: kind", "of a function with variable arguments"), f)
        self.assertIn(("calls: return type", "i1"), f)
        self.assertIn(("calls: flags and return attributes", "zeroext"), f)
        self.assertIn(("calls: number of arguments", "2"), f)
        self.assertIn(("calls: argument attribute", "sret(...)"), f)
        f = facts('  call void %(ptr %) [ "funclet"(token %) ]')
        self.assertIn(("calls: kind", "call, indirect"), f)
        self.assertIn(("calls: operand bundles", "funclet"), f)
        f = facts("  % = tail call <4 x float> @llvm.x86.sse41.round.ps(<4 x float> %, i32 N)")
        self.assertIn(("intrinsics called", "llvm.x86.sse41.round.ps"), f)
        self.assertIn(("types: vectors", "<4 x float>"), f)
        self.assertIn(("casts", "sext i32 to i64"), facts("  % = sext i32 % to i64"))
        self.assertIn(("loads and stores", "load atomic volatile i32, align 4"), facts("  % = load atomic volatile i32, ptr %, align 4"))
        self.assertIn(("stack slots (alloca)", "alloca i8, align 16, size not constant"), facts("  % = alloca i8, i64 %, align 16"))
        self.assertIn(("address arithmetic (getelementptr)", "getelementptr inbounds i8, indices: variable"), facts("  % = getelementptr inbounds i8, ptr %, i64 %"))
        self.assertIn(("atomics", "atomicrmw add ptr ... seq_cst"), facts("  % = atomicrmw add ptr %, i32 N seq_cst"))
        f = facts("define linkonce_odr dso_local dllexport zeroext i1 @(ptr %, <4 x float> %) alwaysinline comdat {")
        self.assertIn(("define: linkage", "linkonce_odr"), f)
        self.assertIn(("define: keywords before the name", "dllexport"), f)
        self.assertIn(("define: argument type", "<4 x float>"), f)
        self.assertIn(("define: keywords after the parameters", "alwaysinline"), f)
        self.assertIn(("comdat selection", "any"), facts("$ = comdat any"))

    def test_groups(self):
        self.assertEqual(ir_census.job_group("0003_ACLPlugin_AnimBoneCompressionCodec_ACLBase.cpp"), "ACLPlugin")

    def test_copies_of_inline_functions(self):
        d = ir_census.Duplicates()
        c = ir_census.census_module(MODULE)
        d.add("A", c["dups"])
        d.add("A", c["dups"])
        d.add("B", c["dups"])
        self.assertEqual(d.t["compiled instructions"], 33)
        self.assertEqual(d.t["one per group by name: instructions"], 22)
        self.assertEqual(d.t["one per build by name and body: instructions"], 11)


if __name__ == "__main__":
    unittest.main()
