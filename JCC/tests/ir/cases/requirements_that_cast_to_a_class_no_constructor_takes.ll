target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$truth@$00@@YAHXZ"()
  %t1 = call i32 @"??$truth@$0A@@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$truth@$00@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$truth@$0A@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$truth@$00@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$truth@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$truth@$0A@@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$truth@$0A@@@YAHXZ" = comdat any

