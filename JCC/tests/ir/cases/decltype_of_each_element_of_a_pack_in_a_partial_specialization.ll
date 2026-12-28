target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 1, ptr %v40, align 4
  store i32 0, ptr %v41, align 4
  store i32 1, ptr %v42, align 4
  store i32 0, ptr %v43, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr %v41, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v42, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v43, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

