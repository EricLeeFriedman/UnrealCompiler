target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$t4@H@@YAHXZ"()
  %t1 = call i32 @"??$t5@H@@YAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$t4@H@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$t4@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$t5@H@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$t5@H@@YAHXZ" = comdat any

