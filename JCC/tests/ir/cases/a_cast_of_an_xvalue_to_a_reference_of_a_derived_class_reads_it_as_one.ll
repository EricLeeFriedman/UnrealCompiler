target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?d@@3UD@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %t0 = icmp eq ptr @"?d@@3UD@@A", null
  %t1 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 4
  %t2 = select i1 %t0, ptr null, ptr %t1
  store ptr %t2, ptr %v31, align 8
  %t3 = load ptr, ptr %v31, align 8
  store ptr %t3, ptr %v32, align 8
  %t4 = load ptr, ptr %v31, align 8
  store ptr %t4, ptr %v33, align 8
  %t5 = load ptr, ptr %v31, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 -4
  store ptr %t6, ptr %v34, align 8
  %t7 = load ptr, ptr %v31, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 -4
  store ptr %t8, ptr %v35, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 1, ptr %v36, align 4
  store ptr %v36, ptr %v37, align 8
  store i32 0, ptr %v38, align 4
  %t9 = load i32, ptr %v38, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load ptr, ptr %v32, align 8
  %t12 = load ptr, ptr %v31, align 8
  %t13 = icmp eq ptr %t11, %t12
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t10, %t14
  store i32 %t15, ptr %v38, align 4
  %t16 = load i32, ptr %v38, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = load ptr, ptr %v33, align 8
  %t19 = load ptr, ptr %v31, align 8
  %t20 = icmp eq ptr %t18, %t19
  %t21 = zext i1 %t20 to i32
  %t22 = add nsw i32 %t17, %t21
  store i32 %t22, ptr %v38, align 4
  %t23 = load i32, ptr %v38, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = load ptr, ptr %v31, align 8
  %t26 = load ptr, ptr %v34, align 8
  %t27 = ptrtoint ptr %t25 to i64
  %t28 = ptrtoint ptr %t26 to i64
  %t29 = sub i64 %t27, %t28
  %t30 = sext i32 4 to i64
  %t31 = icmp eq i64 %t29, %t30
  %t32 = zext i1 %t31 to i32
  %t33 = add nsw i32 %t24, %t32
  store i32 %t33, ptr %v38, align 4
  %t34 = load i32, ptr %v38, align 4
  %t35 = mul nsw i32 %t34, 10
  %t36 = load ptr, ptr %v31, align 8
  %t37 = load ptr, ptr %v35, align 8
  %t38 = ptrtoint ptr %t36 to i64
  %t39 = ptrtoint ptr %t37 to i64
  %t40 = sub i64 %t38, %t39
  %t41 = sext i32 4 to i64
  %t42 = icmp eq i64 %t40, %t41
  %t43 = zext i1 %t42 to i32
  %t44 = add nsw i32 %t35, %t43
  store i32 %t44, ptr %v38, align 4
  %t45 = load i32, ptr %v38, align 4
  %t46 = mul nsw i32 %t45, 10
  %t47 = load ptr, ptr %v37, align 8
  %t48 = icmp eq ptr %t47, %v36
  %t49 = zext i1 %t48 to i32
  %t50 = add nsw i32 %t46, %t49
  store i32 %t50, ptr %v38, align 4
  %t51 = load i32, ptr %v38, align 4
  %t52 = mul nsw i32 %t51, 10
  %t53 = zext i1 true to i32
  %t54 = add nsw i32 %t52, %t53
  store i32 %t54, ptr %v38, align 4
  %t55 = load i32, ptr %v38, align 4
  %t56 = mul nsw i32 %t55, 10
  %t57 = zext i1 false to i32
  %t58 = add nsw i32 %t56, %t57
  store i32 %t58, ptr %v38, align 4
  %t59 = load i32, ptr %v38, align 4
  ret i32 %t59
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

