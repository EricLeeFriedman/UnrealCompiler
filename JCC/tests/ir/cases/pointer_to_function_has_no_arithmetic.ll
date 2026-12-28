target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$adds@PEAH@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"??$adds@P6AHH@Z@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$incs@PEAH@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$incs@P6AHH@Z@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$posts@P6AHH@Z@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$plus_eq@P6AHH@Z@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"??$subs@P6AHH@Z@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 2
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$subs@PEAH@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 20
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"??$unary@P6AHH@Z@@YAHXZ"()
  %t23 = mul nsw i32 %t22, 200000
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$adds@PEAH@@YAHXZ"() comdat {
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

$"??$adds@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$adds@P6AHH@Z@@YAHXZ"() comdat {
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

$"??$adds@P6AHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$incs@PEAH@@YAHXZ"() comdat {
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

$"??$incs@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$incs@P6AHH@Z@@YAHXZ"() comdat {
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

$"??$incs@P6AHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$posts@P6AHH@Z@@YAHXZ"() comdat {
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

$"??$posts@P6AHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$plus_eq@P6AHH@Z@@YAHXZ"() comdat {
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

$"??$plus_eq@P6AHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$subs@P6AHH@Z@@YAHXZ"() comdat {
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

$"??$subs@P6AHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$subs@PEAH@@YAHXZ"() comdat {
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

$"??$subs@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$unary@P6AHH@Z@@YAHXZ"() comdat {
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

$"??$unary@P6AHH@Z@@YAHXZ" = comdat any

