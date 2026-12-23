target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i32 4294967295, ptr %m0, align 4
  %t0 = call i32 @"??$f@W4<unnamed-enum-NONE>@?A0x74C3D617@@@@YAHAEBW4<unnamed-enum-NONE>@?A0x74C3D617@@@Z"(ptr %m0)
  store i8 97, ptr %m1, align 1
  %t1 = call i32 @"??$f@D@@YAHAEBD@Z"(ptr %m1)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 %t7, 20000
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 40000
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 80000
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 160000
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 320000
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define internal i32 @"??$f@W4<unnamed-enum-NONE>@?A0x74C3D617@@@@YAHAEBW4<unnamed-enum-NONE>@?A0x74C3D617@@@Z"(ptr %a0) {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  ret i32 100
}

define linkonce_odr dso_local i32 @"??$f@D@@YAHAEBD@Z"(ptr %a0) comdat {
L0:
  %v82 = alloca ptr, align 8
  %v85 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v82, align 8
  store i32 0, ptr %v85, align 4
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = call ptr @"??6@YAAEAUSB@@AEAU0@D@Z"(ptr %v85, i8 %t1)
  %t3 = load i32, ptr %v85, align 4
  ret i32 %t3
}

$"??$f@D@@YAHAEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??6@YAAEAUSB@@AEAU0@D@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i8, align 1
  store ptr %a0, ptr %v25, align 8
  store i8 %a1, ptr %v26, align 1
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v25, align 8
  ret ptr %t3
}

$"??6@YAAEAUSB@@AEAU0@D@Z" = comdat any

