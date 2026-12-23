target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$bits@U?$Opt@UGuid@@@@@@YAHXZ"()
  %t1 = call i32 @"??$bits@U?$Opt@H@@@@YAHXZ"()
  %t2 = mul nsw i32 32, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$bits@UHolder@@@@YAHXZ"()
  %t5 = mul nsw i32 1024, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$bits@U?$Opt@UGuid@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@U?$Opt@UGuid@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Opt@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@U?$Opt@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UHolder@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UHolder@@@@YAHXZ" = comdat any

