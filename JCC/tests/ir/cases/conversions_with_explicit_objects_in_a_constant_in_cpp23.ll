target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?four@@3UFlag@@B" = internal constant [4 x i8] c"\04\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v93 = alloca i32, align 4
  %t0 = mul nsw i32 1219, 2
  %t1 = add nsw i32 1219, %t0
  %t2 = mul nsw i32 1219, 3
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 1219, 5
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v93, align 4
  %t6 = mul nsw i32 1217, 7
  %t7 = mul nsw i32 1219, 11
  %t8 = add nsw i32 %t6, %t7
  %t9 = mul nsw i32 2426, 13
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr %v93, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v93, align 4
  %t13 = mul nsw i32 10399, 17
  %t14 = mul nsw i32 10399, 19
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 10299, 23
  %t17 = add nsw i32 %t15, %t16
  %t18 = load i32, ptr %v93, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v93, align 4
  %t20 = mul nsw i32 10399, 29
  %t21 = mul nsw i32 10299, 31
  %t22 = add nsw i32 %t20, %t21
  %t23 = mul nsw i32 4203, 37
  %t24 = add nsw i32 %t22, %t23
  %t25 = load i32, ptr %v93, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v93, align 4
  %t27 = load i32, ptr %v93, align 4
  %t28 = mul nsw i32 11, 100000
  %t29 = add nsw i32 %t27, %t28
  %t30 = mul nsw i32 5, 1000000
  %t31 = add nsw i32 %t29, %t30
  ret i32 %t31
}

