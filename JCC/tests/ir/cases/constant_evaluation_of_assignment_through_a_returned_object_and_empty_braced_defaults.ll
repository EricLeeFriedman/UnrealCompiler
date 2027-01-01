target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca i32, align 4
  %v74 = alloca i32, align 4
  %v75 = alloca i32, align 4
  %t0 = mul nsw i32 3, 1000000
  %t1 = mul nsw i32 22, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 123
  ret i32 %t3
}

