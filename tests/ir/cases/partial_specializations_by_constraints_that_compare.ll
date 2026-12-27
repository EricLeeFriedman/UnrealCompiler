target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v114 = alloca i32, align 4
  %t0 = mul nsw i32 1, 10
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr %v114, align 4
  %t2 = load i32, ptr %v114, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v114, align 4
  %t5 = load i32, ptr %v114, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v114, align 4
  %t8 = load i32, ptr %v114, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v114, align 4
  %t11 = load i32, ptr %v114, align 4
  %t12 = mul nsw i32 %t11, 10
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t13 = load i32, ptr %m0, align 4
  %t14 = call i32 @"??$call@UFour@@@@YAHUFour@@@Z"(i32 %t13)
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v114, align 4
  %t16 = load i32, ptr %v114, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t17, 2
  store i32 %t18, ptr %v114, align 4
  %t19 = load i32, ptr %v114, align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t20, 3
  store i32 %t21, ptr %v114, align 4
  %t22 = load i32, ptr %v114, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t23, 5
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$call@UFour@@@@YAHUFour@@@Z"(i32 %a0) comdat {
L0:
  %v72 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v72, align 4
  ret i32 1
}

$"??$call@UFour@@@@YAHUFour@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

