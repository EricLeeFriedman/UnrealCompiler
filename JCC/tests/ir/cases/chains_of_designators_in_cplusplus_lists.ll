target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?q1@@3UQ@@A" = dso_local global [20 x i8] c"\00\00\00\00\05\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00", align 4

@"?arr@@3PAUP@@A" = dso_local global [24 x i8] c"\00\00\00\00\04\00\00\00\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 16

@"?o@@3UOuter@@A" = dso_local global [24 x i8] c"\0B\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\0C\00\00\00\0D\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [20 x i8], align 4
  %v28 = alloca [2 x [8 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 8, i1 false)
  store i32 zeroinitializer, ptr %v27, align 4
  %t0 = getelementptr inbounds i8, ptr %v27, i64 4
  store i32 8, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v27, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  store i32 2, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v28, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 zeroinitializer, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr @"?q1@@3UQ@@A", i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 1
  %t7 = getelementptr inbounds i8, ptr @"?q1@@3UQ@@A", i64 8
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t6, %t12
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr @"?arr@@3PAUP@@A", i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 3
  %t19 = add nsw i32 %t13, %t18
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr @"?arr@@3PAUP@@A", i64 %t21
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 4
  %t26 = add nsw i32 %t19, %t25
  %t27 = getelementptr inbounds i8, ptr %v27, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 5
  %t30 = add nsw i32 %t26, %t29
  %t31 = getelementptr inbounds i8, ptr %v27, i64 8
  %t32 = sext i32 0 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 6
  %t37 = add nsw i32 %t30, %t36
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 8
  %t40 = getelementptr inbounds i8, ptr %v28, i64 %t39
  %t41 = getelementptr inbounds i8, ptr %t40, i64 4
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 7
  %t44 = add nsw i32 %t37, %t43
  %t45 = load i32, ptr @"?o@@3UOuter@@A", align 4
  %t46 = mul nsw i32 %t45, 8
  %t47 = add nsw i32 %t44, %t46
  %t48 = getelementptr inbounds i8, ptr @"?o@@3UOuter@@A", i64 8
  %t49 = sext i32 2 to i64
  %t50 = mul i64 %t49, 4
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = load i32, ptr %t51, align 4
  %t53 = mul nsw i32 %t52, 9
  %t54 = add nsw i32 %t47, %t53
  %t55 = getelementptr inbounds i8, ptr @"?o@@3UOuter@@A", i64 20
  %t56 = load i32, ptr %t55, align 4
  %t57 = mul nsw i32 %t56, 10
  %t58 = add nsw i32 %t54, %t57
  ret i32 %t58
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

