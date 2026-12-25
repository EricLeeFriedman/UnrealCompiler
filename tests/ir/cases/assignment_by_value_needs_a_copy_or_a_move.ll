target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca i32, align 4
  %t0 = call i32 @"??$k@AEAUG@@AEAU1@@@YAHXZ"()
  store i32 %t0, ptr %v47, align 4
  %t1 = load i32, ptr %v47, align 4
  %t2 = mul nsw i32 %t1, 4
  %t3 = call i32 @"??$k@AEAUG@@U1@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v47, align 4
  %t5 = load i32, ptr %v47, align 4
  %t6 = mul nsw i32 %t5, 4
  %t7 = call i32 @"??$k@AEAUG@@AEBU1@@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v47, align 4
  %t9 = load i32, ptr %v47, align 4
  %t10 = mul nsw i32 %t9, 4
  %t11 = call i32 @"??$k@AEAUK@@AEAU1@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v47, align 4
  %t13 = load i32, ptr %v47, align 4
  %t14 = mul nsw i32 %t13, 4
  %t15 = call i32 @"??$k@AEAUK@@$$CBU1@@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v47, align 4
  %t17 = load i32, ptr %v47, align 4
  %t18 = mul nsw i32 %t17, 4
  %t19 = call i32 @"??$k@AEAUG@@AEAUDg@@@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v47, align 4
  %t21 = load i32, ptr %v47, align 4
  %t22 = mul nsw i32 %t21, 4
  %t23 = call i32 @"??$k@AEAUP@@AEAUG@@@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v47, align 4
  %t25 = load i32, ptr %v47, align 4
  %t26 = mul nsw i32 %t25, 4
  %t27 = call i32 @"??$k@AEAUP@@UG@@@@YAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v47, align 4
  %t29 = load i32, ptr %v47, align 4
  %t30 = mul nsw i32 %t29, 4
  %t31 = call i32 @"??$k@AEAUP@@H@@YAHXZ"()
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v47, align 4
  %t33 = load i32, ptr %v47, align 4
  %t34 = mul nsw i32 %t33, 4
  %t35 = call i32 @"??$k@AEAUDg@@U1@@@YAHXZ"()
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v47, align 4
  %t37 = load i32, ptr %v47, align 4
  ret i32 %t37
}

define linkonce_odr dso_local i32 @"??$k@AEAUG@@AEAU1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@AEAUG@@AEAU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@AEAUG@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@AEAUG@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@AEAUG@@AEBU1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@AEAUG@@AEBU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@AEAUK@@AEAU1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@AEAUK@@AEAU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@AEAUK@@$$CBU1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@AEAUK@@$$CBU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@AEAUG@@AEAUDg@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@AEAUG@@AEAUDg@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@AEAUP@@AEAUG@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@AEAUP@@AEAUG@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@AEAUP@@UG@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@AEAUP@@UG@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@AEAUP@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@AEAUP@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@AEAUDg@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@AEAUDg@@U1@@@YAHXZ" = comdat any

