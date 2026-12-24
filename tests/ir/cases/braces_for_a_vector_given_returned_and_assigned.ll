target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_a@@3T__m128@@A" = dso_local global [16 x i8] c"\00\00\80?\00\00\00@\00\00@@\00\00\80@", align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca <4 x float>, align 16
  %v25 = alloca <4 x float>, align 16
  %v26 = alloca <4 x float>, align 16
  %v27 = alloca float, align 4
  %v28 = alloca <4 x float>, align 16
  %v29 = alloca [16 x i8], align 16
  store <4 x float> zeroinitializer, ptr %v24, align 1
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v24, align 4
  %t1 = sitofp i32 2 to float
  %t2 = getelementptr inbounds i8, ptr %v24, i64 4
  store float %t1, ptr %t2, align 4
  %t3 = sitofp i32 3 to float
  %t4 = getelementptr inbounds i8, ptr %v24, i64 8
  store float %t3, ptr %t4, align 4
  %t5 = sitofp i32 4 to float
  %t6 = getelementptr inbounds i8, ptr %v24, i64 12
  store float %t5, ptr %t6, align 4
  %t7 = load <4 x float>, ptr %v24, align 1
  store <4 x float> %t7, ptr %v25, align 1
  %t8 = load <4 x float>, ptr %v24, align 1
  store <4 x float> %t8, ptr %v26, align 1
  %t9 = sext i32 3 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v25, i64 %t10
  %t12 = load float, ptr %t11, align 4
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v26, i64 %t14
  %t16 = load float, ptr %t15, align 4
  %t17 = fadd float %t12, %t16
  %t18 = load <4 x float>, ptr %v24, align 1
  %t19 = call float @"?fn@@YAMT__m128@@@Z"(<4 x float> %t18)
  %t20 = fadd float %t17, %t19
  %t21 = call float @"?fn@@YAMT__m128@@@Z"(<4 x float> zeroinitializer)
  %t22 = fadd float %t20, %t21
  %t23 = call float @"?fr@@YAMAEBT__m128@@@Z"(ptr %v24)
  %t24 = fadd float %t22, %t23
  %t25 = call <4 x float> @"?ret@@YA?AT__m128@@H@Z"(i32 1)
  %t26 = sext i32 0 to i64
  %t27 = extractelement <4 x float> %t25, i64 %t26
  %t28 = fadd float %t24, %t27
  %t29 = call <4 x float> @"?ret@@YA?AT__m128@@H@Z"(i32 0)
  %t30 = sext i32 3 to i64
  %t31 = extractelement <4 x float> %t29, i64 %t30
  %t32 = fadd float %t28, %t31
  store float %t32, ptr %v27, align 4
  store <4 x float> zeroinitializer, ptr %v28, align 1
  %t33 = sitofp i32 0 to float
  store float %t33, ptr %v28, align 4
  %t34 = sitofp i32 6 to float
  %t35 = insertelement <4 x float> zeroinitializer, float %t34, i32 0
  %t36 = sitofp i32 1 to float
  %t37 = insertelement <4 x float> %t35, float %t36, i32 1
  store <4 x float> %t37, ptr %v28, align 1
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %v28, i64 %t39
  %t41 = load float, ptr %t40, align 4
  %t42 = sext i32 1 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr %v28, i64 %t43
  %t45 = load float, ptr %t44, align 4
  %t46 = fadd float %t41, %t45
  %t47 = sext i32 2 to i64
  %t48 = mul i64 %t47, 4
  %t49 = getelementptr inbounds i8, ptr %v28, i64 %t48
  %t50 = load float, ptr %t49, align 4
  %t51 = fadd float %t46, %t50
  %t52 = load float, ptr %v27, align 4
  %t53 = fadd float %t52, %t51
  store float %t53, ptr %v27, align 4
  %t54 = load <4 x float>, ptr %v24, align 1
  store <4 x float> %t54, ptr %v28, align 1
  %t55 = sext i32 3 to i64
  %t56 = mul i64 %t55, 4
  %t57 = getelementptr inbounds i8, ptr %v28, i64 %t56
  %t58 = load float, ptr %t57, align 4
  %t59 = load float, ptr %v27, align 4
  %t60 = fadd float %t59, %t58
  store float %t60, ptr %v27, align 4
  call void @"?set@S@@QEAAXXZ"(ptr %v29)
  %t61 = load float, ptr %v27, align 4
  %t62 = sext i32 0 to i64
  %t63 = mul i64 %t62, 4
  %t64 = getelementptr inbounds i8, ptr %v29, i64 %t63
  %t65 = load float, ptr %t64, align 4
  %t66 = fadd float %t61, %t65
  %t67 = sext i32 1 to i64
  %t68 = mul i64 %t67, 4
  %t69 = getelementptr inbounds i8, ptr %v29, i64 %t68
  %t70 = load float, ptr %t69, align 4
  %t71 = fadd float %t66, %t70
  %t72 = fptosi float %t71 to i32
  ret i32 %t72
}

define internal float @"?fn@@YAMT__m128@@@Z"(<4 x float> %a0) {
L0:
  %v13 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v13, align 1
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v13, i64 %t1
  %t3 = load float, ptr %t2, align 4
  %t4 = sext i32 3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v13, i64 %t5
  %t7 = load float, ptr %t6, align 4
  %t8 = fadd float %t3, %t7
  ret float %t8
}

define internal float @"?fr@@YAMAEBT__m128@@@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load float, ptr %t3, align 4
  ret float %t4
}

define internal <4 x float> @"?ret@@YA?AT__m128@@H@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = sitofp i32 9 to float
  %t3 = insertelement <4 x float> zeroinitializer, float %t2, i32 0
  ret <4 x float> %t3
L2:
  %t4 = load <4 x float>, ptr @"?g_a@@3T__m128@@A", align 1
  ret <4 x float> %t4
}

define linkonce_odr dso_local void @"?set@S@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sitofp i32 8 to float
  %t1 = insertelement <4 x float> zeroinitializer, float %t0, i32 0
  %t2 = sitofp i32 7 to float
  %t3 = insertelement <4 x float> %t1, float %t2, i32 1
  %t4 = load ptr, ptr %this.addr, align 8
  store <4 x float> %t3, ptr %t4, align 1
  ret void
}

$"?set@S@@QEAAXXZ" = comdat any

