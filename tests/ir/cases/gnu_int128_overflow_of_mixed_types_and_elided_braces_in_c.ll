target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"big_global" = dso_local global i128 -5, align 16

@"ubig_global" = dso_local global i128 0, align 16

define dso_local <2 x i64> @"wide_add"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [16 x i8], align 16
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i128, ptr %t0, align 16
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i128, ptr %t2, align 16
  %t4 = add nsw i128 %t1, %t3
  store i128 %t4, ptr %m0, align 16
  %t5 = load <2 x i64>, ptr %m0, align 16
  ret <2 x i64> %t5
}

define dso_local <2 x i64> @"wide_shift"(i64 %a0) {
L0:
  %m0 = alloca [16 x i8], align 16
  %v26 = alloca i64, align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = load i64, ptr %v26, align 8
  %t1 = zext i64 %t0 to i128
  %t2 = sext i32 64 to i128
  %t3 = shl i128 %t1, %t2
  store i128 %t3, ptr %m0, align 16
  %t4 = load <2 x i64>, ptr %m0, align 16
  ret <2 x i64> %t4
}

define dso_local i32 @"high_half"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i128, ptr %t0, align 16
  %t2 = sext i32 64 to i128
  %t3 = lshr i128 %t1, %t2
  %t4 = trunc i128 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"mul_fits"(i16 %a0, i16 %a1, ptr %a2) {
L0:
  %v30 = alloca i16, align 2
  %v31 = alloca i16, align 2
  %v32 = alloca ptr, align 8
  store i16 %a0, ptr %v30, align 2
  store i16 %a1, ptr %v31, align 2
  store ptr %a2, ptr %v32, align 8
  %t0 = load i16, ptr %v30, align 2
  %t1 = zext i16 %t0 to i128
  %t2 = load i16, ptr %v31, align 2
  %t3 = zext i16 %t2 to i128
  %t4 = load ptr, ptr %v32, align 8
  %t5 = mul i128 %t1, %t3
  %t6 = trunc i128 %t5 to i32
  %t7 = sext i32 %t6 to i128
  store i32 %t6, ptr %t4, align 4
  %t8 = icmp ne i128 %t7, %t5
  %t9 = zext i1 %t8 to i32
  ret i32 %t9
}

define dso_local i32 @"add_fits"(i32 %a0, i64 %a1, ptr %a2) {
L0:
  %v34 = alloca i32, align 4
  %v35 = alloca i64, align 8
  %v36 = alloca ptr, align 8
  store i32 %a0, ptr %v34, align 4
  store i64 %a1, ptr %v35, align 8
  store ptr %a2, ptr %v36, align 8
  %t0 = load i32, ptr %v34, align 4
  %t1 = sext i32 %t0 to i128
  %t2 = load i64, ptr %v35, align 8
  %t3 = sext i64 %t2 to i128
  %t4 = load ptr, ptr %v36, align 8
  %t5 = add i128 %t1, %t3
  %t6 = trunc i128 %t5 to i16
  %t7 = sext i16 %t6 to i128
  store i16 %t6, ptr %t4, align 2
  %t8 = icmp ne i128 %t7, %t5
  %t9 = zext i1 %t8 to i32
  ret i32 %t9
}

define dso_local i32 @"hidden_tag"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  %v40 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v38, align 4
  %t1 = trunc i32 %t0 to i8
  %t2 = load i8, ptr %v40, align 1
  %t3 = and i8 %t2, -2
  %t4 = and i8 %t1, 1
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %v40, align 1
  %t7 = trunc i32 2 to i8
  %t8 = load i8, ptr %v40, align 1
  %t9 = and i8 %t8, -7
  %t10 = and i8 %t7, 3
  %t11 = shl i8 %t10, 1
  %t12 = or i8 %t9, %t11
  store i8 %t12, ptr %v40, align 1
  %t13 = trunc i32 3 to i8
  %t14 = load i8, ptr %v40, align 1
  %t15 = and i8 %t14, -57
  %t16 = and i8 %t13, 7
  %t17 = shl i8 %t16, 3
  %t18 = or i8 %t15, %t17
  store i8 %t18, ptr %v40, align 1
  %t19 = load i8, ptr %v40, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  %t22 = load i8, ptr %v40, align 1
  %t23 = lshr i8 %t22, 1
  %t24 = trunc i8 %t23 to i2
  %t25 = zext i2 %t24 to i32
  %t26 = add nsw i32 %t21, %t25
  %t27 = load i8, ptr %v40, align 1
  %t28 = lshr i8 %t27, 3
  %t29 = trunc i8 %t28 to i3
  %t30 = zext i3 %t29 to i32
  %t31 = add nsw i32 %t26, %t30
  ret i32 %t31
}

define dso_local i32 @"elided"() {
L0:
  %v42 = alloca [3 x [12 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 36, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 12, i1 false)
  store i32 1, ptr %v42, align 4
  %t0 = getelementptr inbounds i8, ptr %v42, i64 4
  %t1 = trunc i32 2 to i16
  %t2 = load i16, ptr %t0, align 1
  %t3 = and i16 %t2, -512
  %t4 = and i16 %t1, 511
  %t5 = shl i16 %t4, 0
  %t6 = or i16 %t3, %t5
  store i16 %t6, ptr %t0, align 1
  %t7 = getelementptr inbounds i8, ptr %v42, i64 8
  store i32 3, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v42, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 12, i1 false)
  store i32 4, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = trunc i32 5 to i16
  %t11 = load i16, ptr %t9, align 1
  %t12 = and i16 %t11, -512
  %t13 = and i16 %t10, 511
  %t14 = shl i16 %t13, 0
  %t15 = or i16 %t12, %t14
  store i16 %t15, ptr %t9, align 1
  %t16 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 6, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %v42, i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t17, i8 0, i64 12, i1 false)
  store i32 7, ptr %t17, align 4
  %t18 = udiv i64 36, 12
  %t19 = trunc i64 %t18 to i32
  %t20 = mul nsw i32 %t19, 100
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 12
  %t23 = getelementptr inbounds i8, ptr %v42, i64 %t22
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i16, ptr %t24, align 1
  %t26 = trunc i16 %t25 to i9
  %t27 = sext i9 %t26 to i32
  %t28 = add nsw i32 %t20, %t27
  %t29 = sext i32 2 to i64
  %t30 = mul i64 %t29, 12
  %t31 = getelementptr inbounds i8, ptr %v42, i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = add i32 %t28, %t32
  ret i32 %t33
}

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [16 x i8], align 16
  %m1 = alloca [16 x i8], align 16
  %m2 = alloca [16 x i8], align 16
  %m3 = alloca [16 x i8], align 16
  %m4 = alloca [16 x i8], align 16
  %v44 = alloca i32, align 4
  %v45 = alloca i128, align 16
  %v46 = alloca i32, align 4
  %v47 = alloca i16, align 2
  store i32 0, ptr %v44, align 4
  %t0 = sext i32 7 to i128
  store i128 %t0, ptr %m0, align 16
  %t1 = load i128, ptr @"big_global", align 16
  store i128 %t1, ptr %m1, align 16
  %t2 = call <2 x i64> @"wide_add"(ptr %m1, ptr %m0)
  store <2 x i64> %t2, ptr %m2, align 16
  %t3 = load i128, ptr %m2, align 16
  store i128 %t3, ptr %v45, align 16
  %t4 = load i128, ptr %v45, align 16
  %t5 = sext i32 2 to i128
  %t6 = icmp eq i128 %t4, %t5
  %t7 = load i32, ptr %v44, align 4
  %t8 = zext i1 %t6 to i32
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v44, align 4
  %t10 = sext i32 3 to i64
  %t11 = call <2 x i64> @"wide_shift"(i64 %t10)
  store <2 x i64> %t11, ptr %m4, align 16
  %t12 = load i128, ptr %m4, align 16
  store i128 %t12, ptr %m3, align 16
  %t13 = call i32 @"high_half"(ptr %m3)
  %t14 = icmp eq i32 %t13, 3
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 2
  %t17 = load i32, ptr %v44, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v44, align 4
  store i32 0, ptr %v46, align 4
  %t19 = trunc i32 200 to i16
  %t20 = trunc i32 300 to i16
  %t21 = call i32 @"mul_fits"(i16 %t20, i16 %t19, ptr %v46)
  %t22 = icmp ne i32 %t21, 0
  %t23 = xor i1 %t22, true
  br i1 %t23, label %L1, label %L2
L1:
  %t24 = load i32, ptr %v46, align 4
  %t25 = icmp eq i32 %t24, 60000
  br label %L2
L2:
  %t26 = phi i1 [ false, %L0 ], [ %t25, %L1 ]
  %t27 = zext i1 %t26 to i32
  %t28 = mul nsw i32 %t27, 4
  %t29 = load i32, ptr %v44, align 4
  %t30 = add nsw i32 %t29, %t28
  store i32 %t30, ptr %v44, align 4
  %t31 = trunc i32 0 to i16
  store i16 %t31, ptr %v47, align 2
  %t32 = sext i32 40000 to i64
  %t33 = call i32 @"add_fits"(i32 1, i64 %t32, ptr %v47)
  %t34 = icmp ne i32 %t33, 0
  %t35 = zext i1 %t34 to i32
  %t36 = mul nsw i32 %t35, 8
  %t37 = load i32, ptr %v44, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v44, align 4
  %t39 = call i32 @"hidden_tag"(i32 1)
  %t40 = icmp eq i32 %t39, 6
  %t41 = zext i1 %t40 to i32
  %t42 = mul nsw i32 %t41, 16
  %t43 = load i32, ptr %v44, align 4
  %t44 = add nsw i32 %t43, %t42
  store i32 %t44, ptr %v44, align 4
  %t45 = call i32 @"elided"()
  %t46 = icmp eq i32 %t45, 312
  %t47 = zext i1 %t46 to i32
  %t48 = mul nsw i32 %t47, 32
  %t49 = load i32, ptr %v44, align 4
  %t50 = add nsw i32 %t49, %t48
  store i32 %t50, ptr %v44, align 4
  %t51 = load i128, ptr @"ubig_global", align 16
  %t52 = sext i32 0 to i128
  %t53 = icmp eq i128 %t51, %t52
  %t54 = zext i1 %t53 to i32
  %t55 = mul nsw i32 %t54, 64
  %t56 = load i32, ptr %v44, align 4
  %t57 = add nsw i32 %t56, %t55
  store i32 %t57, ptr %v44, align 4
  %t58 = load i32, ptr %v44, align 4
  ret i32 %t58
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

