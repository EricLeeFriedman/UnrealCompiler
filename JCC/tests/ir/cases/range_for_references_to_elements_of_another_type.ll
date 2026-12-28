target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v12 = alloca [3 x i32], align 4
  %v13 = alloca i64, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca double, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca [1 x ptr], align 8
  %v19 = alloca i32, align 4
  %v20 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v12, i8 0, i64 12, i1 false)
  store i32 1, ptr %v12, align 4
  %t0 = getelementptr inbounds i8, ptr %v12, i64 4
  %t1 = sub nsw i32 0, 2
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %v12, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %v13, align 8
  store ptr %v12, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %v12, i64 12
  store ptr %t4, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load ptr, ptr %m1, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  store i64 %t10, ptr %m2, align 8
  store ptr %m2, ptr %v14, align 8
  %t11 = load i64, ptr %v13, align 8
  %t12 = sext i32 100 to i64
  %t13 = mul nsw i64 %t11, %t12
  %t14 = load ptr, ptr %v14, align 8
  %t15 = load i64, ptr %t14, align 8
  %t16 = add nsw i64 %t13, %t15
  store i64 %t16, ptr %v13, align 8
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = sitofp i32 0 to double
  store double %t19, ptr %v15, align 8
  store ptr %v12, ptr %m3, align 8
  %t20 = getelementptr inbounds i8, ptr %v12, i64 12
  store ptr %t20, ptr %m4, align 8
  br label %L5
L5:
  %t21 = load ptr, ptr %m3, align 8
  %t22 = load ptr, ptr %m4, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L6, label %L8
L6:
  %t24 = load ptr, ptr %m3, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = sitofp i32 %t25 to double
  store double %t26, ptr %m5, align 8
  store ptr %m5, ptr %v16, align 8
  %t27 = load ptr, ptr %v16, align 8
  %t28 = load double, ptr %t27, align 8
  %t29 = fmul double %t28, 0x3FE0000000000000
  %t30 = load double, ptr %v15, align 8
  %t31 = fadd double %t30, %t29
  store double %t31, ptr %v15, align 8
  br label %L7
L7:
  %t32 = load ptr, ptr %m3, align 8
  %t33 = getelementptr inbounds i8, ptr %t32, i64 4
  store ptr %t33, ptr %m3, align 8
  br label %L5
L8:
  store i32 4, ptr %v17, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v18, i8 0, i64 8, i1 false)
  store ptr %v17, ptr %v18, align 8
  store i32 0, ptr %v19, align 4
  store ptr %v18, ptr %m6, align 8
  %t34 = getelementptr inbounds i8, ptr %v18, i64 8
  store ptr %t34, ptr %m7, align 8
  br label %L9
L9:
  %t35 = load ptr, ptr %m6, align 8
  %t36 = load ptr, ptr %m7, align 8
  %t37 = icmp ne ptr %t35, %t36
  br i1 %t37, label %L10, label %L12
L10:
  %t38 = load ptr, ptr %m6, align 8
  store ptr %t38, ptr %v20, align 8
  %t39 = load ptr, ptr %v20, align 8
  %t40 = sext i32 0 to i64
  %t41 = mul i64 %t40, 8
  %t42 = getelementptr inbounds i8, ptr %v18, i64 %t41
  %t43 = icmp eq ptr %t39, %t42
  %t44 = zext i1 %t43 to i32
  store i32 %t44, ptr %v19, align 4
  br label %L11
L11:
  %t45 = load ptr, ptr %m6, align 8
  %t46 = getelementptr inbounds i8, ptr %t45, i64 8
  store ptr %t46, ptr %m6, align 8
  br label %L9
L12:
  %t47 = load i64, ptr %v13, align 8
  %t48 = trunc i64 %t47 to i32
  %t49 = load double, ptr %v15, align 8
  %t50 = sitofp i32 10 to double
  %t51 = fmul double %t49, %t50
  %t52 = fptosi double %t51 to i32
  %t53 = mul nsw i32 %t52, 1000000
  %t54 = add nsw i32 %t48, %t53
  %t55 = load i32, ptr %v19, align 4
  %t56 = mul nsw i32 %t55, 100000000
  %t57 = add nsw i32 %t54, %t56
  ret i32 %t57
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

