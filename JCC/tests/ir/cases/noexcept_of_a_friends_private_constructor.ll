target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"?nothrow_int@?$Z@H@@SA_NXZ"()
  %t1 = zext i1 %t0 to i32
  %t2 = mul nsw i32 %t1, 1
  %t3 = call zeroext i1 @"?throwing_long@?$Z@H@@SA_NXZ"()
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = call zeroext i1 @"?nothrow_int@Y@@SA_NXZ"()
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local zeroext i1 @"?nothrow_int@?$Z@H@@SA_NXZ"() comdat {
L0:
  ret i1 true
}

$"?nothrow_int@?$Z@H@@SA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?throwing_long@?$Z@H@@SA_NXZ"() comdat {
L0:
  ret i1 false
}

$"?throwing_long@?$Z@H@@SA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?nothrow_int@Y@@SA_NXZ"() comdat {
L0:
  ret i1 true
}

$"?nothrow_int@Y@@SA_NXZ" = comdat any

