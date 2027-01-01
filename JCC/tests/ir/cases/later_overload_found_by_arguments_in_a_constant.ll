target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store i32 1, ptr %v45, align 4
  store i32 322, ptr %v46, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr %v46, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

