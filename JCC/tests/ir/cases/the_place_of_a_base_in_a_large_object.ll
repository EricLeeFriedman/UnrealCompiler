target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$which@USmall@@UFirst@@@@YAHXZ"()
  %t1 = call i32 @"??$which@ULarge@@UFirst@@@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$which@USmall@@USecond@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$which@USmall@@UFirst@@@@YAHXZ"() comdat {
L0:
  ret i32 1
L1:
  ret i32 0
}

$"??$which@USmall@@UFirst@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@ULarge@@UFirst@@@@YAHXZ"() comdat {
L0:
  ret i32 1
L1:
  ret i32 0
}

$"??$which@ULarge@@UFirst@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@USmall@@USecond@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$which@USmall@@USecond@@@@YAHXZ" = comdat any

