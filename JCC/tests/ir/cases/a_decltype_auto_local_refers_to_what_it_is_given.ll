target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca [2 x i32], align 4
  %v39 = alloca ptr, align 8
  store i32 4, ptr %v33, align 4
  store i32 4, ptr %v34, align 4
  store i32 4, ptr %v35, align 4
  store i32 5, ptr %v36, align 4
  store i32 607, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  store i32 1, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %v38, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %v38, i64 8
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v39, align 8
  %t6 = load ptr, ptr %v39, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 3
  store i32 %t8, ptr %t6, align 4
  br label %L3
L3:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  store ptr %t10, ptr %m0, align 8
  br label %L1
L4:
  %t11 = load i32, ptr %v33, align 4
  %t12 = icmp eq i32 %t11, 4
  %t13 = load i32, ptr %v34, align 4
  %t14 = icmp eq i32 %t13, 4
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 2
  %t17 = zext i1 %t12 to i32
  %t18 = add nsw i32 %t17, %t16
  %t19 = load i32, ptr %v35, align 4
  %t20 = icmp eq i32 %t19, 4
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 4
  %t23 = add nsw i32 %t18, %t22
  %t24 = load i32, ptr %v36, align 4
  %t25 = icmp eq i32 %t24, 5
  %t26 = zext i1 %t25 to i32
  %t27 = mul nsw i32 %t26, 8
  %t28 = add nsw i32 %t23, %t27
  %t29 = load i32, ptr %v37, align 4
  %t30 = icmp eq i32 %t29, 607
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 %t31, 16
  %t33 = add nsw i32 %t28, %t32
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %v38, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = mul nsw i32 %t37, 100
  %t39 = add nsw i32 %t33, %t38
  %t40 = sext i32 1 to i64
  %t41 = mul i64 %t40, 4
  %t42 = getelementptr inbounds i8, ptr %v38, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  %t44 = mul nsw i32 %t43, 1000
  %t45 = add nsw i32 %t39, %t44
  ret i32 %t45
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

