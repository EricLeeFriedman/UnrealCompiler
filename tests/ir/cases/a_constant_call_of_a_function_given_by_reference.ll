target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v37, align 4
  %t2 = load i32, ptr %v37, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v37, align 4
  %t4 = load i32, ptr %v37, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v37, align 4
  %t6 = load i32, ptr %v37, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %v37, align 4
  %t8 = load i32, ptr %v37, align 4
  %t9 = add nsw i32 %t8, 10000
  store i32 %t9, ptr %v37, align 4
  store i32 42, ptr %v40, align 4
  %t10 = load i32, ptr %v37, align 4
  %t11 = load i32, ptr %v40, align 4
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

