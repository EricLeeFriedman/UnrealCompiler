target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca ptr, align 8
  store ptr %v25, ptr %v26, align 8
  %t0 = add nsw i32 3, 3
  %t1 = add nsw i32 %t0, 2
  %t2 = load ptr, ptr %v26, align 8
  %t3 = add nsw i32 %t1, 2
  %t4 = sub nsw i32 %t3, 3
  ret i32 %t4
}

