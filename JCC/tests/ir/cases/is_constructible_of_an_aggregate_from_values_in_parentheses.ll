target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 32
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 false to i32
  %t18 = mul nsw i32 %t17, 64
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 false to i32
  %t21 = mul nsw i32 %t20, 128
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 true to i32
  %t24 = mul nsw i32 %t23, 256
  %t25 = add nsw i32 %t22, %t24
  %t26 = zext i1 false to i32
  %t27 = mul nsw i32 %t26, 512
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

