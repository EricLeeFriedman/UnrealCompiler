target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@UD@@@@YAHXZ"()
  %t1 = call i32 @"??$f@US@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$f@$$BY01US@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$f@AEAH@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$f@X@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$f@$$BY0A@H@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$f@AEAUI@@@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$f@$$A6AHXZ@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$f@UD@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f@UD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@US@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$BY01US@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f@$$BY01US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f@AEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@X@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f@X@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$BY0A@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f@$$BY0A@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAUI@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f@AEAUI@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$A6AHXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f@$$A6AHXZ@@YAHXZ" = comdat any

