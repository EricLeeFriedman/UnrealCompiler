target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca [0 x double], align 8
  %v13 = alloca [0 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v12, i8 0, i64 0, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v13, i8 0, i64 0, i1 false)
  %t0 = trunc i64 0 to i32
  %t1 = add nsw i32 7, %t0
  %t2 = trunc i64 0 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

