target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %v15 = alloca i128, align 16
  %v16 = alloca i128, align 16
  %v17 = alloca i64, align 8
  %t0 = sext i32 5 to i128
  store i128 %t0, ptr %v15, align 16
  %t1 = sub nsw i32 0, 3
  %t2 = sext i32 %t1 to i128
  store i128 %t2, ptr %v16, align 16
  %t3 = xor i32 0, -1
  %t4 = zext i32 %t3 to i64
  store i64 %t4, ptr %v17, align 8
  %t5 = load i128, ptr %v15, align 16
  %t6 = sext i32 64 to i128
  %t7 = shl i128 %t5, %t6
  %t8 = sext i32 3 to i128
  %t9 = mul i128 %t7, %t8
  %t10 = sext i32 7 to i128
  %t11 = add i128 %t9, %t10
  store i128 %t11, ptr %v15, align 16
  %t12 = load i128, ptr %v16, align 16
  %t13 = sext i32 4 to i128
  %t14 = mul nsw i128 %t12, %t13
  %t15 = sext i32 5 to i128
  %t16 = sdiv i128 %t14, %t15
  store i128 %t16, ptr %v16, align 16
  %t17 = load i64, ptr %v17, align 8
  %t18 = sext i32 2 to i64
  %t19 = add i64 %t17, %t18
  store i64 %t19, ptr %v17, align 8
  %t20 = load i128, ptr %v15, align 16
  %t21 = sext i32 64 to i128
  %t22 = lshr i128 %t20, %t21
  %t23 = trunc i128 %t22 to i32
  %t24 = mul nsw i32 %t23, 1000
  %t25 = load i128, ptr %v15, align 16
  %t26 = trunc i128 %t25 to i32
  %t27 = mul nsw i32 %t26, 100
  %t28 = add nsw i32 %t24, %t27
  %t29 = trunc i64 16 to i32
  %t30 = add nsw i32 %t28, %t29
  %t31 = load i128, ptr %v16, align 16
  %t32 = trunc i128 %t31 to i32
  %t33 = add nsw i32 %t30, %t32
  %t34 = load i64, ptr %v17, align 8
  %t35 = sext i32 32 to i64
  %t36 = lshr i64 %t34, %t35
  %t37 = trunc i64 %t36 to i32
  %t38 = add nsw i32 %t33, %t37
  %t39 = load i128, ptr %v16, align 16
  %t40 = sext i32 0 to i128
  %t41 = icmp slt i128 %t39, %t40
  %t42 = zext i1 %t41 to i32
  %t43 = mul nsw i32 %t42, 7
  %t44 = add nsw i32 %t38, %t43
  ret i32 %t44
}

