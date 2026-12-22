target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca [8 x i8], align 1
  %v13 = alloca [8 x i8], align 1
  %v14 = alloca [8 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v12, i8 0, i64 8, i1 false)
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v12, align 1
  %t1 = getelementptr inbounds i8, ptr %v12, i64 1
  %t2 = trunc i32 2 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v12, i64 2
  %t4 = trunc i32 3 to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v12, i64 3
  %t6 = trunc i32 4 to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v12, i64 4
  %t8 = trunc i32 5 to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v12, i64 5
  %t10 = trunc i32 6 to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v12, i64 6
  %t12 = trunc i32 7 to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v12, i64 7
  %t14 = trunc i32 8 to i8
  store i8 %t14, ptr %t13, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v13, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v14, i8 0, i64 8, i1 false)
  %t15 = sext i32 8 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr %v13, ptr %v12, i64 %t15, i1 false)
  %t16 = sext i32 1 to i64
  %t17 = getelementptr inbounds i8, ptr %v14, i64 %t16
  %t18 = sext i32 4 to i64
  call void @llvm.memmove.p0.p0.i64(ptr %t17, ptr %v12, i64 %t18, i1 false)
  %t19 = sext i32 7 to i64
  %t20 = getelementptr inbounds i8, ptr %v13, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t21 to i32
  %t23 = mul nsw i32 %t22, 100
  %t24 = sext i32 4 to i64
  %t25 = getelementptr inbounds i8, ptr %v14, i64 %t24
  %t26 = load i8, ptr %t25, align 1
  %t27 = sext i8 %t26 to i32
  %t28 = mul nsw i32 %t27, 10
  %t29 = add nsw i32 %t23, %t28
  ret i32 %t29
}

declare void @llvm.memmove.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

