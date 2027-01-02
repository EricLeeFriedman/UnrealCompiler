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
  %t0 = load i32, ptr %v23, align 1
  %t1 = and i32 %t0, -8
  %t2 = and i32 1, 7
  %t3 = shl i32 %t2, 0
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr %v23, align 1
  %t5 = load i32, ptr %v23, align 1
  %t6 = and i32 %t5, -249
  %t7 = and i32 9, 31
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  store i32 %t9, ptr %v23, align 1
  store float 0x4004000000000000, ptr %v24, align 4
  store i32 4, ptr %v25, align 4
  store ptr %v25, ptr %v26, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 32, i1 false)
  %t10 = load i32, ptr %v22, align 4
  %t11 = sext i32 %t10 to i64
  store i64 %t11, ptr %m0, align 8
  store ptr %m0, ptr %v27, align 8
  %t12 = getelementptr inbounds i8, ptr %v27, i64 8
  %t13 = load i8, ptr %v23, align 1
  %t14 = lshr i8 %t13, 3
  %t15 = trunc i8 %t14 to i5
  %t16 = sext i5 %t15 to i32
  store i32 %t16, ptr %m1, align 4
  store ptr %m1, ptr %t12, align 8
  %t17 = getelementptr inbounds i8, ptr %v27, i64 16
  %t18 = load float, ptr %v24, align 4
  %t19 = fpext float %t18 to double
  store double %t19, ptr %m2, align 8
  store ptr %m2, ptr %t17, align 8
  %t20 = getelementptr inbounds i8, ptr %v27, i64 24
  store ptr %v26, ptr %t20, align 8
  store i32 100, ptr %v22, align 4
  %t21 = load i32, ptr %v23, align 1
  %t22 = and i32 %t21, -249
  %t23 = and i32 3, 31
  %t24 = shl i32 %t23, 3
  %t25 = or i32 %t22, %t24
  store i32 %t25, ptr %v23, align 1
  %t26 = load ptr, ptr %v26, align 8
  store ptr %t26, ptr %v28, align 8
  store ptr null, ptr %v26, align 8
  %t27 = load ptr, ptr %v27, align 8
  %t28 = load i64, ptr %t27, align 8
  %t29 = trunc i64 %t28 to i32
  %t30 = getelementptr inbounds i8, ptr %v27, i64 8
  %t31 = load ptr, ptr %t30, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 10
  %t34 = add nsw i32 %t29, %t33
  %t35 = getelementptr inbounds i8, ptr %v27, i64 16
  %t36 = load ptr, ptr %t35, align 8
  %t37 = load double, ptr %t36, align 8
  %t38 = sitofp i32 100 to double
  %t39 = fmul double %t37, %t38
  %t40 = fptosi double %t39 to i32
  %t41 = add nsw i32 %t34, %t40
  %t42 = getelementptr inbounds i8, ptr %v27, i64 24
  %t43 = load ptr, ptr %t42, align 8
  %t44 = load ptr, ptr %t43, align 8
  %t45 = icmp eq ptr %t44, null
  br i1 %t45, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t46 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t47 = add nsw i32 %t41, %t46
  %t48 = load ptr, ptr %v28, align 8
  %t49 = icmp eq ptr %t48, %v25
  br i1 %t49, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t50 = phi i32 [ 10000, %L4 ], [ 0, %L5 ]
  %t51 = add nsw i32 %t47, %t50
  ret i32 %t51
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

