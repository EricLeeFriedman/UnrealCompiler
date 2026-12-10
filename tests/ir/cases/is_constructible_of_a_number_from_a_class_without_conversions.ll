target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$test@HUVec@@@@YAHXZ"()
  %t1 = call i32 @"??$test@MUVec@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$test@HUCount@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$test@J$$CBUOnlyMutable@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$test@HUVec@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$test@HUVec@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@MUVec@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$test@MUVec@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@HUCount@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$test@HUCount@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@J$$CBUOnlyMutable@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$test@J$$CBUOnlyMutable@@@@YAHXZ" = comdat any

