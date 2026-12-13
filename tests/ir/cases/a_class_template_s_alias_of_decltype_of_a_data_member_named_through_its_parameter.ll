target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Size@?$FB@U?$Q@N@@@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?Size@?$FB@U?$Q@M@@@@SAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?Size@?$FB@UP@@@@SAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = trunc i64 2 to i32
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?Size@?$FB@U?$Q@N@@@@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

$"?Size@?$FB@U?$Q@N@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Size@?$FB@U?$Q@M@@@@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?Size@?$FB@U?$Q@M@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Size@?$FB@UP@@@@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

$"?Size@?$FB@UP@@@@SAHXZ" = comdat any

