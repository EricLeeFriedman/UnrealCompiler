target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ff@@3QBUF@@B" = internal constant [40 x i8] c"\01\00\00\00)\00\03\00\01\00\00\00*\00\03\00\01\00\00\00\01\00\00\00)\00\03\00\01\00\00\00*\00\03\00\01\00\00\00", align 16

@"?f1@@3UF@@B" = internal constant [20 x i8] c"\01\00\00\00)\00\03\00\01\00\00\00*\00\03\00\01\00\00\00", align 4

@"?hh@@3QBUH@@B" = internal constant [64 x i8] c"\01\00\00\00\07\00\00\00\01\00\00\00\07\00\00\00\01\00\00\00=\00\03\00\01\00\00\00>\00\03\00\01\00\00\00\07\00\00\00\01\00\00\00\07\00\00\00\01\00\00\00=\00\03\00\01\00\00\00>\00\03\00", align 16

@"?zz@@3QBUZ@@B" = internal constant [96 x i8] c"\01\00\00\00F\00\00\00\01\00\00\00G\00\03\00\01\00\00\00H\00\03\00\01\00\00\00F\00\00\00\01\00\00\00G\00\03\00\01\00\00\00H\00\03\00\01\00\00\00F\00\00\00\01\00\00\00G\00\03\00\01\00\00\00H\00\03\00\01\00\00\00F\00\00\00\01\00\00\00G\00\03\00\01\00\00\00H\00\03\00", align 16

@"?m@@3QAY01$$CBUD@@A" = internal global [32 x i8] c"\01\00\00\00Q\00\03\00\01\00\00\00R\00\03\00\01\00\00\00S\00\03\00\01\00\00\00T\00\03\00", align 16

@"?s1@@3UP@@B" = internal constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24) }>, align 8

@"?s2@@3UP@@B" = internal constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24) }>, align 8

@"?s3@@3UP@@B" = internal constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52) }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v236 = alloca i32, align 4
  store i32 0, ptr %v236, align 4
  %t0 = load i32, ptr %v236, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t3 = add i32 %t1, %t2
  %t4 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t5 = mul nsw i32 %t4, 3
  %t6 = add i32 %t3, %t5
  %t7 = add i32 %t6, 41
  %t8 = add i32 %t7, 41
  %t9 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t10 = sext i16 %t9 to i32
  %t11 = add i32 %t8, %t10
  %t12 = zext i1 true to i32
  %t13 = add i32 %t11, %t12
  store i32 %t13, ptr %v236, align 4
  %t14 = load i32, ptr %v236, align 4
  %t15 = mul i32 %t14, 31
  %t16 = icmp eq ptr @"?f1@@3UF@@B", null
  %t17 = getelementptr inbounds i8, ptr @"?f1@@3UF@@B", i64 4
  %t18 = select i1 %t16, ptr null, ptr %t17
  %t19 = call i32 @"?far@@YAHPEBX@Z"(ptr %t18)
  %t20 = add i32 %t15, %t19
  %t21 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?f1@@3UF@@B", i64 4))
  %t22 = mul nsw i32 %t21, 3
  %t23 = add i32 %t20, %t22
  %t24 = add i32 %t23, 41
  %t25 = add i32 %t24, 41
  %t26 = icmp eq ptr @"?f1@@3UF@@B", null
  %t27 = getelementptr inbounds i8, ptr @"?f1@@3UF@@B", i64 4
  %t28 = select i1 %t26, ptr null, ptr %t27
  %t29 = load i16, ptr %t28, align 2
  %t30 = sext i16 %t29 to i32
  %t31 = add i32 %t25, %t30
  %t32 = zext i1 true to i32
  %t33 = add i32 %t31, %t32
  store i32 %t33, ptr %v236, align 4
  %t34 = load i32, ptr %v236, align 4
  %t35 = mul i32 %t34, 31
  %t36 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t37 = add i32 %t35, %t36
  %t38 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t39 = mul nsw i32 %t38, 3
  %t40 = add i32 %t37, %t39
  %t41 = add i32 %t40, 41
  %t42 = add i32 %t41, 41
  %t43 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t44 = sext i16 %t43 to i32
  %t45 = add i32 %t42, %t44
  %t46 = zext i1 true to i32
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v236, align 4
  %t48 = load i32, ptr %v236, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?f1@@3UF@@B", i64 4))
  %t51 = add i32 %t49, %t50
  %t52 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?f1@@3UF@@B", i64 4))
  %t53 = mul nsw i32 %t52, 3
  %t54 = add i32 %t51, %t53
  %t55 = add i32 %t54, 41
  %t56 = add i32 %t55, 41
  %t57 = load i16, ptr getelementptr inbounds (i8, ptr @"?f1@@3UF@@B", i64 4), align 2
  %t58 = sext i16 %t57 to i32
  %t59 = add i32 %t56, %t58
  %t60 = zext i1 true to i32
  %t61 = add i32 %t59, %t60
  store i32 %t61, ptr %v236, align 4
  %t62 = load i32, ptr %v236, align 4
  %t63 = mul i32 %t62, 31
  %t64 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t65 = add i32 %t63, %t64
  %t66 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t67 = mul nsw i32 %t66, 3
  %t68 = add i32 %t65, %t67
  %t69 = add i32 %t68, 41
  %t70 = add i32 %t69, 41
  %t71 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t72 = sext i16 %t71 to i32
  %t73 = add i32 %t70, %t72
  %t74 = zext i1 true to i32
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v236, align 4
  %t76 = load i32, ptr %v236, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call ptr @"?rf@@YAPEBUB2@@AEBUF@@@Z"(ptr @"?f1@@3UF@@B")
  %t79 = call i32 @"?far@@YAHPEBX@Z"(ptr %t78)
  %t80 = add i32 %t77, %t79
  %t81 = call ptr @"?rf@@YAPEBUB2@@AEBUF@@@Z"(ptr @"?f1@@3UF@@B")
  %t82 = call i32 @"?far@@YAHPEBX@Z"(ptr %t81)
  %t83 = mul nsw i32 %t82, 3
  %t84 = add i32 %t80, %t83
  %t85 = add i32 %t84, 41
  %t86 = add i32 %t85, 41
  %t87 = call ptr @"?rf@@YAPEBUB2@@AEBUF@@@Z"(ptr @"?f1@@3UF@@B")
  %t88 = load i16, ptr %t87, align 2
  %t89 = sext i16 %t88 to i32
  %t90 = add i32 %t86, %t89
  %t91 = zext i1 true to i32
  %t92 = add i32 %t90, %t91
  store i32 %t92, ptr %v236, align 4
  %t93 = load i32, ptr %v236, align 4
  %t94 = mul i32 %t93, 31
  %t95 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t96 = add i32 %t94, %t95
  %t97 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t98 = mul nsw i32 %t97, 3
  %t99 = add i32 %t96, %t98
  %t100 = add i32 %t99, 7
  %t101 = add i32 %t100, 7
  %t102 = load i16, ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36), align 2
  %t103 = sext i16 %t102 to i32
  %t104 = add i32 %t101, %t103
  %t105 = zext i1 true to i32
  %t106 = add i32 %t104, %t105
  store i32 %t106, ptr %v236, align 4
  %t107 = load i32, ptr %v236, align 4
  %t108 = mul i32 %t107, 31
  %t109 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t110 = add i32 %t108, %t109
  %t111 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t112 = mul nsw i32 %t111, 3
  %t113 = add i32 %t110, %t112
  %t114 = add i32 %t113, 7
  %t115 = add i32 %t114, 7
  %t116 = load i16, ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36), align 2
  %t117 = sext i16 %t116 to i32
  %t118 = add i32 %t115, %t117
  %t119 = zext i1 true to i32
  %t120 = add i32 %t118, %t119
  store i32 %t120, ptr %v236, align 4
  %t121 = load i32, ptr %v236, align 4
  %t122 = mul i32 %t121, 31
  %t123 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t124 = add i32 %t122, %t123
  %t125 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t126 = mul nsw i32 %t125, 3
  %t127 = add i32 %t124, %t126
  %t128 = add i32 %t127, 70
  %t129 = add i32 %t128, 70
  %t130 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t131 = sext i16 %t130 to i32
  %t132 = add i32 %t129, %t131
  %t133 = zext i1 true to i32
  %t134 = add i32 %t132, %t133
  store i32 %t134, ptr %v236, align 4
  %t135 = load i32, ptr %v236, align 4
  %t136 = mul i32 %t135, 31
  %t137 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t138 = add i32 %t136, %t137
  %t139 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t140 = mul nsw i32 %t139, 3
  %t141 = add i32 %t138, %t140
  %t142 = add i32 %t141, 70
  %t143 = add i32 %t142, 70
  %t144 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t145 = sext i16 %t144 to i32
  %t146 = add i32 %t143, %t145
  %t147 = zext i1 true to i32
  %t148 = add i32 %t146, %t147
  store i32 %t148, ptr %v236, align 4
  %t149 = load i32, ptr %v236, align 4
  %t150 = mul i32 %t149, 31
  %t151 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t152 = add i32 %t150, %t151
  %t153 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t154 = mul nsw i32 %t153, 3
  %t155 = add i32 %t152, %t154
  %t156 = add i32 %t155, 70
  %t157 = add i32 %t156, 70
  %t158 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t159 = sext i16 %t158 to i32
  %t160 = add i32 %t157, %t159
  %t161 = zext i1 true to i32
  %t162 = add i32 %t160, %t161
  store i32 %t162, ptr %v236, align 4
  %t163 = load i32, ptr %v236, align 4
  %t164 = mul i32 %t163, 31
  %t165 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t166 = add i32 %t164, %t165
  %t167 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t168 = mul nsw i32 %t167, 3
  %t169 = add i32 %t166, %t168
  %t170 = add i32 %t169, 83
  %t171 = add i32 %t170, 83
  %t172 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t173 = sext i16 %t172 to i32
  %t174 = add i32 %t171, %t173
  %t175 = zext i1 true to i32
  %t176 = add i32 %t174, %t175
  store i32 %t176, ptr %v236, align 4
  %t177 = load i32, ptr %v236, align 4
  %t178 = mul i32 %t177, 31
  %t179 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t180 = add i32 %t178, %t179
  %t181 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t182 = mul nsw i32 %t181, 3
  %t183 = add i32 %t180, %t182
  %t184 = add i32 %t183, 83
  %t185 = add i32 %t184, 83
  %t186 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t187 = sext i16 %t186 to i32
  %t188 = add i32 %t185, %t187
  %t189 = zext i1 true to i32
  %t190 = add i32 %t188, %t189
  store i32 %t190, ptr %v236, align 4
  %t191 = load i32, ptr %v236, align 4
  %t192 = mul i32 %t191, 31
  %t193 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t194 = add i32 %t192, %t193
  %t195 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t196 = mul nsw i32 %t195, 3
  %t197 = add i32 %t194, %t196
  %t198 = add i32 %t197, 83
  %t199 = add i32 %t198, 83
  %t200 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t201 = sext i16 %t200 to i32
  %t202 = add i32 %t199, %t201
  %t203 = zext i1 true to i32
  %t204 = add i32 %t202, %t203
  store i32 %t204, ptr %v236, align 4
  %t205 = load i32, ptr %v236, align 4
  %t206 = mul i32 %t205, 31
  %t207 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t208 = add i32 %t206, %t207
  %t209 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t210 = mul nsw i32 %t209, 3
  %t211 = add i32 %t208, %t210
  %t212 = add i32 %t211, 41
  %t213 = add i32 %t212, 41
  %t214 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t215 = sext i16 %t214 to i32
  %t216 = add i32 %t213, %t215
  %t217 = zext i1 true to i32
  %t218 = add i32 %t216, %t217
  store i32 %t218, ptr %v236, align 4
  %t219 = load i32, ptr %v236, align 4
  %t220 = mul i32 %t219, 31
  %t221 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t222 = add i32 %t220, %t221
  %t223 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t224 = mul nsw i32 %t223, 3
  %t225 = add i32 %t222, %t224
  %t226 = add i32 %t225, 41
  %t227 = add i32 %t226, 41
  %t228 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t229 = sext i16 %t228 to i32
  %t230 = add i32 %t227, %t229
  %t231 = zext i1 true to i32
  %t232 = add i32 %t230, %t231
  store i32 %t232, ptr %v236, align 4
  %t233 = load i32, ptr %v236, align 4
  %t234 = mul i32 %t233, 31
  %t235 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t236 = add i32 %t234, %t235
  %t237 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t238 = mul nsw i32 %t237, 3
  %t239 = add i32 %t236, %t238
  %t240 = add i32 %t239, 41
  %t241 = add i32 %t240, 41
  %t242 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t243 = sext i16 %t242 to i32
  %t244 = add i32 %t241, %t243
  %t245 = zext i1 true to i32
  %t246 = add i32 %t244, %t245
  store i32 %t246, ptr %v236, align 4
  %t247 = load i32, ptr %v236, align 4
  %t248 = mul i32 %t247, 31
  %t249 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t250 = add i32 %t248, %t249
  %t251 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t252 = mul nsw i32 %t251, 3
  %t253 = add i32 %t250, %t252
  %t254 = add i32 %t253, 41
  %t255 = add i32 %t254, 41
  %t256 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t257 = sext i16 %t256 to i32
  %t258 = add i32 %t255, %t257
  %t259 = zext i1 true to i32
  %t260 = add i32 %t258, %t259
  store i32 %t260, ptr %v236, align 4
  %t261 = load i32, ptr %v236, align 4
  %t262 = mul i32 %t261, 31
  %t263 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t264 = add i32 %t262, %t263
  %t265 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t266 = mul nsw i32 %t265, 3
  %t267 = add i32 %t264, %t266
  %t268 = add i32 %t267, 83
  %t269 = add i32 %t268, 83
  %t270 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t271 = sext i16 %t270 to i32
  %t272 = add i32 %t269, %t271
  %t273 = zext i1 true to i32
  %t274 = add i32 %t272, %t273
  store i32 %t274, ptr %v236, align 4
  %t275 = load i32, ptr %v236, align 4
  %t276 = mul i32 %t275, 31
  %t277 = sext i32 1 to i64
  %t278 = mul i64 %t277, 48
  %t279 = getelementptr inbounds i8, ptr @"?zz@@3QBUZ@@B", i64 %t278
  %t280 = sext i32 1 to i64
  %t281 = mul i64 %t280, 24
  %t282 = getelementptr inbounds i8, ptr %t279, i64 %t281
  %t283 = getelementptr inbounds i8, ptr %t282, i64 8
  %t284 = icmp eq ptr %t283, null
  %t285 = getelementptr inbounds i8, ptr %t283, i64 4
  %t286 = select i1 %t284, ptr null, ptr %t285
  %t287 = call i32 @"?far@@YAHPEBX@Z"(ptr %t286)
  %t288 = add i32 %t276, %t287
  %t289 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 84))
  %t290 = mul nsw i32 %t289, 3
  %t291 = add i32 %t288, %t290
  %t292 = add i32 %t291, 71
  %t293 = add i32 %t292, 71
  %t294 = sext i32 1 to i64
  %t295 = mul i64 %t294, 48
  %t296 = getelementptr inbounds i8, ptr @"?zz@@3QBUZ@@B", i64 %t295
  %t297 = sext i32 1 to i64
  %t298 = mul i64 %t297, 24
  %t299 = getelementptr inbounds i8, ptr %t296, i64 %t298
  %t300 = getelementptr inbounds i8, ptr %t299, i64 8
  %t301 = icmp eq ptr %t300, null
  %t302 = getelementptr inbounds i8, ptr %t300, i64 4
  %t303 = select i1 %t301, ptr null, ptr %t302
  %t304 = load i16, ptr %t303, align 2
  %t305 = sext i16 %t304 to i32
  %t306 = add i32 %t293, %t305
  %t307 = zext i1 true to i32
  %t308 = add i32 %t306, %t307
  store i32 %t308, ptr %v236, align 4
  %t309 = load i32, ptr %v236, align 4
  %t310 = mul i32 %t309, 31
  %t311 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 60))
  %t312 = add i32 %t310, %t311
  %t313 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 60))
  %t314 = mul nsw i32 %t313, 3
  %t315 = add i32 %t312, %t314
  %t316 = add i32 %t315, 71
  %t317 = add i32 %t316, 71
  %t318 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 60), align 2
  %t319 = sext i16 %t318 to i32
  %t320 = add i32 %t317, %t319
  %t321 = zext i1 true to i32
  %t322 = add i32 %t320, %t321
  store i32 %t322, ptr %v236, align 4
  %t323 = load i32, ptr %v236, align 4
  %t324 = mul i32 %t323, 31
  %t325 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t326 = add i32 %t324, %t325
  %t327 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t328 = mul nsw i32 %t327, 3
  %t329 = add i32 %t326, %t328
  %t330 = add i32 %t329, 41
  %t331 = add i32 %t330, 41
  %t332 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t333 = sext i16 %t332 to i32
  %t334 = add i32 %t331, %t333
  %t335 = zext i1 true to i32
  %t336 = add i32 %t334, %t335
  store i32 %t336, ptr %v236, align 4
  %t337 = load i32, ptr %v236, align 4
  %t338 = mul i32 %t337, 31
  %t339 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t340 = add i32 %t338, %t339
  %t341 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t342 = mul nsw i32 %t341, 3
  %t343 = add i32 %t340, %t342
  %t344 = add i32 %t343, 41
  %t345 = add i32 %t344, 41
  %t346 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t347 = sext i16 %t346 to i32
  %t348 = add i32 %t345, %t347
  %t349 = zext i1 true to i32
  %t350 = add i32 %t348, %t349
  store i32 %t350, ptr %v236, align 4
  %t351 = load i32, ptr %v236, align 4
  %t352 = mul i32 %t351, 31
  %t353 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t354 = add i32 %t352, %t353
  %t355 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t356 = mul nsw i32 %t355, 3
  %t357 = add i32 %t354, %t356
  %t358 = add i32 %t357, 70
  %t359 = add i32 %t358, 70
  %t360 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t361 = sext i16 %t360 to i32
  %t362 = add i32 %t359, %t361
  %t363 = zext i1 true to i32
  %t364 = add i32 %t362, %t363
  store i32 %t364, ptr %v236, align 4
  %t365 = load i32, ptr %v236, align 4
  %t366 = mul i32 %t365, 31
  %t367 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t368 = add i32 %t366, %t367
  %t369 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t370 = mul nsw i32 %t369, 3
  %t371 = add i32 %t368, %t370
  %t372 = add i32 %t371, 41
  %t373 = add i32 %t372, 41
  %t374 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t375 = sext i16 %t374 to i32
  %t376 = add i32 %t373, %t375
  %t377 = zext i1 true to i32
  %t378 = add i32 %t376, %t377
  store i32 %t378, ptr %v236, align 4
  %t379 = load i32, ptr %v236, align 4
  %t380 = mul i32 %t379, 31
  %t381 = sext i32 1 to i64
  %t382 = mul i64 %t381, 20
  %t383 = getelementptr inbounds i8, ptr @"?ff@@3QBUF@@B", i64 %t382
  %t384 = sext i32 1 to i64
  %t385 = mul i64 %t384, 8
  %t386 = getelementptr inbounds i8, ptr %t383, i64 %t385
  %t387 = icmp eq ptr %t386, null
  %t388 = getelementptr inbounds i8, ptr %t386, i64 4
  %t389 = select i1 %t387, ptr null, ptr %t388
  %t390 = call i32 @"?far@@YAHPEBX@Z"(ptr %t389)
  %t391 = add i32 %t380, %t390
  %t392 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32))
  %t393 = mul nsw i32 %t392, 3
  %t394 = add i32 %t391, %t393
  %t395 = add i32 %t394, 42
  %t396 = add i32 %t395, 42
  %t397 = sext i32 1 to i64
  %t398 = mul i64 %t397, 20
  %t399 = getelementptr inbounds i8, ptr @"?ff@@3QBUF@@B", i64 %t398
  %t400 = sext i32 1 to i64
  %t401 = mul i64 %t400, 8
  %t402 = getelementptr inbounds i8, ptr %t399, i64 %t401
  %t403 = icmp eq ptr %t402, null
  %t404 = getelementptr inbounds i8, ptr %t402, i64 4
  %t405 = select i1 %t403, ptr null, ptr %t404
  %t406 = load i16, ptr %t405, align 2
  %t407 = sext i16 %t406 to i32
  %t408 = add i32 %t396, %t407
  %t409 = zext i1 true to i32
  %t410 = add i32 %t408, %t409
  store i32 %t410, ptr %v236, align 4
  %t411 = load i32, ptr %v236, align 4
  %t412 = mul i32 %t411, 31
  %t413 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t414 = add i32 %t412, %t413
  %t415 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t416 = mul nsw i32 %t415, 3
  %t417 = add i32 %t414, %t416
  %t418 = add i32 %t417, 41
  %t419 = add i32 %t418, 41
  %t420 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t421 = sext i16 %t420 to i32
  %t422 = add i32 %t419, %t421
  %t423 = zext i1 true to i32
  %t424 = add i32 %t422, %t423
  store i32 %t424, ptr %v236, align 4
  %t425 = load i32, ptr %v236, align 4
  %t426 = mul i32 %t425, 31
  %t427 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32))
  %t428 = add i32 %t426, %t427
  %t429 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32))
  %t430 = mul nsw i32 %t429, 3
  %t431 = add i32 %t428, %t430
  %t432 = add i32 %t431, 42
  %t433 = add i32 %t432, 42
  %t434 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32), align 2
  %t435 = sext i16 %t434 to i32
  %t436 = add i32 %t433, %t435
  %t437 = zext i1 true to i32
  %t438 = add i32 %t436, %t437
  store i32 %t438, ptr %v236, align 4
  %t439 = load i32, ptr %v236, align 4
  %t440 = mul i32 %t439, 31
  %t441 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 28))
  %t442 = add i32 %t440, %t441
  %t443 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 28))
  %t444 = mul nsw i32 %t443, 3
  %t445 = add i32 %t442, %t444
  %t446 = add i32 %t445, 84
  %t447 = add i32 %t446, 84
  %t448 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 28), align 2
  %t449 = sext i16 %t448 to i32
  %t450 = add i32 %t447, %t449
  %t451 = zext i1 true to i32
  %t452 = add i32 %t450, %t451
  store i32 %t452, ptr %v236, align 4
  %t453 = load i32, ptr %v236, align 4
  %t454 = mul i32 %t453, 31
  %t455 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t456 = add i32 %t454, %t455
  %t457 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t458 = mul nsw i32 %t457, 3
  %t459 = add i32 %t456, %t458
  %t460 = add i32 %t459, 41
  %t461 = add i32 %t460, 41
  %t462 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t463 = sext i16 %t462 to i32
  %t464 = add i32 %t461, %t463
  %t465 = zext i1 true to i32
  %t466 = add i32 %t464, %t465
  store i32 %t466, ptr %v236, align 4
  %t467 = load i32, ptr %v236, align 4
  %t468 = and i32 %t467, 16777215
  ret i32 %t468
}

define internal i32 @"?far@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v233 = alloca ptr, align 8
  store ptr %a0, ptr %v233, align 8
  %t0 = load ptr, ptr %v233, align 8
  %t1 = load ptr, ptr %v233, align 8
  %t2 = call ptr @"?base@@YAPEBDPEBX@Z"(ptr %t1)
  %t3 = ptrtoint ptr %t0 to i64
  %t4 = ptrtoint ptr %t2 to i64
  %t5 = sub i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"?rf@@YAPEBUB2@@AEBUF@@@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = select i1 %t1, ptr null, ptr %t2
  ret ptr %t3
}

$"?rf@@YAPEBUB2@@AEBUF@@@Z" = comdat any

define internal ptr @"?base@@YAPEBDPEBX@Z"(ptr %a0) {
L0:
  %v230 = alloca ptr, align 8
  %v232 = alloca ptr, align 8
  store ptr %a0, ptr %v230, align 8
  %t0 = load ptr, ptr %v230, align 8
  store ptr %t0, ptr %v232, align 8
  %t1 = load ptr, ptr %v232, align 8
  %t2 = icmp uge ptr %t1, @"?ff@@3QBUF@@B"
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v232, align 8
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 40
  %t6 = getelementptr inbounds i8, ptr @"?ff@@3QBUF@@B", i64 %t5
  %t7 = icmp ult ptr %t3, %t6
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  ret ptr @"?ff@@3QBUF@@B"
L4:
  %t9 = load ptr, ptr %v232, align 8
  %t10 = icmp uge ptr %t9, @"?f1@@3UF@@B"
  br i1 %t10, label %L5, label %L6
L5:
  %t11 = load ptr, ptr %v232, align 8
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 20
  %t14 = getelementptr inbounds i8, ptr @"?f1@@3UF@@B", i64 %t13
  %t15 = icmp ult ptr %t11, %t14
  br label %L6
L6:
  %t16 = phi i1 [ false, %L4 ], [ %t15, %L5 ]
  br i1 %t16, label %L7, label %L8
L7:
  ret ptr @"?f1@@3UF@@B"
L8:
  %t17 = load ptr, ptr %v232, align 8
  %t18 = icmp uge ptr %t17, @"?hh@@3QBUH@@B"
  br i1 %t18, label %L9, label %L10
L9:
  %t19 = load ptr, ptr %v232, align 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 64
  %t22 = getelementptr inbounds i8, ptr @"?hh@@3QBUH@@B", i64 %t21
  %t23 = icmp ult ptr %t19, %t22
  br label %L10
L10:
  %t24 = phi i1 [ false, %L8 ], [ %t23, %L9 ]
  br i1 %t24, label %L11, label %L12
L11:
  ret ptr @"?hh@@3QBUH@@B"
L12:
  %t25 = load ptr, ptr %v232, align 8
  %t26 = icmp uge ptr %t25, @"?zz@@3QBUZ@@B"
  br i1 %t26, label %L13, label %L14
L13:
  %t27 = load ptr, ptr %v232, align 8
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 96
  %t30 = getelementptr inbounds i8, ptr @"?zz@@3QBUZ@@B", i64 %t29
  %t31 = icmp ult ptr %t27, %t30
  br label %L14
L14:
  %t32 = phi i1 [ false, %L12 ], [ %t31, %L13 ]
  br i1 %t32, label %L15, label %L16
L15:
  ret ptr @"?zz@@3QBUZ@@B"
L16:
  %t33 = load ptr, ptr %v232, align 8
  %t34 = icmp uge ptr %t33, @"?m@@3QAY01$$CBUD@@A"
  br i1 %t34, label %L17, label %L18
L17:
  %t35 = load ptr, ptr %v232, align 8
  %t36 = sext i32 1 to i64
  %t37 = mul i64 %t36, 32
  %t38 = getelementptr inbounds i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 %t37
  %t39 = icmp ult ptr %t35, %t38
  br label %L18
L18:
  %t40 = phi i1 [ false, %L16 ], [ %t39, %L17 ]
  br i1 %t40, label %L19, label %L20
L19:
  ret ptr @"?m@@3QAY01$$CBUD@@A"
L20:
  %t41 = load ptr, ptr %v232, align 8
  ret ptr %t41
}

