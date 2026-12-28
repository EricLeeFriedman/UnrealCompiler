target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %v15 = alloca <4 x float>, align 16
  %v16 = alloca <2 x float>, align 8
  %v17 = alloca <4 x float>, align 16
  %v18 = alloca <8 x float>, align 32
  %v19 = alloca float, align 4
  store <4 x float> zeroinitializer, ptr %v15, align 1
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v15, align 4
  %t1 = sitofp i32 2 to float
  %t2 = getelementptr inbounds i8, ptr %v15, i64 4
  store float %t1, ptr %t2, align 4
  %t3 = sitofp i32 3 to float
  %t4 = getelementptr inbounds i8, ptr %v15, i64 8
  store float %t3, ptr %t4, align 4
  %t5 = sitofp i32 4 to float
  %t6 = getelementptr inbounds i8, ptr %v15, i64 12
  store float %t5, ptr %t6, align 4
  %t7 = load <4 x float>, ptr %v15, align 1
  %t8 = shufflevector <4 x float> %t7, <4 x float> poison, <2 x i32> <i32 2, i32 3>
  store <2 x float> %t8, ptr %v16, align 1
  %t9 = load <4 x float>, ptr %v15, align 1
  %t10 = shufflevector <4 x float> %t9, <4 x float> poison, <4 x i32> <i32 3, i32 2, i32 1, i32 0>
  store <4 x float> %t10, ptr %v17, align 1
  store <8 x float> zeroinitializer, ptr %v18, align 1
  %t11 = sitofp i32 1 to float
  store float %t11, ptr %v18, align 4
  %t12 = sitofp i32 2 to float
  %t13 = getelementptr inbounds i8, ptr %v18, i64 4
  store float %t12, ptr %t13, align 4
  %t14 = sitofp i32 3 to float
  %t15 = getelementptr inbounds i8, ptr %v18, i64 8
  store float %t14, ptr %t15, align 4
  %t16 = sitofp i32 4 to float
  %t17 = getelementptr inbounds i8, ptr %v18, i64 12
  store float %t16, ptr %t17, align 4
  %t18 = sitofp i32 5 to float
  %t19 = getelementptr inbounds i8, ptr %v18, i64 16
  store float %t18, ptr %t19, align 4
  %t20 = sitofp i32 6 to float
  %t21 = getelementptr inbounds i8, ptr %v18, i64 20
  store float %t20, ptr %t21, align 4
  %t22 = sitofp i32 7 to float
  %t23 = getelementptr inbounds i8, ptr %v18, i64 24
  store float %t22, ptr %t23, align 4
  %t24 = sitofp i32 8 to float
  %t25 = getelementptr inbounds i8, ptr %v18, i64 28
  store float %t24, ptr %t25, align 4
  %t26 = load <8 x float>, ptr %v18, align 1
  %t27 = extractelement <8 x float> %t26, i64 5
  %t28 = load <8 x float>, ptr %v18, align 1
  %t29 = shufflevector <8 x float> %t28, <8 x float> poison, <2 x i32> <i32 7, i32 0>
  %t30 = extractelement <2 x float> %t29, i64 1
  %t31 = fadd float %t27, %t30
  store float %t31, ptr %v19, align 4
  %t32 = load <2 x float>, ptr %v16, align 1
  %t33 = extractelement <2 x float> %t32, i64 0
  %t34 = load <2 x float>, ptr %v16, align 1
  %t35 = extractelement <2 x float> %t34, i64 1
  %t36 = sitofp i32 10 to float
  %t37 = fmul float %t35, %t36
  %t38 = fadd float %t33, %t37
  %t39 = load <4 x float>, ptr %v17, align 1
  %t40 = extractelement <4 x float> %t39, i64 0
  %t41 = sitofp i32 100 to float
  %t42 = fmul float %t40, %t41
  %t43 = fadd float %t38, %t42
  %t44 = load <4 x float>, ptr %v17, align 1
  %t45 = extractelement <4 x float> %t44, i64 3
  %t46 = sitofp i32 1000 to float
  %t47 = fmul float %t45, %t46
  %t48 = fadd float %t43, %t47
  %t49 = load float, ptr %v19, align 4
  %t50 = fadd float %t48, %t49
  %t51 = fptosi float %t50 to i32
  ret i32 %t51
}

