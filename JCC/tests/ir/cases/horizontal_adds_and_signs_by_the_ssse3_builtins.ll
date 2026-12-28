target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum4@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %a0) {
L0:
  %v14 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v14, align 1
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v14, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v14, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t3, %t8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v14, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 5
  %t15 = add nsw i32 %t9, %t14
  %t16 = sext i32 3 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v14, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 7
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

define dso_local i32 @"?sum8@@YAHT?$__vector@F$07@__clang@@@Z"(<8 x i16> %a0) {
L0:
  %v16 = alloca <8 x i16>, align 16
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store <8 x i16> %a0, ptr %v16, align 1
  store i32 0, ptr %v18, align 4
  store i32 0, ptr %v19, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v19, align 4
  %t1 = icmp slt i32 %t0, 8
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v19, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 2
  %t5 = getelementptr inbounds i8, ptr %v16, i64 %t4
  %t6 = load i16, ptr %t5, align 2
  %t7 = load i32, ptr %v19, align 4
  %t8 = add nsw i32 %t7, 1
  %t9 = sext i16 %t6 to i32
  %t10 = mul nsw i32 %t9, %t8
  %t11 = load i32, ptr %v18, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v18, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v19, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v19, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v18, align 4
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca <4 x i32>, align 16
  %v22 = alloca <4 x i32>, align 16
  %v23 = alloca <8 x i16>, align 16
  %v24 = alloca <8 x i16>, align 16
  %v25 = alloca <16 x i8>, align 16
  %v26 = alloca <16 x i8>, align 16
  %v27 = alloca i32, align 4
  %v28 = alloca <16 x i8>, align 16
  store <4 x i32> zeroinitializer, ptr %v21, align 1
  store i32 1, ptr %v21, align 4
  %t0 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v21, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v21, i64 12
  store i32 4, ptr %t2, align 4
  store <4 x i32> zeroinitializer, ptr %v22, align 1
  store i32 10, ptr %v22, align 4
  %t3 = sub nsw i32 0, 20
  %t4 = getelementptr inbounds i8, ptr %v22, i64 4
  store i32 %t3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v22, i64 8
  store i32 30, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v22, i64 12
  store i32 40, ptr %t6, align 4
  store <8 x i16> zeroinitializer, ptr %v23, align 1
  %t7 = trunc i32 1 to i16
  store i16 %t7, ptr %v23, align 2
  %t8 = trunc i32 2 to i16
  %t9 = getelementptr inbounds i8, ptr %v23, i64 2
  store i16 %t8, ptr %t9, align 2
  %t10 = trunc i32 3 to i16
  %t11 = getelementptr inbounds i8, ptr %v23, i64 4
  store i16 %t10, ptr %t11, align 2
  %t12 = trunc i32 4 to i16
  %t13 = getelementptr inbounds i8, ptr %v23, i64 6
  store i16 %t12, ptr %t13, align 2
  %t14 = trunc i32 30000 to i16
  %t15 = getelementptr inbounds i8, ptr %v23, i64 8
  store i16 %t14, ptr %t15, align 2
  %t16 = trunc i32 30000 to i16
  %t17 = getelementptr inbounds i8, ptr %v23, i64 10
  store i16 %t16, ptr %t17, align 2
  %t18 = sub nsw i32 0, 7
  %t19 = trunc i32 %t18 to i16
  %t20 = getelementptr inbounds i8, ptr %v23, i64 12
  store i16 %t19, ptr %t20, align 2
  %t21 = trunc i32 9 to i16
  %t22 = getelementptr inbounds i8, ptr %v23, i64 14
  store i16 %t21, ptr %t22, align 2
  store <8 x i16> zeroinitializer, ptr %v24, align 1
  %t23 = trunc i32 5 to i16
  store i16 %t23, ptr %v24, align 2
  %t24 = sub nsw i32 0, 6
  %t25 = trunc i32 %t24 to i16
  %t26 = getelementptr inbounds i8, ptr %v24, i64 2
  store i16 %t25, ptr %t26, align 2
  %t27 = trunc i32 7 to i16
  %t28 = getelementptr inbounds i8, ptr %v24, i64 4
  store i16 %t27, ptr %t28, align 2
  %t29 = trunc i32 8 to i16
  %t30 = getelementptr inbounds i8, ptr %v24, i64 6
  store i16 %t29, ptr %t30, align 2
  %t31 = sub nsw i32 0, 30000
  %t32 = trunc i32 %t31 to i16
  %t33 = getelementptr inbounds i8, ptr %v24, i64 8
  store i16 %t32, ptr %t33, align 2
  %t34 = sub nsw i32 0, 30000
  %t35 = trunc i32 %t34 to i16
  %t36 = getelementptr inbounds i8, ptr %v24, i64 10
  store i16 %t35, ptr %t36, align 2
  %t37 = trunc i32 100 to i16
  %t38 = getelementptr inbounds i8, ptr %v24, i64 12
  store i16 %t37, ptr %t38, align 2
  %t39 = trunc i32 1 to i16
  %t40 = getelementptr inbounds i8, ptr %v24, i64 14
  store i16 %t39, ptr %t40, align 2
  store <16 x i8> zeroinitializer, ptr %v25, align 1
  %t41 = trunc i32 1 to i8
  store i8 %t41, ptr %v25, align 1
  %t42 = trunc i32 2 to i8
  %t43 = getelementptr inbounds i8, ptr %v25, i64 1
  store i8 %t42, ptr %t43, align 1
  %t44 = trunc i32 3 to i8
  %t45 = getelementptr inbounds i8, ptr %v25, i64 2
  store i8 %t44, ptr %t45, align 1
  %t46 = trunc i32 4 to i8
  %t47 = getelementptr inbounds i8, ptr %v25, i64 3
  store i8 %t46, ptr %t47, align 1
  %t48 = trunc i32 5 to i8
  %t49 = getelementptr inbounds i8, ptr %v25, i64 4
  store i8 %t48, ptr %t49, align 1
  %t50 = trunc i32 6 to i8
  %t51 = getelementptr inbounds i8, ptr %v25, i64 5
  store i8 %t50, ptr %t51, align 1
  %t52 = trunc i32 7 to i8
  %t53 = getelementptr inbounds i8, ptr %v25, i64 6
  store i8 %t52, ptr %t53, align 1
  %t54 = trunc i32 8 to i8
  %t55 = getelementptr inbounds i8, ptr %v25, i64 7
  store i8 %t54, ptr %t55, align 1
  %t56 = sub nsw i32 0, 1
  %t57 = trunc i32 %t56 to i8
  %t58 = getelementptr inbounds i8, ptr %v25, i64 8
  store i8 %t57, ptr %t58, align 1
  %t59 = sub nsw i32 0, 2
  %t60 = trunc i32 %t59 to i8
  %t61 = getelementptr inbounds i8, ptr %v25, i64 9
  store i8 %t60, ptr %t61, align 1
  %t62 = sub nsw i32 0, 3
  %t63 = trunc i32 %t62 to i8
  %t64 = getelementptr inbounds i8, ptr %v25, i64 10
  store i8 %t63, ptr %t64, align 1
  %t65 = sub nsw i32 0, 4
  %t66 = trunc i32 %t65 to i8
  %t67 = getelementptr inbounds i8, ptr %v25, i64 11
  store i8 %t66, ptr %t67, align 1
  %t68 = trunc i32 9 to i8
  %t69 = getelementptr inbounds i8, ptr %v25, i64 12
  store i8 %t68, ptr %t69, align 1
  %t70 = trunc i32 10 to i8
  %t71 = getelementptr inbounds i8, ptr %v25, i64 13
  store i8 %t70, ptr %t71, align 1
  %t72 = trunc i32 11 to i8
  %t73 = getelementptr inbounds i8, ptr %v25, i64 14
  store i8 %t72, ptr %t73, align 1
  %t74 = trunc i32 12 to i8
  %t75 = getelementptr inbounds i8, ptr %v25, i64 15
  store i8 %t74, ptr %t75, align 1
  store <16 x i8> zeroinitializer, ptr %v26, align 1
  %t76 = trunc i32 1 to i8
  store i8 %t76, ptr %v26, align 1
  %t77 = trunc i32 1 to i8
  %t78 = getelementptr inbounds i8, ptr %v26, i64 1
  store i8 %t77, ptr %t78, align 1
  %t79 = trunc i32 2 to i8
  %t80 = getelementptr inbounds i8, ptr %v26, i64 2
  store i8 %t79, ptr %t80, align 1
  %t81 = trunc i32 2 to i8
  %t82 = getelementptr inbounds i8, ptr %v26, i64 3
  store i8 %t81, ptr %t82, align 1
  %t83 = trunc i32 3 to i8
  %t84 = getelementptr inbounds i8, ptr %v26, i64 4
  store i8 %t83, ptr %t84, align 1
  %t85 = trunc i32 3 to i8
  %t86 = getelementptr inbounds i8, ptr %v26, i64 5
  store i8 %t85, ptr %t86, align 1
  %t87 = trunc i32 4 to i8
  %t88 = getelementptr inbounds i8, ptr %v26, i64 6
  store i8 %t87, ptr %t88, align 1
  %t89 = trunc i32 4 to i8
  %t90 = getelementptr inbounds i8, ptr %v26, i64 7
  store i8 %t89, ptr %t90, align 1
  %t91 = trunc i32 5 to i8
  %t92 = getelementptr inbounds i8, ptr %v26, i64 8
  store i8 %t91, ptr %t92, align 1
  %t93 = trunc i32 5 to i8
  %t94 = getelementptr inbounds i8, ptr %v26, i64 9
  store i8 %t93, ptr %t94, align 1
  %t95 = trunc i32 6 to i8
  %t96 = getelementptr inbounds i8, ptr %v26, i64 10
  store i8 %t95, ptr %t96, align 1
  %t97 = trunc i32 6 to i8
  %t98 = getelementptr inbounds i8, ptr %v26, i64 11
  store i8 %t97, ptr %t98, align 1
  %t99 = trunc i32 7 to i8
  %t100 = getelementptr inbounds i8, ptr %v26, i64 12
  store i8 %t99, ptr %t100, align 1
  %t101 = trunc i32 7 to i8
  %t102 = getelementptr inbounds i8, ptr %v26, i64 13
  store i8 %t101, ptr %t102, align 1
  %t103 = trunc i32 8 to i8
  %t104 = getelementptr inbounds i8, ptr %v26, i64 14
  store i8 %t103, ptr %t104, align 1
  %t105 = trunc i32 8 to i8
  %t106 = getelementptr inbounds i8, ptr %v26, i64 15
  store i8 %t105, ptr %t106, align 1
  %t107 = load <4 x i32>, ptr %v21, align 1
  %t108 = load <4 x i32>, ptr %v22, align 1
  %t109 = call <4 x i32> @llvm.x86.ssse3.phadd.d.128(<4 x i32> %t107, <4 x i32> %t108)
  %t110 = call i32 @"?sum4@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t109)
  %t111 = load <4 x i32>, ptr %v21, align 1
  %t112 = load <4 x i32>, ptr %v22, align 1
  %t113 = call <4 x i32> @llvm.x86.ssse3.phsub.d.128(<4 x i32> %t111, <4 x i32> %t112)
  %t114 = call i32 @"?sum4@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t113)
  %t115 = mul nsw i32 %t114, 2
  %t116 = add nsw i32 %t110, %t115
  store i32 %t116, ptr %v27, align 4
  %t117 = load <8 x i16>, ptr %v23, align 1
  %t118 = load <8 x i16>, ptr %v24, align 1
  %t119 = call <8 x i16> @llvm.x86.ssse3.phadd.w.128(<8 x i16> %t117, <8 x i16> %t118)
  %t120 = call i32 @"?sum8@@YAHT?$__vector@F$07@__clang@@@Z"(<8 x i16> %t119)
  %t121 = load <8 x i16>, ptr %v23, align 1
  %t122 = load <8 x i16>, ptr %v24, align 1
  %t123 = call <8 x i16> @llvm.x86.ssse3.phadd.sw.128(<8 x i16> %t121, <8 x i16> %t122)
  %t124 = call i32 @"?sum8@@YAHT?$__vector@F$07@__clang@@@Z"(<8 x i16> %t123)
  %t125 = srem i32 %t124, 1000
  %t126 = add nsw i32 %t120, %t125
  %t127 = load i32, ptr %v27, align 4
  %t128 = add nsw i32 %t127, %t126
  store i32 %t128, ptr %v27, align 4
  %t129 = load <8 x i16>, ptr %v23, align 1
  %t130 = load <8 x i16>, ptr %v24, align 1
  %t131 = call <8 x i16> @llvm.x86.ssse3.phsub.w.128(<8 x i16> %t129, <8 x i16> %t130)
  %t132 = call i32 @"?sum8@@YAHT?$__vector@F$07@__clang@@@Z"(<8 x i16> %t131)
  %t133 = srem i32 %t132, 1000
  %t134 = load <8 x i16>, ptr %v23, align 1
  %t135 = load <8 x i16>, ptr %v24, align 1
  %t136 = call <8 x i16> @llvm.x86.ssse3.phsub.sw.128(<8 x i16> %t134, <8 x i16> %t135)
  %t137 = call i32 @"?sum8@@YAHT?$__vector@F$07@__clang@@@Z"(<8 x i16> %t136)
  %t138 = srem i32 %t137, 1000
  %t139 = add nsw i32 %t133, %t138
  %t140 = load i32, ptr %v27, align 4
  %t141 = add nsw i32 %t140, %t139
  store i32 %t141, ptr %v27, align 4
  %t142 = load <4 x i32>, ptr %v21, align 1
  %t143 = load <4 x i32>, ptr %v22, align 1
  %t144 = call <4 x i32> @llvm.x86.ssse3.psign.d.128(<4 x i32> %t142, <4 x i32> %t143)
  %t145 = call i32 @"?sum4@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %t144)
  %t146 = load <8 x i16>, ptr %v23, align 1
  %t147 = load <8 x i16>, ptr %v24, align 1
  %t148 = call <8 x i16> @llvm.x86.ssse3.psign.w.128(<8 x i16> %t146, <8 x i16> %t147)
  %t149 = call i32 @"?sum8@@YAHT?$__vector@F$07@__clang@@@Z"(<8 x i16> %t148)
  %t150 = srem i32 %t149, 1000
  %t151 = add nsw i32 %t145, %t150
  %t152 = load i32, ptr %v27, align 4
  %t153 = add nsw i32 %t152, %t151
  store i32 %t153, ptr %v27, align 4
  %t154 = load <16 x i8>, ptr %v25, align 1
  %t155 = trunc i32 1 to i8
  %t156 = insertelement <16 x i8> zeroinitializer, i8 %t155, i32 0
  %t157 = sub nsw i32 0, 1
  %t158 = trunc i32 %t157 to i8
  %t159 = insertelement <16 x i8> %t156, i8 %t158, i32 1
  %t160 = trunc i32 0 to i8
  %t161 = insertelement <16 x i8> %t159, i8 %t160, i32 2
  %t162 = trunc i32 1 to i8
  %t163 = insertelement <16 x i8> %t161, i8 %t162, i32 3
  %t164 = trunc i32 1 to i8
  %t165 = insertelement <16 x i8> %t163, i8 %t164, i32 4
  %t166 = trunc i32 1 to i8
  %t167 = insertelement <16 x i8> %t165, i8 %t166, i32 5
  %t168 = trunc i32 1 to i8
  %t169 = insertelement <16 x i8> %t167, i8 %t168, i32 6
  %t170 = trunc i32 1 to i8
  %t171 = insertelement <16 x i8> %t169, i8 %t170, i32 7
  %t172 = trunc i32 1 to i8
  %t173 = insertelement <16 x i8> %t171, i8 %t172, i32 8
  %t174 = trunc i32 1 to i8
  %t175 = insertelement <16 x i8> %t173, i8 %t174, i32 9
  %t176 = trunc i32 1 to i8
  %t177 = insertelement <16 x i8> %t175, i8 %t176, i32 10
  %t178 = trunc i32 1 to i8
  %t179 = insertelement <16 x i8> %t177, i8 %t178, i32 11
  %t180 = sub nsw i32 0, 1
  %t181 = trunc i32 %t180 to i8
  %t182 = insertelement <16 x i8> %t179, i8 %t181, i32 12
  %t183 = sub nsw i32 0, 1
  %t184 = trunc i32 %t183 to i8
  %t185 = insertelement <16 x i8> %t182, i8 %t184, i32 13
  %t186 = sub nsw i32 0, 1
  %t187 = trunc i32 %t186 to i8
  %t188 = insertelement <16 x i8> %t185, i8 %t187, i32 14
  %t189 = sub nsw i32 0, 1
  %t190 = trunc i32 %t189 to i8
  %t191 = insertelement <16 x i8> %t188, i8 %t190, i32 15
  %t192 = call <16 x i8> @llvm.x86.ssse3.psign.b.128(<16 x i8> %t154, <16 x i8> %t191)
  store <16 x i8> %t192, ptr %v28, align 1
  %t193 = sext i32 1 to i64
  %t194 = mul i64 %t193, 1
  %t195 = getelementptr inbounds i8, ptr %v28, i64 %t194
  %t196 = load i8, ptr %t195, align 1
  %t197 = sext i32 2 to i64
  %t198 = mul i64 %t197, 1
  %t199 = getelementptr inbounds i8, ptr %v28, i64 %t198
  %t200 = load i8, ptr %t199, align 1
  %t201 = sext i8 %t196 to i32
  %t202 = sext i8 %t200 to i32
  %t203 = add nsw i32 %t201, %t202
  %t204 = sext i32 12 to i64
  %t205 = mul i64 %t204, 1
  %t206 = getelementptr inbounds i8, ptr %v28, i64 %t205
  %t207 = load i8, ptr %t206, align 1
  %t208 = sext i8 %t207 to i32
  %t209 = mul nsw i32 %t208, 3
  %t210 = add nsw i32 %t203, %t209
  %t211 = load i32, ptr %v27, align 4
  %t212 = add nsw i32 %t211, %t210
  store i32 %t212, ptr %v27, align 4
  %t213 = load <16 x i8>, ptr %v25, align 1
  %t214 = load <16 x i8>, ptr %v26, align 1
  %t215 = call <8 x i16> @llvm.x86.ssse3.pmadd.ub.sw.128(<16 x i8> %t213, <16 x i8> %t214)
  %t216 = call i32 @"?sum8@@YAHT?$__vector@F$07@__clang@@@Z"(<8 x i16> %t215)
  %t217 = srem i32 %t216, 1000
  %t218 = load <8 x i16>, ptr %v23, align 1
  %t219 = load <8 x i16>, ptr %v24, align 1
  %t220 = call <8 x i16> @llvm.x86.ssse3.pmul.hr.sw.128(<8 x i16> %t218, <8 x i16> %t219)
  %t221 = call i32 @"?sum8@@YAHT?$__vector@F$07@__clang@@@Z"(<8 x i16> %t220)
  %t222 = srem i32 %t221, 1000
  %t223 = add nsw i32 %t217, %t222
  %t224 = load i32, ptr %v27, align 4
  %t225 = add nsw i32 %t224, %t223
  store i32 %t225, ptr %v27, align 4
  %t226 = load i32, ptr %v27, align 4
  ret i32 %t226
}

declare <4 x i32> @llvm.x86.ssse3.phadd.d.128(<4 x i32>, <4 x i32>)

declare <4 x i32> @llvm.x86.ssse3.phsub.d.128(<4 x i32>, <4 x i32>)

declare <8 x i16> @llvm.x86.ssse3.phadd.w.128(<8 x i16>, <8 x i16>)

declare <8 x i16> @llvm.x86.ssse3.phadd.sw.128(<8 x i16>, <8 x i16>)

declare <8 x i16> @llvm.x86.ssse3.phsub.w.128(<8 x i16>, <8 x i16>)

declare <8 x i16> @llvm.x86.ssse3.phsub.sw.128(<8 x i16>, <8 x i16>)

declare <4 x i32> @llvm.x86.ssse3.psign.d.128(<4 x i32>, <4 x i32>)

declare <8 x i16> @llvm.x86.ssse3.psign.w.128(<8 x i16>, <8 x i16>)

declare <16 x i8> @llvm.x86.ssse3.psign.b.128(<16 x i8>, <16 x i8>)

declare <8 x i16> @llvm.x86.ssse3.pmadd.ub.sw.128(<16 x i8>, <16 x i8>)

declare <8 x i16> @llvm.x86.ssse3.pmul.hr.sw.128(<8 x i16>, <8 x i16>)

