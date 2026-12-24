target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local <4 x float> @"?shuffle@@YA?AT__m128@@T1@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v15 = alloca <4 x float>, align 16
  %v16 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v15, align 1
  store <4 x float> %a1, ptr %v16, align 1
  %t0 = load <4 x float>, ptr %v15, align 1
  %t1 = load <4 x float>, ptr %v16, align 1
  %t2 = shufflevector <4 x float> %t0, <4 x float> %t1, <4 x i32> <i32 3, i32 2, i32 5, i32 4>
  ret <4 x float> %t2
}

define dso_local <4 x float> @"?swizzle@@YA?AT__m128@@T1@@Z"(<4 x float> %a0) {
L0:
  %v18 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v18, align 1
  %t0 = load <4 x float>, ptr %v18, align 1
  %t1 = load <4 x float>, ptr %v18, align 1
  %t2 = shufflevector <4 x float> %t0, <4 x float> %t1, <4 x i32> <i32 1, i32 2, i32 4, i32 7>
  ret <4 x float> %t2
}

define dso_local <2 x double> @"?shuffle2@@YA?AU__m128d@@U1@0@Z"(<2 x double> %a0, <2 x double> %a1) {
L0:
  %v20 = alloca <2 x double>, align 16
  %v21 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v20, align 1
  store <2 x double> %a1, ptr %v21, align 1
  %t0 = load <2 x double>, ptr %v20, align 1
  %t1 = load <2 x double>, ptr %v21, align 1
  %t2 = shufflevector <2 x double> %t0, <2 x double> %t1, <2 x i32> <i32 1, i32 2>
  ret <2 x double> %t2
}

define dso_local <4 x float> @"?pick@@YA?AT__m128@@T1@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v23 = alloca <4 x float>, align 16
  %v24 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v23, align 1
  store <4 x float> %a1, ptr %v24, align 1
  %t0 = load <4 x float>, ptr %v23, align 1
  %t1 = load <4 x float>, ptr %v24, align 1
  %t2 = shufflevector <4 x float> %t0, <4 x float> %t1, <4 x i32> <i32 0, i32 5, i32 2, i32 7>
  ret <4 x float> %t2
}

define dso_local <4 x float> @"?spread@@YA?AT__m128@@T1@@Z"(<4 x float> %a0) {
L0:
  %v26 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v26, align 1
  %t0 = load <4 x float>, ptr %v26, align 1
  %t1 = load <4 x float>, ptr %v26, align 1
  %t2 = shufflevector <4 x float> %t0, <4 x float> %t1, <4 x i32> <i32 1, i32 1, i32 poison, i32 3>
  ret <4 x float> %t2
}

define dso_local <2 x float> @"?low@@YA?AT?$__vector@M$01@__clang@@T__m128@@@Z"(<4 x float> %a0) {
L0:
  %v28 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v28, align 1
  %t0 = load <4 x float>, ptr %v28, align 1
  %t1 = load <4 x float>, ptr %v28, align 1
  %t2 = shufflevector <4 x float> %t0, <4 x float> %t1, <2 x i32> <i32 0, i32 1>
  ret <2 x float> %t2
}

define dso_local <4 x float> @"?roots@@YA?AT__m128@@T1@@Z"(<4 x float> %a0) {
L0:
  %v30 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v30, align 1
  %t0 = load <4 x float>, ptr %v30, align 1
  %t1 = call <4 x float> @llvm.sqrt.v4f32(<4 x float> %t0)
  ret <4 x float> %t1
}

define dso_local <2 x double> @"?roots2@@YA?AU__m128d@@U1@@Z"(<2 x double> %a0) {
L0:
  %v32 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v32, align 1
  %t0 = load <2 x double>, ptr %v32, align 1
  %t1 = call <2 x double> @llvm.sqrt.v2f64(<2 x double> %t0)
  ret <2 x double> %t1
}

define dso_local <4 x i32> @"?less@@YA?AT?$__vector@H$03@__clang@@T__m128@@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v34 = alloca <4 x float>, align 16
  %v35 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v34, align 1
  store <4 x float> %a1, ptr %v35, align 1
  %t0 = load <4 x float>, ptr %v34, align 1
  %t1 = load <4 x float>, ptr %v35, align 1
  %t2 = fcmp olt <4 x float> %t0, %t1
  %t3 = sext <4 x i1> %t2 to <4 x i32>
  %t4 = bitcast <4 x i32> %t3 to <4 x float>
  %t5 = bitcast <4 x float> %t4 to <4 x i32>
  ret <4 x i32> %t5
}

define dso_local <4 x i32> @"?unequal@@YA?AT?$__vector@H$03@__clang@@T__m128@@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v37 = alloca <4 x float>, align 16
  %v38 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v37, align 1
  store <4 x float> %a1, ptr %v38, align 1
  %t0 = load <4 x float>, ptr %v37, align 1
  %t1 = load <4 x float>, ptr %v38, align 1
  %t2 = fcmp une <4 x float> %t0, %t1
  %t3 = sext <4 x i1> %t2 to <4 x i32>
  %t4 = bitcast <4 x i32> %t3 to <4 x float>
  %t5 = bitcast <4 x float> %t4 to <4 x i32>
  ret <4 x i32> %t5
}

define dso_local <4 x i32> @"?not_less@@YA?AT?$__vector@H$03@__clang@@T__m128@@0@Z"(<4 x float> %a0, <4 x float> %a1) {
L0:
  %v40 = alloca <4 x float>, align 16
  %v41 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v40, align 1
  store <4 x float> %a1, ptr %v41, align 1
  %t0 = load <4 x float>, ptr %v40, align 1
  %t1 = load <4 x float>, ptr %v41, align 1
  %t2 = fcmp uge <4 x float> %t0, %t1
  %t3 = sext <4 x i1> %t2 to <4 x i32>
  %t4 = bitcast <4 x i32> %t3 to <4 x float>
  %t5 = bitcast <4 x float> %t4 to <4 x i32>
  ret <4 x i32> %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca <4 x float>, align 16
  %v45 = alloca <4 x float>, align 16
  %v46 = alloca <4 x float>, align 16
  %v47 = alloca <4 x float>, align 16
  %v48 = alloca <2 x double>, align 16
  %v49 = alloca <2 x double>, align 16
  %v50 = alloca <2 x double>, align 16
  %v51 = alloca <4 x float>, align 16
  %v52 = alloca <4 x float>, align 16
  %v53 = alloca <2 x float>, align 8
  %v54 = alloca <4 x float>, align 16
  %v55 = alloca <4 x float>, align 16
  %v56 = alloca <2 x double>, align 16
  %v57 = alloca <2 x double>, align 16
  %v58 = alloca <4 x float>, align 16
  %v59 = alloca <4 x i32>, align 16
  %v60 = alloca <4 x i32>, align 16
  %v61 = alloca <4 x i32>, align 16
  store <4 x float> zeroinitializer, ptr %v44, align 1
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v44, align 4
  %t1 = sitofp i32 2 to float
  %t2 = getelementptr inbounds i8, ptr %v44, i64 4
  store float %t1, ptr %t2, align 4
  %t3 = sitofp i32 3 to float
  %t4 = getelementptr inbounds i8, ptr %v44, i64 8
  store float %t3, ptr %t4, align 4
  %t5 = sitofp i32 4 to float
  %t6 = getelementptr inbounds i8, ptr %v44, i64 12
  store float %t5, ptr %t6, align 4
  store <4 x float> zeroinitializer, ptr %v45, align 1
  %t7 = sitofp i32 10 to float
  store float %t7, ptr %v45, align 4
  %t8 = sitofp i32 20 to float
  %t9 = getelementptr inbounds i8, ptr %v45, i64 4
  store float %t8, ptr %t9, align 4
  %t10 = sitofp i32 30 to float
  %t11 = getelementptr inbounds i8, ptr %v45, i64 8
  store float %t10, ptr %t11, align 4
  %t12 = sitofp i32 40 to float
  %t13 = getelementptr inbounds i8, ptr %v45, i64 12
  store float %t12, ptr %t13, align 4
  %t14 = load <4 x float>, ptr %v45, align 1
  %t15 = load <4 x float>, ptr %v44, align 1
  %t16 = call <4 x float> @"?shuffle@@YA?AT__m128@@T1@0@Z"(<4 x float> %t15, <4 x float> %t14)
  store <4 x float> %t16, ptr %v46, align 1
  %t17 = load <4 x float>, ptr %v44, align 1
  %t18 = call <4 x float> @"?swizzle@@YA?AT__m128@@T1@@Z"(<4 x float> %t17)
  store <4 x float> %t18, ptr %v47, align 1
  store <2 x double> zeroinitializer, ptr %v48, align 1
  store double 0x3FF8000000000000, ptr %v48, align 8
  %t19 = getelementptr inbounds i8, ptr %v48, i64 8
  store double 0x4004000000000000, ptr %t19, align 8
  store <2 x double> zeroinitializer, ptr %v49, align 1
  store double 0x400C000000000000, ptr %v49, align 8
  %t20 = getelementptr inbounds i8, ptr %v49, i64 8
  store double 0x4012000000000000, ptr %t20, align 8
  %t21 = load <2 x double>, ptr %v49, align 1
  %t22 = load <2 x double>, ptr %v48, align 1
  %t23 = call <2 x double> @"?shuffle2@@YA?AU__m128d@@U1@0@Z"(<2 x double> %t22, <2 x double> %t21)
  store <2 x double> %t23, ptr %v50, align 1
  %t24 = load <4 x float>, ptr %v45, align 1
  %t25 = load <4 x float>, ptr %v44, align 1
  %t26 = call <4 x float> @"?pick@@YA?AT__m128@@T1@0@Z"(<4 x float> %t25, <4 x float> %t24)
  store <4 x float> %t26, ptr %v51, align 1
  %t27 = load <4 x float>, ptr %v44, align 1
  %t28 = call <4 x float> @"?spread@@YA?AT__m128@@T1@@Z"(<4 x float> %t27)
  store <4 x float> %t28, ptr %v52, align 1
  %t29 = load <4 x float>, ptr %v45, align 1
  %t30 = call <2 x float> @"?low@@YA?AT?$__vector@M$01@__clang@@T__m128@@@Z"(<4 x float> %t29)
  store <2 x float> %t30, ptr %v53, align 1
  store <4 x float> zeroinitializer, ptr %v54, align 1
  %t31 = sitofp i32 4 to float
  store float %t31, ptr %v54, align 4
  %t32 = sitofp i32 9 to float
  %t33 = getelementptr inbounds i8, ptr %v54, i64 4
  store float %t32, ptr %t33, align 4
  %t34 = sitofp i32 16 to float
  %t35 = getelementptr inbounds i8, ptr %v54, i64 8
  store float %t34, ptr %t35, align 4
  %t36 = sitofp i32 25 to float
  %t37 = getelementptr inbounds i8, ptr %v54, i64 12
  store float %t36, ptr %t37, align 4
  %t38 = load <4 x float>, ptr %v54, align 1
  %t39 = call <4 x float> @"?roots@@YA?AT__m128@@T1@@Z"(<4 x float> %t38)
  store <4 x float> %t39, ptr %v55, align 1
  store <2 x double> zeroinitializer, ptr %v56, align 1
  store double 0x4002000000000000, ptr %v56, align 8
  %t40 = sitofp i32 100 to double
  %t41 = getelementptr inbounds i8, ptr %v56, i64 8
  store double %t40, ptr %t41, align 8
  %t42 = load <2 x double>, ptr %v56, align 1
  %t43 = call <2 x double> @"?roots2@@YA?AU__m128d@@U1@@Z"(<2 x double> %t42)
  store <2 x double> %t43, ptr %v57, align 1
  store <4 x float> zeroinitializer, ptr %v58, align 1
  %t44 = sitofp i32 1 to float
  store float %t44, ptr %v58, align 4
  %t45 = sitofp i32 20 to float
  %t46 = getelementptr inbounds i8, ptr %v58, i64 4
  store float %t45, ptr %t46, align 4
  %t47 = sitofp i32 3 to float
  %t48 = getelementptr inbounds i8, ptr %v58, i64 8
  store float %t47, ptr %t48, align 4
  %t49 = sitofp i32 0 to float
  %t50 = getelementptr inbounds i8, ptr %v58, i64 12
  store float %t49, ptr %t50, align 4
  %t51 = load <4 x float>, ptr %v58, align 1
  %t52 = load <4 x float>, ptr %v44, align 1
  %t53 = call <4 x i32> @"?less@@YA?AT?$__vector@H$03@__clang@@T__m128@@0@Z"(<4 x float> %t52, <4 x float> %t51)
  store <4 x i32> %t53, ptr %v59, align 1
  %t54 = load <4 x float>, ptr %v58, align 1
  %t55 = load <4 x float>, ptr %v44, align 1
  %t56 = call <4 x i32> @"?unequal@@YA?AT?$__vector@H$03@__clang@@T__m128@@0@Z"(<4 x float> %t55, <4 x float> %t54)
  store <4 x i32> %t56, ptr %v60, align 1
  %t57 = load <4 x float>, ptr %v58, align 1
  %t58 = load <4 x float>, ptr %v44, align 1
  %t59 = call <4 x i32> @"?not_less@@YA?AT?$__vector@H$03@__clang@@T__m128@@0@Z"(<4 x float> %t58, <4 x float> %t57)
  store <4 x i32> %t59, ptr %v61, align 1
  %t60 = sext i32 0 to i64
  %t61 = mul i64 %t60, 4
  %t62 = getelementptr inbounds i8, ptr %v46, i64 %t61
  %t63 = load float, ptr %t62, align 4
  %t64 = sext i32 1 to i64
  %t65 = mul i64 %t64, 4
  %t66 = getelementptr inbounds i8, ptr %v46, i64 %t65
  %t67 = load float, ptr %t66, align 4
  %t68 = sitofp i32 2 to float
  %t69 = fmul float %t67, %t68
  %t70 = fadd float %t63, %t69
  %t71 = sext i32 2 to i64
  %t72 = mul i64 %t71, 4
  %t73 = getelementptr inbounds i8, ptr %v46, i64 %t72
  %t74 = load float, ptr %t73, align 4
  %t75 = sitofp i32 3 to float
  %t76 = fmul float %t74, %t75
  %t77 = fadd float %t70, %t76
  %t78 = sext i32 3 to i64
  %t79 = mul i64 %t78, 4
  %t80 = getelementptr inbounds i8, ptr %v46, i64 %t79
  %t81 = load float, ptr %t80, align 4
  %t82 = sitofp i32 5 to float
  %t83 = fmul float %t81, %t82
  %t84 = fadd float %t77, %t83
  %t85 = fptosi float %t84 to i32
  %t86 = sext i32 0 to i64
  %t87 = mul i64 %t86, 4
  %t88 = getelementptr inbounds i8, ptr %v47, i64 %t87
  %t89 = load float, ptr %t88, align 4
  %t90 = sext i32 1 to i64
  %t91 = mul i64 %t90, 4
  %t92 = getelementptr inbounds i8, ptr %v47, i64 %t91
  %t93 = load float, ptr %t92, align 4
  %t94 = sitofp i32 2 to float
  %t95 = fmul float %t93, %t94
  %t96 = fadd float %t89, %t95
  %t97 = sext i32 2 to i64
  %t98 = mul i64 %t97, 4
  %t99 = getelementptr inbounds i8, ptr %v47, i64 %t98
  %t100 = load float, ptr %t99, align 4
  %t101 = sitofp i32 3 to float
  %t102 = fmul float %t100, %t101
  %t103 = fadd float %t96, %t102
  %t104 = sext i32 3 to i64
  %t105 = mul i64 %t104, 4
  %t106 = getelementptr inbounds i8, ptr %v47, i64 %t105
  %t107 = load float, ptr %t106, align 4
  %t108 = sitofp i32 5 to float
  %t109 = fmul float %t107, %t108
  %t110 = fadd float %t103, %t109
  %t111 = fptosi float %t110 to i32
  %t112 = add nsw i32 %t85, %t111
  %t113 = sext i32 0 to i64
  %t114 = mul i64 %t113, 8
  %t115 = getelementptr inbounds i8, ptr %v50, i64 %t114
  %t116 = load double, ptr %t115, align 8
  %t117 = sitofp i32 10 to double
  %t118 = fmul double %t116, %t117
  %t119 = sext i32 1 to i64
  %t120 = mul i64 %t119, 8
  %t121 = getelementptr inbounds i8, ptr %v50, i64 %t120
  %t122 = load double, ptr %t121, align 8
  %t123 = sitofp i32 100 to double
  %t124 = fmul double %t122, %t123
  %t125 = fadd double %t118, %t124
  %t126 = fptosi double %t125 to i32
  %t127 = add nsw i32 %t112, %t126
  %t128 = sext i32 0 to i64
  %t129 = mul i64 %t128, 4
  %t130 = getelementptr inbounds i8, ptr %v51, i64 %t129
  %t131 = load float, ptr %t130, align 4
  %t132 = sext i32 1 to i64
  %t133 = mul i64 %t132, 4
  %t134 = getelementptr inbounds i8, ptr %v51, i64 %t133
  %t135 = load float, ptr %t134, align 4
  %t136 = fadd float %t131, %t135
  %t137 = sext i32 2 to i64
  %t138 = mul i64 %t137, 4
  %t139 = getelementptr inbounds i8, ptr %v51, i64 %t138
  %t140 = load float, ptr %t139, align 4
  %t141 = fadd float %t136, %t140
  %t142 = sext i32 3 to i64
  %t143 = mul i64 %t142, 4
  %t144 = getelementptr inbounds i8, ptr %v51, i64 %t143
  %t145 = load float, ptr %t144, align 4
  %t146 = fadd float %t141, %t145
  %t147 = fptosi float %t146 to i32
  %t148 = add nsw i32 %t127, %t147
  %t149 = sext i32 0 to i64
  %t150 = mul i64 %t149, 4
  %t151 = getelementptr inbounds i8, ptr %v52, i64 %t150
  %t152 = load float, ptr %t151, align 4
  %t153 = sext i32 1 to i64
  %t154 = mul i64 %t153, 4
  %t155 = getelementptr inbounds i8, ptr %v52, i64 %t154
  %t156 = load float, ptr %t155, align 4
  %t157 = fadd float %t152, %t156
  %t158 = sext i32 3 to i64
  %t159 = mul i64 %t158, 4
  %t160 = getelementptr inbounds i8, ptr %v52, i64 %t159
  %t161 = load float, ptr %t160, align 4
  %t162 = fadd float %t157, %t161
  %t163 = fptosi float %t162 to i32
  %t164 = add nsw i32 %t148, %t163
  %t165 = sext i32 0 to i64
  %t166 = mul i64 %t165, 4
  %t167 = getelementptr inbounds i8, ptr %v53, i64 %t166
  %t168 = load float, ptr %t167, align 4
  %t169 = sext i32 1 to i64
  %t170 = mul i64 %t169, 4
  %t171 = getelementptr inbounds i8, ptr %v53, i64 %t170
  %t172 = load float, ptr %t171, align 4
  %t173 = fadd float %t168, %t172
  %t174 = fptosi float %t173 to i32
  %t175 = add nsw i32 %t164, %t174
  %t176 = sext i32 0 to i64
  %t177 = mul i64 %t176, 4
  %t178 = getelementptr inbounds i8, ptr %v55, i64 %t177
  %t179 = load float, ptr %t178, align 4
  %t180 = sext i32 1 to i64
  %t181 = mul i64 %t180, 4
  %t182 = getelementptr inbounds i8, ptr %v55, i64 %t181
  %t183 = load float, ptr %t182, align 4
  %t184 = sitofp i32 2 to float
  %t185 = fmul float %t183, %t184
  %t186 = fadd float %t179, %t185
  %t187 = sext i32 2 to i64
  %t188 = mul i64 %t187, 4
  %t189 = getelementptr inbounds i8, ptr %v55, i64 %t188
  %t190 = load float, ptr %t189, align 4
  %t191 = sitofp i32 3 to float
  %t192 = fmul float %t190, %t191
  %t193 = fadd float %t186, %t192
  %t194 = sext i32 3 to i64
  %t195 = mul i64 %t194, 4
  %t196 = getelementptr inbounds i8, ptr %v55, i64 %t195
  %t197 = load float, ptr %t196, align 4
  %t198 = sitofp i32 5 to float
  %t199 = fmul float %t197, %t198
  %t200 = fadd float %t193, %t199
  %t201 = fptosi float %t200 to i32
  %t202 = add nsw i32 %t175, %t201
  %t203 = sext i32 0 to i64
  %t204 = mul i64 %t203, 8
  %t205 = getelementptr inbounds i8, ptr %v57, i64 %t204
  %t206 = load double, ptr %t205, align 8
  %t207 = sitofp i32 10 to double
  %t208 = fmul double %t206, %t207
  %t209 = sext i32 1 to i64
  %t210 = mul i64 %t209, 8
  %t211 = getelementptr inbounds i8, ptr %v57, i64 %t210
  %t212 = load double, ptr %t211, align 8
  %t213 = fadd double %t208, %t212
  %t214 = fptosi double %t213 to i32
  %t215 = add nsw i32 %t202, %t214
  %t216 = sext i32 0 to i64
  %t217 = mul i64 %t216, 4
  %t218 = getelementptr inbounds i8, ptr %v59, i64 %t217
  %t219 = load i32, ptr %t218, align 4
  %t220 = add nsw i32 %t215, %t219
  %t221 = sext i32 1 to i64
  %t222 = mul i64 %t221, 4
  %t223 = getelementptr inbounds i8, ptr %v59, i64 %t222
  %t224 = load i32, ptr %t223, align 4
  %t225 = mul nsw i32 %t224, 2
  %t226 = add nsw i32 %t220, %t225
  %t227 = sext i32 2 to i64
  %t228 = mul i64 %t227, 4
  %t229 = getelementptr inbounds i8, ptr %v59, i64 %t228
  %t230 = load i32, ptr %t229, align 4
  %t231 = mul nsw i32 %t230, 4
  %t232 = add nsw i32 %t226, %t231
  %t233 = sext i32 3 to i64
  %t234 = mul i64 %t233, 4
  %t235 = getelementptr inbounds i8, ptr %v59, i64 %t234
  %t236 = load i32, ptr %t235, align 4
  %t237 = mul nsw i32 %t236, 8
  %t238 = add nsw i32 %t232, %t237
  %t239 = sext i32 0 to i64
  %t240 = mul i64 %t239, 4
  %t241 = getelementptr inbounds i8, ptr %v60, i64 %t240
  %t242 = load i32, ptr %t241, align 4
  %t243 = mul nsw i32 %t242, 16
  %t244 = add nsw i32 %t238, %t243
  %t245 = sext i32 1 to i64
  %t246 = mul i64 %t245, 4
  %t247 = getelementptr inbounds i8, ptr %v60, i64 %t246
  %t248 = load i32, ptr %t247, align 4
  %t249 = mul nsw i32 %t248, 32
  %t250 = add nsw i32 %t244, %t249
  %t251 = sext i32 2 to i64
  %t252 = mul i64 %t251, 4
  %t253 = getelementptr inbounds i8, ptr %v60, i64 %t252
  %t254 = load i32, ptr %t253, align 4
  %t255 = mul nsw i32 %t254, 64
  %t256 = add nsw i32 %t250, %t255
  %t257 = sext i32 3 to i64
  %t258 = mul i64 %t257, 4
  %t259 = getelementptr inbounds i8, ptr %v60, i64 %t258
  %t260 = load i32, ptr %t259, align 4
  %t261 = mul nsw i32 %t260, 128
  %t262 = add nsw i32 %t256, %t261
  %t263 = sext i32 0 to i64
  %t264 = mul i64 %t263, 4
  %t265 = getelementptr inbounds i8, ptr %v61, i64 %t264
  %t266 = load i32, ptr %t265, align 4
  %t267 = mul nsw i32 %t266, 256
  %t268 = add nsw i32 %t262, %t267
  %t269 = sext i32 1 to i64
  %t270 = mul i64 %t269, 4
  %t271 = getelementptr inbounds i8, ptr %v61, i64 %t270
  %t272 = load i32, ptr %t271, align 4
  %t273 = mul nsw i32 %t272, 512
  %t274 = add nsw i32 %t268, %t273
  ret i32 %t274
}

declare <4 x float> @llvm.sqrt.v4f32(<4 x float>)

declare <2 x double> @llvm.sqrt.v2f64(<2 x double>)

