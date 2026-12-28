target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"s3" = dso_local global [4 x i8] zeroinitializer, align 4

@"s8" = dso_local global [8 x i8] zeroinitializer, align 8

@"sizes" = dso_local global [5 x i32] [i32 4, i32 8, i32 16, i32 8, i32 2], align 16

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %v33 = alloca [3 x i8], align 1
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca [3 x i8], align 1
  %v36 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v33, i8 0, i64 3, i1 false)
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v33, align 1
  %t1 = getelementptr inbounds i8, ptr %v33, i64 1
  %t2 = trunc i32 2 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v33, i64 2
  %t4 = trunc i32 3 to i8
  store i8 %t4, ptr %t3, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  store i32 4, ptr %v34, align 4
  %t5 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 5, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 1 %v33, i64 3, i1 false)
  %t6 = load i32, ptr %m0, align 4
  store atomic i32 %t6, ptr @"s3" seq_cst, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 4 %v34, i64 8, i1 false)
  %t7 = load i64, ptr %m1, align 8
  store atomic i64 %t7, ptr @"s8" seq_cst, align 8
  %t8 = load atomic i32, ptr @"s3" seq_cst, align 4
  store i32 %t8, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v35, ptr align 1 %m2, i64 3, i1 false)
  %t9 = load atomic i64, ptr @"s8" seq_cst, align 8
  store i64 %t9, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v36, ptr align 4 %m3, i64 8, i1 false)
  %t10 = load i8, ptr %v35, align 1
  %t11 = getelementptr inbounds i8, ptr %v35, i64 1
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t10 to i32
  %t14 = sext i8 %t12 to i32
  %t15 = add nsw i32 %t13, %t14
  %t16 = getelementptr inbounds i8, ptr %v35, i64 2
  %t17 = load i8, ptr %t16, align 1
  %t18 = sext i8 %t17 to i32
  %t19 = add nsw i32 %t15, %t18
  %t20 = load i32, ptr %v36, align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = getelementptr inbounds i8, ptr %v36, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr @"sizes", i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t24, %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr @"sizes", i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = add nsw i32 %t29, %t34
  %t36 = sext i32 2 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr @"sizes", i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = mul nsw i32 %t39, 3
  %t41 = add nsw i32 %t35, %t40
  %t42 = sext i32 3 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr @"sizes", i64 %t43
  %t45 = load i32, ptr %t44, align 4
  %t46 = mul nsw i32 %t45, 4
  %t47 = add nsw i32 %t41, %t46
  ret i32 %t47
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

