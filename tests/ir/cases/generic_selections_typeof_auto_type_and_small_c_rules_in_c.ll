target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"g" = dso_local global i32 0, align 4

define dso_local i32 @"run"() {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca [3 x i32], align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store i32 0, ptr %v29, align 4
  store ptr @.str.0, ptr %v31, align 8
  store i32 0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v32, align 4
  %t3 = load i32, ptr %v32, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v32, align 4
  %t6 = load i32, ptr %v32, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 3
  store i32 %t8, ptr %v32, align 4
  %t9 = load i32, ptr %v32, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t10, 4
  store i32 %t11, ptr %v32, align 4
  %t12 = load i32, ptr %v32, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v32, align 4
  %t15 = load i32, ptr %v32, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t16, 8
  store i32 %t17, ptr %v32, align 4
  %t18 = load i32, ptr %v32, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = add nsw i32 %t19, 7
  store i32 %t20, ptr %v32, align 4
  store i32 4, ptr @"g", align 4
  %t21 = load i32, ptr %v32, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = load i32, ptr @"g", align 4
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v32, align 4
  %t25 = sext i32 8 to i64
  %t26 = icmp eq i64 8, %t25
  br i1 %t26, label %L1, label %L2
L1:
  %t27 = sext i32 4 to i64
  %t28 = icmp eq i64 4, %t27
  br label %L2
L2:
  %t29 = phi i1 [ false, %L0 ], [ %t28, %L1 ]
  %t30 = zext i1 %t29 to i32
  %t31 = mul nsw i32 %t30, 1000000000
  %t32 = load i32, ptr %v32, align 4
  %t33 = add nsw i32 %t32, %t31
  store i32 %t33, ptr %v32, align 4
  %t34 = load i32, ptr %v32, align 4
  %t35 = call i32 @"aligned_alloca"(i32 5)
  %t36 = icmp eq i32 %t35, 4
  br i1 %t36, label %L3, label %L4
L3:
  %t37 = call i32 @"c_rules"(i32 7)
  %t38 = icmp eq i32 %t37, 3
  br label %L4
L4:
  %t39 = phi i1 [ false, %L2 ], [ %t38, %L3 ]
  %t40 = zext i1 %t39 to i32
  %t41 = mul nsw i32 %t40, 100000000
  %t42 = add nsw i32 %t34, %t41
  ret i32 %t42
}

define internal i32 @"aligned_alloca"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = alloca i8, i64 %t1, align 32
  store ptr %t2, ptr %v17, align 8
  %t3 = load i32, ptr %v15, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = alloca i8, i64 %t4, align 16
  store ptr %t5, ptr %v18, align 8
  %t6 = load ptr, ptr %v17, align 8
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = trunc i32 1 to i8
  store i8 %t9, ptr %t8, align 1
  %t10 = load ptr, ptr %v18, align 8
  %t11 = sext i32 0 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = trunc i32 2 to i8
  store i8 %t13, ptr %t12, align 1
  %t14 = load ptr, ptr %v17, align 8
  %t15 = ptrtoint ptr %t14 to i64
  %t16 = sext i32 32 to i64
  %t17 = urem i64 %t15, %t16
  %t18 = sext i32 0 to i64
  %t19 = icmp eq i64 %t17, %t18
  %t20 = load ptr, ptr %v17, align 8
  %t21 = sext i32 0 to i64
  %t22 = getelementptr inbounds i8, ptr %t20, i64 %t21
  %t23 = load i8, ptr %t22, align 1
  %t24 = zext i1 %t19 to i32
  %t25 = sext i8 %t23 to i32
  %t26 = add nsw i32 %t24, %t25
  %t27 = load ptr, ptr %v18, align 8
  %t28 = sext i32 0 to i64
  %t29 = getelementptr inbounds i8, ptr %t27, i64 %t28
  %t30 = load i8, ptr %t29, align 1
  %t31 = sext i8 %t30 to i32
  %t32 = add nsw i32 %t26, %t31
  ret i32 %t32
}

define internal i32 @"c_rules"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca i64, align 8
  store i32 %a0, ptr %v23, align 4
  store i32 0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v25, align 4
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v25, align 4
  %t4 = load i32, ptr %v25, align 4
  %t5 = add nsw i32 %t4, -1
  store i32 %t5, ptr %v25, align 4
  store ptr %v25, ptr %v26, align 8
  %t6 = load i32, ptr %v23, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  store i64 %t8, ptr %v27, align 8
  %t9 = load ptr, ptr %v26, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t10, 1
  %t12 = load i64, ptr %v27, align 8
  %t13 = load i32, ptr %v23, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = sext i32 4 to i64
  %t16 = mul i64 %t15, %t14
  %t17 = icmp eq i64 %t12, %t16
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 2
  %t20 = zext i1 %t11 to i32
  %t21 = add nsw i32 %t20, %t19
  ret i32 %t21
}

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

