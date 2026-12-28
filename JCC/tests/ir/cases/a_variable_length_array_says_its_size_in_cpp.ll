target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = call ptr @llvm.stacksave.p0()
  store ptr %t2, ptr %m0, align 8
  %v17 = alloca i32, i64 %t1, align 16
  %t3 = load i32, ptr %v15, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = load i32, ptr %v15, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 8
  %t9 = mul i64 %t4, %t8
  %t10 = call ptr @llvm.stacksave.p0()
  store ptr %t10, ptr %m1, align 8
  %v18 = alloca i8, i64 %t9, align 16
  %t11 = load i32, ptr %v15, align 4
  %t12 = sub nsw i32 %t11, 1
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v17, i64 %t14
  store i32 7, ptr %t15, align 4
  %t16 = mul i64 %t7, 8
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, %t16
  %t19 = getelementptr inbounds i8, ptr %v18, i64 %t18
  %t20 = sext i32 2 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store i32 5, ptr %t23, align 4
  %t24 = mul i64 %t1, 4
  %t25 = mul i64 %t7, 8
  %t26 = mul i64 %t4, %t25
  %t27 = sext i32 100 to i64
  %t28 = mul i64 %t26, %t27
  %t29 = add i64 %t24, %t28
  %t30 = mul i64 %t7, 8
  %t31 = sext i32 10000 to i64
  %t32 = mul i64 %t30, %t31
  %t33 = add i64 %t29, %t32
  %t34 = mul i64 %t7, 8
  %t35 = mul i64 %t4, %t34
  %t36 = mul i64 %t7, 8
  %t37 = udiv i64 %t35, %t36
  %t38 = sext i32 1000000 to i64
  %t39 = mul i64 %t37, %t38
  %t40 = add i64 %t33, %t39
  %t41 = trunc i64 %t40 to i32
  %t42 = load i32, ptr %v15, align 4
  %t43 = sub nsw i32 %t42, 1
  %t44 = sext i32 %t43 to i64
  %t45 = mul i64 %t44, 4
  %t46 = getelementptr inbounds i8, ptr %v17, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t41, %t47
  %t49 = mul i64 %t7, 8
  %t50 = sext i32 1 to i64
  %t51 = mul i64 %t50, %t49
  %t52 = getelementptr inbounds i8, ptr %v18, i64 %t51
  %t53 = sext i32 2 to i64
  %t54 = mul i64 %t53, 8
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = getelementptr inbounds i8, ptr %t55, i64 4
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t48, %t57
  %t59 = load ptr, ptr %m1, align 8
  call void @llvm.stackrestore.p0(ptr %t59)
  %t60 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t60)
  ret i32 %t58
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHH@Z"(i32 2)
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"?f@@YAHH@Z"(i32 5)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)

