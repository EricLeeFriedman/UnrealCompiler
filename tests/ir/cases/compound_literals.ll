target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local <4 x float> @"?set@@YA?AT__m128@@MMMM@Z"(float %a0, float %a1, float %a2, float %a3) {
L0:
  %v18 = alloca float, align 4
  %v19 = alloca float, align 4
  %v20 = alloca float, align 4
  %v21 = alloca float, align 4
  store float %a0, ptr %v18, align 4
  store float %a1, ptr %v19, align 4
  store float %a2, ptr %v20, align 4
  store float %a3, ptr %v21, align 4
  %t0 = load float, ptr %v18, align 4
  %t1 = insertelement <4 x float> zeroinitializer, float %t0, i32 0
  %t2 = load float, ptr %v19, align 4
  %t3 = insertelement <4 x float> %t1, float %t2, i32 1
  %t4 = load float, ptr %v20, align 4
  %t5 = insertelement <4 x float> %t3, float %t4, i32 2
  %t6 = load float, ptr %v21, align 4
  %t7 = insertelement <4 x float> %t5, float %t6, i32 3
  ret <4 x float> %t7
}

define dso_local <4 x float> @"?first@@YA?AT__m128@@M@Z"(float %a0) {
L0:
  %v23 = alloca float, align 4
  store float %a0, ptr %v23, align 4
  %t0 = load float, ptr %v23, align 4
  %t1 = insertelement <4 x float> zeroinitializer, float %t0, i32 0
  ret <4 x float> %t1
}

define dso_local <4 x i32> @"?ints@@YA?AT?$__vector@H$03@__clang@@HF@Z"(i32 %a0, i16 %a1) {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i16, align 2
  store i32 %a0, ptr %v25, align 4
  store i16 %a1, ptr %v26, align 2
  %t0 = load i32, ptr %v25, align 4
  %t1 = insertelement <4 x i32> zeroinitializer, i32 %t0, i32 0
  %t2 = load i16, ptr %v26, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = insertelement <4 x i32> %t1, i32 %t3, i32 1
  %t5 = load i32, ptr %v25, align 4
  %t6 = load i16, ptr %v26, align 2
  %t7 = sext i16 %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  %t9 = insertelement <4 x i32> %t4, i32 %t8, i32 2
  %t10 = insertelement <4 x i32> %t9, i32 7, i32 3
  ret <4 x i32> %t10
}

define dso_local <2 x i64> @"?longs@@YA?AT__m128i@@H@Z"(i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = insertelement <2 x i64> zeroinitializer, i64 %t1, i32 0
  %t3 = sub nsw i32 0, 1
  %t4 = sext i32 %t3 to i64
  %t5 = insertelement <2 x i64> %t2, i64 %t4, i32 1
  ret <2 x i64> %t5
}

define dso_local i32 @"?number@@YAHH@Z"(i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?pair@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v32 = alloca i32, align 4
  %v34 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v32, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v32, align 4
  %t3 = mul nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %m0, i64 8, i1 false)
  %t4 = load i32, ptr %v34, align 4
  %t5 = getelementptr inbounds i8, ptr %v34, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca <4 x float>, align 16
  %v37 = alloca <4 x float>, align 16
  %v38 = alloca <4 x i32>, align 16
  %v39 = alloca <2 x i64>, align 16
  %t0 = sitofp i32 1 to float
  %t1 = sitofp i32 2 to float
  %t2 = sitofp i32 3 to float
  %t3 = sitofp i32 4 to float
  %t4 = call <4 x float> @"?set@@YA?AT__m128@@MMMM@Z"(float %t0, float %t1, float %t2, float %t3)
  store <4 x float> %t4, ptr %v36, align 1
  %t5 = sitofp i32 9 to float
  %t6 = call <4 x float> @"?first@@YA?AT__m128@@M@Z"(float %t5)
  store <4 x float> %t6, ptr %v37, align 1
  %t7 = sub nsw i32 0, 2
  %t8 = trunc i32 %t7 to i16
  %t9 = call <4 x i32> @"?ints@@YA?AT?$__vector@H$03@__clang@@HF@Z"(i32 5, i16 %t8)
  store <4 x i32> %t9, ptr %v38, align 1
  %t10 = call <2 x i64> @"?longs@@YA?AT__m128i@@H@Z"(i32 11)
  store <2 x i64> %t10, ptr %v39, align 1
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v36, i64 %t12
  %t14 = load float, ptr %t13, align 4
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v36, i64 %t16
  %t18 = load float, ptr %t17, align 4
  %t19 = sitofp i32 2 to float
  %t20 = fmul float %t18, %t19
  %t21 = fadd float %t14, %t20
  %t22 = sext i32 2 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %v36, i64 %t23
  %t25 = load float, ptr %t24, align 4
  %t26 = sitofp i32 3 to float
  %t27 = fmul float %t25, %t26
  %t28 = fadd float %t21, %t27
  %t29 = sext i32 3 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %v36, i64 %t30
  %t32 = load float, ptr %t31, align 4
  %t33 = sitofp i32 4 to float
  %t34 = fmul float %t32, %t33
  %t35 = fadd float %t28, %t34
  %t36 = fptosi float %t35 to i32
  %t37 = sext i32 0 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %v37, i64 %t38
  %t40 = load float, ptr %t39, align 4
  %t41 = sext i32 1 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %v37, i64 %t42
  %t44 = load float, ptr %t43, align 4
  %t45 = fadd float %t40, %t44
  %t46 = sext i32 3 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %v37, i64 %t47
  %t49 = load float, ptr %t48, align 4
  %t50 = fadd float %t45, %t49
  %t51 = fptosi float %t50 to i32
  %t52 = add nsw i32 %t36, %t51
  %t53 = sext i32 0 to i64
  %t54 = mul i64 %t53, 4
  %t55 = getelementptr inbounds i8, ptr %v38, i64 %t54
  %t56 = load i32, ptr %t55, align 4
  %t57 = add nsw i32 %t52, %t56
  %t58 = sext i32 1 to i64
  %t59 = mul i64 %t58, 4
  %t60 = getelementptr inbounds i8, ptr %v38, i64 %t59
  %t61 = load i32, ptr %t60, align 4
  %t62 = mul nsw i32 %t61, 3
  %t63 = add nsw i32 %t57, %t62
  %t64 = sext i32 2 to i64
  %t65 = mul i64 %t64, 4
  %t66 = getelementptr inbounds i8, ptr %v38, i64 %t65
  %t67 = load i32, ptr %t66, align 4
  %t68 = mul nsw i32 %t67, 5
  %t69 = add nsw i32 %t63, %t68
  %t70 = sext i32 3 to i64
  %t71 = mul i64 %t70, 4
  %t72 = getelementptr inbounds i8, ptr %v38, i64 %t71
  %t73 = load i32, ptr %t72, align 4
  %t74 = mul nsw i32 %t73, 7
  %t75 = add nsw i32 %t69, %t74
  %t76 = sext i32 0 to i64
  %t77 = mul i64 %t76, 8
  %t78 = getelementptr inbounds i8, ptr %v39, i64 %t77
  %t79 = load i64, ptr %t78, align 8
  %t80 = sext i32 1 to i64
  %t81 = mul i64 %t80, 8
  %t82 = getelementptr inbounds i8, ptr %v39, i64 %t81
  %t83 = load i64, ptr %t82, align 8
  %t84 = sext i32 100 to i64
  %t85 = mul nsw i64 %t83, %t84
  %t86 = add nsw i64 %t79, %t85
  %t87 = trunc i64 %t86 to i32
  %t88 = add nsw i32 %t75, %t87
  %t89 = call i32 @"?number@@YAHH@Z"(i32 4)
  %t90 = add nsw i32 %t88, %t89
  %t91 = call i32 @"?pair@@YAHH@Z"(i32 6)
  %t92 = add nsw i32 %t90, %t91
  ret i32 %t92
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

