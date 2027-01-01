target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca i32, align 4
  store i32 56, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = add nsw i32 %t1, 33
  store i32 %t2, ptr %v58, align 4
  %t3 = load i32, ptr %v58, align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = add nsw i32 %t4, 6
  store i32 %t5, ptr %v58, align 4
  %t6 = load i32, ptr %v58, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = add nsw i32 %t7, 28
  store i32 %t8, ptr %v58, align 4
  %t9 = load i32, ptr %v58, align 4
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t10, 10077
  store i32 %t11, ptr %v58, align 4
  %t12 = load i32, ptr %v58, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = add nsw i32 %t13, 6002
  store i32 %t14, ptr %v58, align 4
  %t15 = load i32, ptr %v58, align 4
  %t16 = mul nsw i32 %t15, 7
  %t17 = add nsw i32 %t16, 6
  ret i32 %t17
}

