target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"t0"() {
L0:
  %v16 = alloca i8, align 1
  %t0 = icmp ne i32 1, 0
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v16, align 1
  %t2 = load i8, ptr %v16, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %v16, align 1
  %t6 = load i8, ptr %v16, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  ret i32 %t8
}

define dso_local i32 @"t1"() {
L0:
  %v18 = alloca i8, align 1
  %t0 = icmp ne i32 0, 0
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v18, align 1
  %t2 = load i8, ptr %v18, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %v18, align 1
  %t6 = load i8, ptr %v18, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  ret i32 %t8
}

define dso_local i32 @"t2"() {
L0:
  %v20 = alloca i8, align 1
  %v21 = alloca i32, align 4
  %t0 = icmp ne i32 1, 0
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v20, align 1
  %t2 = load i8, ptr %v20, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %v20, align 1
  %t6 = zext i1 %t3 to i32
  store i32 %t6, ptr %v21, align 4
  %t7 = load i32, ptr %v21, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load i8, ptr %v20, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define dso_local i32 @"t3"() {
L0:
  %v23 = alloca i8, align 1
  %v24 = alloca i32, align 4
  %t0 = icmp ne i32 1, 0
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v23, align 1
  %t2 = load i8, ptr %v23, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %v23, align 1
  %t6 = load i8, ptr %v23, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  store i32 %t8, ptr %v24, align 4
  %t9 = load i32, ptr %v24, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i8, ptr %v23, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define dso_local i32 @"t4"() {
L0:
  %v26 = alloca [2 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v26, i8 0, i64 2, i1 false)
  %t0 = icmp ne i32 1, 0
  %t1 = zext i1 %t0 to i8
  %t2 = load i8, ptr %v26, align 1
  %t3 = and i8 %t2, -2
  %t4 = and i8 %t1, 1
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %v26, align 1
  %t7 = getelementptr inbounds i8, ptr %v26, i64 1
  %t8 = icmp ne i32 1, 0
  %t9 = zext i1 %t8 to i8
  store i8 %t9, ptr %t7, align 1
  %t10 = load i8, ptr %v26, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = xor i1 %t11, true
  %t13 = zext i1 %t12 to i8
  %t14 = load i8, ptr %v26, align 1
  %t15 = and i8 %t14, -2
  %t16 = and i8 %t13, 1
  %t17 = shl i8 %t16, 0
  %t18 = or i8 %t15, %t17
  store i8 %t18, ptr %v26, align 1
  %t19 = getelementptr inbounds i8, ptr %v26, i64 1
  %t20 = load i8, ptr %t19, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = xor i1 %t21, true
  %t23 = zext i1 %t22 to i8
  store i8 %t23, ptr %t19, align 1
  %t24 = load i8, ptr %v26, align 1
  %t25 = trunc i8 %t24 to i1
  %t26 = zext i1 %t25 to i32
  %t27 = mul nsw i32 %t26, 10
  %t28 = getelementptr inbounds i8, ptr %v26, i64 1
  %t29 = load i8, ptr %t28, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i32
  %t32 = add nsw i32 %t27, %t31
  ret i32 %t32
}

define dso_local i32 @"t5"() {
L0:
  %v28 = alloca [2 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v28, i8 0, i64 2, i1 false)
  %t0 = icmp ne i32 0, 0
  %t1 = zext i1 %t0 to i8
  %t2 = load i8, ptr %v28, align 1
  %t3 = and i8 %t2, -2
  %t4 = and i8 %t1, 1
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %v28, align 1
  %t7 = getelementptr inbounds i8, ptr %v28, i64 1
  %t8 = icmp ne i32 0, 0
  %t9 = zext i1 %t8 to i8
  store i8 %t9, ptr %t7, align 1
  %t10 = load i8, ptr %v28, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = xor i1 %t11, true
  %t13 = zext i1 %t12 to i8
  %t14 = load i8, ptr %v28, align 1
  %t15 = and i8 %t14, -2
  %t16 = and i8 %t13, 1
  %t17 = shl i8 %t16, 0
  %t18 = or i8 %t15, %t17
  store i8 %t18, ptr %v28, align 1
  %t19 = getelementptr inbounds i8, ptr %v28, i64 1
  %t20 = load i8, ptr %t19, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = xor i1 %t21, true
  %t23 = zext i1 %t22 to i8
  store i8 %t23, ptr %t19, align 1
  %t24 = load i8, ptr %v28, align 1
  %t25 = trunc i8 %t24 to i1
  %t26 = zext i1 %t25 to i32
  %t27 = mul nsw i32 %t26, 10
  %t28 = getelementptr inbounds i8, ptr %v28, i64 1
  %t29 = load i8, ptr %t28, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i32
  %t32 = add nsw i32 %t27, %t31
  ret i32 %t32
}

define dso_local i32 @"t6"() {
L0:
  %v30 = alloca i8, align 1
  %v31 = alloca i8, align 1
  %v32 = alloca i8, align 1
  %v33 = alloca i8, align 1
  %t0 = icmp ne i32 1, 0
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v30, align 1
  %t2 = load i8, ptr %v30, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t4, 1
  %t6 = icmp ne i32 %t5, 0
  %t7 = zext i1 %t6 to i8
  store i8 %t7, ptr %v30, align 1
  %t8 = icmp ne i32 1, 0
  %t9 = zext i1 %t8 to i8
  store i8 %t9, ptr %v31, align 1
  %t10 = load i8, ptr %v31, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  %t13 = sub nsw i32 %t12, 1
  %t14 = icmp ne i32 %t13, 0
  %t15 = zext i1 %t14 to i8
  store i8 %t15, ptr %v31, align 1
  %t16 = icmp ne i32 1, 0
  %t17 = zext i1 %t16 to i8
  store i8 %t17, ptr %v32, align 1
  %t18 = load i8, ptr %v32, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i32
  %t21 = xor i32 %t20, 3
  %t22 = icmp ne i32 %t21, 0
  %t23 = zext i1 %t22 to i8
  store i8 %t23, ptr %v32, align 1
  %t24 = icmp ne i32 1, 0
  %t25 = zext i1 %t24 to i8
  store i8 %t25, ptr %v33, align 1
  %t26 = load i8, ptr %v33, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = uitofp i1 %t27 to double
  %t29 = fmul double %t28, 0x3FE0000000000000
  %t30 = fcmp une double %t29, 0.0
  %t31 = zext i1 %t30 to i8
  store i8 %t31, ptr %v33, align 1
  %t32 = load i8, ptr %v30, align 1
  %t33 = trunc i8 %t32 to i1
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 1000
  %t36 = load i8, ptr %v31, align 1
  %t37 = trunc i8 %t36 to i1
  %t38 = zext i1 %t37 to i32
  %t39 = mul nsw i32 %t38, 100
  %t40 = add nsw i32 %t35, %t39
  %t41 = load i8, ptr %v32, align 1
  %t42 = trunc i8 %t41 to i1
  %t43 = zext i1 %t42 to i32
  %t44 = mul nsw i32 %t43, 10
  %t45 = add nsw i32 %t40, %t44
  %t46 = load i8, ptr %v33, align 1
  %t47 = trunc i8 %t46 to i1
  %t48 = zext i1 %t47 to i32
  %t49 = add nsw i32 %t45, %t48
  ret i32 %t49
}

define dso_local i32 @"t7"() {
L0:
  %v35 = alloca i8, align 1
  %t0 = icmp ne i32 0, 0
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v35, align 1
  %t2 = load i8, ptr %v35, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %v35, align 1
  %t5 = load i8, ptr %v35, align 1
  %t6 = trunc i8 %t5 to i1
  %t7 = zext i1 true to i8
  store i8 %t7, ptr %v35, align 1
  %t8 = load i8, ptr %v35, align 1
  %t9 = trunc i8 %t8 to i1
  %t10 = zext i1 %t9 to i32
  ret i32 %t10
}

define dso_local i32 @"run"() {
L0:
  %t0 = call i32 @"t0"()
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"t1"()
  %t3 = icmp ne i32 %t2, 1
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"t2"()
  %t5 = icmp ne i32 %t4, 10
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"t3"()
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"t4"()
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"t5"()
  %t11 = icmp ne i32 %t10, 11
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"t6"()
  %t13 = icmp ne i32 %t12, 1011
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"t7"()
  %t15 = icmp ne i32 %t14, 1
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  ret i32 0
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

