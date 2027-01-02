target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 1
  %v21 = alloca i32, align 4
  store i32 0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr %v21, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = add nsw i32 %t2, 1000
  store i32 %t3, ptr %v21, align 4
  %t4 = load i32, ptr %v21, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 2, i1 false)
  %t5 = trunc i32 1 to i8
  store i8 %t5, ptr %m0, align 1
  %t6 = getelementptr inbounds i8, ptr %m0, i64 1
  %t7 = trunc i32 2 to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr %m0, i64 2
  call void @llvm.memset.p0.i64(ptr align 1 %t8, i8 0, i64 2, i1 false)
  %t9 = trunc i32 3 to i8
  store i8 %t9, ptr %t8, align 1
  %t10 = getelementptr inbounds i8, ptr %t8, i64 1
  %t11 = trunc i32 4 to i8
  store i8 %t11, ptr %t10, align 1
  %t12 = load i32, ptr %m0, align 4
  %t13 = add nsw i32 %t4, %t12
  ret i32 %t13
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

