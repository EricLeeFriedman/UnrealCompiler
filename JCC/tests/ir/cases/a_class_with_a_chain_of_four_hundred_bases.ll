target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [4 x i8], align 4
  store i32 40, ptr %v21, align 4
  store i32 42, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  ret i32 %t0
}

