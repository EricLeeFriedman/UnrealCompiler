target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca i32, align 4
  store i32 0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 4, %t7
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v23, align 4
  %t10 = load i32, ptr %v23, align 4
  %t11 = mul nsw i32 %t10, 8
  %t12 = zext i1 false to i32
  %t13 = add nsw i32 %t11, %t12
  %t14 = zext i1 false to i32
  %t15 = mul nsw i32 2, %t14
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 false to i32
  %t18 = mul nsw i32 4, %t17
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v23, align 4
  %t20 = load i32, ptr %v23, align 4
  %t21 = mul nsw i32 %t20, 8
  %t22 = zext i1 true to i32
  %t23 = add nsw i32 %t21, %t22
  %t24 = zext i1 true to i32
  %t25 = mul nsw i32 2, %t24
  %t26 = add nsw i32 %t23, %t25
  %t27 = zext i1 true to i32
  %t28 = mul nsw i32 4, %t27
  %t29 = add nsw i32 %t26, %t28
  store i32 %t29, ptr %v23, align 4
  %t30 = load i32, ptr %v23, align 4
  %t31 = mul nsw i32 %t30, 2
  %t32 = zext i1 false to i32
  %t33 = add nsw i32 %t31, %t32
  ret i32 %t33
}

