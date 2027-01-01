target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 8, 10000
  %t1 = mul nsw i32 8, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 8, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 5, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 1
  ret i32 %t7
}

