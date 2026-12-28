target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 10
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 2, 100
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 3, 1000
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 1, 10000
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 0, 100000
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

