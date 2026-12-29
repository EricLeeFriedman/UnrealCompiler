target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v96 = alloca i32, align 4
  %t0 = mul nsw i32 4294967288, 3
  %t1 = add nsw i32 4294967294, %t0
  %t2 = mul nsw i32 0, 5
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 4294967294, 7
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v96, align 4
  %t6 = load i32, ptr %v96, align 4
  %t7 = mul nsw i32 %t6, 31
  %t8 = add nsw i32 %t7, 4
  store i32 %t8, ptr %v96, align 4
  %t9 = load i32, ptr %v96, align 4
  %t10 = mul nsw i32 %t9, 31
  %t11 = add nsw i32 %t10, 7
  store i32 %t11, ptr %v96, align 4
  %t12 = load i32, ptr %v96, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = add nsw i32 %t13, 15
  store i32 %t14, ptr %v96, align 4
  %t15 = load i32, ptr %v96, align 4
  %t16 = mul nsw i32 %t15, 31
  %t17 = add nsw i32 %t16, 912
  %t18 = add nsw i32 %t17, 33
  store i32 %t18, ptr %v96, align 4
  %t19 = load i32, ptr %v96, align 4
  %t20 = mul nsw i32 %t19, 31
  %t21 = add nsw i32 %t20, 71
  store i32 %t21, ptr %v96, align 4
  %t22 = load i32, ptr %v96, align 4
  %t23 = mul nsw i32 %t22, 31
  %t24 = add nsw i32 %t23, 10
  store i32 %t24, ptr %v96, align 4
  %t25 = load i32, ptr %v96, align 4
  %t26 = mul nsw i32 %t25, 31
  %t27 = add nsw i32 %t26, 7
  %t28 = add nsw i32 %t27, 2123
  ret i32 %t28
}

