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
  %t4 = icmp ult i64 %t1, 2
  %t5 = select i1 %t4, i64 -1, i64 %t3
  %t6 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t5)
  call void @llvm.memset.p0.i64(ptr align 1 %t6, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %t6, i8 0, i64 4, i1 false)
  store i8 97, ptr %t6, align 1
  %t7 = getelementptr inbounds i8, ptr %t6, i64 1
  store i8 98, ptr %t7, align 1
  %t8 = getelementptr inbounds i8, ptr %t6, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t8, ptr align 1 @.str.0, i64 2, i1 false)
  %t9 = sub i64 %t3, 8
  %t10 = getelementptr inbounds i8, ptr %t6, i64 8
  call void @llvm.memset.p0.i64(ptr align 1 %t10, i8 0, i64 %t9, i1 false)
  store ptr %t6, ptr %v19, align 8
  %t11 = load i32, ptr %v18, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 2
  %t14 = mul i64 %t12, 8
  %t15 = icmp ult i64 %t12, 2
  %t16 = select i1 %t15, i64 -1, i64 %t14
  %t17 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t16)
  call void @llvm.memset.p0.i64(ptr align 4 %t17, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t17, i8 0, i64 8, i1 false)
  store i32 1, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store i32 2, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %t17, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t19, i8 0, i64 8, i1 false)
  store i32 3, ptr %t19, align 4
  %t20 = sub i64 %t14, 16
  %t21 = getelementptr inbounds i8, ptr %t17, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t21, i8 0, i64 %t20, i1 false)
  store ptr %t17, ptr %v20, align 8
  %t22 = load i32, ptr %v18, align 4
  %t23 = add nsw i32 %t22, 1
  %t24 = sext i32 %t23 to i64
  %t25 = mul i64 %t24, 2
  %t26 = mul i64 %t24, 8
  %t27 = icmp ult i64 %t24, 2
  %t28 = select i1 %t27, i64 -1, i64 %t26
  %t29 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t28)
  call void @llvm.memset.p0.i64(ptr align 4 %t29, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t29, i8 0, i64 8, i1 false)
  store i32 5, ptr %t29, align 4
  %t30 = getelementptr inbounds i8, ptr %t29, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t30, i8 0, i64 8, i1 false)
  store i32 6, ptr %t30, align 4
  %t31 = getelementptr inbounds i8, ptr %t30, i64 4
  store i32 7, ptr %t31, align 4
  %t32 = sub i64 %t26, 16
  %t33 = getelementptr inbounds i8, ptr %t29, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t33, i8 0, i64 %t32, i1 false)
  store ptr %t29, ptr %v21, align 8
  %t34 = sext i32 2 to i64
  %t35 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 32)
  call void @llvm.memset.p0.i64(ptr align 4 %t35, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t35, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t35, i8 0, i64 8, i1 false)
  store i32 1, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %t35, i64 4
  store i32 2, ptr %t36, align 4
  %t37 = getelementptr inbounds i8, ptr %t35, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t37, i8 0, i64 8, i1 false)
  store i32 3, ptr %t37, align 4
  %t38 = getelementptr inbounds i8, ptr %t37, i64 4
  store i32 4, ptr %t38, align 4
  %t39 = getelementptr inbounds i8, ptr %t35, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t39, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t39, i8 0, i64 8, i1 false)
  store i32 5, ptr %t39, align 4
  store ptr %t35, ptr %v22, align 8
  store i32 0, ptr %v24, align 4
  br label %L1
L1:
  %t40 = load i32, ptr %v24, align 4
  %t41 = icmp slt i32 %t40, 32
  br i1 %t41, label %L2, label %L4
L2:
  %t42 = load i32, ptr %v24, align 4
  %t43 = sext i32 %t42 to i64
  %t44 = getelementptr inbounds i8, ptr %v23, i64 %t43
  %t45 = trunc i32 9 to i8
  store i8 %t45, ptr %t44, align 1
  br label %L3
L3:
  %t46 = load i32, ptr %v24, align 4
  %t47 = add nsw i32 %t46, 1
  store i32 %t47, ptr %v24, align 4
  br label %L1
L4:
  %t48 = sext i32 8 to i64
  call void @llvm.memset.p0.i64(ptr align 1 %v23, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 @.str.1, i64 3, i1 false)
  store ptr %v23, ptr %v25, align 8
  %t49 = sext i32 3 to i64
  %t50 = sext i32 16 to i64
  %t51 = getelementptr inbounds i8, ptr %v23, i64 %t50
  call void @llvm.memset.p0.i64(ptr align 4 %t51, i8 0, i64 12, i1 false)
  store i32 4, ptr %t51, align 4
  %t52 = getelementptr inbounds i8, ptr %t51, i64 4
  store i32 5, ptr %t52, align 4
  store ptr %t51, ptr %v26, align 8
  %t53 = load ptr, ptr %v19, align 8
  %t54 = sext i32 0 to i64
  %t55 = mul i64 %t54, 4
  %t56 = getelementptr inbounds i8, ptr %t53, i64 %t55
  %t57 = sext i32 0 to i64
  %t58 = getelementptr inbounds i8, ptr %t56, i64 %t57
  %t59 = load i8, ptr %t58, align 1
  %t60 = load ptr, ptr %v19, align 8
  %t61 = sext i32 0 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = sext i32 1 to i64
  %t65 = getelementptr inbounds i8, ptr %t63, i64 %t64
  %t66 = load i8, ptr %t65, align 1
  %t67 = sext i8 %t66 to i32
  %t68 = mul nsw i32 %t67, 2
  %t69 = sext i8 %t59 to i32
  %t70 = add nsw i32 %t69, %t68
  %t71 = load ptr, ptr %v19, align 8
  %t72 = sext i32 1 to i64
  %t73 = mul i64 %t72, 4
  %t74 = getelementptr inbounds i8, ptr %t71, i64 %t73
  %t75 = sext i32 0 to i64
  %t76 = getelementptr inbounds i8, ptr %t74, i64 %t75
  %t77 = load i8, ptr %t76, align 1
  %t78 = sext i8 %t77 to i32
  %t79 = mul nsw i32 %t78, 3
  %t80 = add nsw i32 %t70, %t79
  %t81 = load ptr, ptr %v19, align 8
  %t82 = sext i32 2 to i64
  %t83 = mul i64 %t82, 4
  %t84 = getelementptr inbounds i8, ptr %t81, i64 %t83
  %t85 = sext i32 0 to i64
  %t86 = getelementptr inbounds i8, ptr %t84, i64 %t85
  %t87 = load i8, ptr %t86, align 1
  %t88 = sext i8 %t87 to i32
  %t89 = add nsw i32 %t80, %t88
  %t90 = load ptr, ptr %v25, align 8
  %t91 = sext i32 0 to i64
  %t92 = getelementptr inbounds i8, ptr %t90, i64 %t91
  %t93 = load i8, ptr %t92, align 1
  %t94 = sext i8 %t93 to i32
  %t95 = add nsw i32 %t89, %t94
  %t96 = load ptr, ptr %v25, align 8
  %t97 = sext i32 1 to i64
  %t98 = getelementptr inbounds i8, ptr %t96, i64 %t97
  %t99 = load i8, ptr %t98, align 1
  %t100 = sext i8 %t99 to i32
  %t101 = add nsw i32 %t95, %t100
  %t102 = load ptr, ptr %v25, align 8
  %t103 = sext i32 5 to i64
  %t104 = getelementptr inbounds i8, ptr %t102, i64 %t103
  %t105 = load i8, ptr %t104, align 1
  %t106 = sext i8 %t105 to i32
  %t107 = add nsw i32 %t101, %t106
  %t108 = sext i32 8 to i64
  %t109 = getelementptr inbounds i8, ptr %v23, i64 %t108
  %t110 = load i8, ptr %t109, align 1
  %t111 = sext i8 %t110 to i32
  %t112 = add nsw i32 %t107, %t111
  %t113 = load ptr, ptr %v26, align 8
  %t114 = sext i32 0 to i64
  %t115 = mul i64 %t114, 4
  %t116 = getelementptr inbounds i8, ptr %t113, i64 %t115
  %t117 = load i32, ptr %t116, align 4
  %t118 = add nsw i32 %t112, %t117
  %t119 = load ptr, ptr %v26, align 8
  %t120 = sext i32 1 to i64
  %t121 = mul i64 %t120, 4
  %t122 = getelementptr inbounds i8, ptr %t119, i64 %t121
  %t123 = load i32, ptr %t122, align 4
  %t124 = mul nsw i32 %t123, 10
  %t125 = add nsw i32 %t118, %t124
  %t126 = load ptr, ptr %v26, align 8
  %t127 = sext i32 2 to i64
  %t128 = mul i64 %t127, 4
  %t129 = getelementptr inbounds i8, ptr %t126, i64 %t128
  %t130 = load i32, ptr %t129, align 4
  %t131 = add nsw i32 %t125, %t130
  store i32 %t131, ptr %v27, align 4
  %t132 = load ptr, ptr %v20, align 8
  %t133 = sext i32 0 to i64
  %t134 = mul i64 %t133, 8
  %t135 = getelementptr inbounds i8, ptr %t132, i64 %t134
  %t136 = sext i32 0 to i64
  %t137 = mul i64 %t136, 4
  %t138 = getelementptr inbounds i8, ptr %t135, i64 %t137
  %t139 = load i32, ptr %t138, align 4
  %t140 = load ptr, ptr %v20, align 8
  %t141 = sext i32 0 to i64
  %t142 = mul i64 %t141, 8
  %t143 = getelementptr inbounds i8, ptr %t140, i64 %t142
  %t144 = sext i32 1 to i64
  %t145 = mul i64 %t144, 4
  %t146 = getelementptr inbounds i8, ptr %t143, i64 %t145
  %t147 = load i32, ptr %t146, align 4
  %t148 = mul nsw i32 %t147, 10
  %t149 = add nsw i32 %t139, %t148
  %t150 = load ptr, ptr %v20, align 8
  %t151 = sext i32 1 to i64
  %t152 = mul i64 %t151, 8
  %t153 = getelementptr inbounds i8, ptr %t150, i64 %t152
  %t154 = sext i32 0 to i64
  %t155 = mul i64 %t154, 4
  %t156 = getelementptr inbounds i8, ptr %t153, i64 %t155
  %t157 = load i32, ptr %t156, align 4
  %t158 = mul nsw i32 %t157, 100
  %t159 = add nsw i32 %t149, %t158
  %t160 = load ptr, ptr %v20, align 8
  %t161 = sext i32 1 to i64
  %t162 = mul i64 %t161, 8
  %t163 = getelementptr inbounds i8, ptr %t160, i64 %t162
  %t164 = sext i32 1 to i64
  %t165 = mul i64 %t164, 4
  %t166 = getelementptr inbounds i8, ptr %t163, i64 %t165
  %t167 = load i32, ptr %t166, align 4
  %t168 = add nsw i32 %t159, %t167
  %t169 = load ptr, ptr %v20, align 8
  %t170 = sext i32 2 to i64
  %t171 = mul i64 %t170, 8
  %t172 = getelementptr inbounds i8, ptr %t169, i64 %t171
  %t173 = sext i32 0 to i64
  %t174 = mul i64 %t173, 4
  %t175 = getelementptr inbounds i8, ptr %t172, i64 %t174
  %t176 = load i32, ptr %t175, align 4
  %t177 = add nsw i32 %t168, %t176
  %t178 = load ptr, ptr %v21, align 8
  %t179 = sext i32 0 to i64
  %t180 = mul i64 %t179, 8
  %t181 = getelementptr inbounds i8, ptr %t178, i64 %t180
  %t182 = sext i32 0 to i64
  %t183 = mul i64 %t182, 4
  %t184 = getelementptr inbounds i8, ptr %t181, i64 %t183
  %t185 = load i32, ptr %t184, align 4
  %t186 = add nsw i32 %t177, %t185
  %t187 = load ptr, ptr %v21, align 8
  %t188 = sext i32 0 to i64
  %t189 = mul i64 %t188, 8
  %t190 = getelementptr inbounds i8, ptr %t187, i64 %t189
  %t191 = sext i32 1 to i64
  %t192 = mul i64 %t191, 4
  %t193 = getelementptr inbounds i8, ptr %t190, i64 %t192
  %t194 = load i32, ptr %t193, align 4
  %t195 = add nsw i32 %t186, %t194
  %t196 = load ptr, ptr %v21, align 8
  %t197 = sext i32 1 to i64
  %t198 = mul i64 %t197, 8
  %t199 = getelementptr inbounds i8, ptr %t196, i64 %t198
  %t200 = sext i32 0 to i64
  %t201 = mul i64 %t200, 4
  %t202 = getelementptr inbounds i8, ptr %t199, i64 %t201
  %t203 = load i32, ptr %t202, align 4
  %t204 = mul nsw i32 %t203, 10
  %t205 = add nsw i32 %t195, %t204
  %t206 = load ptr, ptr %v21, align 8
  %t207 = sext i32 1 to i64
  %t208 = mul i64 %t207, 8
  %t209 = getelementptr inbounds i8, ptr %t206, i64 %t208
  %t210 = sext i32 1 to i64
  %t211 = mul i64 %t210, 4
  %t212 = getelementptr inbounds i8, ptr %t209, i64 %t211
  %t213 = load i32, ptr %t212, align 4
  %t214 = mul nsw i32 %t213, 100
  %t215 = add nsw i32 %t205, %t214
  %t216 = load ptr, ptr %v21, align 8
  %t217 = sext i32 3 to i64
  %t218 = mul i64 %t217, 8
  %t219 = getelementptr inbounds i8, ptr %t216, i64 %t218
  %t220 = sext i32 1 to i64
  %t221 = mul i64 %t220, 4
  %t222 = getelementptr inbounds i8, ptr %t219, i64 %t221
  %t223 = load i32, ptr %t222, align 4
  %t224 = add nsw i32 %t215, %t223
  %t225 = load ptr, ptr %v22, align 8
  %t226 = sext i32 0 to i64
  %t227 = mul i64 %t226, 16
  %t228 = getelementptr inbounds i8, ptr %t225, i64 %t227
  %t229 = sext i32 0 to i64
  %t230 = mul i64 %t229, 8
  %t231 = getelementptr inbounds i8, ptr %t228, i64 %t230
  %t232 = sext i32 1 to i64
  %t233 = mul i64 %t232, 4
  %t234 = getelementptr inbounds i8, ptr %t231, i64 %t233
  %t235 = load i32, ptr %t234, align 4
  %t236 = mul nsw i32 %t235, 7
  %t237 = add nsw i32 %t224, %t236
  %t238 = load ptr, ptr %v22, align 8
  %t239 = sext i32 1 to i64
  %t240 = mul i64 %t239, 16
  %t241 = getelementptr inbounds i8, ptr %t238, i64 %t240
  %t242 = sext i32 0 to i64
  %t243 = mul i64 %t242, 8
  %t244 = getelementptr inbounds i8, ptr %t241, i64 %t243
  %t245 = sext i32 0 to i64
  %t246 = mul i64 %t245, 4
  %t247 = getelementptr inbounds i8, ptr %t244, i64 %t246
  %t248 = load i32, ptr %t247, align 4
  %t249 = mul nsw i32 %t248, 11
  %t250 = add nsw i32 %t237, %t249
  %t251 = load ptr, ptr %v22, align 8
  %t252 = sext i32 1 to i64
  %t253 = mul i64 %t252, 16
  %t254 = getelementptr inbounds i8, ptr %t251, i64 %t253
  %t255 = sext i32 1 to i64
  %t256 = mul i64 %t255, 8
  %t257 = getelementptr inbounds i8, ptr %t254, i64 %t256
  %t258 = sext i32 1 to i64
  %t259 = mul i64 %t258, 4
  %t260 = getelementptr inbounds i8, ptr %t257, i64 %t259
  %t261 = load i32, ptr %t260, align 4
  %t262 = add nsw i32 %t250, %t261
  %t263 = load i32, ptr %v27, align 4
  %t264 = add nsw i32 %t263, %t262
  store i32 %t264, ptr %v27, align 4
  %t265 = load ptr, ptr %v19, align 8
  %t266 = icmp ne ptr %t265, null
  br i1 %t266, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t265)
  br label %L6
L6:
  %t267 = load ptr, ptr %v20, align 8
  %t268 = icmp ne ptr %t267, null
  br i1 %t268, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t267)
  br label %L8
L8:
  %t269 = load ptr, ptr %v21, align 8
  %t270 = icmp ne ptr %t269, null
  br i1 %t270, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t269)
  br label %L10
L10:
  %t271 = load ptr, ptr %v22, align 8
  %t272 = icmp ne ptr %t271, null
  br i1 %t272, label %L11, label %L12
L11:
  call void @"??_V@YAXPEAX@Z"(ptr %t271)
  br label %L12
L12:
  %t273 = load i32, ptr %v27, align 4
  ret i32 %t273
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@.str.0 = private unnamed_addr constant [2 x i8] c"d\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"hi\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

