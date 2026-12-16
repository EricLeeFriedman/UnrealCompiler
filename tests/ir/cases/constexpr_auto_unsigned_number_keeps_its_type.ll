target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca i64, align 8
  store i32 4294967295, ptr %v12, align 4
  store i32 7, ptr %v13, align 4
  store i32 0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v14, align 4
  %t2 = load i32, ptr %v14, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %v14, align 4
  %t4 = load i32, ptr %v14, align 4
  %t5 = add nsw i32 %t4, 4
  store i32 %t5, ptr %v14, align 4
  store i64 18446744073709551615, ptr %v15, align 8
  %t6 = load i32, ptr %v14, align 4
  %t7 = add nsw i32 %t6, 8
  store i32 %t7, ptr %v14, align 4
  %t8 = load i32, ptr %v14, align 4
  ret i32 %t8
}

