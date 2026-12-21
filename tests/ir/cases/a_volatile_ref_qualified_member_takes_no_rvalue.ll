target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$callable_f@US@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"??$callable_f@AEAUS@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$callable_g@US@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$ptr_f@US@@@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$ptr_f@AEAUS@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$ptr_h@US@@@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 20000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$callable_f@US@@@@YAHXZ"() comdat {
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

$"??$callable_f@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$callable_f@AEAUS@@@@YAHXZ"() comdat {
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

$"??$callable_f@AEAUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$callable_g@US@@@@YAHXZ"() comdat {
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

$"??$callable_g@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ptr_f@US@@@@YAHXZ"() comdat {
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

$"??$ptr_f@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ptr_f@AEAUS@@@@YAHXZ"() comdat {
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

$"??$ptr_f@AEAUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ptr_h@US@@@@YAHXZ"() comdat {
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

$"??$ptr_h@US@@@@YAHXZ" = comdat any

