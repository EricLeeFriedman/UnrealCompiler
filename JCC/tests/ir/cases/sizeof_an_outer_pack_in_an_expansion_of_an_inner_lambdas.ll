target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i8 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v17 = alloca [3 x i32], align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  store i32 %a1, ptr %v24, align 4
  store i32 %a2, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v17, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v23, align 4
  %t1 = trunc i64 1 to i32
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v17, align 4
  %t3 = getelementptr inbounds i8, ptr %v17, i64 4
  %t4 = load i32, ptr %v24, align 4
  %t5 = trunc i64 1 to i32
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %t3, align 4
  %t7 = getelementptr inbounds i8, ptr %v17, i64 8
  %t8 = load i32, ptr %v25, align 4
  %t9 = trunc i64 1 to i32
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %t7, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 12, i1 false)
  %t11 = trunc i64 1 to i32
  %t12 = load i32, ptr %v23, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr %v18, align 4
  %t15 = getelementptr inbounds i8, ptr %v18, i64 4
  %t16 = trunc i64 1 to i32
  %t17 = load i32, ptr %v24, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %t15, align 4
  %t20 = getelementptr inbounds i8, ptr %v18, i64 8
  %t21 = trunc i64 1 to i32
  %t22 = load i32, ptr %v25, align 4
  %t23 = mul nsw i32 %t22, 2
  %t24 = add nsw i32 %t21, %t23
  store i32 %t24, ptr %t20, align 4
  store i32 0, ptr %v19, align 4
  store ptr %v17, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %v17, i64 12
  store ptr %t25, ptr %m1, align 8
  br label %L1
L1:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = load ptr, ptr %m1, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L2, label %L4
L2:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load i32, ptr %t29, align 4
  store i32 %t30, ptr %v20, align 4
  %t31 = load i32, ptr %v19, align 4
  %t32 = mul nsw i32 %t31, 10
  %t33 = load i32, ptr %v20, align 4
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr %v19, align 4
  br label %L3
L3:
  %t35 = load ptr, ptr %m0, align 8
  %t36 = getelementptr inbounds i8, ptr %t35, i64 4
  store ptr %t36, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v18, ptr %m2, align 8
  %t37 = getelementptr inbounds i8, ptr %v18, i64 12
  store ptr %t37, ptr %m3, align 8
  br label %L5
L5:
  %t38 = load ptr, ptr %m2, align 8
  %t39 = load ptr, ptr %m3, align 8
  %t40 = icmp ne ptr %t38, %t39
  br i1 %t40, label %L6, label %L8
L6:
  %t41 = load ptr, ptr %m2, align 8
  %t42 = load i32, ptr %t41, align 4
  store i32 %t42, ptr %v21, align 4
  %t43 = load i32, ptr %v19, align 4
  %t44 = mul nsw i32 %t43, 10
  %t45 = load i32, ptr %v21, align 4
  %t46 = add nsw i32 %t44, %t45
  store i32 %t46, ptr %v19, align 4
  br label %L7
L7:
  %t47 = load ptr, ptr %m2, align 8
  %t48 = getelementptr inbounds i8, ptr %t47, i64 4
  store ptr %t48, ptr %m2, align 8
  br label %L5
L8:
  %t49 = load i32, ptr %v19, align 4
  %t50 = mul nsw i32 %t49, 10
  %t51 = udiv i64 12, 4
  %t52 = trunc i64 %t51 to i32
  %t53 = add nsw i32 %t50, %t52
  %t54 = trunc i64 1 to i32
  %t55 = add nsw i32 %t53, %t54
  ret i32 %t55
}

define internal i8 @"lambda.4"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  store i32 %a1, ptr %v24, align 4
  store i32 %a2, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v17 = alloca [2 x i32], align 4
  %v18 = alloca [2 x i32], align 4
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  store i32 %a1, ptr %v24, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v17, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v23, align 4
  %t1 = trunc i64 3 to i32
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v17, align 4
  %t3 = getelementptr inbounds i8, ptr %v17, i64 4
  %t4 = load i32, ptr %v24, align 4
  %t5 = trunc i64 3 to i32
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 8, i1 false)
  %t7 = trunc i64 3 to i32
  %t8 = load i32, ptr %v23, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v18, align 4
  %t11 = getelementptr inbounds i8, ptr %v18, i64 4
  %t12 = trunc i64 3 to i32
  %t13 = load i32, ptr %v24, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %t11, align 4
  store i32 0, ptr %v19, align 4
  store ptr %v17, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %v17, i64 8
  store ptr %t16, ptr %m1, align 8
  br label %L1
L1:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = load ptr, ptr %m1, align 8
  %t19 = icmp ne ptr %t17, %t18
  br i1 %t19, label %L2, label %L4
L2:
  %t20 = load ptr, ptr %m0, align 8
  %t21 = load i32, ptr %t20, align 4
  store i32 %t21, ptr %v20, align 4
  %t22 = load i32, ptr %v19, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = load i32, ptr %v20, align 4
  %t25 = add nsw i32 %t23, %t24
  store i32 %t25, ptr %v19, align 4
  br label %L3
L3:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  store ptr %t27, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v18, ptr %m2, align 8
  %t28 = getelementptr inbounds i8, ptr %v18, i64 8
  store ptr %t28, ptr %m3, align 8
  br label %L5
L5:
  %t29 = load ptr, ptr %m2, align 8
  %t30 = load ptr, ptr %m3, align 8
  %t31 = icmp ne ptr %t29, %t30
  br i1 %t31, label %L6, label %L8
L6:
  %t32 = load ptr, ptr %m2, align 8
  %t33 = load i32, ptr %t32, align 4
  store i32 %t33, ptr %v21, align 4
  %t34 = load i32, ptr %v19, align 4
  %t35 = mul nsw i32 %t34, 10
  %t36 = load i32, ptr %v21, align 4
  %t37 = add nsw i32 %t35, %t36
  store i32 %t37, ptr %v19, align 4
  br label %L7
L7:
  %t38 = load ptr, ptr %m2, align 8
  %t39 = getelementptr inbounds i8, ptr %t38, i64 4
  store ptr %t39, ptr %m2, align 8
  br label %L5
L8:
  %t40 = load i32, ptr %v19, align 4
  %t41 = mul nsw i32 %t40, 10
  %t42 = udiv i64 8, 4
  %t43 = trunc i64 %t42 to i32
  %t44 = add nsw i32 %t41, %t43
  %t45 = trunc i64 3 to i32
  %t46 = add nsw i32 %t44, %t45
  ret i32 %t46
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v14 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v14, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.1"(ptr %v14, i32 4)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i32 @"lambda.3"(ptr %m1, i32 1, i32 1, i32 1)
  %t2 = call i8 @"lambda.4"(ptr %v14, i32 1, i32 2, i32 3)
  store i8 %t2, ptr %m2, align 1
  %t3 = call i32 @"lambda.6"(ptr %m2, i32 1, i32 2)
  %t4 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t3, i32 %t1)
  ret i32 0
}

@.str.0 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

