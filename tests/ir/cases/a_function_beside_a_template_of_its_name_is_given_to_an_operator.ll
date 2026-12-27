target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"??G@YAHUX@@P6AHH@Z@Z"(i8 %a0, ptr %a1) {
L0:
  %v19 = alloca [1 x i8], align 1
  %v21 = alloca ptr, align 8
  store i8 %a0, ptr %v19, align 1
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = call i32 %t0(i32 5)
  ret i32 %t1
}

define dso_local i32 @"??H@YAHUX@@P6AMM@Z@Z"(i8 %a0, ptr %a1) {
L0:
  %v23 = alloca [1 x i8], align 1
  %v25 = alloca ptr, align 8
  store i8 %a0, ptr %v23, align 1
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call float %t0(float 0x4014000000000000)
  %t2 = fptosi float %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v33 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??G@YAHUX@@P6AHH@Z@Z"(i8 %t0, ptr @"?twice@@YAHH@Z")
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"??H@YAHUX@@P6AMM@Z@Z"(i8 %t3, ptr @"??$twice@M@@YAMM@Z")
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local float @"??$twice@M@@YAMM@Z"(float %a0) comdat {
L0:
  %v14 = alloca float, align 4
  store float %a0, ptr %v14, align 4
  %t0 = load float, ptr %v14, align 4
  %t1 = sitofp i32 2 to float
  %t2 = fmul float %t0, %t1
  ret float %t2
}

$"??$twice@M@@YAMM@Z" = comdat any

