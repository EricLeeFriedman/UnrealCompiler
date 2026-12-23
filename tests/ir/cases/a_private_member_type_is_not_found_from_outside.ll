target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 1
  %t1 = mul nsw i32 0, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = zext i1 true to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 false to i32
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  %t9 = call zeroext i1 @"??$has@UWithFriend@@@Peek@@SA_NXZ"()
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t8, %t11
  %t13 = call zeroext i1 @"?own_hidden@Own@@SA_NXZ"()
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 100000
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define linkonce_odr dso_local zeroext i1 @"??$has@UWithFriend@@@Peek@@SA_NXZ"() comdat {
L0:
  ret i1 true
}

$"??$has@UWithFriend@@@Peek@@SA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?own_hidden@Own@@SA_NXZ"() comdat {
L0:
  ret i1 true
}

$"?own_hidden@Own@@SA_NXZ" = comdat any

