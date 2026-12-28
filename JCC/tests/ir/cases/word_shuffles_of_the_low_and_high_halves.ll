target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v13 = alloca <8 x i16>, align 16
  %v14 = alloca <8 x i16>, align 16
  %v15 = alloca <8 x i16>, align 16
  store <8 x i16> zeroinitializer, ptr %v13, align 1
  %t0 = trunc i32 10 to i16
  store i16 %t0, ptr %v13, align 2
  %t1 = trunc i32 11 to i16
  %t2 = getelementptr inbounds i8, ptr %v13, i64 2
  store i16 %t1, ptr %t2, align 2
  %t3 = trunc i32 12 to i16
  %t4 = getelementptr inbounds i8, ptr %v13, i64 4
  store i16 %t3, ptr %t4, align 2
  %t5 = trunc i32 13 to i16
  %t6 = getelementptr inbounds i8, ptr %v13, i64 6
  store i16 %t5, ptr %t6, align 2
  %t7 = trunc i32 14 to i16
  %t8 = getelementptr inbounds i8, ptr %v13, i64 8
  store i16 %t7, ptr %t8, align 2
  %t9 = trunc i32 15 to i16
  %t10 = getelementptr inbounds i8, ptr %v13, i64 10
  store i16 %t9, ptr %t10, align 2
  %t11 = trunc i32 16 to i16
  %t12 = getelementptr inbounds i8, ptr %v13, i64 12
  store i16 %t11, ptr %t12, align 2
  %t13 = trunc i32 17 to i16
  %t14 = getelementptr inbounds i8, ptr %v13, i64 14
  store i16 %t13, ptr %t14, align 2
  %t15 = load <8 x i16>, ptr %v13, align 1
  %t16 = shufflevector <8 x i16> %t15, <8 x i16> poison, <8 x i32> <i32 2, i32 1, i32 0, i32 3, i32 4, i32 5, i32 6, i32 7>
  store <8 x i16> %t16, ptr %v14, align 1
  %t17 = load <8 x i16>, ptr %v13, align 1
  %t18 = shufflevector <8 x i16> %t17, <8 x i16> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 6, i32 7, i32 5, i32 4>
  store <8 x i16> %t18, ptr %v15, align 1
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 2
  %t21 = getelementptr inbounds i8, ptr %v14, i64 %t20
  %t22 = load i16, ptr %t21, align 2
  %t23 = sext i16 %t22 to i32
  %t24 = mul nsw i32 %t23, 1000000
  %t25 = sext i32 2 to i64
  %t26 = mul i64 %t25, 2
  %t27 = getelementptr inbounds i8, ptr %v14, i64 %t26
  %t28 = load i16, ptr %t27, align 2
  %t29 = sext i16 %t28 to i32
  %t30 = mul nsw i32 %t29, 10000
  %t31 = add nsw i32 %t24, %t30
  %t32 = sext i32 5 to i64
  %t33 = mul i64 %t32, 2
  %t34 = getelementptr inbounds i8, ptr %v14, i64 %t33
  %t35 = load i16, ptr %t34, align 2
  %t36 = sext i16 %t35 to i32
  %t37 = mul nsw i32 %t36, 100
  %t38 = add nsw i32 %t31, %t37
  %t39 = sext i32 4 to i64
  %t40 = mul i64 %t39, 2
  %t41 = getelementptr inbounds i8, ptr %v15, i64 %t40
  %t42 = load i16, ptr %t41, align 2
  %t43 = sext i16 %t42 to i32
  %t44 = add nsw i32 %t38, %t43
  %t45 = sext i32 7 to i64
  %t46 = mul i64 %t45, 2
  %t47 = getelementptr inbounds i8, ptr %v15, i64 %t46
  %t48 = load i16, ptr %t47, align 2
  %t49 = sext i16 %t48 to i32
  %t50 = mul nsw i32 %t49, 3
  %t51 = add nsw i32 %t44, %t50
  %t52 = sext i32 1 to i64
  %t53 = mul i64 %t52, 2
  %t54 = getelementptr inbounds i8, ptr %v15, i64 %t53
  %t55 = load i16, ptr %t54, align 2
  %t56 = sext i16 %t55 to i32
  %t57 = mul nsw i32 %t56, 7
  %t58 = add nsw i32 %t51, %t57
  ret i32 %t58
}

