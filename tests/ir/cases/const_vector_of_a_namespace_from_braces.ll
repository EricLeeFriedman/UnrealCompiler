target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v17 = alloca <4 x float>, align 1
  %v18 = alloca <4 x float>, align 1
  %v19 = alloca <4 x i32>, align 1
  store <4 x float> zeroinitializer, ptr %v17, align 1
  store float 0x4000000000000000, ptr %v17, align 4
  %t0 = getelementptr inbounds i8, ptr %v17, i64 4
  store float 0x4008000000000000, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v17, i64 8
  store float 0x4010000000000000, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v17, i64 12
  store float 0x4014000000000000, ptr %t2, align 4
  %t3 = load <4 x float>, ptr %v17, align 1
  %t4 = insertelement <4 x float> zeroinitializer, float 0x0000000000000000, i32 0
  %t5 = insertelement <4 x float> %t4, float 0x3FF0000000000000, i32 1
  %t6 = insertelement <4 x float> %t5, float 0x0000000000000000, i32 2
  %t7 = insertelement <4 x float> %t6, float 0x3FF0000000000000, i32 3
  %t8 = fmul <4 x float> %t3, %t7
  %t9 = insertelement <4 x float> zeroinitializer, float 0x3FE0000000000000, i32 0
  %t10 = insertelement <4 x float> %t9, float 0x3FE0000000000000, i32 1
  %t11 = insertelement <4 x float> %t10, float 0x3FE0000000000000, i32 2
  %t12 = insertelement <4 x float> %t11, float 0x3FE0000000000000, i32 3
  %t13 = fadd <4 x float> %t8, %t12
  store <4 x float> %t13, ptr %v18, align 1
  %t14 = sub nsw i32 127, 13
  %t15 = shl i32 %t14, 23
  %t16 = insertelement <4 x i32> zeroinitializer, i32 %t15, i32 0
  %t17 = and i32 300, 255
  %t18 = trunc i32 %t17 to i8
  %t19 = zext i8 %t18 to i32
  %t20 = insertelement <4 x i32> %t16, i32 %t19, i32 1
  %t21 = insertelement <4 x i32> %t20, i32 3, i32 2
  %t22 = sub nsw i32 0, 4
  %t23 = insertelement <4 x i32> %t21, i32 %t22, i32 3
  store <4 x i32> %t23, ptr %v19, align 1
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %v18, i64 %t25
  %t27 = load float, ptr %t26, align 4
  %t28 = sitofp i32 10 to float
  %t29 = fmul float %t27, %t28
  %t30 = fptosi float %t29 to i32
  %t31 = sext i32 3 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %v18, i64 %t32
  %t34 = load float, ptr %t33, align 4
  %t35 = fptosi float %t34 to i32
  %t36 = mul nsw i32 %t35, 100
  %t37 = add nsw i32 %t30, %t36
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %v19, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = ashr i32 %t41, 23
  %t43 = mul nsw i32 %t42, 1000
  %t44 = add nsw i32 %t37, %t43
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %v19, i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = add nsw i32 %t44, %t48
  %t50 = sext i32 3 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %v19, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = add nsw i32 %t49, %t53
  ret i32 %t54
}

