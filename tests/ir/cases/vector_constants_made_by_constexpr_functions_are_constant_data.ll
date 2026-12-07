target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?FloatOne@Constants@@3T__m128@@B" = comdat any

@"?FloatOne@Constants@@3T__m128@@B" = linkonce_odr dso_local constant [16 x i8] c"\00\00\80?\00\00\80?\00\00\80?\00\00\80?", comdat, align 16

$"?Pi@Constants@@3T__m128@@B" = comdat any

@"?Pi@Constants@@3T__m128@@B" = linkonce_odr dso_local constant [16 x i8] c"\DB\0FI@\00\00\00@\00\00\00?\00\00\80\C0", comdat, align 16

$"?DoublePi@Constants@@3UV4D@@B" = comdat any

@"?DoublePi@Constants@@3UV4D@@B" = linkonce_odr dso_local constant [32 x i8] c"\18-DT\FB!\09@\90A\F2\FF\FF\FF\EF?\00\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", comdat, align 16

$"?Precision@@3NB" = comdat any

@"?Precision@@3NB" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\B0?", comdat, align 8

$"?Zero@FHash@@2U1@B" = comdat any

@"?Zero@FHash@@2U1@B" = linkonce_odr dso_local constant [20 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 1

$"?White@Colors@@3QEB_WEB" = comdat any

@"?White@Colors@@3QEB_WEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.0 }>, comdat, align 8

$"?Gray@Colors@@3QEB_WEB" = comdat any

@"?Gray@Colors@@3QEB_WEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.0 }>, comdat, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca double, align 8
  %t0 = call <4 x float> @"?MakeF@@YA?AT__m128@@MMMM@Z"(float 0x3FF0000000000000, float 0x3FF0000000000000, float 0x3FF0000000000000, float 0x3FF0000000000000)
  %t1 = sext i32 1 to i64
  %t2 = extractelement <4 x float> %t0, i64 %t1
  %t3 = fneg float 0x4010000000000000
  %t4 = call <4 x float> @"?Make@@YA?AT__m128@@MMMM@Z"(float 0x400921FB60000000, float 0x4000000000000000, float 0x3FE0000000000000, float %t3)
  %t5 = sext i32 0 to i64
  %t6 = extractelement <4 x float> %t4, i64 %t5
  %t7 = fadd float %t2, %t6
  %t8 = fneg float 0x4010000000000000
  %t9 = call <4 x float> @"?Make@@YA?AT__m128@@MMMM@Z"(float 0x400921FB60000000, float 0x4000000000000000, float 0x3FE0000000000000, float %t8)
  %t10 = sext i32 3 to i64
  %t11 = extractelement <4 x float> %t9, i64 %t10
  %t12 = fadd float %t7, %t11
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr @"?DoublePi@Constants@@3UV4D@@B", i64 %t14
  %t16 = load double, ptr %t15, align 8
  %t17 = fpext float %t12 to double
  %t18 = fadd double %t17, %t16
  %t19 = getelementptr inbounds i8, ptr @"?DoublePi@Constants@@3UV4D@@B", i64 16
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load double, ptr %t22, align 8
  %t24 = fadd double %t18, %t23
  %t25 = fdiv double 0x3FF0000000000000, 0x4030000000000000
  %t26 = fadd double %t24, %t25
  store double %t26, ptr %v68, align 8
  %t27 = load double, ptr %v68, align 8
  %t28 = sitofp i32 1000 to double
  %t29 = fmul double %t27, %t28
  %t30 = fptosi double %t29 to i32
  %t31 = sext i32 3 to i64
  %t32 = getelementptr inbounds i8, ptr @"?Zero@FHash@@2U1@B", i64 %t31
  %t33 = load i8, ptr %t32, align 1
  %t34 = zext i8 %t33 to i32
  %t35 = add nsw i32 %t30, %t34
  %t36 = load ptr, ptr @"?Gray@Colors@@3QEB_WEB", align 8
  %t37 = sext i32 2 to i64
  %t38 = mul i64 %t37, 2
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i16, ptr %t39, align 2
  %t41 = zext i16 %t40 to i32
  %t42 = add nsw i32 %t35, %t41
  %t43 = load ptr, ptr @"?Gray@Colors@@3QEB_WEB", align 8
  %t44 = load ptr, ptr @"?White@Colors@@3QEB_WEB", align 8
  %t45 = icmp eq ptr %t43, %t44
  %t46 = zext i1 %t45 to i32
  %t47 = add nsw i32 %t42, %t46
  ret i32 %t47
}

define linkonce_odr dso_local <4 x float> @"?MakeF@@YA?AT__m128@@MMMM@Z"(float %a0, float %a1, float %a2, float %a3) comdat {
L0:
  %v27 = alloca float, align 4
  %v28 = alloca float, align 4
  %v29 = alloca float, align 4
  %v30 = alloca float, align 4
  store float %a0, ptr %v27, align 4
  store float %a1, ptr %v28, align 4
  store float %a2, ptr %v29, align 4
  store float %a3, ptr %v30, align 4
  %t0 = load float, ptr %v27, align 4
  %t1 = insertelement <4 x float> zeroinitializer, float %t0, i32 0
  %t2 = load float, ptr %v28, align 4
  %t3 = insertelement <4 x float> %t1, float %t2, i32 1
  %t4 = load float, ptr %v29, align 4
  %t5 = insertelement <4 x float> %t3, float %t4, i32 2
  %t6 = load float, ptr %v30, align 4
  %t7 = insertelement <4 x float> %t5, float %t6, i32 3
  ret <4 x float> %t7
}

$"?MakeF@@YA?AT__m128@@MMMM@Z" = comdat any

define linkonce_odr dso_local <4 x float> @"?Make@@YA?AT__m128@@MMMM@Z"(float %a0, float %a1, float %a2, float %a3) comdat {
L0:
  %v43 = alloca float, align 4
  %v44 = alloca float, align 4
  %v45 = alloca float, align 4
  %v46 = alloca float, align 4
  store float %a0, ptr %v43, align 4
  store float %a1, ptr %v44, align 4
  store float %a2, ptr %v45, align 4
  store float %a3, ptr %v46, align 4
  %t0 = load float, ptr %v43, align 4
  %t1 = load float, ptr %v44, align 4
  %t2 = load float, ptr %v45, align 4
  %t3 = load float, ptr %v46, align 4
  %t4 = call <4 x float> @"?MakeF@@YA?AT__m128@@MMMM@Z"(float %t0, float %t1, float %t2, float %t3)
  ret <4 x float> %t4
}

$"?Make@@YA?AT__m128@@MMMM@Z" = comdat any

@.str.0 = private unnamed_addr constant [5 x i16] [i16 70, i16 70, i16 70, i16 70, i16 0], align 2

