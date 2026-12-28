target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %t0 = call i32 @"?square@@YAHH@Z"(i32 3)
  store i32 %t0, ptr %v14, align 4
  store i32 1016, ptr %v15, align 4
  store i32 1025, ptr %v16, align 4
  %t1 = load i32, ptr %v14, align 4
  %t2 = call i32 @"?square@@YAHH@Z"(i32 %t1)
  store i32 %t2, ptr %v17, align 4
  %t3 = load i32, ptr %v14, align 4
  %t4 = load i32, ptr %v15, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v16, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v17, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?square@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = load i32, ptr %v11, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

$"?square@@YAHH@Z" = comdat any

