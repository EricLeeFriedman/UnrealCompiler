target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %v13 = alloca [3 x i32], align 4
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca [3 x [3 x i32]], align 4
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v13, i8 0, i64 12, i1 false)
  store i32 1, ptr %v13, align 4
  %t0 = getelementptr inbounds i8, ptr %v13, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v13, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %v13, ptr %v14, align 8
  store ptr %v13, ptr %v15, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v16, i8 0, i64 36, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v16, i8 0, i64 12, i1 false)
  store i32 1, ptr %v16, align 4
  %t2 = getelementptr inbounds i8, ptr %v16, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v16, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v16, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 12, i1 false)
  store i32 4, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 6, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v16, i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 12, i1 false)
  store i32 7, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 8, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 9, ptr %t9, align 4
  store ptr %v16, ptr %v17, align 8
  store ptr %v16, ptr %v18, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 7, ptr %m0, align 4
  %t10 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 8, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 9, ptr %t11, align 4
  store ptr %m0, ptr %v19, align 8
  %t12 = load ptr, ptr %v15, align 8
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  store i32 10, ptr %t15, align 4
  %t16 = load ptr, ptr %v14, align 8
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = load ptr, ptr %v14, align 8
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 10
  %t27 = add nsw i32 %t20, %t26
  %t28 = load ptr, ptr %v17, align 8
  %t29 = sext i32 2 to i64
  %t30 = mul i64 %t29, 12
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 100
  %t37 = add nsw i32 %t27, %t36
  %t38 = load ptr, ptr %v18, align 8
  %t39 = sext i32 1 to i64
  %t40 = mul i64 %t39, 12
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = sext i32 2 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr %t41, i64 %t43
  %t45 = load i32, ptr %t44, align 4
  %t46 = mul nsw i32 %t45, 1000
  %t47 = add nsw i32 %t37, %t46
  %t48 = load ptr, ptr %v19, align 8
  %t49 = sext i32 1 to i64
  %t50 = mul i64 %t49, 4
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = load i32, ptr %t51, align 4
  %t53 = mul nsw i32 %t52, 10000
  %t54 = add nsw i32 %t47, %t53
  ret i32 %t54
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

