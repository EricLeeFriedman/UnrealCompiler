target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ga@@3PAY01HA" = dso_local global [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\00\00\00\00", align 4

@"?gb@@3PAY02HA" = dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\00\00\00\00\00\00\00\00", align 4

define dso_local i32 @"t0"() {
L0:
  %v16 = alloca [2 x [3 x i32]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v16, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v16, i8 0, i64 12, i1 false)
  store i32 1, ptr %v16, align 4
  %t0 = getelementptr inbounds i8, ptr %v16, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v16, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v16, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 12
  %t5 = getelementptr inbounds i8, ptr %v16, i64 %t4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  ret i32 %t9
}

define dso_local i32 @"t1"() {
L0:
  %v18 = alloca [2 x [12 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 8, i1 false)
  store i32 1, ptr %v18, align 4
  %t0 = getelementptr inbounds i8, ptr %v18, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v18, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v18, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 6, ptr %t4, align 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 12
  %t7 = getelementptr inbounds i8, ptr %v18, i64 %t6
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  ret i32 %t11
}

define dso_local i32 @"t2"() {
L0:
  %v20 = alloca [2 x [2 x [2 x i32]]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 8, i1 false)
  store i32 1, ptr %v20, align 4
  %t0 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v20, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v20, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 5, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 6, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 7, ptr %t4, align 4
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr %v20, i64 %t6
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 16
  %t18 = getelementptr inbounds i8, ptr %v20, i64 %t17
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t15, %t25
  ret i32 %t26
}

define dso_local i32 @"t3"() {
L0:
  %v22 = alloca [2 x [2 x i32]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 8, i1 false)
  store i32 1, ptr %v22, align 4
  %t0 = getelementptr inbounds i8, ptr %v22, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v22, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %v22, i64 %t3
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 16, %t9
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

define dso_local i32 @"t4"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 12
  %t2 = getelementptr inbounds i8, ptr @"static.24.0", i64 %t1
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

define dso_local i32 @"t5"() {
L0:
  %v26 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 8, i1 false)
  store i32 1, ptr %v26, align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v26, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v26, i64 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"t6"() {
L0:
  %v28 = alloca [2 x [3 x i32]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 12, i1 false)
  store i32 1, ptr %v28, align 4
  %t0 = getelementptr inbounds i8, ptr %v28, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 4, ptr %t2, align 4
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 12
  %t5 = getelementptr inbounds i8, ptr %v28, i64 %t4
  %t6 = sext i32 2 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 12
  %t13 = getelementptr inbounds i8, ptr %v28, i64 %t12
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t10, %t17
  ret i32 %t18
}

define dso_local i32 @"t7"() {
L0:
  %v30 = alloca [2 x [4 x i8]], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v30, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 @.str.0, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v30, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 4, i1 false)
  store i8 120, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %t0, i64 1
  store i8 121, ptr %t1, align 1
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v30, i64 %t3
  %t5 = sext i32 1 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v30, i64 %t9
  %t11 = sext i32 0 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t7 to i32
  %t15 = sext i8 %t13 to i32
  %t16 = sub nsw i32 %t14, %t15
  ret i32 %t16
}

define dso_local i32 @"t8"() {
L0:
  %v32 = alloca [2 x [2 x [2 x i32]]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  store i32 1, ptr %v32, align 4
  %t0 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v32, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v32, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 5, ptr %t3, align 4
  %t4 = sext i32 10 to i64
  %t5 = mul i64 32, %t4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %v32, i64 %t7
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = add i64 %t5, %t16
  %t18 = trunc i64 %t17 to i32
  ret i32 %t18
}

define dso_local i32 @"t9"() {
L0:
  %v34 = alloca [2 x [2 x ptr]], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 16, i1 false)
  store ptr @.str.1, ptr %v34, align 8
  %t0 = getelementptr inbounds i8, ptr %v34, i64 8
  store ptr @.str.2, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v34, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  store ptr @.str.3, ptr %t1, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 16
  %t4 = getelementptr inbounds i8, ptr %v34, i64 %t3
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = sext i32 1 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 16
  %t14 = getelementptr inbounds i8, ptr %v34, i64 %t13
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = icmp eq ptr %t18, null
  %t20 = sext i8 %t11 to i32
  %t21 = zext i1 %t19 to i32
  %t22 = add nsw i32 %t20, %t21
  %t23 = udiv i64 32, 16
  %t24 = sext i32 %t22 to i64
  %t25 = add i64 %t24, %t23
  %t26 = trunc i64 %t25 to i32
  ret i32 %t26
}

define dso_local i32 @"t10"() {
L0:
  %v36 = alloca [2 x [3 x i8]], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v36, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v36, ptr align 1 @.str.4, i64 3, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v36, i64 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @.str.5, i64 3, i1 false)
  %t1 = sext i32 10 to i64
  %t2 = mul i64 6, %t1
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 3
  %t5 = getelementptr inbounds i8, ptr %v36, i64 %t4
  %t6 = sext i32 0 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i64
  %t10 = add i64 %t2, %t9
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

define dso_local i32 @"t11"() {
L0:
  %v38 = alloca [2 x [2 x float]], align 4
  %v39 = alloca [2 x [1 x i32]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v38, align 4
  %t1 = getelementptr inbounds i8, ptr %v38, i64 4
  store float 0x4004000000000000, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v38, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  %t3 = sitofp i32 3 to float
  store float %t3, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 4, ptr %v39, align 4
  %t4 = getelementptr inbounds i8, ptr %v39, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 4, i1 false)
  store i32 5, ptr %t4, align 4
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %v38, i64 %t6
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load float, ptr %t10, align 4
  %t12 = sitofp i32 10 to float
  %t13 = fmul float %t11, %t12
  %t14 = fptosi float %t13 to i32
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %v38, i64 %t16
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load float, ptr %t20, align 4
  %t22 = fptosi float %t21 to i32
  %t23 = add nsw i32 %t14, %t22
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %v39, i64 %t25
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t23, %t30
  ret i32 %t31
}

define dso_local i32 @"t12"() {
L0:
  %v45 = alloca [20 x i8], align 4
  %v46 = alloca [2 x [20 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  store i32 1, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v45, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v45, i64 16
  store i32 5, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 40, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 8, i1 false)
  store i32 1, ptr %v46, align 4
  %t4 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v46, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 3, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 4, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v46, i64 16
  store i32 5, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v46, i64 20
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  store i32 6, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 7, ptr %t9, align 4
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %v45, i64 %t11
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = getelementptr inbounds i8, ptr %v45, i64 16
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t17, %t20
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 20
  %t24 = getelementptr inbounds i8, ptr %v46, i64 %t23
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t21, %t31
  ret i32 %t32
}

define dso_local i32 @"t13"() {
L0:
  %v48 = alloca i32, align 4
  %v49 = alloca [2 x [3 x i32]], align 4
  store i32 3, ptr %v48, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v48, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v48, align 4
  store i32 %t0, ptr %v49, align 4
  %t2 = getelementptr inbounds i8, ptr %v49, i64 4
  %t3 = load i32, ptr %v48, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v48, align 4
  store i32 %t3, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v49, i64 8
  %t6 = load i32, ptr %v48, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v48, align 4
  store i32 %t6, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %v49, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 12, i1 false)
  %t9 = load i32, ptr %v48, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v48, align 4
  store i32 %t9, ptr %t8, align 4
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 12
  %t13 = getelementptr inbounds i8, ptr %v49, i64 %t12
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = load i32, ptr %v48, align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define dso_local i32 @"t14"() {
L0:
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"t0"()
  %t1 = icmp ne i32 %t0, 4
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"t1"()
  %t3 = icmp ne i32 %t2, 5
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"t2"()
  %t5 = icmp ne i32 %t4, 37
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"t3"()
  %t7 = icmp ne i32 %t6, 19
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"t4"()
  %t9 = icmp ne i32 %t8, 4
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"t5"()
  %t11 = icmp ne i32 %t10, 3
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"t6"()
  %t13 = icmp ne i32 %t12, 40
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"t7"()
  %t15 = icmp ne i32 %t14, 24
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"t8"()
  %t17 = icmp ne i32 %t16, 325
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"t9"()
  %t19 = icmp ne i32 %t18, 105
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"t10"()
  %t21 = icmp ne i32 %t20, 159
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"t11"()
  %t23 = icmp ne i32 %t22, 33
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = call i32 @"t12"()
  %t25 = icmp ne i32 %t24, 457
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t26 = call i32 @"t13"()
  %t27 = icmp ne i32 %t26, 67
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 14
L28:
  %t28 = call i32 @"t14"()
  %t29 = icmp ne i32 %t28, 16
  br i1 %t29, label %L29, label %L30
L29:
  ret i32 15
L30:
  ret i32 0
}

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"ef\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.5 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@"static.24.0" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\00\00\00\00\00\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

