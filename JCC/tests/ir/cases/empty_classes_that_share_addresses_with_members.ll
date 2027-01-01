target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca [7 x i32], align 4
  %v72 = alloca [9 x i32], align 4
  %v73 = alloca i32, align 4
  %v74 = alloca i32, align 4
  %v75 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 28, i1 false)
  %t0 = zext i1 false to i32
  store i32 %t0, ptr %v71, align 4
  %t1 = getelementptr inbounds i8, ptr %v71, i64 4
  %t2 = zext i1 true to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v71, i64 8
  %t4 = zext i1 false to i32
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v71, i64 12
  %t6 = zext i1 true to i32
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v71, i64 16
  %t8 = zext i1 true to i32
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v71, i64 20
  %t10 = zext i1 false to i32
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v71, i64 24
  %t12 = zext i1 true to i32
  store i32 %t12, ptr %t11, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 36, i1 false)
  %t13 = getelementptr inbounds i8, ptr null, i64 2
  %t14 = ptrtoint ptr %t13 to i64
  %t15 = trunc i64 %t14 to i32
  store i32 %t15, ptr %v72, align 4
  %t16 = getelementptr inbounds i8, ptr %v72, i64 4
  %t17 = getelementptr inbounds i8, ptr null, i64 1
  %t18 = ptrtoint ptr %t17 to i64
  %t19 = trunc i64 %t18 to i32
  store i32 %t19, ptr %t16, align 4
  %t20 = getelementptr inbounds i8, ptr %v72, i64 8
  %t21 = getelementptr inbounds i8, ptr null, i64 3
  %t22 = ptrtoint ptr %t21 to i64
  %t23 = trunc i64 %t22 to i32
  store i32 %t23, ptr %t20, align 4
  %t24 = getelementptr inbounds i8, ptr %v72, i64 12
  %t25 = getelementptr inbounds i8, ptr null, i64 2
  %t26 = ptrtoint ptr %t25 to i64
  %t27 = trunc i64 %t26 to i32
  store i32 %t27, ptr %t24, align 4
  %t28 = getelementptr inbounds i8, ptr %v72, i64 16
  %t29 = getelementptr inbounds i8, ptr null, i64 1
  %t30 = ptrtoint ptr %t29 to i64
  %t31 = trunc i64 %t30 to i32
  store i32 %t31, ptr %t28, align 4
  %t32 = getelementptr inbounds i8, ptr %v72, i64 20
  %t33 = ptrtoint ptr null to i64
  %t34 = trunc i64 %t33 to i32
  store i32 %t34, ptr %t32, align 4
  %t35 = getelementptr inbounds i8, ptr %v72, i64 24
  %t36 = trunc i64 8 to i32
  store i32 %t36, ptr %t35, align 4
  %t37 = getelementptr inbounds i8, ptr %v72, i64 28
  %t38 = trunc i64 8 to i32
  store i32 %t38, ptr %t37, align 4
  %t39 = getelementptr inbounds i8, ptr %v72, i64 32
  %t40 = trunc i64 4 to i32
  store i32 %t40, ptr %t39, align 4
  store i32 0, ptr %v73, align 4
  store i32 0, ptr %v74, align 4
  br label %L1
L1:
  %t41 = load i32, ptr %v74, align 4
  %t42 = icmp slt i32 %t41, 7
  br i1 %t42, label %L2, label %L4
L2:
  %t43 = load i32, ptr %v73, align 4
  %t44 = mul nsw i32 %t43, 2
  %t45 = load i32, ptr %v74, align 4
  %t46 = sext i32 %t45 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %v71, i64 %t47
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t44, %t49
  store i32 %t50, ptr %v73, align 4
  br label %L3
L3:
  %t51 = load i32, ptr %v74, align 4
  %t52 = add nsw i32 %t51, 1
  store i32 %t52, ptr %v74, align 4
  br label %L1
L4:
  store i32 0, ptr %v75, align 4
  br label %L5
L5:
  %t53 = load i32, ptr %v75, align 4
  %t54 = icmp slt i32 %t53, 9
  br i1 %t54, label %L6, label %L8
L6:
  %t55 = load i32, ptr %v73, align 4
  %t56 = mul nsw i32 %t55, 5
  %t57 = load i32, ptr %v75, align 4
  %t58 = sext i32 %t57 to i64
  %t59 = mul i64 %t58, 4
  %t60 = getelementptr inbounds i8, ptr %v72, i64 %t59
  %t61 = load i32, ptr %t60, align 4
  %t62 = add nsw i32 %t56, %t61
  store i32 %t62, ptr %v73, align 4
  br label %L7
L7:
  %t63 = load i32, ptr %v75, align 4
  %t64 = add nsw i32 %t63, 1
  store i32 %t64, ptr %v75, align 4
  br label %L5
L8:
  %t65 = load i32, ptr %v73, align 4
  ret i32 %t65
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

