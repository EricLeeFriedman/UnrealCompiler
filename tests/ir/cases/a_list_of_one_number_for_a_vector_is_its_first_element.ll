target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?global@@3UH@@A" = dso_local global [32 x i8] c"\00\00\80?\00\00\00@\00\00@@\00\00\80@\00\00\A0@\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca <8 x float>, align 32
  %v19 = alloca [32 x i8], align 8
  %v20 = alloca <4 x float>, align 16
  %v21 = alloca [2 x <4 x float>], align 16
  %t0 = sitofp i32 1 to float
  %t1 = insertelement <8 x float> zeroinitializer, float %t0, i32 0
  store <8 x float> %t1, ptr %v18, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v19, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 16 %v19, i8 0, i64 32, i1 false)
  store <4 x float> zeroinitializer, ptr %v19, align 1
  %t2 = sitofp i32 1 to float
  store float %t2, ptr %v19, align 4
  %t3 = sitofp i32 2 to float
  %t4 = getelementptr inbounds i8, ptr %v19, i64 4
  store float %t3, ptr %t4, align 4
  %t5 = sitofp i32 3 to float
  %t6 = getelementptr inbounds i8, ptr %v19, i64 8
  store float %t5, ptr %t6, align 4
  %t7 = sitofp i32 4 to float
  %t8 = getelementptr inbounds i8, ptr %v19, i64 12
  store float %t7, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v19, i64 16
  store <4 x float> zeroinitializer, ptr %t9, align 1
  %t10 = sitofp i32 6 to float
  store float %t10, ptr %t9, align 4
  store <4 x float> zeroinitializer, ptr %v20, align 1
  %t11 = sitofp i32 7 to float
  store float %t11, ptr %v20, align 4
  %t12 = sitofp i32 8 to float
  %t13 = getelementptr inbounds i8, ptr %v20, i64 4
  store float %t12, ptr %t13, align 4
  call void @llvm.memset.p0.i64(ptr align 16 %v21, i8 0, i64 32, i1 false)
  %t14 = load <4 x float>, ptr %v20, align 1
  store <4 x float> %t14, ptr %v21, align 1
  %t15 = getelementptr inbounds i8, ptr %v21, i64 16
  store <4 x float> zeroinitializer, ptr %t15, align 1
  %t16 = sitofp i32 9 to float
  store float %t16, ptr %t15, align 4
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %v18, i64 %t18
  %t20 = load float, ptr %t19, align 4
  %t21 = sext i32 7 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %v18, i64 %t22
  %t24 = load float, ptr %t23, align 4
  %t25 = sitofp i32 3 to float
  %t26 = fmul float %t24, %t25
  %t27 = fadd float %t20, %t26
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 16
  %t30 = getelementptr inbounds i8, ptr %v19, i64 %t29
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load float, ptr %t33, align 4
  %t35 = sitofp i32 5 to float
  %t36 = fmul float %t34, %t35
  %t37 = fadd float %t27, %t36
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 16
  %t40 = getelementptr inbounds i8, ptr %v19, i64 %t39
  %t41 = sext i32 1 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %t40, i64 %t42
  %t44 = load float, ptr %t43, align 4
  %t45 = sitofp i32 7 to float
  %t46 = fmul float %t44, %t45
  %t47 = fadd float %t37, %t46
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 16
  %t50 = getelementptr inbounds i8, ptr @"?global@@3UH@@A", i64 %t49
  %t51 = sext i32 0 to i64
  %t52 = mul i64 %t51, 4
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = load float, ptr %t53, align 4
  %t55 = sitofp i32 11 to float
  %t56 = fmul float %t54, %t55
  %t57 = fadd float %t47, %t56
  %t58 = sext i32 0 to i64
  %t59 = mul i64 %t58, 16
  %t60 = getelementptr inbounds i8, ptr %v21, i64 %t59
  %t61 = sext i32 1 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = load float, ptr %t63, align 4
  %t65 = sitofp i32 13 to float
  %t66 = fmul float %t64, %t65
  %t67 = fadd float %t57, %t66
  %t68 = sext i32 1 to i64
  %t69 = mul i64 %t68, 16
  %t70 = getelementptr inbounds i8, ptr %v21, i64 %t69
  %t71 = sext i32 0 to i64
  %t72 = mul i64 %t71, 4
  %t73 = getelementptr inbounds i8, ptr %t70, i64 %t72
  %t74 = load float, ptr %t73, align 4
  %t75 = sitofp i32 17 to float
  %t76 = fmul float %t74, %t75
  %t77 = fadd float %t67, %t76
  %t78 = fptosi float %t77 to i32
  ret i32 %t78
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

