target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"a" = dso_local global i32 3, align 4

@"b" = dso_local global i32 3, align 4

@"g" = dso_local global float 0x3FE0000000000000, align 4

@"p" = dso_local global ptr null, align 8

@"w" = dso_local global i64 1, align 8

@"s1" = dso_local global i32 4, align 4

@"s2" = dso_local global i32 4, align 4

@"s3" = dso_local global i32 4, align 4

@"s4" = dso_local global i32 4, align 4

@"s5" = dso_local global i32 4, align 4

@"s6" = dso_local global i32 4, align 4

@"t1" = dso_local global i32 1, align 4

@"t2" = dso_local global i32 1, align 4

@"t3" = dso_local global i32 1, align 4

@"q" = dso_local global i32 300, align 4

@"q2" = dso_local global i32 77, align 4

@"kept" = dso_local global i8 1, align 1

@"narrow" = dso_local global i8 1, align 1

@"real" = dso_local global [4 x i8] c"\00\00\80?", align 4

@"wide" = dso_local global i64 0, align 8

@"table" = dso_local global [4 x i32] [i32 1, i32 1, i32 0, i32 1], align 16

define dso_local i32 @"pass"(i32 %a0, i32 %a1) {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v33, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"run"() {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i8, align 1
  %v38 = alloca float, align 4
  %v39 = alloca i64, align 8
  %v40 = alloca i8, align 1
  %v41 = alloca double, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i32 1000, ptr %v36, align 4
  %t0 = load i32, ptr @"a", align 4
  %t1 = load i32, ptr @"b", align 4
  %t2 = icmp eq i32 %t0, %t1
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v37, align 1
  %t4 = load i32, ptr @"a", align 4
  %t5 = load i32, ptr @"b", align 4
  %t6 = icmp eq i32 %t4, %t5
  %t7 = uitofp i1 %t6 to float
  store float %t7, ptr %v38, align 4
  %t8 = load i32, ptr @"a", align 4
  %t9 = icmp ne i32 %t8, 0
  %t10 = xor i1 %t9, true
  %t11 = zext i1 %t10 to i64
  store i64 %t11, ptr %v39, align 8
  %t12 = load i32, ptr @"a", align 4
  %t13 = load i32, ptr @"b", align 4
  %t14 = icmp ne i32 %t12, %t13
  br i1 %t14, label %L2, label %L1
L1:
  %t15 = load float, ptr @"g", align 4
  %t16 = fcmp une float %t15, 0.0
  br label %L2
L2:
  %t17 = phi i1 [ true, %L0 ], [ %t16, %L1 ]
  %t18 = zext i1 %t17 to i8
  store i8 %t18, ptr %v40, align 1
  %t19 = load i32, ptr @"a", align 4
  %t20 = load i32, ptr @"b", align 4
  %t21 = icmp eq i32 %t19, %t20
  %t22 = zext i1 %t21 to i32
  %t23 = sub nsw i32 0, %t22
  %t24 = sitofp i32 %t23 to double
  store double %t24, ptr %v41, align 8
  %t25 = load i32, ptr @"a", align 4
  %t26 = load i32, ptr @"b", align 4
  %t27 = icmp eq i32 %t25, %t26
  %t28 = load i32, ptr @"a", align 4
  %t29 = load i32, ptr @"b", align 4
  %t30 = icmp slt i32 %t28, %t29
  %t31 = zext i1 %t27 to i32
  %t32 = zext i1 %t30 to i32
  %t33 = add nsw i32 %t31, %t32
  %t34 = load i32, ptr @"a", align 4
  %t35 = icmp ne i32 %t34, 0
  %t36 = xor i1 %t35, true
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t33, %t37
  %t39 = load ptr, ptr @"p", align 8
  %t40 = icmp eq ptr %t39, null
  %t41 = zext i1 %t40 to i32
  %t42 = add nsw i32 %t38, %t41
  %t43 = load ptr, ptr @"p", align 8
  %t44 = icmp ne ptr %t43, null
  %t45 = xor i1 %t44, true
  %t46 = zext i1 %t45 to i32
  %t47 = add nsw i32 %t42, %t46
  %t48 = load i32, ptr @"a", align 4
  %t49 = icmp ne i32 %t48, 0
  br i1 %t49, label %L3, label %L4
L3:
  %t50 = load i32, ptr @"b", align 4
  %t51 = icmp ne i32 %t50, 0
  br label %L4
L4:
  %t52 = phi i1 [ false, %L2 ], [ %t51, %L3 ]
  %t53 = zext i1 %t52 to i32
  %t54 = shl i32 %t53, 3
  %t55 = add nsw i32 %t47, %t54
  %t56 = load i32, ptr @"a", align 4
  %t57 = icmp ne i32 %t56, 0
  br i1 %t57, label %L6, label %L5
L5:
  %t58 = load i64, ptr @"w", align 8
  %t59 = icmp ne i64 %t58, 0
  br label %L6
L6:
  %t60 = phi i1 [ true, %L4 ], [ %t59, %L5 ]
  %t61 = zext i1 %t60 to i32
  %t62 = sub nsw i32 %t55, %t61
  store i32 %t62, ptr %v42, align 4
  %t63 = load i32, ptr @"a", align 4
  %t64 = load i32, ptr @"b", align 4
  %t65 = icmp eq i32 %t63, %t64
  %t66 = zext i1 %t65 to i64
  %t67 = mul i64 %t66, 4
  %t68 = getelementptr inbounds i8, ptr @"table", i64 %t67
  store ptr %t68, ptr %v43, align 8
  %t69 = load i32, ptr @"a", align 4
  %t70 = load i32, ptr @"b", align 4
  %t71 = icmp eq i32 %t69, %t70
  %t72 = zext i1 %t71 to i32
  %t73 = shl i32 1, %t72
  store i32 %t73, ptr %v44, align 4
  %t74 = load i32, ptr @"a", align 4
  %t75 = load i32, ptr @"b", align 4
  %t76 = icmp eq i32 %t74, %t75
  %t77 = zext i1 %t76 to i32
  %t78 = sub nsw i32 0, %t77
  store i32 %t78, ptr %v45, align 4
  %t79 = load i32, ptr @"a", align 4
  %t80 = load i32, ptr @"b", align 4
  %t81 = icmp eq i32 %t79, %t80
  %t82 = zext i1 %t81 to i32
  %t83 = xor i32 %t82, -1
  store i32 %t83, ptr %v46, align 4
  %t84 = load i32, ptr @"a", align 4
  %t85 = load i32, ptr @"b", align 4
  %t86 = icmp eq i32 %t84, %t85
  %t87 = xor i1 %t86, true
  %t88 = load i32, ptr @"a", align 4
  %t89 = load i32, ptr @"b", align 4
  %t90 = icmp slt i32 %t88, %t89
  %t91 = zext i1 %t87 to i32
  %t92 = zext i1 %t90 to i32
  %t93 = icmp eq i32 %t91, %t92
  %t94 = zext i1 %t93 to i32
  store i32 %t94, ptr %v47, align 4
  %t95 = load i32, ptr @"a", align 4
  %t96 = icmp ne i32 %t95, 0
  br i1 %t96, label %L7, label %L8
L7:
  %t97 = load i32, ptr @"a", align 4
  %t98 = load i32, ptr @"b", align 4
  %t99 = icmp eq i32 %t97, %t98
  %t100 = zext i1 %t99 to i32
  br label %L9
L8:
  br label %L9
L9:
  %t101 = phi i32 [ %t100, %L7 ], [ 7, %L8 ]
  store i32 %t101, ptr %v48, align 4
  %t102 = load i32, ptr @"b", align 4
  %t103 = icmp ne i32 %t102, 0
  br i1 %t103, label %L10, label %L11
L10:
  br label %L12
L11:
  %t104 = load i32, ptr @"a", align 4
  %t105 = icmp ne i32 %t104, 0
  %t106 = xor i1 %t105, true
  %t107 = zext i1 %t106 to i32
  br label %L12
L12:
  %t108 = phi i32 [ 9, %L10 ], [ %t107, %L11 ]
  store i32 %t108, ptr %v49, align 4
  %t109 = load i32, ptr @"a", align 4
  %t110 = load i32, ptr @"b", align 4
  %t111 = icmp eq i32 %t109, %t110
  %t112 = zext i1 %t111 to i32
  store i32 %t112, ptr %v50, align 4
  %t113 = load i32, ptr @"a", align 4
  %t114 = load i32, ptr @"b", align 4
  %t115 = icmp eq i32 %t113, %t114
  %t116 = zext i1 %t115 to i32
  switch i32 %t116, label %L13 [
    i32 1, label %L14
    i32 0, label %L15
  ]
L14:
  %t117 = load i32, ptr %v42, align 4
  %t118 = add nsw i32 %t117, 100
  store i32 %t118, ptr %v42, align 4
  br label %L13
L15:
  %t119 = load i32, ptr %v42, align 4
  %t120 = add nsw i32 %t119, 5
  store i32 %t120, ptr %v42, align 4
  br label %L13
L13:
  %t121 = load i32, ptr @"a", align 4
  %t122 = load i32, ptr @"b", align 4
  %t123 = icmp eq i32 %t121, %t122
  %t124 = zext i1 %t123 to i32
  %t125 = icmp eq i32 %t124, 1
  %t126 = load i32, ptr %v42, align 4
  %t127 = zext i1 %t125 to i32
  %t128 = add nsw i32 %t126, %t127
  store i32 %t128, ptr %v42, align 4
  %t129 = load i32, ptr @"a", align 4
  %t130 = load i32, ptr @"b", align 4
  %t131 = icmp eq i32 %t129, %t130
  %t132 = zext i1 %t131 to i32
  %t133 = add nsw i32 %t132, 1
  %t134 = load i32, ptr %v42, align 4
  %t135 = mul nsw i32 %t134, %t133
  store i32 %t135, ptr %v42, align 4
  %t136 = load i32, ptr @"a", align 4
  %t137 = load i32, ptr @"b", align 4
  %t138 = icmp eq i32 %t136, %t137
  %t139 = load i64, ptr %v39, align 8
  %t140 = zext i1 %t138 to i64
  %t141 = add nsw i64 %t139, %t140
  store i64 %t141, ptr %v39, align 8
  %t142 = load i32, ptr @"a", align 4
  %t143 = load i32, ptr @"b", align 4
  %t144 = icmp eq i32 %t142, %t143
  %t145 = load i8, ptr %v37, align 1
  %t146 = trunc i8 %t145 to i1
  %t147 = zext i1 %t146 to i32
  %t148 = zext i1 %t144 to i32
  %t149 = and i32 %t147, %t148
  %t150 = icmp ne i32 %t149, 0
  %t151 = zext i1 %t150 to i8
  store i8 %t151, ptr %v37, align 1
  %t152 = load i32, ptr @"a", align 4
  %t153 = load i32, ptr @"b", align 4
  %t154 = icmp slt i32 %t152, %t153
  %t155 = load i8, ptr %v37, align 1
  %t156 = trunc i8 %t155 to i1
  %t157 = zext i1 %t156 to i32
  %t158 = zext i1 %t154 to i32
  %t159 = or i32 %t157, %t158
  %t160 = icmp ne i32 %t159, 0
  %t161 = zext i1 %t160 to i8
  store i8 %t161, ptr %v37, align 1
  %t162 = load ptr, ptr @"p", align 8
  %t163 = icmp ne ptr %t162, null
  %t164 = xor i1 %t163, true
  %t165 = load i8, ptr %v40, align 1
  %t166 = zext i8 %t165 to i32
  %t167 = zext i1 %t164 to i32
  %t168 = add nsw i32 %t166, %t167
  %t169 = trunc i32 %t168 to i8
  store i8 %t169, ptr %v40, align 1
  %t170 = load i32, ptr %v42, align 4
  %t171 = load i32, ptr %v36, align 4
  %t172 = add nsw i32 %t170, %t171
  %t173 = load i8, ptr %v37, align 1
  %t174 = trunc i8 %t173 to i1
  %t175 = zext i1 %t174 to i32
  %t176 = add nsw i32 %t172, %t175
  %t177 = load float, ptr %v38, align 4
  %t178 = fptosi float %t177 to i32
  %t179 = add nsw i32 %t176, %t178
  %t180 = load i64, ptr %v39, align 8
  %t181 = trunc i64 %t180 to i32
  %t182 = add nsw i32 %t179, %t181
  %t183 = load i8, ptr %v40, align 1
  %t184 = zext i8 %t183 to i32
  %t185 = add nsw i32 %t182, %t184
  %t186 = load double, ptr %v41, align 8
  %t187 = fptosi double %t186 to i32
  %t188 = add nsw i32 %t185, %t187
  %t189 = load i32, ptr @"a", align 4
  %t190 = icmp ne i32 %t189, 0
  %t191 = xor i1 %t190, true
  %t192 = zext i1 %t191 to i32
  %t193 = load i32, ptr @"a", align 4
  %t194 = load i32, ptr @"b", align 4
  %t195 = icmp eq i32 %t193, %t194
  %t196 = zext i1 %t195 to i32
  %t197 = call i32 @"pass"(i32 %t196, i32 %t192)
  %t198 = add nsw i32 %t188, %t197
  %t199 = load ptr, ptr %v43, align 8
  %t200 = load i32, ptr %t199, align 4
  %t201 = add nsw i32 %t198, %t200
  %t202 = load i32, ptr %v44, align 4
  %t203 = add nsw i32 %t201, %t202
  %t204 = load i32, ptr %v45, align 4
  %t205 = add nsw i32 %t203, %t204
  %t206 = load i32, ptr %v46, align 4
  %t207 = add nsw i32 %t205, %t206
  %t208 = load i32, ptr %v47, align 4
  %t209 = add nsw i32 %t207, %t208
  %t210 = load i32, ptr %v48, align 4
  %t211 = add nsw i32 %t209, %t210
  %t212 = load i32, ptr %v49, align 4
  %t213 = add nsw i32 %t211, %t212
  %t214 = load i32, ptr %v50, align 4
  %t215 = add nsw i32 %t213, %t214
  %t216 = load i8, ptr @"kept", align 1
  %t217 = trunc i8 %t216 to i1
  %t218 = zext i1 %t217 to i32
  %t219 = add nsw i32 %t215, %t218
  %t220 = load i8, ptr @"narrow", align 1
  %t221 = sext i8 %t220 to i32
  %t222 = add nsw i32 %t219, %t221
  %t223 = load float, ptr @"real", align 4
  %t224 = fptosi float %t223 to i32
  %t225 = add nsw i32 %t222, %t224
  %t226 = load i64, ptr @"wide", align 8
  %t227 = trunc i64 %t226 to i32
  %t228 = add nsw i32 %t225, %t227
  %t229 = load i32, ptr @"s1", align 4
  %t230 = mul nsw i32 %t229, 3
  %t231 = add nsw i32 %t228, %t230
  %t232 = load i32, ptr @"s2", align 4
  %t233 = mul nsw i32 %t232, 5
  %t234 = add nsw i32 %t231, %t233
  %t235 = load i32, ptr @"s3", align 4
  %t236 = mul nsw i32 %t235, 7
  %t237 = add nsw i32 %t234, %t236
  %t238 = load i32, ptr @"s4", align 4
  %t239 = mul nsw i32 %t238, 11
  %t240 = add nsw i32 %t237, %t239
  %t241 = load i32, ptr @"s5", align 4
  %t242 = mul nsw i32 %t241, 13
  %t243 = add nsw i32 %t240, %t242
  %t244 = load i32, ptr @"s6", align 4
  %t245 = mul nsw i32 %t244, 17
  %t246 = add nsw i32 %t243, %t245
  %t247 = load i32, ptr @"t1", align 4
  %t248 = mul nsw i32 %t247, 19
  %t249 = add nsw i32 %t246, %t248
  %t250 = load i32, ptr @"t2", align 4
  %t251 = mul nsw i32 %t250, 23
  %t252 = add nsw i32 %t249, %t251
  %t253 = load i32, ptr @"t3", align 4
  %t254 = mul nsw i32 %t253, 29
  %t255 = add nsw i32 %t252, %t254
  %t256 = load i32, ptr @"q", align 4
  %t257 = add nsw i32 %t255, %t256
  %t258 = load i32, ptr @"q2", align 4
  %t259 = add nsw i32 %t257, %t258
  %t260 = trunc i64 4 to i32
  %t261 = add nsw i32 %t259, %t260
  ret i32 %t261
}

