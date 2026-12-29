target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v32, align 4
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 %t6, 8
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v32, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v32, align 4
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v32, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v32, align 4
  %t18 = zext i1 true to i32
  %t19 = mul nsw i32 %t18, 64
  %t20 = zext i1 true to i32
  %t21 = mul nsw i32 %t20, 128
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr %v32, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v32, align 4
  %t25 = load i32, ptr %v32, align 4
  %t26 = zext i1 false to i32
  %t27 = mul nsw i32 %t26, 256
  %t28 = add nsw i32 %t25, %t27
  %t29 = zext i1 false to i32
  %t30 = mul nsw i32 %t29, 512
  %t31 = add nsw i32 %t28, %t30
  ret i32 %t31
}

