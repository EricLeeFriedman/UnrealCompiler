target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %t0 = zext i1 false to i32
  store i32 %t0, ptr %v36, align 4
  %t1 = zext i1 false to i32
  store i32 %t1, ptr %v37, align 4
  %t2 = zext i1 false to i32
  store i32 %t2, ptr %v38, align 4
  %t3 = zext i1 false to i32
  store i32 %t3, ptr %v39, align 4
  %t4 = zext i1 true to i32
  store i32 %t4, ptr %v40, align 4
  %t5 = zext i1 true to i32
  store i32 %t5, ptr %v41, align 4
  %t6 = load i32, ptr %v36, align 4
  %t7 = load i32, ptr %v37, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v38, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v39, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v40, align 4
  %t17 = mul nsw i32 %t16, 100000
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v41, align 4
  %t20 = mul nsw i32 %t19, 1000000
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

