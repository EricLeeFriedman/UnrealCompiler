target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 10
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 2, 100
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$viewable@UName@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$viewable@UStr@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$viewable@UName@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$viewable@UName@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$viewable@UStr@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$viewable@UStr@@@@YAHXZ" = comdat any

