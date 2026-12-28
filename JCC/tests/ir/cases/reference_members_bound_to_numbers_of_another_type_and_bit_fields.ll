target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v22 = alloca i32, align 4
  %v23 = alloca [4 x i8], align 4
  %v24 = alloca float, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca [32 x i8], align 8
  %v28 = alloca ptr, align 8
  store i32 7, ptr %v22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 4, i1 false)
  %t0 = trunc i32 1 to i8
  %t1 = load i8, ptr %v23, align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v23, align 1
  %t6 = trunc i32 9 to i8
  %t7 = load i8, ptr %v23, align 1
  %t8 = and i8 %t7, -249
  %t9 = and i8 %t6, 31
  %t10 = shl i8 %t9, 3
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %v23, align 1
  store float 0x4004000000000000, ptr %v24, align 4
  store i32 4, ptr %v25, align 4
  store ptr %v25, ptr %v26, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 32, i1 false)
  %t12 = load i32, ptr %v22, align 4
  %t13 = sext i32 %t12 to i64
  store i64 %t13, ptr %m0, align 8
  store ptr %m0, ptr %v27, align 8
  %t14 = getelementptr inbounds i8, ptr %v27, i64 8
  %t15 = load i8, ptr %v23, align 1
  %t16 = lshr i8 %t15, 3
  %t17 = trunc i8 %t16 to i5
  %t18 = sext i5 %t17 to i32
  store i32 %t18, ptr %m1, align 4
  store ptr %m1, ptr %t14, align 8
  %t19 = getelementptr inbounds i8, ptr %v27, i64 16
  %t20 = load float, ptr %v24, align 4
  %t21 = fpext float %t20 to double
  store double %t21, ptr %m2, align 8
  store ptr %m2, ptr %t19, align 8
  %t22 = getelementptr inbounds i8, ptr %v27, i64 24
  store ptr %v26, ptr %t22, align 8
  store i32 100, ptr %v22, align 4
  %t23 = trunc i32 3 to i8
  %t24 = load i8, ptr %v23, align 1
  %t25 = and i8 %t24, -249
  %t26 = and i8 %t23, 31
  %t27 = shl i8 %t26, 3
  %t28 = or i8 %t25, %t27
  store i8 %t28, ptr %v23, align 1
  %t29 = load ptr, ptr %v26, align 8
  store ptr %t29, ptr %v28, align 8
  store ptr null, ptr %v26, align 8
  %t30 = load ptr, ptr %v27, align 8
  %t31 = load i64, ptr %t30, align 8
  %t32 = trunc i64 %t31 to i32
  %t33 = getelementptr inbounds i8, ptr %v27, i64 8
  %t34 = load ptr, ptr %t33, align 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 10
  %t37 = add nsw i32 %t32, %t36
  %t38 = getelementptr inbounds i8, ptr %v27, i64 16
  %t39 = load ptr, ptr %t38, align 8
  %t40 = load double, ptr %t39, align 8
  %t41 = sitofp i32 100 to double
  %t42 = fmul double %t40, %t41
  %t43 = fptosi double %t42 to i32
  %t44 = add nsw i32 %t37, %t43
  %t45 = getelementptr inbounds i8, ptr %v27, i64 24
  %t46 = load ptr, ptr %t45, align 8
  %t47 = load ptr, ptr %t46, align 8
  %t48 = icmp eq ptr %t47, null
  br i1 %t48, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t49 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t50 = add nsw i32 %t44, %t49
  %t51 = load ptr, ptr %v28, align 8
  %t52 = icmp eq ptr %t51, %v25
  br i1 %t52, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t53 = phi i32 [ 10000, %L4 ], [ 0, %L5 ]
  %t54 = add nsw i32 %t50, %t53
  ret i32 %t54
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

