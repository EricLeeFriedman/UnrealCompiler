target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = add nsw i32 54681, 511
  %t1 = add nsw i32 %t0, 2
  %t2 = mul nsw i32 3, 100
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 2, 1000
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

