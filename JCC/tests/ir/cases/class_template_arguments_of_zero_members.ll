target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 10000
  %t1 = mul nsw i32 1, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 0, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 1
  ret i32 %t6
}

