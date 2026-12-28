target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?answers0@@YAHXZ"() {
L0:
  %v63 = alloca i32, align 4
  store i32 0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = icmp eq i32 4, 4
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v63, align 4
  %t5 = load i32, ptr %v63, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = icmp eq i32 0, 4
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v63, align 4
  %t10 = load i32, ptr %v63, align 4
  %t11 = mul nsw i32 %t10, 2
  %t12 = icmp eq i32 0, 4
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr %v63, align 4
  %t15 = load i32, ptr %v63, align 4
  %t16 = mul nsw i32 %t15, 2
  %t17 = icmp eq i32 4, 4
  %t18 = zext i1 %t17 to i32
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v63, align 4
  %t20 = load i32, ptr %v63, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = icmp eq i32 4, 4
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t21, %t23
  store i32 %t24, ptr %v63, align 4
  %t25 = load i32, ptr %v63, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = icmp eq i32 0, 4
  %t28 = zext i1 %t27 to i32
  %t29 = add nsw i32 %t26, %t28
  store i32 %t29, ptr %v63, align 4
  %t30 = load i32, ptr %v63, align 4
  %t31 = mul nsw i32 %t30, 2
  %t32 = icmp eq i32 0, 4
  %t33 = zext i1 %t32 to i32
  %t34 = add nsw i32 %t31, %t33
  store i32 %t34, ptr %v63, align 4
  %t35 = load i32, ptr %v63, align 4
  %t36 = mul nsw i32 %t35, 2
  %t37 = add nsw i32 %t36, 0
  store i32 %t37, ptr %v63, align 4
  %t38 = load i32, ptr %v63, align 4
  %t39 = mul nsw i32 %t38, 2
  %t40 = add nsw i32 %t39, 1
  store i32 %t40, ptr %v63, align 4
  %t41 = load i32, ptr %v63, align 4
  %t42 = mul nsw i32 %t41, 2
  %t43 = add nsw i32 %t42, 0
  store i32 %t43, ptr %v63, align 4
  %t44 = load i32, ptr %v63, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = add nsw i32 %t45, 1
  store i32 %t46, ptr %v63, align 4
  %t47 = load i32, ptr %v63, align 4
  %t48 = mul nsw i32 %t47, 2
  %t49 = add nsw i32 %t48, 1
  store i32 %t49, ptr %v63, align 4
  %t50 = load i32, ptr %v63, align 4
  %t51 = mul nsw i32 %t50, 2
  %t52 = add nsw i32 %t51, 0
  store i32 %t52, ptr %v63, align 4
  %t53 = load i32, ptr %v63, align 4
  ret i32 %t53
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?answers0@@YAHXZ"()
  ret i32 %t0
}

