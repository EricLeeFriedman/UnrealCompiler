target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store ptr @.str.0, ptr %v36, align 8
  %t0 = trunc i64 3 to i32
  store i32 %t0, ptr %v37, align 4
  %t1 = trunc i64 5 to i32
  store i32 %t1, ptr %v38, align 4
  %t2 = trunc i64 7 to i32
  store i32 %t2, ptr %v39, align 4
  %t3 = trunc i64 8 to i32
  store i32 %t3, ptr %v40, align 4
  %t4 = trunc i64 8 to i32
  store i32 %t4, ptr %v41, align 4
  %t5 = load i32, ptr %v37, align 4
  %t6 = load i32, ptr %v38, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v39, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v40, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v41, align 4
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

@.str.0 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

