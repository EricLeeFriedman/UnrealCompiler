target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  %v131 = alloca i32, align 4
  %v132 = alloca i32, align 4
  %t0 = trunc i64 4 to i32
  %t1 = trunc i64 1 to i32
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = mul nsw i32 100, 0
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v129, align 4
  %t6 = mul nsw i32 10, 0
  %t7 = add nsw i32 0, %t6
  store i32 %t7, ptr %v130, align 4
  %t8 = mul nsw i32 10, 0
  %t9 = add nsw i32 1, %t8
  %t10 = mul nsw i32 100, 0
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v131, align 4
  %t12 = zext i1 true to i32
  %t13 = mul nsw i32 10, %t12
  %t14 = zext i1 false to i32
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v132, align 4
  %t16 = load i32, ptr %v129, align 4
  %t17 = load i32, ptr %v130, align 4
  %t18 = mul nsw i32 1000, %t17
  %t19 = add nsw i32 %t16, %t18
  %t20 = load i32, ptr %v131, align 4
  %t21 = mul nsw i32 100000, %t20
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr %v132, align 4
  %t24 = mul nsw i32 100000000, %t23
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

