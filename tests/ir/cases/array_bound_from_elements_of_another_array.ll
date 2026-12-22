target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca [2 x [8 x i8]], align 4
  %v20 = alloca [2 x [8 x i8]], align 4
  %v21 = alloca [8 x i8], align 4
  %v22 = alloca [3 x [8 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 8, i1 false)
  store i32 0, ptr %v19, align 4
  %t0 = getelementptr inbounds i8, ptr %v19, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v19, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 5, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 16, i1 false)
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %v19, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v20, ptr align 4 %t5, i64 8, i1 false)
  %t6 = getelementptr inbounds i8, ptr %v20, i64 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v19, i64 %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t6, ptr align 4 %t9, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 8, i1 false)
  store i32 2, ptr %v21, align 4
  %t10 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 6, ptr %t10, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v22, ptr align 4 %v21, i64 8, i1 false)
  %t11 = getelementptr inbounds i8, ptr %v22, i64 8
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %v19, i64 %t13
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t11, ptr align 4 %t14, i64 8, i1 false)
  %t15 = getelementptr inbounds i8, ptr %v22, i64 16
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %v19, i64 %t17
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t15, ptr align 4 %t18, i64 8, i1 false)
  %t19 = udiv i64 16, 8
  %t20 = trunc i64 %t19 to i32
  %t21 = mul nsw i32 %t20, 100
  %t22 = udiv i64 24, 8
  %t23 = trunc i64 %t22 to i32
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t21, %t24
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 8
  %t28 = getelementptr inbounds i8, ptr %v20, i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t25, %t30
  %t32 = sext i32 0 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr %v22, i64 %t33
  %t35 = getelementptr inbounds i8, ptr %t34, i64 4
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t31, %t36
  ret i32 %t37
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

