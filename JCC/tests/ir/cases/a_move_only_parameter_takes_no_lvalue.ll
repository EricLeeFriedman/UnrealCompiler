target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$ok@UMO@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"??$ok@AEAUMO@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$ok@AEBUMO@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$ok_free@UMO@@@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$ok_free@AEAUMO@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$ok@UMO@@@@YAHXZ"() comdat {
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

$"??$ok@UMO@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ok@AEAUMO@@@@YAHXZ"() comdat {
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

$"??$ok@AEAUMO@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ok@AEBUMO@@@@YAHXZ"() comdat {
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

$"??$ok@AEBUMO@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ok_free@UMO@@@@YAHXZ"() comdat {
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

$"??$ok_free@UMO@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ok_free@AEAUMO@@@@YAHXZ"() comdat {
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

$"??$ok_free@AEAUMO@@@@YAHXZ" = comdat any

