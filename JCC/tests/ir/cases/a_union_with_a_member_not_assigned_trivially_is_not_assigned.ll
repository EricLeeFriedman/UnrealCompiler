target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v88 = alloca i32, align 4
  store i32 0, ptr %v88, align 4
  %t0 = load i32, ptr %v88, align 4
  %t1 = mul nsw i32 %t0, 4
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v88, align 4
  %t7 = load i32, ptr %v88, align 4
  %t8 = mul nsw i32 %t7, 4
  %t9 = zext i1 false to i32
  %t10 = add nsw i32 %t8, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 2, %t11
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v88, align 4
  %t14 = load i32, ptr %v88, align 4
  %t15 = mul nsw i32 %t14, 4
  %t16 = zext i1 true to i32
  %t17 = add nsw i32 %t15, %t16
  %t18 = zext i1 true to i32
  %t19 = mul nsw i32 2, %t18
  %t20 = add nsw i32 %t17, %t19
  store i32 %t20, ptr %v88, align 4
  %t21 = load i32, ptr %v88, align 4
  %t22 = mul nsw i32 %t21, 4
  %t23 = zext i1 false to i32
  %t24 = add nsw i32 %t22, %t23
  %t25 = zext i1 false to i32
  %t26 = mul nsw i32 2, %t25
  %t27 = add nsw i32 %t24, %t26
  store i32 %t27, ptr %v88, align 4
  %t28 = load i32, ptr %v88, align 4
  %t29 = mul nsw i32 %t28, 4
  %t30 = zext i1 true to i32
  %t31 = add nsw i32 %t29, %t30
  %t32 = zext i1 true to i32
  %t33 = mul nsw i32 2, %t32
  %t34 = add nsw i32 %t31, %t33
  store i32 %t34, ptr %v88, align 4
  %t35 = load i32, ptr %v88, align 4
  %t36 = mul nsw i32 %t35, 4
  %t37 = zext i1 false to i32
  %t38 = add nsw i32 %t36, %t37
  %t39 = zext i1 false to i32
  %t40 = mul nsw i32 2, %t39
  %t41 = add nsw i32 %t38, %t40
  store i32 %t41, ptr %v88, align 4
  %t42 = load i32, ptr %v88, align 4
  %t43 = mul nsw i32 %t42, 4
  %t44 = zext i1 true to i32
  %t45 = add nsw i32 %t43, %t44
  %t46 = zext i1 true to i32
  %t47 = mul nsw i32 2, %t46
  %t48 = add nsw i32 %t45, %t47
  store i32 %t48, ptr %v88, align 4
  %t49 = load i32, ptr %v88, align 4
  %t50 = mul nsw i32 %t49, 4
  %t51 = zext i1 true to i32
  %t52 = add nsw i32 %t50, %t51
  %t53 = zext i1 true to i32
  %t54 = mul nsw i32 2, %t53
  %t55 = add nsw i32 %t52, %t54
  store i32 %t55, ptr %v88, align 4
  %t56 = load i32, ptr %v88, align 4
  %t57 = srem i32 %t56, 251
  ret i32 %t57
}

