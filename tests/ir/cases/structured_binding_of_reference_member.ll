target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca [16 x i8], align 8
  %v18 = alloca [16 x i8], align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store i32 5, ptr %v16, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v17, i8 0, i64 16, i1 false)
  store ptr %v16, ptr %v17, align 8
  %t0 = getelementptr inbounds i8, ptr %v17, i64 8
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v18, ptr align 8 %v17, i64 16, i1 false)
  %t1 = load ptr, ptr %v18, align 8
  store ptr %t1, ptr %v19, align 8
  %t2 = getelementptr inbounds i8, ptr %v18, i64 8
  store ptr %t2, ptr %v20, align 8
  %t3 = load ptr, ptr %v19, align 8
  store i32 40, ptr %t3, align 4
  %t4 = load i32, ptr %v16, align 4
  %t5 = load ptr, ptr %v20, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = sub nsw i32 %t7, 35
  ret i32 %t8
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

