target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?One@Constants@@3T__m128@@B" = comdat any

@"?One@Constants@@3T__m128@@B" = linkonce_odr dso_local constant [16 x i8] c"\00\00\80?\00\00\80?\00\00\80?\00\00\80?", comdat, align 16

$"?Ramp@Constants@@3T__m128@@B" = comdat any

@"?Ramp@Constants@@3T__m128@@B" = linkonce_odr dso_local constant [16 x i8] c"\00\00\80?\00\00\00@\00\00@@\00\00\80@", comdat, align 16

$"?Mask@Constants@@3T?$__vector@H$03@__clang@@B" = comdat any

@"?Mask@Constants@@3T?$__vector@H$03@__clang@@B" = linkonce_odr dso_local constant [16 x i8] c"\FF\FF\FF\FF\00\00\00\00\FF\FF\FF\FF\00\00\00\00", comdat, align 16

$"?Twice@Constants@@3T__m128@@B" = comdat any

@"?Twice@Constants@@3T__m128@@B" = linkonce_odr dso_local constant [16 x i8] c"\00\00\C0@\00\00\00A\00\00 A\00\00@A", comdat, align 16

define dso_local <4 x float> @"?add_one@@YA?AT__m128@@T1@@Z"(<4 x float> %a0) {
L0:
  %v29 = alloca <4 x float>, align 1
  store <4 x float> %a0, ptr %v29, align 1
  %t0 = load <4 x float>, ptr %v29, align 1
  %t1 = call <4 x float> @"?make@@YA?AT__m128@@MMMM@Z"(float 0x3FF0000000000000, float 0x3FF0000000000000, float 0x3FF0000000000000, float 0x3FF0000000000000)
  %t2 = fadd <4 x float> %t0, %t1
  ret <4 x float> %t2
}

define dso_local <4 x float> @"?scaled@@YA?AT__m128@@T1@@Z"(<4 x float> %a0) {
L0:
  %v31 = alloca <4 x float>, align 1
  store <4 x float> %a0, ptr %v31, align 1
  %t0 = load <4 x float>, ptr %v31, align 1
  %t1 = call <4 x float> @"?make@@YA?AT__m128@@MMMM@Z"(float 0x3FF0000000000000, float 0x4000000000000000, float 0x4008000000000000, float 0x4010000000000000)
  %t2 = fmul <4 x float> %t0, %t1
  %t3 = fmul float 0x4000000000000000, 0x4008000000000000
  %t4 = call <4 x float> @"?make@@YA?AT__m128@@MMMM@Z"(float %t3, float 0x4020000000000000, float 0x4024000000000000, float 0x4028000000000000)
  %t5 = fadd <4 x float> %t2, %t4
  ret <4 x float> %t5
}

define dso_local <4 x i32> @"?masked@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %a0) {
L0:
  %v33 = alloca <4 x i32>, align 1
  store <4 x i32> %a0, ptr %v33, align 1
  %t0 = load <4 x i32>, ptr %v33, align 1
  %t1 = xor i32 0, -1
  %t2 = xor i32 0, -1
  %t3 = call <4 x i32> @"?make_i@@YA?AT?$__vector@H$03@__clang@@HHHH@Z"(i32 %t1, i32 0, i32 %t2, i32 0)
  %t4 = and <4 x i32> %t0, %t3
  ret <4 x i32> %t4
}

define dso_local float @"?through_reference@@YAMAEBT__m128@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load float, ptr %t3, align 4
  ret float %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 16
  %v38 = alloca <4 x float>, align 16
  %v39 = alloca <4 x float>, align 16
  %v40 = alloca <4 x float>, align 16
  %v41 = alloca <4 x i32>, align 16
  %v42 = alloca <4 x i32>, align 16
  %v43 = alloca <4 x float>, align 16
  %v44 = alloca <4 x i32>, align 16
  store <4 x float> zeroinitializer, ptr %v38, align 1
  %t0 = sitofp i32 10 to float
  store float %t0, ptr %v38, align 4
  %t1 = sitofp i32 20 to float
  %t2 = getelementptr inbounds i8, ptr %v38, i64 4
  store float %t1, ptr %t2, align 4
  %t3 = sitofp i32 30 to float
  %t4 = getelementptr inbounds i8, ptr %v38, i64 8
  store float %t3, ptr %t4, align 4
  %t5 = sitofp i32 40 to float
  %t6 = getelementptr inbounds i8, ptr %v38, i64 12
  store float %t5, ptr %t6, align 4
  %t7 = load <4 x float>, ptr %v38, align 1
  %t8 = call <4 x float> @"?add_one@@YA?AT__m128@@T1@@Z"(<4 x float> %t7)
  store <4 x float> %t8, ptr %v39, align 1
  %t9 = load <4 x float>, ptr %v38, align 1
  %t10 = call <4 x float> @"?scaled@@YA?AT__m128@@T1@@Z"(<4 x float> %t9)
  store <4 x float> %t10, ptr %v40, align 1
  store <4 x i32> zeroinitializer, ptr %v41, align 1
  store i32 7, ptr %v41, align 4
  %t11 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 7, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 7, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v41, i64 12
  store i32 7, ptr %t13, align 4
  %t14 = load <4 x i32>, ptr %v41, align 1
  %t15 = call <4 x i32> @"?masked@@YA?AT?$__vector@H$03@__clang@@T12@@Z"(<4 x i32> %t14)
  store <4 x i32> %t15, ptr %v42, align 1
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v38, i64 %t17
  %t19 = load float, ptr %t18, align 4
  %t20 = sitofp i32 0 to float
  %t21 = sitofp i32 0 to float
  %t22 = sitofp i32 0 to float
  %t23 = call <4 x float> @"?make@@YA?AT__m128@@MMMM@Z"(float %t19, float %t20, float %t21, float %t22)
  store <4 x float> %t23, ptr %v43, align 1
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %v42, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = call <4 x i32> @"?make_i@@YA?AT?$__vector@H$03@__clang@@HHHH@Z"(i32 %t27, i32 0, i32 0, i32 0)
  store <4 x i32> %t28, ptr %v44, align 1
  %t29 = sext i32 0 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %v43, i64 %t30
  %t32 = load float, ptr %t31, align 4
  %t33 = fptosi float %t32 to i32
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %v44, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t33, %t37
  %t39 = sext i32 0 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %v39, i64 %t40
  %t42 = load float, ptr %t41, align 4
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr %v39, i64 %t44
  %t46 = load float, ptr %t45, align 4
  %t47 = fadd float %t42, %t46
  %t48 = sext i32 2 to i64
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr %v39, i64 %t49
  %t51 = load float, ptr %t50, align 4
  %t52 = fadd float %t47, %t51
  %t53 = sext i32 3 to i64
  %t54 = mul i64 %t53, 4
  %t55 = getelementptr inbounds i8, ptr %v39, i64 %t54
  %t56 = load float, ptr %t55, align 4
  %t57 = fadd float %t52, %t56
  %t58 = fptosi float %t57 to i32
  %t59 = add nsw i32 %t38, %t58
  %t60 = sext i32 0 to i64
  %t61 = mul i64 %t60, 4
  %t62 = getelementptr inbounds i8, ptr %v40, i64 %t61
  %t63 = load float, ptr %t62, align 4
  %t64 = sext i32 1 to i64
  %t65 = mul i64 %t64, 4
  %t66 = getelementptr inbounds i8, ptr %v40, i64 %t65
  %t67 = load float, ptr %t66, align 4
  %t68 = sitofp i32 2 to float
  %t69 = fmul float %t67, %t68
  %t70 = fadd float %t63, %t69
  %t71 = sext i32 2 to i64
  %t72 = mul i64 %t71, 4
  %t73 = getelementptr inbounds i8, ptr %v40, i64 %t72
  %t74 = load float, ptr %t73, align 4
  %t75 = sitofp i32 3 to float
  %t76 = fmul float %t74, %t75
  %t77 = fadd float %t70, %t76
  %t78 = sext i32 3 to i64
  %t79 = mul i64 %t78, 4
  %t80 = getelementptr inbounds i8, ptr %v40, i64 %t79
  %t81 = load float, ptr %t80, align 4
  %t82 = sitofp i32 4 to float
  %t83 = fmul float %t81, %t82
  %t84 = fadd float %t77, %t83
  %t85 = fptosi float %t84 to i32
  %t86 = add nsw i32 %t59, %t85
  %t87 = sext i32 0 to i64
  %t88 = mul i64 %t87, 4
  %t89 = getelementptr inbounds i8, ptr %v42, i64 %t88
  %t90 = load i32, ptr %t89, align 4
  %t91 = add nsw i32 %t86, %t90
  %t92 = sext i32 1 to i64
  %t93 = mul i64 %t92, 4
  %t94 = getelementptr inbounds i8, ptr %v42, i64 %t93
  %t95 = load i32, ptr %t94, align 4
  %t96 = mul nsw i32 %t95, 10
  %t97 = add nsw i32 %t91, %t96
  %t98 = sext i32 2 to i64
  %t99 = mul i64 %t98, 4
  %t100 = getelementptr inbounds i8, ptr %v42, i64 %t99
  %t101 = load i32, ptr %t100, align 4
  %t102 = mul nsw i32 %t101, 100
  %t103 = add nsw i32 %t97, %t102
  %t104 = sext i32 3 to i64
  %t105 = mul i64 %t104, 4
  %t106 = getelementptr inbounds i8, ptr %v42, i64 %t105
  %t107 = load i32, ptr %t106, align 4
  %t108 = mul nsw i32 %t107, 1000
  %t109 = add nsw i32 %t103, %t108
  %t110 = call <4 x float> @"?make@@YA?AT__m128@@MMMM@Z"(float 0x3FF0000000000000, float 0x4000000000000000, float 0x4008000000000000, float 0x4010000000000000)
  store <4 x float> %t110, ptr %m0, align 1
  %t111 = call float @"?through_reference@@YAMAEBT__m128@@@Z"(ptr %m0)
  %t112 = fptosi float %t111 to i32
  %t113 = mul nsw i32 %t112, 5000
  %t114 = add nsw i32 %t109, %t113
  %t115 = sitofp i32 4 to float
  %t116 = fmul float 0x3FE0000000000000, %t115
  %t117 = fptosi float %t116 to i32
  %t118 = add nsw i32 %t114, %t117
  ret i32 %t118
}

define linkonce_odr dso_local <4 x float> @"?make@@YA?AT__m128@@MMMM@Z"(float %a0, float %a1, float %a2, float %a3) comdat {
L0:
  %v13 = alloca float, align 4
  %v14 = alloca float, align 4
  %v15 = alloca float, align 4
  %v16 = alloca float, align 4
  store float %a0, ptr %v13, align 4
  store float %a1, ptr %v14, align 4
  store float %a2, ptr %v15, align 4
  store float %a3, ptr %v16, align 4
  %t0 = load float, ptr %v13, align 4
  %t1 = insertelement <4 x float> zeroinitializer, float %t0, i32 0
  %t2 = load float, ptr %v14, align 4
  %t3 = insertelement <4 x float> %t1, float %t2, i32 1
  %t4 = load float, ptr %v15, align 4
  %t5 = insertelement <4 x float> %t3, float %t4, i32 2
  %t6 = load float, ptr %v16, align 4
  %t7 = insertelement <4 x float> %t5, float %t6, i32 3
  ret <4 x float> %t7
}

$"?make@@YA?AT__m128@@MMMM@Z" = comdat any

define linkonce_odr dso_local <4 x i32> @"?make_i@@YA?AT?$__vector@H$03@__clang@@HHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  store i32 %a2, ptr %v20, align 4
  store i32 %a3, ptr %v21, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = insertelement <4 x i32> zeroinitializer, i32 %t0, i32 0
  %t2 = load i32, ptr %v19, align 4
  %t3 = insertelement <4 x i32> %t1, i32 %t2, i32 1
  %t4 = load i32, ptr %v20, align 4
  %t5 = insertelement <4 x i32> %t3, i32 %t4, i32 2
  %t6 = load i32, ptr %v21, align 4
  %t7 = insertelement <4 x i32> %t5, i32 %t6, i32 3
  ret <4 x i32> %t7
}

$"?make_i@@YA?AT?$__vector@H$03@__clang@@HHHH@Z" = comdat any

