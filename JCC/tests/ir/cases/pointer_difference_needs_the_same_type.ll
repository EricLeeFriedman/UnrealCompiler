target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$sub@PEAUB@@PEAU1@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"??$sub@PEBUB@@PEAU1@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$sub@PEAUB@@PEAUD@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$sub@PEAUD@@PEAUB@@@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$sub@PEAUB@@PEAUU@@@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$sub@PEAHPEAJ@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"??$sub@PEAHH@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 2
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$sub@PECHPEBH@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 20
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$sub@PEAUB@@PEAU1@@@YAHXZ"() comdat {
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

$"??$sub@PEAUB@@PEAU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sub@PEBUB@@PEAU1@@@YAHXZ"() comdat {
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

$"??$sub@PEBUB@@PEAU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sub@PEAUB@@PEAUD@@@@YAHXZ"() comdat {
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

$"??$sub@PEAUB@@PEAUD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sub@PEAUD@@PEAUB@@@@YAHXZ"() comdat {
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

$"??$sub@PEAUD@@PEAUB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sub@PEAUB@@PEAUU@@@@YAHXZ"() comdat {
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

$"??$sub@PEAUB@@PEAUU@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sub@PEAHPEAJ@@YAHXZ"() comdat {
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

$"??$sub@PEAHPEAJ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sub@PEAHH@@YAHXZ"() comdat {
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

$"??$sub@PEAHH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sub@PECHPEBH@@YAHXZ"() comdat {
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

$"??$sub@PECHPEBH@@YAHXZ" = comdat any

