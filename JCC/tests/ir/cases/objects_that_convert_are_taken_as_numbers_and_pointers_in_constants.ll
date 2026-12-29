target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v65 = alloca i32, align 4
  store i32 461, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = add nsw i32 %t1, 8392
  store i32 %t2, ptr %v65, align 4
  %t3 = load i32, ptr %v65, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = add nsw i32 %t4, 567
  store i32 %t5, ptr %v65, align 4
  %t6 = load i32, ptr %v65, align 4
  %t7 = mul nsw i32 %t6, 31
  %t8 = add nsw i32 %t7, 116130
  store i32 %t8, ptr %v65, align 4
  %t9 = load i32, ptr %v65, align 4
  %t10 = mul nsw i32 %t9, 31
  %t11 = add nsw i32 %t10, 100
  ret i32 %t11
}

