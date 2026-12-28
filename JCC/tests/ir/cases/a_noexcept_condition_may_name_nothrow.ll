target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

