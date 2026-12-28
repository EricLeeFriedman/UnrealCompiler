target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?typed_overflow@@YAHHHII_J0_K1@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7) {
L0:
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i64, align 8
  %v25 = alloca i64, align 8
  %v26 = alloca i64, align 8
  %v27 = alloca i64, align 8
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i64, align 8
  %v35 = alloca i64, align 8
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  store i32 %a2, ptr %v22, align 4
  store i32 %a3, ptr %v23, align 4
  store i64 %a4, ptr %v24, align 8
  store i64 %a5, ptr %v25, align 8
  store i64 %a6, ptr %v26, align 8
  store i64 %a7, ptr %v27, align 8
  store i32 0, ptr %v29, align 4
  store i32 0, ptr %v30, align 4
  store i32 0, ptr %v31, align 4
  store i32 0, ptr %v32, align 4
  store i32 0, ptr %v33, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v34, align 8
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %v35, align 8
  %t2 = load i32, ptr %v20, align 4
  %t3 = load i32, ptr %v21, align 4
  %t4 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %t2, i32 %t3)
  %t5 = extractvalue { i32, i1 } %t4, 0
  store i32 %t5, ptr %v29, align 4
  %t6 = extractvalue { i32, i1 } %t4, 1
  %t7 = load i32, ptr %v30, align 4
  %t8 = zext i1 %t6 to i32
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v30, align 4
  %t10 = load i32, ptr %v30, align 4
  %t11 = mul nsw i32 %t10, 3
  %t12 = load i32, ptr %v29, align 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v30, align 4
  %t14 = load i32, ptr %v20, align 4
  %t15 = load i32, ptr %v21, align 4
  %t16 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %t14, i32 %t15)
  %t17 = extractvalue { i32, i1 } %t16, 0
  store i32 %t17, ptr %v29, align 4
  %t18 = extractvalue { i32, i1 } %t16, 1
  %t19 = load i32, ptr %v30, align 4
  %t20 = zext i1 %t18 to i32
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v30, align 4
  %t22 = load i32, ptr %v30, align 4
  %t23 = mul nsw i32 %t22, 3
  %t24 = load i32, ptr %v29, align 4
  %t25 = add nsw i32 %t23, %t24
  store i32 %t25, ptr %v30, align 4
  %t26 = load i32, ptr %v20, align 4
  %t27 = load i32, ptr %v21, align 4
  %t28 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %t26, i32 %t27)
  %t29 = extractvalue { i32, i1 } %t28, 0
  store i32 %t29, ptr %v29, align 4
  %t30 = extractvalue { i32, i1 } %t28, 1
  %t31 = load i32, ptr %v30, align 4
  %t32 = zext i1 %t30 to i32
  %t33 = add nsw i32 %t31, %t32
  store i32 %t33, ptr %v30, align 4
  %t34 = load i32, ptr %v30, align 4
  %t35 = mul nsw i32 %t34, 3
  %t36 = load i32, ptr %v29, align 4
  %t37 = add nsw i32 %t35, %t36
  store i32 %t37, ptr %v30, align 4
  %t38 = load i32, ptr %v20, align 4
  %t39 = load i32, ptr %v21, align 4
  %t40 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %t38, i32 %t39)
  %t41 = extractvalue { i32, i1 } %t40, 0
  store i32 %t41, ptr %v32, align 4
  %t42 = extractvalue { i32, i1 } %t40, 1
  %t43 = load i32, ptr %v30, align 4
  %t44 = zext i1 %t42 to i32
  %t45 = add nsw i32 %t43, %t44
  store i32 %t45, ptr %v30, align 4
  %t46 = load i32, ptr %v30, align 4
  %t47 = mul nsw i32 %t46, 3
  %t48 = load i32, ptr %v32, align 4
  %t49 = add nsw i32 %t47, %t48
  store i32 %t49, ptr %v30, align 4
  %t50 = load i32, ptr %v20, align 4
  %t51 = load i32, ptr %v21, align 4
  %t52 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %t50, i32 %t51)
  %t53 = extractvalue { i32, i1 } %t52, 0
  store i32 %t53, ptr %v32, align 4
  %t54 = extractvalue { i32, i1 } %t52, 1
  %t55 = load i32, ptr %v30, align 4
  %t56 = zext i1 %t54 to i32
  %t57 = add nsw i32 %t55, %t56
  store i32 %t57, ptr %v30, align 4
  %t58 = load i32, ptr %v30, align 4
  %t59 = mul nsw i32 %t58, 3
  %t60 = load i32, ptr %v32, align 4
  %t61 = add nsw i32 %t59, %t60
  store i32 %t61, ptr %v30, align 4
  %t62 = load i32, ptr %v20, align 4
  %t63 = load i32, ptr %v21, align 4
  %t64 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %t62, i32 %t63)
  %t65 = extractvalue { i32, i1 } %t64, 0
  store i32 %t65, ptr %v32, align 4
  %t66 = extractvalue { i32, i1 } %t64, 1
  %t67 = load i32, ptr %v30, align 4
  %t68 = zext i1 %t66 to i32
  %t69 = add nsw i32 %t67, %t68
  store i32 %t69, ptr %v30, align 4
  %t70 = load i32, ptr %v30, align 4
  %t71 = mul nsw i32 %t70, 3
  %t72 = load i32, ptr %v32, align 4
  %t73 = add nsw i32 %t71, %t72
  store i32 %t73, ptr %v30, align 4
  %t74 = load i64, ptr %v24, align 8
  %t75 = load i64, ptr %v25, align 8
  %t76 = call { i64, i1 } @llvm.sadd.with.overflow.i64(i64 %t74, i64 %t75)
  %t77 = extractvalue { i64, i1 } %t76, 0
  store i64 %t77, ptr %v34, align 8
  %t78 = extractvalue { i64, i1 } %t76, 1
  %t79 = load i32, ptr %v30, align 4
  %t80 = zext i1 %t78 to i32
  %t81 = add nsw i32 %t79, %t80
  store i32 %t81, ptr %v30, align 4
  %t82 = load i32, ptr %v30, align 4
  %t83 = mul nsw i32 %t82, 3
  %t84 = load i64, ptr %v34, align 8
  %t85 = trunc i64 %t84 to i32
  %t86 = add nsw i32 %t83, %t85
  store i32 %t86, ptr %v30, align 4
  %t87 = load i64, ptr %v24, align 8
  %t88 = load i64, ptr %v25, align 8
  %t89 = call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 %t87, i64 %t88)
  %t90 = extractvalue { i64, i1 } %t89, 0
  store i64 %t90, ptr %v34, align 8
  %t91 = extractvalue { i64, i1 } %t89, 1
  %t92 = load i32, ptr %v30, align 4
  %t93 = zext i1 %t91 to i32
  %t94 = add nsw i32 %t92, %t93
  store i32 %t94, ptr %v30, align 4
  %t95 = load i32, ptr %v30, align 4
  %t96 = mul nsw i32 %t95, 3
  %t97 = load i64, ptr %v34, align 8
  %t98 = trunc i64 %t97 to i32
  %t99 = add nsw i32 %t96, %t98
  store i32 %t99, ptr %v30, align 4
  %t100 = load i64, ptr %v24, align 8
  %t101 = load i64, ptr %v25, align 8
  %t102 = call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %t100, i64 %t101)
  %t103 = extractvalue { i64, i1 } %t102, 0
  store i64 %t103, ptr %v34, align 8
  %t104 = extractvalue { i64, i1 } %t102, 1
  %t105 = load i32, ptr %v30, align 4
  %t106 = zext i1 %t104 to i32
  %t107 = add nsw i32 %t105, %t106
  store i32 %t107, ptr %v30, align 4
  %t108 = load i32, ptr %v30, align 4
  %t109 = mul nsw i32 %t108, 3
  %t110 = load i64, ptr %v34, align 8
  %t111 = trunc i64 %t110 to i32
  %t112 = add nsw i32 %t109, %t111
  store i32 %t112, ptr %v30, align 4
  %t113 = load i32, ptr %v22, align 4
  %t114 = load i32, ptr %v23, align 4
  %t115 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %t113, i32 %t114)
  %t116 = extractvalue { i32, i1 } %t115, 0
  store i32 %t116, ptr %v31, align 4
  %t117 = extractvalue { i32, i1 } %t115, 1
  %t118 = load i32, ptr %v30, align 4
  %t119 = zext i1 %t117 to i32
  %t120 = add nsw i32 %t118, %t119
  store i32 %t120, ptr %v30, align 4
  %t121 = load i32, ptr %v30, align 4
  %t122 = mul nsw i32 %t121, 3
  %t123 = load i32, ptr %v31, align 4
  %t124 = add i32 %t122, %t123
  store i32 %t124, ptr %v30, align 4
  %t125 = load i32, ptr %v22, align 4
  %t126 = load i32, ptr %v23, align 4
  %t127 = call { i32, i1 } @llvm.usub.with.overflow.i32(i32 %t125, i32 %t126)
  %t128 = extractvalue { i32, i1 } %t127, 0
  store i32 %t128, ptr %v31, align 4
  %t129 = extractvalue { i32, i1 } %t127, 1
  %t130 = load i32, ptr %v30, align 4
  %t131 = zext i1 %t129 to i32
  %t132 = add nsw i32 %t130, %t131
  store i32 %t132, ptr %v30, align 4
  %t133 = load i32, ptr %v30, align 4
  %t134 = mul nsw i32 %t133, 3
  %t135 = load i32, ptr %v31, align 4
  %t136 = add i32 %t134, %t135
  store i32 %t136, ptr %v30, align 4
  %t137 = load i32, ptr %v22, align 4
  %t138 = load i32, ptr %v23, align 4
  %t139 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %t137, i32 %t138)
  %t140 = extractvalue { i32, i1 } %t139, 0
  store i32 %t140, ptr %v33, align 4
  %t141 = extractvalue { i32, i1 } %t139, 1
  %t142 = load i32, ptr %v30, align 4
  %t143 = zext i1 %t141 to i32
  %t144 = add nsw i32 %t142, %t143
  store i32 %t144, ptr %v30, align 4
  %t145 = load i32, ptr %v30, align 4
  %t146 = mul nsw i32 %t145, 3
  %t147 = load i32, ptr %v33, align 4
  %t148 = add i32 %t146, %t147
  store i32 %t148, ptr %v30, align 4
  %t149 = load i32, ptr %v22, align 4
  %t150 = load i32, ptr %v23, align 4
  %t151 = call { i32, i1 } @llvm.usub.with.overflow.i32(i32 %t149, i32 %t150)
  %t152 = extractvalue { i32, i1 } %t151, 0
  store i32 %t152, ptr %v33, align 4
  %t153 = extractvalue { i32, i1 } %t151, 1
  %t154 = load i32, ptr %v30, align 4
  %t155 = zext i1 %t153 to i32
  %t156 = add nsw i32 %t154, %t155
  store i32 %t156, ptr %v30, align 4
  %t157 = load i32, ptr %v30, align 4
  %t158 = mul nsw i32 %t157, 3
  %t159 = load i32, ptr %v33, align 4
  %t160 = add i32 %t158, %t159
  store i32 %t160, ptr %v30, align 4
  %t161 = load i32, ptr %v22, align 4
  %t162 = load i32, ptr %v23, align 4
  %t163 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %t161, i32 %t162)
  %t164 = extractvalue { i32, i1 } %t163, 0
  store i32 %t164, ptr %v33, align 4
  %t165 = extractvalue { i32, i1 } %t163, 1
  %t166 = load i32, ptr %v30, align 4
  %t167 = zext i1 %t165 to i32
  %t168 = add nsw i32 %t166, %t167
  store i32 %t168, ptr %v30, align 4
  %t169 = load i32, ptr %v30, align 4
  %t170 = mul nsw i32 %t169, 3
  %t171 = load i32, ptr %v33, align 4
  %t172 = add i32 %t170, %t171
  store i32 %t172, ptr %v30, align 4
  %t173 = load i64, ptr %v26, align 8
  %t174 = load i64, ptr %v27, align 8
  %t175 = call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %t173, i64 %t174)
  %t176 = extractvalue { i64, i1 } %t175, 0
  store i64 %t176, ptr %v35, align 8
  %t177 = extractvalue { i64, i1 } %t175, 1
  %t178 = load i32, ptr %v30, align 4
  %t179 = zext i1 %t177 to i32
  %t180 = add nsw i32 %t178, %t179
  store i32 %t180, ptr %v30, align 4
  %t181 = load i32, ptr %v30, align 4
  %t182 = mul nsw i32 %t181, 3
  %t183 = load i64, ptr %v35, align 8
  %t184 = trunc i64 %t183 to i32
  %t185 = add nsw i32 %t182, %t184
  store i32 %t185, ptr %v30, align 4
  %t186 = load i64, ptr %v26, align 8
  %t187 = load i64, ptr %v27, align 8
  %t188 = call { i64, i1 } @llvm.usub.with.overflow.i64(i64 %t186, i64 %t187)
  %t189 = extractvalue { i64, i1 } %t188, 0
  store i64 %t189, ptr %v35, align 8
  %t190 = extractvalue { i64, i1 } %t188, 1
  %t191 = load i32, ptr %v30, align 4
  %t192 = zext i1 %t190 to i32
  %t193 = add nsw i32 %t191, %t192
  store i32 %t193, ptr %v30, align 4
  %t194 = load i32, ptr %v30, align 4
  %t195 = mul nsw i32 %t194, 3
  %t196 = load i64, ptr %v35, align 8
  %t197 = trunc i64 %t196 to i32
  %t198 = add nsw i32 %t195, %t197
  store i32 %t198, ptr %v30, align 4
  %t199 = load i64, ptr %v26, align 8
  %t200 = load i64, ptr %v27, align 8
  %t201 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %t199, i64 %t200)
  %t202 = extractvalue { i64, i1 } %t201, 0
  store i64 %t202, ptr %v35, align 8
  %t203 = extractvalue { i64, i1 } %t201, 1
  %t204 = load i32, ptr %v30, align 4
  %t205 = zext i1 %t203 to i32
  %t206 = add nsw i32 %t204, %t205
  store i32 %t206, ptr %v30, align 4
  %t207 = load i32, ptr %v30, align 4
  %t208 = mul nsw i32 %t207, 3
  %t209 = load i64, ptr %v35, align 8
  %t210 = trunc i64 %t209 to i32
  %t211 = add nsw i32 %t208, %t210
  store i32 %t211, ptr %v30, align 4
  %t212 = load i32, ptr %v30, align 4
  ret i32 %t212
}

define dso_local i32 @"?bits@@YAHI_K@Z"(i32 %a0, i64 %a1) {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i64, align 8
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  store i64 %a1, ptr %v37, align 8
  store i32 0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load i32, ptr %v36, align 4
  %t3 = call i32 @llvm.ctpop.i32(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v39, align 4
  %t5 = load i32, ptr %v39, align 4
  %t6 = mul nsw i32 %t5, 5
  %t7 = load i32, ptr %v36, align 4
  %t8 = call i32 @llvm.cttz.i32(i32 %t7, i1 true)
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v39, align 4
  %t10 = load i32, ptr %v39, align 4
  %t11 = mul nsw i32 %t10, 5
  %t12 = load i32, ptr %v36, align 4
  %t14 = call i32 @llvm.cttz.i32(i32 %t12, i1 true)
  %t15 = add i32 %t14, 1
  %t16 = icmp eq i32 %t12, 0
  %t13 = select i1 %t16, i32 0, i32 %t15
  %t17 = add nsw i32 %t11, %t13
  store i32 %t17, ptr %v39, align 4
  %t18 = load i32, ptr %v39, align 4
  %t19 = mul nsw i32 %t18, 5
  %t20 = load i32, ptr %v36, align 4
  %t22 = call i32 @llvm.cttz.i32(i32 %t20, i1 true)
  %t23 = add i32 %t22, 1
  %t24 = icmp eq i32 %t20, 0
  %t21 = select i1 %t24, i32 0, i32 %t23
  %t25 = add nsw i32 %t19, %t21
  store i32 %t25, ptr %v39, align 4
  %t26 = load i32, ptr %v39, align 4
  %t27 = mul nsw i32 %t26, 5
  %t28 = load i64, ptr %v37, align 8
  %t30 = call i64 @llvm.cttz.i64(i64 %t28, i1 true)
  %t31 = add i64 %t30, 1
  %t32 = icmp eq i64 %t28, 0
  %t29 = select i1 %t32, i64 0, i64 %t31
  %t33 = trunc i64 %t29 to i32
  %t34 = add nsw i32 %t27, %t33
  store i32 %t34, ptr %v39, align 4
  %t35 = load i32, ptr %v39, align 4
  %t36 = mul nsw i32 %t35, 5
  %t37 = load i32, ptr %v36, align 4
  %t39 = ashr i32 %t37, 31
  %t40 = xor i32 %t37, %t39
  %t41 = call i32 @llvm.ctlz.i32(i32 %t40, i1 false)
  %t38 = sub i32 %t41, 1
  %t42 = add nsw i32 %t36, %t38
  store i32 %t42, ptr %v39, align 4
  %t43 = load i32, ptr %v39, align 4
  %t44 = mul nsw i32 %t43, 5
  %t45 = load i32, ptr %v36, align 4
  %t47 = ashr i32 %t45, 31
  %t48 = xor i32 %t45, %t47
  %t49 = call i32 @llvm.ctlz.i32(i32 %t48, i1 false)
  %t46 = sub i32 %t49, 1
  %t50 = add nsw i32 %t44, %t46
  store i32 %t50, ptr %v39, align 4
  %t51 = load i32, ptr %v39, align 4
  %t52 = mul nsw i32 %t51, 5
  %t53 = load i64, ptr %v37, align 8
  %t55 = ashr i64 %t53, 63
  %t56 = xor i64 %t53, %t55
  %t57 = call i64 @llvm.ctlz.i64(i64 %t56, i1 false)
  %t54 = sub i64 %t57, 1
  %t58 = trunc i64 %t54 to i32
  %t59 = add nsw i32 %t52, %t58
  store i32 %t59, ptr %v39, align 4
  %t60 = load i32, ptr %v39, align 4
  %t61 = mul nsw i32 %t60, 5
  %t62 = load i32, ptr %v36, align 4
  %t64 = call i32 @llvm.ctpop.i32(i32 %t62)
  %t63 = and i32 %t64, 1
  %t65 = add nsw i32 %t61, %t63
  store i32 %t65, ptr %v39, align 4
  %t66 = load i32, ptr %v39, align 4
  %t67 = mul nsw i32 %t66, 5
  %t68 = load i32, ptr %v36, align 4
  %t70 = call i32 @llvm.ctpop.i32(i32 %t68)
  %t69 = and i32 %t70, 1
  %t71 = add nsw i32 %t67, %t69
  store i32 %t71, ptr %v39, align 4
  %t72 = load i32, ptr %v39, align 4
  %t73 = mul nsw i32 %t72, 5
  %t74 = load i64, ptr %v37, align 8
  %t76 = call i64 @llvm.ctpop.i64(i64 %t74)
  %t75 = and i64 %t76, 1
  %t77 = trunc i64 %t75 to i32
  %t78 = add nsw i32 %t73, %t77
  store i32 %t78, ptr %v39, align 4
  %t79 = load i32, ptr %v39, align 4
  %t80 = mul nsw i32 %t79, 5
  %t81 = load i32, ptr %v36, align 4
  %t82 = call i32 @llvm.fshr.i32(i32 %t81, i32 %t81, i32 5)
  %t83 = add nsw i32 %t80, %t82
  store i32 %t83, ptr %v39, align 4
  %t84 = load i32, ptr %v39, align 4
  %t85 = mul nsw i32 %t84, 5
  %t86 = load i64, ptr %v37, align 8
  %t87 = sext i32 9 to i64
  %t88 = call i64 @llvm.fshr.i64(i64 %t86, i64 %t86, i64 %t87)
  %t89 = trunc i64 %t88 to i32
  %t90 = add nsw i32 %t85, %t89
  store i32 %t90, ptr %v39, align 4
  %t91 = load i32, ptr %v39, align 4
  ret i32 %t91
}

define dso_local i32 @"?compare@@YAHNNN@Z"(double %a0, double %a1, double %a2) {
L0:
  %v40 = alloca double, align 8
  %v41 = alloca double, align 8
  %v42 = alloca double, align 8
  %v44 = alloca i32, align 4
  store double %a0, ptr %v40, align 8
  store double %a1, ptr %v41, align 8
  store double %a2, ptr %v42, align 8
  store i32 0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = load double, ptr %v40, align 8
  %t3 = load double, ptr %v41, align 8
  %t4 = fcmp olt double %t2, %t3
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  store i32 %t6, ptr %v44, align 4
  %t7 = load i32, ptr %v44, align 4
  %t8 = mul nsw i32 %t7, 2
  %t9 = load double, ptr %v40, align 8
  %t10 = load double, ptr %v41, align 8
  %t11 = fcmp ole double %t9, %t10
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  store i32 %t13, ptr %v44, align 4
  %t14 = load i32, ptr %v44, align 4
  %t15 = mul nsw i32 %t14, 2
  %t16 = load double, ptr %v40, align 8
  %t17 = load double, ptr %v41, align 8
  %t18 = fcmp ogt double %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t15, %t19
  store i32 %t20, ptr %v44, align 4
  %t21 = load i32, ptr %v44, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = load double, ptr %v40, align 8
  %t24 = load double, ptr %v41, align 8
  %t25 = fcmp oge double %t23, %t24
  %t26 = zext i1 %t25 to i32
  %t27 = add nsw i32 %t22, %t26
  store i32 %t27, ptr %v44, align 4
  %t28 = load i32, ptr %v44, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = load double, ptr %v40, align 8
  %t31 = load double, ptr %v41, align 8
  %t32 = fcmp one double %t30, %t31
  %t33 = zext i1 %t32 to i32
  %t34 = add nsw i32 %t29, %t33
  store i32 %t34, ptr %v44, align 4
  %t35 = load i32, ptr %v44, align 4
  %t36 = mul nsw i32 %t35, 2
  %t37 = load double, ptr %v40, align 8
  %t38 = load double, ptr %v42, align 8
  %t39 = fcmp uno double %t37, %t38
  %t40 = zext i1 %t39 to i32
  %t41 = add nsw i32 %t36, %t40
  store i32 %t41, ptr %v44, align 4
  %t42 = load i32, ptr %v44, align 4
  %t43 = mul nsw i32 %t42, 2
  %t44 = load double, ptr %v40, align 8
  %t45 = load double, ptr %v42, align 8
  %t46 = fcmp olt double %t44, %t45
  %t47 = zext i1 %t46 to i32
  %t48 = add nsw i32 %t43, %t47
  store i32 %t48, ptr %v44, align 4
  %t49 = load i32, ptr %v44, align 4
  %t50 = mul nsw i32 %t49, 2
  %t51 = load double, ptr %v40, align 8
  %t52 = load double, ptr %v40, align 8
  %t53 = fsub double %t51, %t52
  %t54 = call i1 @llvm.is.fpclass.f64(double %t53, i32 96)
  %t55 = zext i1 %t54 to i32
  %t56 = icmp ne i32 %t55, 0
  %t57 = zext i1 %t56 to i32
  %t58 = add nsw i32 %t50, %t57
  store i32 %t58, ptr %v44, align 4
  %t59 = load i32, ptr %v44, align 4
  %t60 = mul nsw i32 %t59, 2
  %t61 = call i1 @llvm.is.fpclass.f64(double 0x000049A22DC398AC, i32 144)
  %t62 = zext i1 %t61 to i32
  %t63 = icmp ne i32 %t62, 0
  %t64 = zext i1 %t63 to i32
  %t65 = add nsw i32 %t60, %t64
  store i32 %t65, ptr %v44, align 4
  %t66 = load i32, ptr %v44, align 4
  %t67 = mul nsw i32 %t66, 2
  %t68 = load double, ptr %v42, align 8
  %t69 = call i1 @llvm.is.fpclass.f64(double %t68, i32 3)
  %t70 = zext i1 %t69 to i32
  %t71 = icmp ne i32 %t70, 0
  %t72 = zext i1 %t71 to i32
  %t73 = add nsw i32 %t67, %t72
  store i32 %t73, ptr %v44, align 4
  %t74 = load i32, ptr %v44, align 4
  ret i32 %t74
}

define dso_local i32 @"?rounded@@YAHMNO@Z"(float %a0, double %a1, double %a2) {
L0:
  %v45 = alloca float, align 4
  %v46 = alloca double, align 8
  %v47 = alloca double, align 8
  store float %a0, ptr %v45, align 4
  store double %a1, ptr %v46, align 8
  store double %a2, ptr %v47, align 8
  %t0 = load float, ptr %v45, align 4
  %t1 = call float @llvm.ceil.f32(float %t0)
  %t2 = fptosi float %t1 to i32
  %t3 = load double, ptr %v46, align 8
  %t4 = call double @llvm.ceil.f64(double %t3)
  %t5 = fptosi double %t4 to i32
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t2, %t6
  %t8 = load double, ptr %v47, align 8
  %t9 = call double @llvm.ceil.f64(double %t8)
  %t10 = fptosi double %t9 to i32
  %t11 = mul nsw i32 %t10, 5
  %t12 = add nsw i32 %t7, %t11
  %t13 = load float, ptr %v45, align 4
  %t14 = call float @llvm.floor.f32(float %t13)
  %t15 = fptosi float %t14 to i32
  %t16 = mul nsw i32 %t15, 7
  %t17 = add nsw i32 %t12, %t16
  %t18 = load double, ptr %v46, align 8
  %t19 = call double @llvm.floor.f64(double %t18)
  %t20 = fptosi double %t19 to i32
  %t21 = mul nsw i32 %t20, 11
  %t22 = add nsw i32 %t17, %t21
  %t23 = load double, ptr %v47, align 8
  %t24 = call double @llvm.floor.f64(double %t23)
  %t25 = fptosi double %t24 to i32
  %t26 = mul nsw i32 %t25, 13
  %t27 = add nsw i32 %t22, %t26
  %t28 = load float, ptr %v45, align 4
  %t29 = call float @llvm.round.f32(float %t28)
  %t30 = fptosi float %t29 to i32
  %t31 = mul nsw i32 %t30, 17
  %t32 = add nsw i32 %t27, %t31
  %t33 = load float, ptr %v45, align 4
  %t34 = call float @llvm.trunc.f32(float %t33)
  %t35 = fptosi float %t34 to i32
  %t36 = mul nsw i32 %t35, 19
  %t37 = add nsw i32 %t32, %t36
  ret i32 %t37
}

define dso_local i32 @"?infinite@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  %v51 = alloca double, align 8
  %v52 = alloca double, align 8
  %v53 = alloca double, align 8
  %v54 = alloca float, align 4
  %v55 = alloca double, align 8
  store i32 0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = fcmp ogt double 0x7FF0000000000000, 0x7FE1CCF385EBC8A0
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v50, align 4
  %t5 = load i32, ptr %v50, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = fcmp ogt float 0x7FF0000000000000, 0x47D2CED320000000
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v50, align 4
  %t10 = load i32, ptr %v50, align 4
  %t11 = mul nsw i32 %t10, 2
  %t12 = fcmp ogt double 0x7FF0000000000000, 0x7FE1CCF385EBC8A0
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr %v50, align 4
  %t15 = load i32, ptr %v50, align 4
  %t16 = mul nsw i32 %t15, 2
  %t17 = fcmp ogt double 0x7FF0000000000000, 0x7FE1CCF385EBC8A0
  %t18 = zext i1 %t17 to i32
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v50, align 4
  %t20 = load i32, ptr %v50, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = fcmp ogt float 0x7FF0000000000000, 0x47D2CED320000000
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t21, %t23
  store i32 %t24, ptr %v50, align 4
  %t25 = load i32, ptr %v50, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = fcmp ogt double 0x7FF0000000000000, 0x7FE1CCF385EBC8A0
  %t28 = zext i1 %t27 to i32
  %t29 = add nsw i32 %t26, %t28
  store i32 %t29, ptr %v50, align 4
  store double 0x7FF8000000000000, ptr %v51, align 8
  store double 0x7FF8000000000000, ptr %v52, align 8
  store double 0x7FF4000000000000, ptr %v53, align 8
  store float 0x7FF4000000000000, ptr %v54, align 4
  store double 0x7FF4000000000000, ptr %v55, align 8
  %t30 = load i32, ptr %v50, align 4
  %t31 = mul nsw i32 %t30, 2
  %t32 = load double, ptr %v51, align 8
  %t33 = load double, ptr %v51, align 8
  %t34 = fcmp une double %t32, %t33
  %t35 = zext i1 %t34 to i32
  %t36 = add nsw i32 %t31, %t35
  store i32 %t36, ptr %v50, align 4
  %t37 = load i32, ptr %v50, align 4
  %t38 = mul nsw i32 %t37, 2
  %t39 = load double, ptr %v52, align 8
  %t40 = load double, ptr %v52, align 8
  %t41 = fcmp une double %t39, %t40
  %t42 = zext i1 %t41 to i32
  %t43 = add nsw i32 %t38, %t42
  store i32 %t43, ptr %v50, align 4
  %t44 = load i32, ptr %v50, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = load double, ptr %v53, align 8
  %t47 = load double, ptr %v53, align 8
  %t48 = fcmp une double %t46, %t47
  %t49 = zext i1 %t48 to i32
  %t50 = add nsw i32 %t45, %t49
  store i32 %t50, ptr %v50, align 4
  %t51 = load i32, ptr %v50, align 4
  %t52 = mul nsw i32 %t51, 2
  %t53 = load float, ptr %v54, align 4
  %t54 = load float, ptr %v54, align 4
  %t55 = fcmp une float %t53, %t54
  %t56 = zext i1 %t55 to i32
  %t57 = add nsw i32 %t52, %t56
  store i32 %t57, ptr %v50, align 4
  %t58 = load i32, ptr %v50, align 4
  %t59 = mul nsw i32 %t58, 2
  %t60 = load double, ptr %v55, align 8
  %t61 = load double, ptr %v55, align 8
  %t62 = fcmp une double %t60, %t61
  %t63 = zext i1 %t62 to i32
  %t64 = add nsw i32 %t59, %t63
  store i32 %t64, ptr %v50, align 4
  %t65 = load i32, ptr %v50, align 4
  ret i32 %t65
}

define dso_local i32 @"?wide@@YAHPEB_W@Z"(ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call i64 @wcslen(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %v56, align 8
  %t4 = sext i32 4 to i64
  br label %L1
L1:
  %t5 = phi ptr [ %t3, %L0 ], [ %t7, %L3 ]
  %t6 = phi i64 [ %t4, %L0 ], [ %t8, %L3 ]
  %t9 = icmp eq i64 %t6, 0
  br i1 %t9, label %L4, label %L2
L2:
  %t10 = load i16, ptr %t5, align 2
  %t11 = icmp eq i16 %t10, 100
  br i1 %t11, label %L4, label %L3
L3:
  %t7 = getelementptr inbounds i16, ptr %t5, i64 1
  %t8 = sub i64 %t6, 1
  br label %L1
L4:
  %t12 = phi ptr [ null, %L1 ], [ %t5, %L2 ]
  %t13 = icmp ne ptr %t12, null
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t2, %t14
  %t16 = load ptr, ptr %v56, align 8
  %t17 = sext i32 2 to i64
  br label %L5
L5:
  %t18 = phi ptr [ %t16, %L4 ], [ %t21, %L8 ]
  %t19 = phi ptr [ @.str.0, %L4 ], [ %t22, %L8 ]
  %t20 = phi i64 [ %t17, %L4 ], [ %t23, %L8 ]
  %t24 = icmp eq i64 %t20, 0
  br i1 %t24, label %L9, label %L6
L6:
  %t25 = load i16, ptr %t18, align 2
  %t26 = load i16, ptr %t19, align 2
  %t27 = icmp ugt i16 %t25, %t26
  br i1 %t27, label %L9, label %L7
L7:
  %t28 = icmp ult i16 %t25, %t26
  br i1 %t28, label %L9, label %L8
L8:
  %t21 = getelementptr inbounds i16, ptr %t18, i64 1
  %t22 = getelementptr inbounds i16, ptr %t19, i64 1
  %t23 = sub i64 %t20, 1
  br label %L5
L9:
  %t29 = phi i32 [ 0, %L5 ], [ 1, %L6 ], [ -1, %L7 ]
  %t30 = add nsw i32 %t15, %t29
  ret i32 %t30
}

define dso_local i32 @"?strings@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  %v60 = alloca [8 x i8], align 1
  %v61 = alloca i32, align 4
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v60, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v58, align 8
  %t1 = sext i32 4 to i64
  call void @llvm.memmove.p0.p0.i64(ptr %v60, ptr %t0, i64 %t1, i1 false)
  %t2 = call i64 @strlen(ptr %v60)
  %t3 = trunc i64 %t2 to i32
  %t4 = load ptr, ptr %v58, align 8
  %t5 = sext i8 99 to i32
  %t6 = sext i32 4 to i64
  %t7 = call ptr @memchr(ptr %t4, i32 %t5, i64 %t6)
  %t8 = load ptr, ptr %v58, align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  %t12 = trunc i64 %t11 to i32
  %t13 = mul nsw i32 %t12, 7
  %t14 = add nsw i32 %t3, %t13
  store i32 %t14, ptr %v61, align 4
  %t15 = sext i32 16 to i64
  %t16 = alloca i8, i64 %t15, align 16
  store ptr %t16, ptr %v62, align 8
  %t17 = load ptr, ptr %v62, align 8
  %t18 = sext i32 3 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  store i32 5, ptr %t20, align 4
  %t21 = sext i32 64 to i64
  %t22 = alloca i8, i64 %t21, align 32
  store ptr %t22, ptr %v63, align 8
  %t23 = load ptr, ptr %v63, align 8
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  store i32 9, ptr %t26, align 4
  %t27 = load i32, ptr %v61, align 4
  %t28 = load ptr, ptr %v62, align 8
  %t29 = sext i32 3 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t27, %t32
  %t34 = load ptr, ptr %v63, align 8
  %t35 = sext i32 0 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t33, %t38
  %t40 = load ptr, ptr %v63, align 8
  %t41 = ptrtoint ptr %t40 to i64
  %t42 = sext i32 32 to i64
  %t43 = urem i64 %t41, %t42
  %t44 = sext i32 0 to i64
  %t45 = icmp eq i64 %t43, %t44
  %t46 = zext i1 %t45 to i32
  %t47 = add nsw i32 %t39, %t46
  ret i32 %t47
}

define dso_local i32 @"?vectors@@YAHXZ"() {
L0:
  %v65 = alloca <4 x i32>, align 16
  %v66 = alloca <4 x i32>, align 16
  %v67 = alloca <4 x i32>, align 16
  %v68 = alloca <4 x i32>, align 16
  %v69 = alloca <4 x i32>, align 16
  %v70 = alloca <4 x float>, align 16
  store <4 x i32> zeroinitializer, ptr %v65, align 1
  store i32 1, ptr %v65, align 4
  %t0 = sub nsw i32 0, 2
  %t1 = getelementptr inbounds i8, ptr %v65, i64 4
  store i32 %t0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v65, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = sub nsw i32 0, 4
  %t4 = getelementptr inbounds i8, ptr %v65, i64 12
  store i32 %t3, ptr %t4, align 4
  store <4 x i32> zeroinitializer, ptr %v66, align 1
  store i32 2, ptr %v66, align 4
  %t5 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 1, ptr %t5, align 4
  %t6 = sub nsw i32 0, 5
  %t7 = getelementptr inbounds i8, ptr %v66, i64 8
  store i32 %t6, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v66, i64 12
  store i32 7, ptr %t8, align 4
  %t9 = load <4 x i32>, ptr %v65, align 1
  %t10 = load <4 x i32>, ptr %v66, align 1
  %t11 = call <4 x i32> @llvm.smax.v4i32(<4 x i32> %t9, <4 x i32> %t10)
  store <4 x i32> %t11, ptr %v67, align 1
  %t12 = load <4 x i32>, ptr %v65, align 1
  %t13 = load <4 x i32>, ptr %v66, align 1
  %t14 = call <4 x i32> @llvm.smin.v4i32(<4 x i32> %t12, <4 x i32> %t13)
  store <4 x i32> %t14, ptr %v68, align 1
  %t15 = load <4 x i32>, ptr %v65, align 1
  %t16 = call <4 x i32> @llvm.abs.v4i32(<4 x i32> %t15, i1 false)
  store <4 x i32> %t16, ptr %v69, align 1
  %t17 = load <4 x i32>, ptr %v65, align 1
  %t18 = sitofp <4 x i32> %t17 to <4 x float>
  store <4 x float> %t18, ptr %v70, align 1
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %v67, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = sext i32 3 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v67, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 3
  %t28 = add nsw i32 %t22, %t27
  %t29 = sext i32 2 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %v68, i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 5
  %t34 = add nsw i32 %t28, %t33
  %t35 = sext i32 1 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %v69, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = mul nsw i32 %t38, 7
  %t40 = add nsw i32 %t34, %t39
  %t41 = sext i32 3 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %v70, i64 %t42
  %t44 = load float, ptr %t43, align 4
  %t45 = fptosi float %t44 to i32
  %t46 = mul nsw i32 %t45, 11
  %t47 = add nsw i32 %t40, %t46
  ret i32 %t47
}

define dso_local i32 @"?types@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 3
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 2, %t2
  %t4 = trunc i64 8 to i32
  %t5 = mul nsw i32 %t4, 5
  %t6 = sext i32 %t5 to i64
  %t7 = add i64 %t3, %t6
  %t8 = trunc i64 %t7 to i32
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  %t0 = shl i32 1, 14
  %t1 = shl i32 1, 20
  %t2 = call i32 @"??$overflow@H@@YAHHH@Z"(i32 %t1, i32 %t0)
  %t3 = trunc i32 200 to i16
  %t4 = trunc i32 300 to i16
  %t5 = call i32 @"??$overflow@F@@YAHFF@Z"(i16 %t4, i16 %t3)
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"??$overflow@I@@YAHII@Z"(i32 3, i32 5)
  %t8 = add nsw i32 %t6, %t7
  %t9 = sext i32 4 to i64
  %t10 = sext i32 62 to i64
  %t11 = shl i64 1, %t10
  %t12 = call i32 @"??$overflow@_J@@YAH_J0@Z"(i64 %t11, i64 %t9)
  %t13 = add nsw i32 %t8, %t12
  store i32 %t13, ptr %v78, align 4
  %t14 = load i32, ptr %v78, align 4
  %t15 = mul nsw i32 %t14, 7
  %t16 = sext i32 63 to i64
  %t17 = shl i64 1, %t16
  %t18 = sext i32 63 to i64
  %t19 = shl i64 1, %t18
  %t20 = sext i32 62 to i64
  %t21 = shl i64 1, %t20
  %t22 = sext i32 62 to i64
  %t23 = shl i64 1, %t22
  %t24 = call i32 @"?typed_overflow@@YAHHHII_J0_K1@Z"(i32 2000000000, i32 2000000000, i32 4000000000, i32 5, i64 %t23, i64 %t21, i64 %t19, i64 %t17)
  %t25 = add nsw i32 %t15, %t24
  store i32 %t25, ptr %v78, align 4
  %t26 = load i32, ptr %v78, align 4
  %t27 = mul nsw i32 %t26, 7
  %t28 = call i32 @"?bits@@YAHI_K@Z"(i32 15790088, i64 67817911560962048)
  %t29 = add nsw i32 %t27, %t28
  store i32 %t29, ptr %v78, align 4
  %t30 = load i32, ptr %v78, align 4
  %t31 = mul nsw i32 %t30, 7
  %t32 = sitofp i32 2 to double
  %t33 = sitofp i32 1 to double
  %t34 = call i32 @"?compare@@YAHNNN@Z"(double %t33, double %t32, double 0x7FF8000000000000)
  %t35 = add nsw i32 %t31, %t34
  store i32 %t35, ptr %v78, align 4
  %t36 = load i32, ptr %v78, align 4
  %t37 = mul nsw i32 %t36, 7
  %t38 = fneg double 0x4004000000000000
  %t39 = call i32 @"?rounded@@YAHMNO@Z"(float 0x4004000000000000, double %t38, double 0x401D000000000000)
  %t40 = add nsw i32 %t37, %t39
  store i32 %t40, ptr %v78, align 4
  %t41 = load i32, ptr %v78, align 4
  %t42 = mul nsw i32 %t41, 7
  %t43 = call i32 @"?infinite@@YAHXZ"()
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v78, align 4
  %t45 = load i32, ptr %v78, align 4
  %t46 = mul nsw i32 %t45, 7
  %t47 = call i32 @"?strings@@YAHPEBD@Z"(ptr @.str.1)
  %t48 = add nsw i32 %t46, %t47
  store i32 %t48, ptr %v78, align 4
  %t49 = load i32, ptr %v78, align 4
  %t50 = mul nsw i32 %t49, 7
  %t51 = call i32 @"?vectors@@YAHXZ"()
  %t52 = add nsw i32 %t50, %t51
  store i32 %t52, ptr %v78, align 4
  %t53 = load i32, ptr %v78, align 4
  %t54 = mul nsw i32 %t53, 7
  %t55 = call i32 @"?types@@YAHXZ"()
  %t56 = add nsw i32 %t54, %t55
  store i32 %t56, ptr %v78, align 4
  %t57 = load i32, ptr %v78, align 4
  %t58 = mul nsw i32 %t57, 7
  store i32 %t58, ptr %v78, align 4
  store i32 3, ptr %v79, align 4
  %t59 = cmpxchg ptr %v79, i32 3, i32 8 seq_cst seq_cst, align 4
  %t60 = extractvalue { i32, i1 } %t59, 1
  %t61 = load i32, ptr %v79, align 4
  %t62 = zext i1 %t60 to i32
  %t63 = add nsw i32 %t62, %t61
  %t64 = load i32, ptr %v78, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v78, align 4
  fence seq_cst
  %t66 = load i32, ptr %v78, align 4
  ret i32 %t66
}

define linkonce_odr dso_local i32 @"??$overflow@H@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  store i32 0, ptr %v18, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %t0, i32 %t1)
  %t3 = extractvalue { i32, i1 } %t2, 0
  store i32 %t3, ptr %v18, align 4
  %t4 = extractvalue { i32, i1 } %t2, 1
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t5, ptr %v19, align 4
  %t6 = load i32, ptr %v19, align 4
  %t7 = mul nsw i32 %t6, 31
  %t8 = load i32, ptr %v18, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v19, align 4
  %t10 = load i32, ptr %v19, align 4
  %t11 = mul nsw i32 %t10, 31
  %t12 = load i32, ptr %v14, align 4
  %t13 = load i32, ptr %v15, align 4
  %t14 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %t12, i32 %t13)
  %t15 = extractvalue { i32, i1 } %t14, 0
  store i32 %t15, ptr %v18, align 4
  %t16 = extractvalue { i32, i1 } %t14, 1
  br i1 %t16, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t17 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t18 = add nsw i32 %t11, %t17
  store i32 %t18, ptr %v19, align 4
  %t19 = load i32, ptr %v19, align 4
  %t20 = mul nsw i32 %t19, 31
  %t21 = load i32, ptr %v18, align 4
  %t22 = add nsw i32 %t20, %t21
  ret i32 %t22
}

$"??$overflow@H@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$overflow@F@@YAHFF@Z"(i16 %a0, i16 %a1) comdat {
L0:
  %v14 = alloca i16, align 2
  %v15 = alloca i16, align 2
  %v18 = alloca i16, align 2
  %v19 = alloca i32, align 4
  store i16 %a0, ptr %v14, align 2
  store i16 %a1, ptr %v15, align 2
  %t0 = trunc i32 0 to i16
  store i16 %t0, ptr %v18, align 2
  %t1 = load i16, ptr %v14, align 2
  %t2 = load i16, ptr %v15, align 2
  %t3 = call { i16, i1 } @llvm.smul.with.overflow.i16(i16 %t1, i16 %t2)
  %t4 = extractvalue { i16, i1 } %t3, 0
  store i16 %t4, ptr %v18, align 2
  %t5 = extractvalue { i16, i1 } %t3, 1
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t6, ptr %v19, align 4
  %t7 = load i32, ptr %v19, align 4
  %t8 = mul nsw i32 %t7, 31
  %t9 = load i16, ptr %v18, align 2
  %t10 = sext i16 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v19, align 4
  %t12 = load i32, ptr %v19, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = load i16, ptr %v14, align 2
  %t15 = load i16, ptr %v15, align 2
  %t16 = call { i16, i1 } @llvm.ssub.with.overflow.i16(i16 %t14, i16 %t15)
  %t17 = extractvalue { i16, i1 } %t16, 0
  store i16 %t17, ptr %v18, align 2
  %t18 = extractvalue { i16, i1 } %t16, 1
  br i1 %t18, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t19 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t20 = add nsw i32 %t13, %t19
  store i32 %t20, ptr %v19, align 4
  %t21 = load i32, ptr %v19, align 4
  %t22 = mul nsw i32 %t21, 31
  %t23 = load i16, ptr %v18, align 2
  %t24 = sext i16 %t23 to i32
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

$"??$overflow@F@@YAHFF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$overflow@I@@YAHII@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  store i32 0, ptr %v18, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %t0, i32 %t1)
  %t3 = extractvalue { i32, i1 } %t2, 0
  store i32 %t3, ptr %v18, align 4
  %t4 = extractvalue { i32, i1 } %t2, 1
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t5, ptr %v19, align 4
  %t6 = load i32, ptr %v19, align 4
  %t7 = mul nsw i32 %t6, 31
  %t8 = load i32, ptr %v18, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v19, align 4
  %t10 = load i32, ptr %v19, align 4
  %t11 = mul nsw i32 %t10, 31
  %t12 = load i32, ptr %v14, align 4
  %t13 = load i32, ptr %v15, align 4
  %t14 = call { i32, i1 } @llvm.usub.with.overflow.i32(i32 %t12, i32 %t13)
  %t15 = extractvalue { i32, i1 } %t14, 0
  store i32 %t15, ptr %v18, align 4
  %t16 = extractvalue { i32, i1 } %t14, 1
  br i1 %t16, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t17 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t18 = add nsw i32 %t11, %t17
  store i32 %t18, ptr %v19, align 4
  %t19 = load i32, ptr %v19, align 4
  %t20 = mul nsw i32 %t19, 31
  %t21 = load i32, ptr %v18, align 4
  %t22 = add nsw i32 %t20, %t21
  ret i32 %t22
}

$"??$overflow@I@@YAHII@Z" = comdat any

define linkonce_odr dso_local i32 @"??$overflow@_J@@YAH_J0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v14 = alloca i64, align 8
  %v15 = alloca i64, align 8
  %v18 = alloca i64, align 8
  %v19 = alloca i32, align 4
  store i64 %a0, ptr %v14, align 8
  store i64 %a1, ptr %v15, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v18, align 8
  %t1 = load i64, ptr %v14, align 8
  %t2 = load i64, ptr %v15, align 8
  %t3 = call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %t1, i64 %t2)
  %t4 = extractvalue { i64, i1 } %t3, 0
  store i64 %t4, ptr %v18, align 8
  %t5 = extractvalue { i64, i1 } %t3, 1
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t6, ptr %v19, align 4
  %t7 = load i32, ptr %v19, align 4
  %t8 = mul nsw i32 %t7, 31
  %t9 = load i64, ptr %v18, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v19, align 4
  %t12 = load i32, ptr %v19, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = load i64, ptr %v14, align 8
  %t15 = load i64, ptr %v15, align 8
  %t16 = call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 %t14, i64 %t15)
  %t17 = extractvalue { i64, i1 } %t16, 0
  store i64 %t17, ptr %v18, align 8
  %t18 = extractvalue { i64, i1 } %t16, 1
  br i1 %t18, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t19 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t20 = add nsw i32 %t13, %t19
  store i32 %t20, ptr %v19, align 4
  %t21 = load i32, ptr %v19, align 4
  %t22 = mul nsw i32 %t21, 31
  %t23 = load i64, ptr %v18, align 8
  %t24 = trunc i64 %t23 to i32
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

$"??$overflow@_J@@YAH_J0@Z" = comdat any

declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32)

declare { i32, i1 } @llvm.ssub.with.overflow.i32(i32, i32)

declare { i32, i1 } @llvm.smul.with.overflow.i32(i32, i32)

declare { i64, i1 } @llvm.sadd.with.overflow.i64(i64, i64)

declare { i64, i1 } @llvm.ssub.with.overflow.i64(i64, i64)

declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64)

declare { i32, i1 } @llvm.uadd.with.overflow.i32(i32, i32)

declare { i32, i1 } @llvm.usub.with.overflow.i32(i32, i32)

declare { i32, i1 } @llvm.umul.with.overflow.i32(i32, i32)

declare { i64, i1 } @llvm.uadd.with.overflow.i64(i64, i64)

declare { i64, i1 } @llvm.usub.with.overflow.i64(i64, i64)

declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64)

declare i32 @llvm.ctpop.i32(i32)

declare i32 @llvm.cttz.i32(i32, i1)

declare i64 @llvm.cttz.i64(i64, i1)

declare i32 @llvm.ctlz.i32(i32, i1)

declare i64 @llvm.ctlz.i64(i64, i1)

declare i64 @llvm.ctpop.i64(i64)

declare i32 @llvm.fshr.i32(i32, i32, i32)

declare i64 @llvm.fshr.i64(i64, i64, i64)

declare i1 @llvm.is.fpclass.f64(double, i32)

declare float @llvm.ceil.f32(float)

declare double @llvm.ceil.f64(double)

declare float @llvm.floor.f32(float)

declare double @llvm.floor.f64(double)

declare float @llvm.round.f32(float)

declare float @llvm.trunc.f32(float)

declare i64 @wcslen(ptr)

declare void @llvm.memmove.p0.p0.i64(ptr, ptr, i64, i1)

declare i64 @strlen(ptr)

declare ptr @memchr(ptr, i32, i64)

declare <4 x i32> @llvm.smax.v4i32(<4 x i32>, <4 x i32>)

declare <4 x i32> @llvm.smin.v4i32(<4 x i32>, <4 x i32>)

declare <4 x i32> @llvm.abs.v4i32(<4 x i32>, i1)

declare { i16, i1 } @llvm.smul.with.overflow.i16(i16, i16)

declare { i16, i1 } @llvm.ssub.with.overflow.i16(i16, i16)

@.str.0 = private unnamed_addr constant [3 x i16] [i16 97, i16 99, i16 0], align 2

@.str.1 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

