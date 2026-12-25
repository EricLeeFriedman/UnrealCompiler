target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca i32, align 4
  store i32 0, ptr %v12, align 4
  store i32 0, ptr %v13, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = icmp eq i32 0, %t0
  %t2 = zext i1 %t1 to i32
  %t3 = load i32, ptr %v13, align 4
  %t4 = icmp eq i32 0, %t3
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

