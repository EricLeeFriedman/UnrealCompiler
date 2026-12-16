target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 0
  %t1 = mul nsw i32 2, 0
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 4, 0
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 8, 0
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 16, 1
  %t8 = add nsw i32 %t6, %t7
  %t9 = mul nsw i32 32, 1
  %t10 = add nsw i32 %t8, %t9
  %t11 = mul nsw i32 64, 0
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

