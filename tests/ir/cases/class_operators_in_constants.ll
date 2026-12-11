target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$f@UE1@@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$f@UE2@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$f@UE1@@@@YAHXZ"() comdat {
L0:
  ret i32 10
}

$"??$f@UE1@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UE2@@@@YAHXZ"() comdat {
L0:
  ret i32 10
}

$"??$f@UE2@@@@YAHXZ" = comdat any

