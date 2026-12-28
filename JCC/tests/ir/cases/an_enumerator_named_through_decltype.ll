target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = add i32 5, 3
  %t1 = mul nsw i32 8, 10
  %t2 = add i32 %t0, %t1
  %t3 = mul nsw i32 5, 100
  %t4 = add i32 %t2, %t3
  ret i32 %t4
}

