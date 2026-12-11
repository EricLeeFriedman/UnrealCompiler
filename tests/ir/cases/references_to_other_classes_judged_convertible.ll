target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$conv@AEAUY@@AEAUX@@@@YAHXZ"()
  %t1 = call i32 @"??$conv@AEAUZ@@AEAUX@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$conv@AEAUZ@@AEBUW@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$conv@AEAUZ@@AEAUW@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$conv@UY@@AEAUX@@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$conv@UZ@@$$QEAUW@@@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$conv@AEAUY@@AEAUX@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$conv@AEAUY@@AEAUX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$conv@AEAUZ@@AEAUX@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$conv@AEAUZ@@AEAUX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$conv@AEAUZ@@AEBUW@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$conv@AEAUZ@@AEBUW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$conv@AEAUZ@@AEAUW@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$conv@AEAUZ@@AEAUW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$conv@UY@@AEAUX@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$conv@UY@@AEAUX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$conv@UZ@@$$QEAUW@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$conv@UZ@@$$QEAUW@@@@YAHXZ" = comdat any

