target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 1, ptr %v46, align 4
  store i32 2, ptr %v47, align 4
  store i32 3, ptr %v48, align 4
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$k@Uend_@ctre@@@ctre@@YAHUend_@0@@Z"(i8 %t0)
  store i32 %t1, ptr %v49, align 4
  %t2 = load i32, ptr %v46, align 4
  %t3 = load i32, ptr %v47, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v48, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v49, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$k@Uend_@ctre@@@ctre@@YAHUend_@0@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?h@ctre@@YAHUend_@1@H@Z"(i8 %t0, i32 0)
  ret i32 %t1
}

$"??$k@Uend_@ctre@@@ctre@@YAHUend_@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@ctre@@YAHUend_@1@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca i32, align 4
  store i8 %a0, ptr %v42, align 1
  store i32 %a1, ptr %v43, align 4
  ret i32 4
}

$"?h@ctre@@YAHUend_@1@H@Z" = comdat any

