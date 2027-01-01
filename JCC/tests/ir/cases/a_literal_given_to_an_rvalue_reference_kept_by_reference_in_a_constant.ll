target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %t0 = add nsw i32 5, 37
  ret i32 %t0
}

