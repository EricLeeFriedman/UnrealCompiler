target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$test@HH@@YAHXZ"()
  %t1 = call i32 @"??$test@HD@@YAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$test@H$$V@@YAHXZ"()
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 1000, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 2000, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$test@HH@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$test@HH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@HD@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$test@HD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@H$$V@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$test@H$$V@@YAHXZ" = comdat any

