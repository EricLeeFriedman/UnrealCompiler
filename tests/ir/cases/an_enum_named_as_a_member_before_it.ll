target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca i32, align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  store i32 5, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 3, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 4, ptr %v29, align 4
  store i32 2, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 1, ptr %v34, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v28, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr %v29, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr %v30, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr %v34, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

