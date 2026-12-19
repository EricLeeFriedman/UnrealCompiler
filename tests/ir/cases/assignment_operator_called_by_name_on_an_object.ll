target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [3 x i8], align 1
  %v22 = alloca [3 x i8], align 1
  %v23 = alloca i32, align 4
  %v24 = alloca [3 x i8], align 1
  %v25 = alloca [3 x i8], align 1
  %v26 = alloca ptr, align 8
  %v27 = alloca [3 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v21, i8 0, i64 3, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v22, i8 0, i64 3, i1 false)
  %t0 = trunc i32 3 to i8
  store i8 %t0, ptr %v22, align 1
  %t1 = getelementptr inbounds i8, ptr %v22, i64 1
  %t2 = trunc i32 4 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v22, i64 2
  %t4 = trunc i32 5 to i8
  store i8 %t4, ptr %t3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v21, ptr align 1 %v22, i64 3, i1 false)
  %t5 = load i8, ptr %v21, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = getelementptr inbounds i8, ptr %v21, i64 1
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t7, %t11
  %t13 = getelementptr inbounds i8, ptr %v21, i64 2
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = add nsw i32 %t12, %t15
  store i32 %t16, ptr %v23, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v24, i8 0, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v24, ptr align 1 %v22, i64 2, i1 false)
  %t17 = load i8, ptr %v24, align 1
  %t18 = getelementptr inbounds i8, ptr %v24, i64 1
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t17 to i32
  %t21 = sext i8 %t19 to i32
  %t22 = add nsw i32 %t20, %t21
  %t23 = getelementptr inbounds i8, ptr %v24, i64 2
  %t24 = load i8, ptr %t23, align 1
  %t25 = sext i8 %t24 to i32
  %t26 = add nsw i32 %t22, %t25
  %t27 = load i32, ptr %v23, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v23, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v25, i8 0, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %v22, i64 1, i1 false)
  store ptr %v25, ptr %v26, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v27, i8 0, i64 3, i1 false)
  %t29 = getelementptr inbounds i8, ptr %v27, i64 2
  %t30 = trunc i32 9 to i8
  store i8 %t30, ptr %t29, align 1
  %t31 = load ptr, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t31, ptr align 1 %v27, i64 3, i1 false)
  %t32 = load i32, ptr %v23, align 4
  %t33 = mul nsw i32 %t32, 100
  %t34 = load i8, ptr %v25, align 1
  %t35 = sext i8 %t34 to i32
  %t36 = add nsw i32 %t33, %t35
  %t37 = getelementptr inbounds i8, ptr %v25, i64 1
  %t38 = load i8, ptr %t37, align 1
  %t39 = sext i8 %t38 to i32
  %t40 = add nsw i32 %t36, %t39
  %t41 = getelementptr inbounds i8, ptr %v25, i64 2
  %t42 = load i8, ptr %t41, align 1
  %t43 = sext i8 %t42 to i32
  %t44 = add nsw i32 %t40, %t43
  ret i32 %t44
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

