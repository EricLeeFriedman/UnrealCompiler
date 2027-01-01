target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 0
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 4, 1
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 8, 1
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 16, 0
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 32, 1
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 64, 0
  %t11 = add nsw i32 %t9, %t10
  %t12 = mul nsw i32 128, 0
  %t13 = add nsw i32 %t11, %t12
  %t14 = mul nsw i32 256, 1
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 512, 1
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

