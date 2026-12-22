target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?blends@@YAHXZ"() "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sse4.1" {
L0:
  %v15 = alloca <4 x float>, align 16
  %v16 = alloca <4 x float>, align 16
  %v17 = alloca <4 x float>, align 16
  %v18 = alloca <4 x float>, align 16
  %v19 = alloca <2 x double>, align 16
  %v20 = alloca <2 x double>, align 16
  %v21 = alloca <2 x double>, align 16
  %v22 = alloca <16 x i8>, align 16
  %v23 = alloca <16 x i8>, align 16
  %v24 = alloca <16 x i8>, align 16
  %v25 = alloca <16 x i8>, align 16
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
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
  store <4 x float> zeroinitializer, ptr %v16, align 1
  %t7 = sitofp i32 10 to float
  store float %t7, ptr %v16, align 4
  %t8 = sitofp i32 20 to float
  %t9 = getelementptr inbounds i8, ptr %v16, i64 4
  store float %t8, ptr %t9, align 4
  %t10 = sitofp i32 30 to float
  %t11 = getelementptr inbounds i8, ptr %v16, i64 8
  store float %t10, ptr %t11, align 4
  %t12 = sitofp i32 40 to float
  %t13 = getelementptr inbounds i8, ptr %v16, i64 12
  store float %t12, ptr %t13, align 4
  store <4 x float> zeroinitializer, ptr %v17, align 1
  %t14 = sub nsw i32 0, 1
  %t15 = sitofp i32 %t14 to float
  store float %t15, ptr %v17, align 4
  %t16 = sitofp i32 1 to float
  %t17 = getelementptr inbounds i8, ptr %v17, i64 4
  store float %t16, ptr %t17, align 4
  %t18 = fneg float 0x0000000000000000
  %t19 = getelementptr inbounds i8, ptr %v17, i64 8
  store float %t18, ptr %t19, align 4
  %t20 = sitofp i32 0 to float
  %t21 = getelementptr inbounds i8, ptr %v17, i64 12
  store float %t20, ptr %t21, align 4
  %t22 = load <4 x float>, ptr %v15, align 1
  %t23 = load <4 x float>, ptr %v16, align 1
  %t24 = load <4 x float>, ptr %v17, align 1
  %t25 = call <4 x float> @llvm.x86.sse41.blendvps(<4 x float> %t22, <4 x float> %t23, <4 x float> %t24)
  store <4 x float> %t25, ptr %v18, align 1
  store <2 x double> zeroinitializer, ptr %v19, align 1
  %t26 = sitofp i32 1 to double
  store double %t26, ptr %v19, align 8
  %t27 = sitofp i32 2 to double
  %t28 = getelementptr inbounds i8, ptr %v19, i64 8
  store double %t27, ptr %t28, align 8
  store <2 x double> zeroinitializer, ptr %v20, align 1
  %t29 = sitofp i32 5 to double
  store double %t29, ptr %v20, align 8
  %t30 = sitofp i32 6 to double
  %t31 = getelementptr inbounds i8, ptr %v20, i64 8
  store double %t30, ptr %t31, align 8
  %t32 = load <2 x double>, ptr %v19, align 1
  %t33 = load <2 x double>, ptr %v20, align 1
  %t34 = sitofp i32 0 to double
  %t35 = insertelement <2 x double> zeroinitializer, double %t34, i32 0
  %t36 = sub nsw i32 0, 3
  %t37 = sitofp i32 %t36 to double
  %t38 = insertelement <2 x double> %t35, double %t37, i32 1
  %t39 = call <2 x double> @llvm.x86.sse41.blendvpd(<2 x double> %t32, <2 x double> %t33, <2 x double> %t38)
  store <2 x double> %t39, ptr %v21, align 1
  store <16 x i8> zeroinitializer, ptr %v22, align 1
  %t40 = trunc i32 1 to i8
  store i8 %t40, ptr %v22, align 1
  %t41 = trunc i32 1 to i8
  %t42 = getelementptr inbounds i8, ptr %v22, i64 1
  store i8 %t41, ptr %t42, align 1
  %t43 = trunc i32 1 to i8
  %t44 = getelementptr inbounds i8, ptr %v22, i64 2
  store i8 %t43, ptr %t44, align 1
  %t45 = trunc i32 1 to i8
  %t46 = getelementptr inbounds i8, ptr %v22, i64 3
  store i8 %t45, ptr %t46, align 1
  %t47 = trunc i32 1 to i8
  %t48 = getelementptr inbounds i8, ptr %v22, i64 4
  store i8 %t47, ptr %t48, align 1
  %t49 = trunc i32 1 to i8
  %t50 = getelementptr inbounds i8, ptr %v22, i64 5
  store i8 %t49, ptr %t50, align 1
  %t51 = trunc i32 1 to i8
  %t52 = getelementptr inbounds i8, ptr %v22, i64 6
  store i8 %t51, ptr %t52, align 1
  %t53 = trunc i32 1 to i8
  %t54 = getelementptr inbounds i8, ptr %v22, i64 7
  store i8 %t53, ptr %t54, align 1
  %t55 = trunc i32 1 to i8
  %t56 = getelementptr inbounds i8, ptr %v22, i64 8
  store i8 %t55, ptr %t56, align 1
  %t57 = trunc i32 1 to i8
  %t58 = getelementptr inbounds i8, ptr %v22, i64 9
  store i8 %t57, ptr %t58, align 1
  %t59 = trunc i32 1 to i8
  %t60 = getelementptr inbounds i8, ptr %v22, i64 10
  store i8 %t59, ptr %t60, align 1
  %t61 = trunc i32 1 to i8
  %t62 = getelementptr inbounds i8, ptr %v22, i64 11
  store i8 %t61, ptr %t62, align 1
  %t63 = trunc i32 1 to i8
  %t64 = getelementptr inbounds i8, ptr %v22, i64 12
  store i8 %t63, ptr %t64, align 1
  %t65 = trunc i32 1 to i8
  %t66 = getelementptr inbounds i8, ptr %v22, i64 13
  store i8 %t65, ptr %t66, align 1
  %t67 = trunc i32 1 to i8
  %t68 = getelementptr inbounds i8, ptr %v22, i64 14
  store i8 %t67, ptr %t68, align 1
  %t69 = trunc i32 1 to i8
  %t70 = getelementptr inbounds i8, ptr %v22, i64 15
  store i8 %t69, ptr %t70, align 1
  store <16 x i8> zeroinitializer, ptr %v23, align 1
  %t71 = trunc i32 2 to i8
  store i8 %t71, ptr %v23, align 1
  %t72 = trunc i32 2 to i8
  %t73 = getelementptr inbounds i8, ptr %v23, i64 1
  store i8 %t72, ptr %t73, align 1
  %t74 = trunc i32 2 to i8
  %t75 = getelementptr inbounds i8, ptr %v23, i64 2
  store i8 %t74, ptr %t75, align 1
  %t76 = trunc i32 2 to i8
  %t77 = getelementptr inbounds i8, ptr %v23, i64 3
  store i8 %t76, ptr %t77, align 1
  %t78 = trunc i32 2 to i8
  %t79 = getelementptr inbounds i8, ptr %v23, i64 4
  store i8 %t78, ptr %t79, align 1
  %t80 = trunc i32 2 to i8
  %t81 = getelementptr inbounds i8, ptr %v23, i64 5
  store i8 %t80, ptr %t81, align 1
  %t82 = trunc i32 2 to i8
  %t83 = getelementptr inbounds i8, ptr %v23, i64 6
  store i8 %t82, ptr %t83, align 1
  %t84 = trunc i32 2 to i8
  %t85 = getelementptr inbounds i8, ptr %v23, i64 7
  store i8 %t84, ptr %t85, align 1
  %t86 = trunc i32 2 to i8
  %t87 = getelementptr inbounds i8, ptr %v23, i64 8
  store i8 %t86, ptr %t87, align 1
  %t88 = trunc i32 2 to i8
  %t89 = getelementptr inbounds i8, ptr %v23, i64 9
  store i8 %t88, ptr %t89, align 1
  %t90 = trunc i32 2 to i8
  %t91 = getelementptr inbounds i8, ptr %v23, i64 10
  store i8 %t90, ptr %t91, align 1
  %t92 = trunc i32 2 to i8
  %t93 = getelementptr inbounds i8, ptr %v23, i64 11
  store i8 %t92, ptr %t93, align 1
  %t94 = trunc i32 2 to i8
  %t95 = getelementptr inbounds i8, ptr %v23, i64 12
  store i8 %t94, ptr %t95, align 1
  %t96 = trunc i32 2 to i8
  %t97 = getelementptr inbounds i8, ptr %v23, i64 13
  store i8 %t96, ptr %t97, align 1
  %t98 = trunc i32 2 to i8
  %t99 = getelementptr inbounds i8, ptr %v23, i64 14
  store i8 %t98, ptr %t99, align 1
  %t100 = trunc i32 2 to i8
  %t101 = getelementptr inbounds i8, ptr %v23, i64 15
  store i8 %t100, ptr %t101, align 1
  store <16 x i8> zeroinitializer, ptr %v24, align 1
  %t102 = sub nsw i32 0, 1
  %t103 = trunc i32 %t102 to i8
  store i8 %t103, ptr %v24, align 1
  %t104 = trunc i32 0 to i8
  %t105 = getelementptr inbounds i8, ptr %v24, i64 1
  store i8 %t104, ptr %t105, align 1
  %t106 = sub nsw i32 0, 1
  %t107 = trunc i32 %t106 to i8
  %t108 = getelementptr inbounds i8, ptr %v24, i64 2
  store i8 %t107, ptr %t108, align 1
  %t109 = trunc i32 0 to i8
  %t110 = getelementptr inbounds i8, ptr %v24, i64 3
  store i8 %t109, ptr %t110, align 1
  %t111 = trunc i32 0 to i8
  %t112 = getelementptr inbounds i8, ptr %v24, i64 4
  store i8 %t111, ptr %t112, align 1
  %t113 = trunc i32 0 to i8
  %t114 = getelementptr inbounds i8, ptr %v24, i64 5
  store i8 %t113, ptr %t114, align 1
  %t115 = trunc i32 0 to i8
  %t116 = getelementptr inbounds i8, ptr %v24, i64 6
  store i8 %t115, ptr %t116, align 1
  %t117 = trunc i32 0 to i8
  %t118 = getelementptr inbounds i8, ptr %v24, i64 7
  store i8 %t117, ptr %t118, align 1
  %t119 = trunc i32 0 to i8
  %t120 = getelementptr inbounds i8, ptr %v24, i64 8
  store i8 %t119, ptr %t120, align 1
  %t121 = trunc i32 0 to i8
  %t122 = getelementptr inbounds i8, ptr %v24, i64 9
  store i8 %t121, ptr %t122, align 1
  %t123 = trunc i32 0 to i8
  %t124 = getelementptr inbounds i8, ptr %v24, i64 10
  store i8 %t123, ptr %t124, align 1
  %t125 = trunc i32 0 to i8
  %t126 = getelementptr inbounds i8, ptr %v24, i64 11
  store i8 %t125, ptr %t126, align 1
  %t127 = trunc i32 0 to i8
  %t128 = getelementptr inbounds i8, ptr %v24, i64 12
  store i8 %t127, ptr %t128, align 1
  %t129 = trunc i32 0 to i8
  %t130 = getelementptr inbounds i8, ptr %v24, i64 13
  store i8 %t129, ptr %t130, align 1
  %t131 = trunc i32 0 to i8
  %t132 = getelementptr inbounds i8, ptr %v24, i64 14
  store i8 %t131, ptr %t132, align 1
  %t133 = sub nsw i32 0, 128
  %t134 = trunc i32 %t133 to i8
  %t135 = getelementptr inbounds i8, ptr %v24, i64 15
  store i8 %t134, ptr %t135, align 1
  %t136 = load <16 x i8>, ptr %v22, align 1
  %t137 = load <16 x i8>, ptr %v23, align 1
  %t138 = load <16 x i8>, ptr %v24, align 1
  %t139 = call <16 x i8> @llvm.x86.sse41.pblendvb(<16 x i8> %t136, <16 x i8> %t137, <16 x i8> %t138)
  store <16 x i8> %t139, ptr %v25, align 1
  store i32 0, ptr %v26, align 4
  store i32 0, ptr %v27, align 4
  br label %L1
L1:
  %t140 = load i32, ptr %v27, align 4
  %t141 = icmp slt i32 %t140, 16
  br i1 %t141, label %L2, label %L4
L2:
  %t142 = load i32, ptr %v27, align 4
  %t143 = sext i32 %t142 to i64
  %t144 = mul i64 %t143, 1
  %t145 = getelementptr inbounds i8, ptr %v25, i64 %t144
  %t146 = load i8, ptr %t145, align 1
  %t147 = load i32, ptr %v27, align 4
  %t148 = add nsw i32 %t147, 1
  %t149 = sext i8 %t146 to i32
  %t150 = mul nsw i32 %t149, %t148
  %t151 = load i32, ptr %v26, align 4
  %t152 = add nsw i32 %t151, %t150
  store i32 %t152, ptr %v26, align 4
  br label %L3
L3:
  %t153 = load i32, ptr %v27, align 4
  %t154 = add nsw i32 %t153, 1
  store i32 %t154, ptr %v27, align 4
  br label %L1
L4:
  %t155 = sext i32 0 to i64
  %t156 = mul i64 %t155, 4
  %t157 = getelementptr inbounds i8, ptr %v18, i64 %t156
  %t158 = load float, ptr %t157, align 4
  %t159 = sext i32 1 to i64
  %t160 = mul i64 %t159, 4
  %t161 = getelementptr inbounds i8, ptr %v18, i64 %t160
  %t162 = load float, ptr %t161, align 4
  %t163 = sitofp i32 10 to float
  %t164 = fmul float %t162, %t163
  %t165 = fadd float %t158, %t164
  %t166 = sext i32 2 to i64
  %t167 = mul i64 %t166, 4
  %t168 = getelementptr inbounds i8, ptr %v18, i64 %t167
  %t169 = load float, ptr %t168, align 4
  %t170 = sitofp i32 100 to float
  %t171 = fmul float %t169, %t170
  %t172 = fadd float %t165, %t171
  %t173 = sext i32 3 to i64
  %t174 = mul i64 %t173, 4
  %t175 = getelementptr inbounds i8, ptr %v18, i64 %t174
  %t176 = load float, ptr %t175, align 4
  %t177 = sitofp i32 1000 to float
  %t178 = fmul float %t176, %t177
  %t179 = fadd float %t172, %t178
  %t180 = fptosi float %t179 to i32
  %t181 = srem i32 %t180, 100000
  %t182 = sext i32 0 to i64
  %t183 = mul i64 %t182, 8
  %t184 = getelementptr inbounds i8, ptr %v21, i64 %t183
  %t185 = load double, ptr %t184, align 8
  %t186 = sext i32 1 to i64
  %t187 = mul i64 %t186, 8
  %t188 = getelementptr inbounds i8, ptr %v21, i64 %t187
  %t189 = load double, ptr %t188, align 8
  %t190 = sitofp i32 10 to double
  %t191 = fmul double %t189, %t190
  %t192 = fadd double %t185, %t191
  %t193 = fptosi double %t192 to i32
  %t194 = mul nsw i32 %t193, 100000
  %t195 = add nsw i32 %t181, %t194
  %t196 = load i32, ptr %v26, align 4
  %t197 = mul nsw i32 %t196, 10000000
  %t198 = add nsw i32 %t195, %t197
  ret i32 %t198
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?blends@@YAHXZ"()
  ret i32 %t0
}

declare <4 x float> @llvm.x86.sse41.blendvps(<4 x float>, <4 x float>, <4 x float>)

declare <2 x double> @llvm.x86.sse41.blendvpd(<2 x double>, <2 x double>, <2 x double>)

declare <16 x i8> @llvm.x86.sse41.pblendvb(<16 x i8>, <16 x i8>, <16 x i8>)

