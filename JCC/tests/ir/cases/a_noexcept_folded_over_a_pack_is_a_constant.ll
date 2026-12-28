target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca i8, align 1
  %v44 = alloca i32, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v43, align 1
  store i32 0, ptr %v44, align 4
  %t1 = load i32, ptr %v44, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = zext i1 true to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v44, align 4
  %t5 = load i32, ptr %v44, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 false to i32
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v44, align 4
  %t9 = load i32, ptr %v44, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = zext i1 true to i32
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v44, align 4
  %t13 = load i32, ptr %v44, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 true to i32
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v44, align 4
  %t17 = load i32, ptr %v44, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = zext i1 true to i32
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v44, align 4
  %t21 = load i32, ptr %v44, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = zext i1 true to i32
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v44, align 4
  %t25 = load i32, ptr %v44, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = load i8, ptr %v43, align 1
  %t28 = trunc i8 %t27 to i1
  %t29 = zext i1 %t28 to i32
  %t30 = add nsw i32 %t26, %t29
  store i32 %t30, ptr %v44, align 4
  %t31 = load i32, ptr %v44, align 4
  ret i32 %t31
}

