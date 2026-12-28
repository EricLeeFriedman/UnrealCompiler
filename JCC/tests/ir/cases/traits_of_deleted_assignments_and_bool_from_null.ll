target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca i32, align 4
  store i32 0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v47, align 4
  %t4 = load i32, ptr %v47, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 true to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v47, align 4
  %t8 = load i32, ptr %v47, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v47, align 4
  %t12 = load i32, ptr %v47, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v47, align 4
  %t16 = load i32, ptr %v47, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 true to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v47, align 4
  %t20 = load i32, ptr %v47, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 false to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v47, align 4
  %t24 = load i32, ptr %v47, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 true to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v47, align 4
  %t28 = load i32, ptr %v47, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = zext i1 true to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v47, align 4
  %t32 = load i32, ptr %v47, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = zext i1 true to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v47, align 4
  %t36 = load i32, ptr %v47, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = zext i1 false to i32
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v47, align 4
  %t40 = load i32, ptr %v47, align 4
  %t41 = mul nsw i32 %t40, 2
  %t42 = zext i1 true to i32
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v47, align 4
  %t44 = load i32, ptr %v47, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = zext i1 false to i32
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v47, align 4
  %t48 = load i32, ptr %v47, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = zext i1 false to i32
  %t51 = add nsw i32 %t49, %t50
  store i32 %t51, ptr %v47, align 4
  %t52 = load i32, ptr %v47, align 4
  %t53 = mul nsw i32 %t52, 2
  %t54 = zext i1 false to i32
  %t55 = add nsw i32 %t53, %t54
  store i32 %t55, ptr %v47, align 4
  %t56 = load i32, ptr %v47, align 4
  ret i32 %t56
}

