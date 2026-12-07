target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?One@Constants@@3TFVec@@B" = comdat any

@"?One@Constants@@3TFVec@@B" = linkonce_odr dso_local constant [16 x i8] c"\00\00\80?\00\00\80?\00\00\80?\00\00\80?", comdat, align 16

$"?TwoPi@Constants@@3TFVec@@B" = comdat any

@"?TwoPi@Constants@@3TFVec@@B" = linkonce_odr dso_local constant [16 x i8] c"\DB\0F\C9@\00\00\00?\81\80\80\BB\00\00\C8B", comdat, align 16

$"?Bytes@Constants@@3TFVec@@B" = comdat any

@"?Bytes@Constants@@3TFVec@@B" = linkonce_odr dso_local constant [16 x i8] c"\00\00\C0?\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 16

@"?Lin@@3UFLin@@B" = internal constant [24 x i8] c"\00\00@@\00\00\C0@\00\00@?\00\00\00@\00\00\00\00\00\00\D0?", align 8

@"?Half@@3UFHalf@@B" = internal constant [8 x i8] c"\00\00\00?\02\00\00\00", align 4

$"?Black@Colors@@3QEB_WEB" = comdat any

@"?Black@Colors@@3QEB_WEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.0 }>, comdat, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca float, align 4
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?One@Constants@@3TFVec@@B", i64 %t1
  %t3 = load float, ptr %t2, align 4
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?TwoPi@Constants@@3TFVec@@B", i64 %t5
  %t7 = load float, ptr %t6, align 4
  %t8 = fadd float %t3, %t7
  %t9 = sext i32 2 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"?TwoPi@Constants@@3TFVec@@B", i64 %t10
  %t12 = load float, ptr %t11, align 4
  %t13 = fmul float %t12, 0x406FE00000000000
  %t14 = fadd float %t8, %t13
  %t15 = sext i32 3 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr @"?TwoPi@Constants@@3TFVec@@B", i64 %t16
  %t18 = load float, ptr %t17, align 4
  %t19 = fadd float %t14, %t18
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr @"?Bytes@Constants@@3TFVec@@B", i64 %t21
  %t23 = load float, ptr %t22, align 4
  %t24 = fadd float %t19, %t23
  store float %t24, ptr %v52, align 4
  %t25 = getelementptr inbounds i8, ptr @"?Lin@@3UFLin@@B", i64 4
  %t26 = load float, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr @"?Lin@@3UFLin@@B", i64 8
  %t28 = load float, ptr %t27, align 4
  %t29 = fadd float %t26, %t28
  %t30 = getelementptr inbounds i8, ptr @"?Lin@@3UFLin@@B", i64 16
  %t31 = load double, ptr %t30, align 8
  %t32 = fptrunc double %t31 to float
  %t33 = fadd float %t29, %t32
  %t34 = load float, ptr @"?Half@@3UFHalf@@B", align 4
  %t35 = fadd float %t33, %t34
  %t36 = getelementptr inbounds i8, ptr @"?Half@@3UFHalf@@B", i64 4
  %t37 = load i32, ptr %t36, align 4
  %t38 = sitofp i32 %t37 to float
  %t39 = fadd float %t35, %t38
  %t40 = load float, ptr %v52, align 4
  %t41 = fadd float %t40, %t39
  store float %t41, ptr %v52, align 4
  %t42 = load float, ptr %v52, align 4
  %t43 = sitofp i32 100 to float
  %t44 = fmul float %t42, %t43
  %t45 = fptosi float %t44 to i32
  %t46 = add nsw i32 %t45, 6
  %t47 = mul nsw i32 3, 10
  %t48 = add nsw i32 %t46, %t47
  %t49 = add nsw i32 %t48, 250
  %t50 = load ptr, ptr @"?Black@Colors@@3QEB_WEB", align 8
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 2
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = load i16, ptr %t53, align 2
  %t55 = zext i16 %t54 to i32
  %t56 = add nsw i32 %t49, %t55
  ret i32 %t56
}

@.str.0 = private unnamed_addr constant [5 x i16] [i16 48, i16 48, i16 48, i16 48, i16 0], align 2

