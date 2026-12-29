target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v100 = alloca i32, align 4
  store i32 0, ptr %v100, align 4
  %t0 = load i32, ptr %v100, align 4
  %t1 = mul i32 %t0, 31
  %t2 = add i32 %t1, 8
  store i32 %t2, ptr %v100, align 4
  %t3 = load i32, ptr %v100, align 4
  %t4 = mul i32 %t3, 31
  %t5 = add i32 %t4, 11
  store i32 %t5, ptr %v100, align 4
  %t6 = load i32, ptr %v100, align 4
  %t7 = mul i32 %t6, 31
  %t8 = add i32 %t7, 8
  store i32 %t8, ptr %v100, align 4
  %t9 = load i32, ptr %v100, align 4
  %t10 = mul i32 %t9, 31
  %t11 = add i32 %t10, 74
  store i32 %t11, ptr %v100, align 4
  %t12 = load i32, ptr %v100, align 4
  %t13 = mul i32 %t12, 31
  %t14 = add i32 %t13, 4452
  store i32 %t14, ptr %v100, align 4
  %t15 = load i32, ptr %v100, align 4
  %t16 = mul i32 %t15, 31
  %t17 = add i32 %t16, 27
  store i32 %t17, ptr %v100, align 4
  %t18 = load i32, ptr %v100, align 4
  %t19 = mul i32 %t18, 31
  %t20 = add i32 %t19, 6
  store i32 %t20, ptr %v100, align 4
  %t21 = load i32, ptr %v100, align 4
  %t22 = mul i32 %t21, 31
  %t23 = add i32 %t22, 6
  store i32 %t23, ptr %v100, align 4
  %t24 = load i32, ptr %v100, align 4
  %t25 = mul i32 %t24, 31
  %t26 = add i32 %t25, 36
  store i32 %t26, ptr %v100, align 4
  %t27 = load i32, ptr %v100, align 4
  %t28 = mul i32 %t27, 31
  %t29 = add i32 %t28, 55
  store i32 %t29, ptr %v100, align 4
  %t30 = load i32, ptr %v100, align 4
  %t31 = and i32 %t30, 2147483647
  ret i32 %t31
}

