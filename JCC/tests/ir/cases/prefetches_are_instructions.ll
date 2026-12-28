target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v15 = alloca [64 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v15, i8 0, i64 256, i1 false)
  store i32 1, ptr %v15, align 4
  %t0 = sext i32 16 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v15, i64 %t1
  call void @llvm.prefetch.p0(ptr %t2, i32 0, i32 1, i32 1)
  %t3 = sext i32 32 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v15, i64 %t4
  call void @llvm.prefetch.p0(ptr %t5, i32 0, i32 0, i32 1)
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v15, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  ret i32 %t9
}

declare void @llvm.prefetch.p0(ptr, i32, i32, i32)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

