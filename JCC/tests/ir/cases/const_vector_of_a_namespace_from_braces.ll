target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?zeroones@@3T__m128@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\80?\00\00\00\00\00\00\80?", align 16

@"?shifted@@3T?$__vector@H$03@__clang@@B" = internal constant [16 x i8] c"\00\00\009,\00\00\00\03\00\00\00\FC\FF\FF\FF", align 16

@"?halves@@3T__m128@@B" = internal constant [16 x i8] c"\00\00\00?\00\00\00?\00\00\00?\00\00\00?", align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v17 = alloca <4 x float>, align 16
  %v18 = alloca <4 x float>, align 16
  %v19 = alloca <4 x i32>, align 16
  store <4 x float> zeroinitializer, ptr %v17, align 1
  store float 0x4000000000000000, ptr %v17, align 4
  %t0 = getelementptr inbounds i8, ptr %v17, i64 4
  store float 0x4008000000000000, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v17, i64 8
  store float 0x4010000000000000, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v17, i64 12
  store float 0x4014000000000000, ptr %t2, align 4
  %t3 = load <4 x float>, ptr %v17, align 1
  %t4 = load <4 x float>, ptr @"?zeroones@@3T__m128@@B", align 1
  %t5 = fmul <4 x float> %t3, %t4
  %t6 = load <4 x float>, ptr @"?halves@@3T__m128@@B", align 1
  %t7 = fadd <4 x float> %t5, %t6
  store <4 x float> %t7, ptr %v18, align 1
  %t8 = load <4 x i32>, ptr @"?shifted@@3T?$__vector@H$03@__clang@@B", align 1
  store <4 x i32> %t8, ptr %v19, align 1
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v18, i64 %t10
  %t12 = load float, ptr %t11, align 4
  %t13 = sitofp i32 10 to float
  %t14 = fmul float %t12, %t13
  %t15 = fptosi float %t14 to i32
  %t16 = sext i32 3 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v18, i64 %t17
  %t19 = load float, ptr %t18, align 4
  %t20 = fptosi float %t19 to i32
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t15, %t21
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v19, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = ashr i32 %t26, 23
  %t28 = mul nsw i32 %t27, 1000
  %t29 = add nsw i32 %t22, %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %v19, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t29, %t33
  %t35 = sext i32 3 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %v19, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t34, %t38
  ret i32 %t39
}

