target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca [32 x i8], align 8
  %v24 = alloca i32, align 4
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store i32 3, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = mul i64 %t1, 4
  %t4 = icmp ugt i64 %t1, 4611686018427387903
  %t5 = select i1 %t4, i64 -1, i64 %t3
  %t6 = icmp ult i64 %t1, 2
  %t7 = select i1 %t6, i64 -1, i64 %t5
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  call void @llvm.memset.p0.i64(ptr align 1 %t8, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %t8, i8 0, i64 4, i1 false)
  store i8 97, ptr %t8, align 1
  %t9 = getelementptr inbounds i8, ptr %t8, i64 1
  store i8 98, ptr %t9, align 1
  %t10 = getelementptr inbounds i8, ptr %t8, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t10, ptr align 1 @.str.0, i64 2, i1 false)
  %t11 = sub i64 %t3, 8
  %t12 = getelementptr inbounds i8, ptr %t8, i64 8
  call void @llvm.memset.p0.i64(ptr align 1 %t12, i8 0, i64 %t11, i1 false)
  store ptr %t8, ptr %v19, align 8
  %t13 = load i32, ptr %v18, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 2
  %t16 = mul i64 %t14, 8
  %t17 = icmp ugt i64 %t14, 2305843009213693951
  %t18 = select i1 %t17, i64 -1, i64 %t16
  %t19 = icmp ult i64 %t14, 2
  %t20 = select i1 %t19, i64 -1, i64 %t18
  %t21 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t20)
  call void @llvm.memset.p0.i64(ptr align 4 %t21, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t21, i8 0, i64 8, i1 false)
  store i32 1, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  store i32 2, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %t21, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t23, i8 0, i64 8, i1 false)
  store i32 3, ptr %t23, align 4
  %t24 = sub i64 %t16, 16
  %t25 = getelementptr inbounds i8, ptr %t21, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t25, i8 0, i64 %t24, i1 false)
  store ptr %t21, ptr %v20, align 8
  %t26 = load i32, ptr %v18, align 4
  %t27 = add nsw i32 %t26, 1
  %t28 = sext i32 %t27 to i64
  %t29 = mul i64 %t28, 2
  %t30 = mul i64 %t28, 8
  %t31 = icmp ugt i64 %t28, 2305843009213693951
  %t32 = select i1 %t31, i64 -1, i64 %t30
  %t33 = icmp ult i64 %t28, 2
  %t34 = select i1 %t33, i64 -1, i64 %t32
  %t35 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t34)
  call void @llvm.memset.p0.i64(ptr align 4 %t35, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t35, i8 0, i64 8, i1 false)
  store i32 5, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %t35, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t36, i8 0, i64 8, i1 false)
  store i32 6, ptr %t36, align 4
  %t37 = getelementptr inbounds i8, ptr %t36, i64 4
  store i32 7, ptr %t37, align 4
  %t38 = sub i64 %t30, 16
  %t39 = getelementptr inbounds i8, ptr %t35, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t39, i8 0, i64 %t38, i1 false)
  store ptr %t35, ptr %v21, align 8
  %t40 = sext i32 2 to i64
  %t41 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 32)
  call void @llvm.memset.p0.i64(ptr align 4 %t41, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t41, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t41, i8 0, i64 8, i1 false)
  store i32 1, ptr %t41, align 4
  %t42 = getelementptr inbounds i8, ptr %t41, i64 4
  store i32 2, ptr %t42, align 4
  %t43 = getelementptr inbounds i8, ptr %t41, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t43, i8 0, i64 8, i1 false)
  store i32 3, ptr %t43, align 4
  %t44 = getelementptr inbounds i8, ptr %t43, i64 4
  store i32 4, ptr %t44, align 4
  %t45 = getelementptr inbounds i8, ptr %t41, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t45, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t45, i8 0, i64 8, i1 false)
  store i32 5, ptr %t45, align 4
  store ptr %t41, ptr %v22, align 8
  store i32 0, ptr %v24, align 4
  br label %L1
L1:
  %t46 = load i32, ptr %v24, align 4
  %t47 = icmp slt i32 %t46, 32
  br i1 %t47, label %L2, label %L4
L2:
  %t48 = load i32, ptr %v24, align 4
  %t49 = sext i32 %t48 to i64
  %t50 = getelementptr inbounds i8, ptr %v23, i64 %t49
  %t51 = trunc i32 9 to i8
  store i8 %t51, ptr %t50, align 1
  br label %L3
L3:
  %t52 = load i32, ptr %v24, align 4
  %t53 = add nsw i32 %t52, 1
  store i32 %t53, ptr %v24, align 4
  br label %L1
L4:
  %t54 = sext i32 8 to i64
  call void @llvm.memset.p0.i64(ptr align 1 %v23, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 @.str.1, i64 3, i1 false)
  store ptr %v23, ptr %v25, align 8
  %t55 = sext i32 3 to i64
  %t56 = sext i32 16 to i64
  %t57 = getelementptr inbounds i8, ptr %v23, i64 %t56
  call void @llvm.memset.p0.i64(ptr align 4 %t57, i8 0, i64 12, i1 false)
  store i32 4, ptr %t57, align 4
  %t58 = getelementptr inbounds i8, ptr %t57, i64 4
  store i32 5, ptr %t58, align 4
  store ptr %t57, ptr %v26, align 8
  %t59 = load ptr, ptr %v19, align 8
  %t60 = sext i32 0 to i64
  %t61 = mul i64 %t60, 4
  %t62 = getelementptr inbounds i8, ptr %t59, i64 %t61
  %t63 = sext i32 0 to i64
  %t64 = getelementptr inbounds i8, ptr %t62, i64 %t63
  %t65 = load i8, ptr %t64, align 1
  %t66 = load ptr, ptr %v19, align 8
  %t67 = sext i32 0 to i64
  %t68 = mul i64 %t67, 4
  %t69 = getelementptr inbounds i8, ptr %t66, i64 %t68
  %t70 = sext i32 1 to i64
  %t71 = getelementptr inbounds i8, ptr %t69, i64 %t70
  %t72 = load i8, ptr %t71, align 1
  %t73 = sext i8 %t72 to i32
  %t74 = mul nsw i32 %t73, 2
  %t75 = sext i8 %t65 to i32
  %t76 = add nsw i32 %t75, %t74
  %t77 = load ptr, ptr %v19, align 8
  %t78 = sext i32 1 to i64
  %t79 = mul i64 %t78, 4
  %t80 = getelementptr inbounds i8, ptr %t77, i64 %t79
  %t81 = sext i32 0 to i64
  %t82 = getelementptr inbounds i8, ptr %t80, i64 %t81
  %t83 = load i8, ptr %t82, align 1
  %t84 = sext i8 %t83 to i32
  %t85 = mul nsw i32 %t84, 3
  %t86 = add nsw i32 %t76, %t85
  %t87 = load ptr, ptr %v19, align 8
  %t88 = sext i32 2 to i64
  %t89 = mul i64 %t88, 4
  %t90 = getelementptr inbounds i8, ptr %t87, i64 %t89
  %t91 = sext i32 0 to i64
  %t92 = getelementptr inbounds i8, ptr %t90, i64 %t91
  %t93 = load i8, ptr %t92, align 1
  %t94 = sext i8 %t93 to i32
  %t95 = add nsw i32 %t86, %t94
  %t96 = load ptr, ptr %v25, align 8
  %t97 = sext i32 0 to i64
  %t98 = getelementptr inbounds i8, ptr %t96, i64 %t97
  %t99 = load i8, ptr %t98, align 1
  %t100 = sext i8 %t99 to i32
  %t101 = add nsw i32 %t95, %t100
  %t102 = load ptr, ptr %v25, align 8
  %t103 = sext i32 1 to i64
  %t104 = getelementptr inbounds i8, ptr %t102, i64 %t103
  %t105 = load i8, ptr %t104, align 1
  %t106 = sext i8 %t105 to i32
  %t107 = add nsw i32 %t101, %t106
  %t108 = load ptr, ptr %v25, align 8
  %t109 = sext i32 5 to i64
  %t110 = getelementptr inbounds i8, ptr %t108, i64 %t109
  %t111 = load i8, ptr %t110, align 1
  %t112 = sext i8 %t111 to i32
  %t113 = add nsw i32 %t107, %t112
  %t114 = sext i32 8 to i64
  %t115 = getelementptr inbounds i8, ptr %v23, i64 %t114
  %t116 = load i8, ptr %t115, align 1
  %t117 = sext i8 %t116 to i32
  %t118 = add nsw i32 %t113, %t117
  %t119 = load ptr, ptr %v26, align 8
  %t120 = sext i32 0 to i64
  %t121 = mul i64 %t120, 4
  %t122 = getelementptr inbounds i8, ptr %t119, i64 %t121
  %t123 = load i32, ptr %t122, align 4
  %t124 = add nsw i32 %t118, %t123
  %t125 = load ptr, ptr %v26, align 8
  %t126 = sext i32 1 to i64
  %t127 = mul i64 %t126, 4
  %t128 = getelementptr inbounds i8, ptr %t125, i64 %t127
  %t129 = load i32, ptr %t128, align 4
  %t130 = mul nsw i32 %t129, 10
  %t131 = add nsw i32 %t124, %t130
  %t132 = load ptr, ptr %v26, align 8
  %t133 = sext i32 2 to i64
  %t134 = mul i64 %t133, 4
  %t135 = getelementptr inbounds i8, ptr %t132, i64 %t134
  %t136 = load i32, ptr %t135, align 4
  %t137 = add nsw i32 %t131, %t136
  store i32 %t137, ptr %v27, align 4
  %t138 = load ptr, ptr %v20, align 8
  %t139 = sext i32 0 to i64
  %t140 = mul i64 %t139, 8
  %t141 = getelementptr inbounds i8, ptr %t138, i64 %t140
  %t142 = sext i32 0 to i64
  %t143 = mul i64 %t142, 4
  %t144 = getelementptr inbounds i8, ptr %t141, i64 %t143
  %t145 = load i32, ptr %t144, align 4
  %t146 = load ptr, ptr %v20, align 8
  %t147 = sext i32 0 to i64
  %t148 = mul i64 %t147, 8
  %t149 = getelementptr inbounds i8, ptr %t146, i64 %t148
  %t150 = sext i32 1 to i64
  %t151 = mul i64 %t150, 4
  %t152 = getelementptr inbounds i8, ptr %t149, i64 %t151
  %t153 = load i32, ptr %t152, align 4
  %t154 = mul nsw i32 %t153, 10
  %t155 = add nsw i32 %t145, %t154
  %t156 = load ptr, ptr %v20, align 8
  %t157 = sext i32 1 to i64
  %t158 = mul i64 %t157, 8
  %t159 = getelementptr inbounds i8, ptr %t156, i64 %t158
  %t160 = sext i32 0 to i64
  %t161 = mul i64 %t160, 4
  %t162 = getelementptr inbounds i8, ptr %t159, i64 %t161
  %t163 = load i32, ptr %t162, align 4
  %t164 = mul nsw i32 %t163, 100
  %t165 = add nsw i32 %t155, %t164
  %t166 = load ptr, ptr %v20, align 8
  %t167 = sext i32 1 to i64
  %t168 = mul i64 %t167, 8
  %t169 = getelementptr inbounds i8, ptr %t166, i64 %t168
  %t170 = sext i32 1 to i64
  %t171 = mul i64 %t170, 4
  %t172 = getelementptr inbounds i8, ptr %t169, i64 %t171
  %t173 = load i32, ptr %t172, align 4
  %t174 = add nsw i32 %t165, %t173
  %t175 = load ptr, ptr %v20, align 8
  %t176 = sext i32 2 to i64
  %t177 = mul i64 %t176, 8
  %t178 = getelementptr inbounds i8, ptr %t175, i64 %t177
  %t179 = sext i32 0 to i64
  %t180 = mul i64 %t179, 4
  %t181 = getelementptr inbounds i8, ptr %t178, i64 %t180
  %t182 = load i32, ptr %t181, align 4
  %t183 = add nsw i32 %t174, %t182
  %t184 = load ptr, ptr %v21, align 8
  %t185 = sext i32 0 to i64
  %t186 = mul i64 %t185, 8
  %t187 = getelementptr inbounds i8, ptr %t184, i64 %t186
  %t188 = sext i32 0 to i64
  %t189 = mul i64 %t188, 4
  %t190 = getelementptr inbounds i8, ptr %t187, i64 %t189
  %t191 = load i32, ptr %t190, align 4
  %t192 = add nsw i32 %t183, %t191
  %t193 = load ptr, ptr %v21, align 8
  %t194 = sext i32 0 to i64
  %t195 = mul i64 %t194, 8
  %t196 = getelementptr inbounds i8, ptr %t193, i64 %t195
  %t197 = sext i32 1 to i64
  %t198 = mul i64 %t197, 4
  %t199 = getelementptr inbounds i8, ptr %t196, i64 %t198
  %t200 = load i32, ptr %t199, align 4
  %t201 = add nsw i32 %t192, %t200
  %t202 = load ptr, ptr %v21, align 8
  %t203 = sext i32 1 to i64
  %t204 = mul i64 %t203, 8
  %t205 = getelementptr inbounds i8, ptr %t202, i64 %t204
  %t206 = sext i32 0 to i64
  %t207 = mul i64 %t206, 4
  %t208 = getelementptr inbounds i8, ptr %t205, i64 %t207
  %t209 = load i32, ptr %t208, align 4
  %t210 = mul nsw i32 %t209, 10
  %t211 = add nsw i32 %t201, %t210
  %t212 = load ptr, ptr %v21, align 8
  %t213 = sext i32 1 to i64
  %t214 = mul i64 %t213, 8
  %t215 = getelementptr inbounds i8, ptr %t212, i64 %t214
  %t216 = sext i32 1 to i64
  %t217 = mul i64 %t216, 4
  %t218 = getelementptr inbounds i8, ptr %t215, i64 %t217
  %t219 = load i32, ptr %t218, align 4
  %t220 = mul nsw i32 %t219, 100
  %t221 = add nsw i32 %t211, %t220
  %t222 = load ptr, ptr %v21, align 8
  %t223 = sext i32 3 to i64
  %t224 = mul i64 %t223, 8
  %t225 = getelementptr inbounds i8, ptr %t222, i64 %t224
  %t226 = sext i32 1 to i64
  %t227 = mul i64 %t226, 4
  %t228 = getelementptr inbounds i8, ptr %t225, i64 %t227
  %t229 = load i32, ptr %t228, align 4
  %t230 = add nsw i32 %t221, %t229
  %t231 = load ptr, ptr %v22, align 8
  %t232 = sext i32 0 to i64
  %t233 = mul i64 %t232, 16
  %t234 = getelementptr inbounds i8, ptr %t231, i64 %t233
  %t235 = sext i32 0 to i64
  %t236 = mul i64 %t235, 8
  %t237 = getelementptr inbounds i8, ptr %t234, i64 %t236
  %t238 = sext i32 1 to i64
  %t239 = mul i64 %t238, 4
  %t240 = getelementptr inbounds i8, ptr %t237, i64 %t239
  %t241 = load i32, ptr %t240, align 4
  %t242 = mul nsw i32 %t241, 7
  %t243 = add nsw i32 %t230, %t242
  %t244 = load ptr, ptr %v22, align 8
  %t245 = sext i32 1 to i64
  %t246 = mul i64 %t245, 16
  %t247 = getelementptr inbounds i8, ptr %t244, i64 %t246
  %t248 = sext i32 0 to i64
  %t249 = mul i64 %t248, 8
  %t250 = getelementptr inbounds i8, ptr %t247, i64 %t249
  %t251 = sext i32 0 to i64
  %t252 = mul i64 %t251, 4
  %t253 = getelementptr inbounds i8, ptr %t250, i64 %t252
  %t254 = load i32, ptr %t253, align 4
  %t255 = mul nsw i32 %t254, 11
  %t256 = add nsw i32 %t243, %t255
  %t257 = load ptr, ptr %v22, align 8
  %t258 = sext i32 1 to i64
  %t259 = mul i64 %t258, 16
  %t260 = getelementptr inbounds i8, ptr %t257, i64 %t259
  %t261 = sext i32 1 to i64
  %t262 = mul i64 %t261, 8
  %t263 = getelementptr inbounds i8, ptr %t260, i64 %t262
  %t264 = sext i32 1 to i64
  %t265 = mul i64 %t264, 4
  %t266 = getelementptr inbounds i8, ptr %t263, i64 %t265
  %t267 = load i32, ptr %t266, align 4
  %t268 = add nsw i32 %t256, %t267
  %t269 = load i32, ptr %v27, align 4
  %t270 = add nsw i32 %t269, %t268
  store i32 %t270, ptr %v27, align 4
  %t271 = load ptr, ptr %v19, align 8
  %t272 = icmp ne ptr %t271, null
  br i1 %t272, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t271)
  br label %L6
L6:
  %t273 = load ptr, ptr %v20, align 8
  %t274 = icmp ne ptr %t273, null
  br i1 %t274, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t273)
  br label %L8
L8:
  %t275 = load ptr, ptr %v21, align 8
  %t276 = icmp ne ptr %t275, null
  br i1 %t276, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t275)
  br label %L10
L10:
  %t277 = load ptr, ptr %v22, align 8
  %t278 = icmp ne ptr %t277, null
  br i1 %t278, label %L11, label %L12
L11:
  call void @"??_V@YAXPEAX@Z"(ptr %t277)
  br label %L12
L12:
  %t279 = load i32, ptr %v27, align 4
  ret i32 %t279
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@.str.0 = private unnamed_addr constant [2 x i8] c"d\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"hi\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

