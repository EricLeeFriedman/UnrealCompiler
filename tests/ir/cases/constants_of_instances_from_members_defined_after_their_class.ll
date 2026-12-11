target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$use@U?$Info@MAEAH@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$use@U?$Info@M@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$use@U?$Info@MAEAH@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 10, 1
  ret i32 %t0
}

$"??$use@U?$Info@MAEAH@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$use@U?$Info@M@@@@YAHXZ"() comdat {
L0:
  ret i32 4294967295
}

$"??$use@U?$Info@M@@@@YAHXZ" = comdat any

