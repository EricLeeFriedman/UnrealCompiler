target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"one" = dso_local global [1 x i32] zeroinitializer, align 4

@"rows" = dso_local global [12 x i8] zeroinitializer, align 4

@"nothing" = dso_local global [0 x i8] zeroinitializer, align 4

@"flat" = dso_local global [0 x i8] zeroinitializer, align 4

@"later" = dso_local global [4 x i32] zeroinitializer, align 16

@"pairs" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"run"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"one", i64 %t1
  store i32 5, ptr %t2, align 4
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 12
  %t5 = getelementptr inbounds i8, ptr @"rows", i64 %t4
  %t6 = sext i32 2 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  store i32 7, ptr %t8, align 4
  %t9 = sext i32 3 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"later", i64 %t10
  store i32 2, ptr %t11, align 4
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr @"pairs", i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store i32 4, ptr %t15, align 4
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr @"one", i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 12
  %t23 = getelementptr inbounds i8, ptr @"rows", i64 %t22
  %t24 = sext i32 2 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t20, %t28
  %t30 = sext i32 3 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr @"later", i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 10
  %t35 = add nsw i32 %t29, %t34
  %t36 = sext i32 0 to i64
  %t37 = mul i64 %t36, 8
  %t38 = getelementptr inbounds i8, ptr @"pairs", i64 %t37
  %t39 = getelementptr inbounds i8, ptr %t38, i64 4
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t35, %t40
  %t42 = sext i32 0 to i64
  %t43 = mul i64 %t42, 0
  %t44 = getelementptr inbounds i8, ptr @"nothing", i64 %t43
  %t45 = sext i32 0 to i64
  %t46 = mul i64 %t45, 0
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr %t47, i64 %t49
  %t51 = icmp ne ptr %t50, null
  %t52 = zext i1 %t51 to i32
  %t53 = mul nsw i32 %t52, 10000
  %t54 = add nsw i32 %t41, %t53
  %t55 = trunc i64 0 to i32
  %t56 = add nsw i32 %t54, %t55
  ret i32 %t56
}

