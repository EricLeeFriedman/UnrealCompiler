target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v17 = alloca [3 x i32], align 4
  %v18 = alloca [2 x i32], align 4
  %v19 = alloca [4 x i32], align 4
  %v20 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v17, i8 0, i64 12, i1 false)
  store i32 0, ptr %v17, align 4
  %t0 = getelementptr inbounds i8, ptr %v17, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v17, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 8, i1 false)
  store i32 0, ptr %v18, align 4
  %t2 = getelementptr inbounds i8, ptr %v18, i64 4
  store i32 3, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 16, i1 false)
  store i32 0, ptr %v19, align 4
  %t3 = getelementptr inbounds i8, ptr %v19, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v19, i64 8
  store i32 7, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v19, i64 12
  store i32 3, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 8, i1 false)
  store i32 0, ptr %v20, align 4
  %t6 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 5, ptr %t6, align 4
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v17, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v18, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t10, %t15
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %v19, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t16, %t21
  %t23 = sext i32 3 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v19, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = add nsw i32 %t22, %t27
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %v20, i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 10000
  %t34 = add nsw i32 %t28, %t33
  %t35 = add i64 12, 8
  %t36 = add i64 %t35, 16
  %t37 = add i64 %t36, 8
  %t38 = trunc i64 %t37 to i32
  %t39 = mul nsw i32 %t38, 1000000
  %t40 = add nsw i32 %t34, %t39
  ret i32 %t40
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

