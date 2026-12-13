target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca i32, align 4
  store i32 0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr %v39, align 4
  %t2 = load i32, ptr %v39, align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr %v39, align 4
  %t4 = load i32, ptr %v39, align 4
  %t5 = add nsw i32 %t4, 100000
  store i32 %t5, ptr %v39, align 4
  %t6 = load i32, ptr %v39, align 4
  %t7 = add nsw i32 %t6, 1
  ret i32 %t7
}

