target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [104 x i8], align 1
  %v30 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v29, i8 0, i64 104, i1 false)
  store i32 97, ptr %v30, align 4
  %t0 = sext i32 1000 to i64
  %t1 = mul i64 104, %t0
  %t2 = load i32, ptr %v30, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

