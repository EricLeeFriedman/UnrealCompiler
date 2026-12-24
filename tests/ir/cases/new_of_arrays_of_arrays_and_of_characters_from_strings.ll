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
  %t3 = icmp ult i64 %t1, 2
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  call void @llvm.memset.p0.i64(ptr align 1 %t5, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %t5, i8 0, i64 4, i1 false)
  store i8 97, ptr %t5, align 1
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store i8 98, ptr %t6, align 1
  %t7 = getelementptr inbounds i8, ptr %t5, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t7, ptr align 1 @.str.0, i64 2, i1 false)
  %t8 = sub i64 %t2, 8
  %t9 = getelementptr inbounds i8, ptr %t5, i64 8
  call void @llvm.memset.p0.i64(ptr align 1 %t9, i8 0, i64 %t8, i1 false)
  store ptr %t5, ptr %v19, align 8
  %t10 = load i32, ptr %v18, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 8
  %t13 = icmp ult i64 %t11, 2
  %t14 = select i1 %t13, i64 -1, i64 %t12
  %t15 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t14)
  call void @llvm.memset.p0.i64(ptr align 4 %t15, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t15, i8 0, i64 8, i1 false)
  store i32 1, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  store i32 2, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %t15, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t17, i8 0, i64 8, i1 false)
  store i32 3, ptr %t17, align 4
  %t18 = sub i64 %t12, 16
  %t19 = getelementptr inbounds i8, ptr %t15, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t19, i8 0, i64 %t18, i1 false)
  store ptr %t15, ptr %v20, align 8
  %t20 = load i32, ptr %v18, align 4
  %t21 = add nsw i32 %t20, 1
  %t22 = sext i32 %t21 to i64
  %t23 = mul i64 %t22, 8
  %t24 = icmp ult i64 %t22, 2
  %t25 = select i1 %t24, i64 -1, i64 %t23
  %t26 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t25)
  call void @llvm.memset.p0.i64(ptr align 4 %t26, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t26, i8 0, i64 8, i1 false)
  store i32 5, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %t26, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t27, i8 0, i64 8, i1 false)
  store i32 6, ptr %t27, align 4
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  store i32 7, ptr %t28, align 4
  %t29 = sub i64 %t23, 16
  %t30 = getelementptr inbounds i8, ptr %t26, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t30, i8 0, i64 %t29, i1 false)
  store ptr %t26, ptr %v21, align 8
  %t31 = sext i32 2 to i64
  %t32 = mul i64 %t31, 16
  %t33 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t32)
  call void @llvm.memset.p0.i64(ptr align 4 %t33, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t33, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t33, i8 0, i64 8, i1 false)
  store i32 1, ptr %t33, align 4
  %t34 = getelementptr inbounds i8, ptr %t33, i64 4
  store i32 2, ptr %t34, align 4
  %t35 = getelementptr inbounds i8, ptr %t33, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t35, i8 0, i64 8, i1 false)
  store i32 3, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %t35, i64 4
  store i32 4, ptr %t36, align 4
  %t37 = getelementptr inbounds i8, ptr %t33, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t37, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t37, i8 0, i64 8, i1 false)
  store i32 5, ptr %t37, align 4
  store ptr %t33, ptr %v22, align 8
  store i32 0, ptr %v24, align 4
  br label %L1
L1:
  %t38 = load i32, ptr %v24, align 4
  %t39 = icmp slt i32 %t38, 32
  br i1 %t39, label %L2, label %L4
L2:
  %t40 = load i32, ptr %v24, align 4
  %t41 = sext i32 %t40 to i64
  %t42 = getelementptr inbounds i8, ptr %v23, i64 %t41
  %t43 = trunc i32 9 to i8
  store i8 %t43, ptr %t42, align 1
  br label %L3
L3:
  %t44 = load i32, ptr %v24, align 4
  %t45 = add nsw i32 %t44, 1
  store i32 %t45, ptr %v24, align 4
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 1 %v23, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 @.str.1, i64 3, i1 false)
  store ptr %v23, ptr %v25, align 8
  %t46 = sext i32 16 to i64
  %t47 = getelementptr inbounds i8, ptr %v23, i64 %t46
  call void @llvm.memset.p0.i64(ptr align 4 %t47, i8 0, i64 12, i1 false)
  store i32 4, ptr %t47, align 4
  %t48 = getelementptr inbounds i8, ptr %t47, i64 4
  store i32 5, ptr %t48, align 4
  store ptr %t47, ptr %v26, align 8
  %t49 = load ptr, ptr %v19, align 8
  %t50 = sext i32 0 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %t49, i64 %t51
  %t53 = sext i32 0 to i64
  %t54 = getelementptr inbounds i8, ptr %t52, i64 %t53
  %t55 = load i8, ptr %t54, align 1
  %t56 = load ptr, ptr %v19, align 8
  %t57 = sext i32 0 to i64
  %t58 = mul i64 %t57, 4
  %t59 = getelementptr inbounds i8, ptr %t56, i64 %t58
  %t60 = sext i32 1 to i64
  %t61 = getelementptr inbounds i8, ptr %t59, i64 %t60
  %t62 = load i8, ptr %t61, align 1
  %t63 = sext i8 %t62 to i32
  %t64 = mul nsw i32 %t63, 2
  %t65 = sext i8 %t55 to i32
  %t66 = add nsw i32 %t65, %t64
  %t67 = load ptr, ptr %v19, align 8
  %t68 = sext i32 1 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr %t67, i64 %t69
  %t71 = sext i32 0 to i64
  %t72 = getelementptr inbounds i8, ptr %t70, i64 %t71
  %t73 = load i8, ptr %t72, align 1
  %t74 = sext i8 %t73 to i32
  %t75 = mul nsw i32 %t74, 3
  %t76 = add nsw i32 %t66, %t75
  %t77 = load ptr, ptr %v19, align 8
  %t78 = sext i32 2 to i64
  %t79 = mul i64 %t78, 4
  %t80 = getelementptr inbounds i8, ptr %t77, i64 %t79
  %t81 = sext i32 0 to i64
  %t82 = getelementptr inbounds i8, ptr %t80, i64 %t81
  %t83 = load i8, ptr %t82, align 1
  %t84 = sext i8 %t83 to i32
  %t85 = add nsw i32 %t76, %t84
  %t86 = load ptr, ptr %v25, align 8
  %t87 = sext i32 0 to i64
  %t88 = getelementptr inbounds i8, ptr %t86, i64 %t87
  %t89 = load i8, ptr %t88, align 1
  %t90 = sext i8 %t89 to i32
  %t91 = add nsw i32 %t85, %t90
  %t92 = load ptr, ptr %v25, align 8
  %t93 = sext i32 1 to i64
  %t94 = getelementptr inbounds i8, ptr %t92, i64 %t93
  %t95 = load i8, ptr %t94, align 1
  %t96 = sext i8 %t95 to i32
  %t97 = add nsw i32 %t91, %t96
  %t98 = load ptr, ptr %v25, align 8
  %t99 = sext i32 5 to i64
  %t100 = getelementptr inbounds i8, ptr %t98, i64 %t99
  %t101 = load i8, ptr %t100, align 1
  %t102 = sext i8 %t101 to i32
  %t103 = add nsw i32 %t97, %t102
  %t104 = sext i32 8 to i64
  %t105 = getelementptr inbounds i8, ptr %v23, i64 %t104
  %t106 = load i8, ptr %t105, align 1
  %t107 = sext i8 %t106 to i32
  %t108 = add nsw i32 %t103, %t107
  %t109 = load ptr, ptr %v26, align 8
  %t110 = sext i32 0 to i64
  %t111 = mul i64 %t110, 4
  %t112 = getelementptr inbounds i8, ptr %t109, i64 %t111
  %t113 = load i32, ptr %t112, align 4
  %t114 = add nsw i32 %t108, %t113
  %t115 = load ptr, ptr %v26, align 8
  %t116 = sext i32 1 to i64
  %t117 = mul i64 %t116, 4
  %t118 = getelementptr inbounds i8, ptr %t115, i64 %t117
  %t119 = load i32, ptr %t118, align 4
  %t120 = mul nsw i32 %t119, 10
  %t121 = add nsw i32 %t114, %t120
  %t122 = load ptr, ptr %v26, align 8
  %t123 = sext i32 2 to i64
  %t124 = mul i64 %t123, 4
  %t125 = getelementptr inbounds i8, ptr %t122, i64 %t124
  %t126 = load i32, ptr %t125, align 4
  %t127 = add nsw i32 %t121, %t126
  store i32 %t127, ptr %v27, align 4
  %t128 = load ptr, ptr %v20, align 8
  %t129 = sext i32 0 to i64
  %t130 = mul i64 %t129, 8
  %t131 = getelementptr inbounds i8, ptr %t128, i64 %t130
  %t132 = sext i32 0 to i64
  %t133 = mul i64 %t132, 4
  %t134 = getelementptr inbounds i8, ptr %t131, i64 %t133
  %t135 = load i32, ptr %t134, align 4
  %t136 = load ptr, ptr %v20, align 8
  %t137 = sext i32 0 to i64
  %t138 = mul i64 %t137, 8
  %t139 = getelementptr inbounds i8, ptr %t136, i64 %t138
  %t140 = sext i32 1 to i64
  %t141 = mul i64 %t140, 4
  %t142 = getelementptr inbounds i8, ptr %t139, i64 %t141
  %t143 = load i32, ptr %t142, align 4
  %t144 = mul nsw i32 %t143, 10
  %t145 = add nsw i32 %t135, %t144
  %t146 = load ptr, ptr %v20, align 8
  %t147 = sext i32 1 to i64
  %t148 = mul i64 %t147, 8
  %t149 = getelementptr inbounds i8, ptr %t146, i64 %t148
  %t150 = sext i32 0 to i64
  %t151 = mul i64 %t150, 4
  %t152 = getelementptr inbounds i8, ptr %t149, i64 %t151
  %t153 = load i32, ptr %t152, align 4
  %t154 = mul nsw i32 %t153, 100
  %t155 = add nsw i32 %t145, %t154
  %t156 = load ptr, ptr %v20, align 8
  %t157 = sext i32 1 to i64
  %t158 = mul i64 %t157, 8
  %t159 = getelementptr inbounds i8, ptr %t156, i64 %t158
  %t160 = sext i32 1 to i64
  %t161 = mul i64 %t160, 4
  %t162 = getelementptr inbounds i8, ptr %t159, i64 %t161
  %t163 = load i32, ptr %t162, align 4
  %t164 = add nsw i32 %t155, %t163
  %t165 = load ptr, ptr %v20, align 8
  %t166 = sext i32 2 to i64
  %t167 = mul i64 %t166, 8
  %t168 = getelementptr inbounds i8, ptr %t165, i64 %t167
  %t169 = sext i32 0 to i64
  %t170 = mul i64 %t169, 4
  %t171 = getelementptr inbounds i8, ptr %t168, i64 %t170
  %t172 = load i32, ptr %t171, align 4
  %t173 = add nsw i32 %t164, %t172
  %t174 = load ptr, ptr %v21, align 8
  %t175 = sext i32 0 to i64
  %t176 = mul i64 %t175, 8
  %t177 = getelementptr inbounds i8, ptr %t174, i64 %t176
  %t178 = sext i32 0 to i64
  %t179 = mul i64 %t178, 4
  %t180 = getelementptr inbounds i8, ptr %t177, i64 %t179
  %t181 = load i32, ptr %t180, align 4
  %t182 = add nsw i32 %t173, %t181
  %t183 = load ptr, ptr %v21, align 8
  %t184 = sext i32 0 to i64
  %t185 = mul i64 %t184, 8
  %t186 = getelementptr inbounds i8, ptr %t183, i64 %t185
  %t187 = sext i32 1 to i64
  %t188 = mul i64 %t187, 4
  %t189 = getelementptr inbounds i8, ptr %t186, i64 %t188
  %t190 = load i32, ptr %t189, align 4
  %t191 = add nsw i32 %t182, %t190
  %t192 = load ptr, ptr %v21, align 8
  %t193 = sext i32 1 to i64
  %t194 = mul i64 %t193, 8
  %t195 = getelementptr inbounds i8, ptr %t192, i64 %t194
  %t196 = sext i32 0 to i64
  %t197 = mul i64 %t196, 4
  %t198 = getelementptr inbounds i8, ptr %t195, i64 %t197
  %t199 = load i32, ptr %t198, align 4
  %t200 = mul nsw i32 %t199, 10
  %t201 = add nsw i32 %t191, %t200
  %t202 = load ptr, ptr %v21, align 8
  %t203 = sext i32 1 to i64
  %t204 = mul i64 %t203, 8
  %t205 = getelementptr inbounds i8, ptr %t202, i64 %t204
  %t206 = sext i32 1 to i64
  %t207 = mul i64 %t206, 4
  %t208 = getelementptr inbounds i8, ptr %t205, i64 %t207
  %t209 = load i32, ptr %t208, align 4
  %t210 = mul nsw i32 %t209, 100
  %t211 = add nsw i32 %t201, %t210
  %t212 = load ptr, ptr %v21, align 8
  %t213 = sext i32 3 to i64
  %t214 = mul i64 %t213, 8
  %t215 = getelementptr inbounds i8, ptr %t212, i64 %t214
  %t216 = sext i32 1 to i64
  %t217 = mul i64 %t216, 4
  %t218 = getelementptr inbounds i8, ptr %t215, i64 %t217
  %t219 = load i32, ptr %t218, align 4
  %t220 = add nsw i32 %t211, %t219
  %t221 = load ptr, ptr %v22, align 8
  %t222 = sext i32 0 to i64
  %t223 = mul i64 %t222, 16
  %t224 = getelementptr inbounds i8, ptr %t221, i64 %t223
  %t225 = sext i32 0 to i64
  %t226 = mul i64 %t225, 8
  %t227 = getelementptr inbounds i8, ptr %t224, i64 %t226
  %t228 = sext i32 1 to i64
  %t229 = mul i64 %t228, 4
  %t230 = getelementptr inbounds i8, ptr %t227, i64 %t229
  %t231 = load i32, ptr %t230, align 4
  %t232 = mul nsw i32 %t231, 7
  %t233 = add nsw i32 %t220, %t232
  %t234 = load ptr, ptr %v22, align 8
  %t235 = sext i32 1 to i64
  %t236 = mul i64 %t235, 16
  %t237 = getelementptr inbounds i8, ptr %t234, i64 %t236
  %t238 = sext i32 0 to i64
  %t239 = mul i64 %t238, 8
  %t240 = getelementptr inbounds i8, ptr %t237, i64 %t239
  %t241 = sext i32 0 to i64
  %t242 = mul i64 %t241, 4
  %t243 = getelementptr inbounds i8, ptr %t240, i64 %t242
  %t244 = load i32, ptr %t243, align 4
  %t245 = mul nsw i32 %t244, 11
  %t246 = add nsw i32 %t233, %t245
  %t247 = load ptr, ptr %v22, align 8
  %t248 = sext i32 1 to i64
  %t249 = mul i64 %t248, 16
  %t250 = getelementptr inbounds i8, ptr %t247, i64 %t249
  %t251 = sext i32 1 to i64
  %t252 = mul i64 %t251, 8
  %t253 = getelementptr inbounds i8, ptr %t250, i64 %t252
  %t254 = sext i32 1 to i64
  %t255 = mul i64 %t254, 4
  %t256 = getelementptr inbounds i8, ptr %t253, i64 %t255
  %t257 = load i32, ptr %t256, align 4
  %t258 = add nsw i32 %t246, %t257
  %t259 = load i32, ptr %v27, align 4
  %t260 = add nsw i32 %t259, %t258
  store i32 %t260, ptr %v27, align 4
  %t261 = load ptr, ptr %v19, align 8
  %t262 = icmp ne ptr %t261, null
  br i1 %t262, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t261)
  br label %L6
L6:
  %t263 = load ptr, ptr %v20, align 8
  %t264 = icmp ne ptr %t263, null
  br i1 %t264, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t263)
  br label %L8
L8:
  %t265 = load ptr, ptr %v21, align 8
  %t266 = icmp ne ptr %t265, null
  br i1 %t266, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t265)
  br label %L10
L10:
  %t267 = load ptr, ptr %v22, align 8
  %t268 = icmp ne ptr %t267, null
  br i1 %t268, label %L11, label %L12
L11:
  call void @"??_V@YAXPEAX@Z"(ptr %t267)
  br label %L12
L12:
  %t269 = load i32, ptr %v27, align 4
  ret i32 %t269
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@.str.0 = private unnamed_addr constant [2 x i8] c"d\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"hi\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

