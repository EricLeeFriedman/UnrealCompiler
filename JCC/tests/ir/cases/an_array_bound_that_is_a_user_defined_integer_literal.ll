target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca [64 x i8], align 1
  %v18 = alloca [2048 x i8], align 1
  %t0 = trunc i64 64 to i32
  %t1 = trunc i64 2048 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

