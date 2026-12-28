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
  %t21 = icmp eq ptr @"?f1@@3UF@@B", null
  %t22 = getelementptr inbounds i8, ptr @"?f1@@3UF@@B", i64 4
  %t23 = select i1 %t21, ptr null, ptr %t22
  %t24 = call i32 @"?far@@YAHPEBX@Z"(ptr %t23)
  %t25 = mul nsw i32 %t24, 3
  %t26 = add i32 %t20, %t25
  %t27 = add i32 %t26, 41
  %t28 = add i32 %t27, 41
  %t29 = icmp eq ptr @"?f1@@3UF@@B", null
  %t30 = getelementptr inbounds i8, ptr @"?f1@@3UF@@B", i64 4
  %t31 = select i1 %t29, ptr null, ptr %t30
  %t32 = load i16, ptr %t31, align 2
  %t33 = sext i16 %t32 to i32
  %t34 = add i32 %t28, %t33
  %t35 = zext i1 true to i32
  %t36 = add i32 %t34, %t35
  store i32 %t36, ptr %v236, align 4
  %t37 = load i32, ptr %v236, align 4
  %t38 = mul i32 %t37, 31
  %t39 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t40 = add i32 %t38, %t39
  %t41 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t42 = mul nsw i32 %t41, 3
  %t43 = add i32 %t40, %t42
  %t44 = add i32 %t43, 41
  %t45 = add i32 %t44, 41
  %t46 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t47 = sext i16 %t46 to i32
  %t48 = add i32 %t45, %t47
  %t49 = zext i1 true to i32
  %t50 = add i32 %t48, %t49
  store i32 %t50, ptr %v236, align 4
  %t51 = load i32, ptr %v236, align 4
  %t52 = mul i32 %t51, 31
  %t53 = icmp eq ptr @"?f1@@3UF@@B", null
  %t54 = getelementptr inbounds i8, ptr @"?f1@@3UF@@B", i64 4
  %t55 = select i1 %t53, ptr null, ptr %t54
  %t56 = call ptr @"?same@@YAPEBUB2@@PEBU1@@Z"(ptr %t55)
  %t57 = call i32 @"?far@@YAHPEBX@Z"(ptr %t56)
  %t58 = add i32 %t52, %t57
  %t59 = icmp eq ptr @"?f1@@3UF@@B", null
  %t60 = getelementptr inbounds i8, ptr @"?f1@@3UF@@B", i64 4
  %t61 = select i1 %t59, ptr null, ptr %t60
  %t62 = call ptr @"?same@@YAPEBUB2@@PEBU1@@Z"(ptr %t61)
  %t63 = call i32 @"?far@@YAHPEBX@Z"(ptr %t62)
  %t64 = mul nsw i32 %t63, 3
  %t65 = add i32 %t58, %t64
  %t66 = add i32 %t65, 41
  %t67 = add i32 %t66, 41
  %t68 = icmp eq ptr @"?f1@@3UF@@B", null
  %t69 = getelementptr inbounds i8, ptr @"?f1@@3UF@@B", i64 4
  %t70 = select i1 %t68, ptr null, ptr %t69
  %t71 = call ptr @"?same@@YAPEBUB2@@PEBU1@@Z"(ptr %t70)
  %t72 = load i16, ptr %t71, align 2
  %t73 = sext i16 %t72 to i32
  %t74 = add i32 %t67, %t73
  %t75 = zext i1 true to i32
  %t76 = add i32 %t74, %t75
  store i32 %t76, ptr %v236, align 4
  %t77 = load i32, ptr %v236, align 4
  %t78 = mul i32 %t77, 31
  %t79 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t80 = add i32 %t78, %t79
  %t81 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t82 = mul nsw i32 %t81, 3
  %t83 = add i32 %t80, %t82
  %t84 = add i32 %t83, 41
  %t85 = add i32 %t84, 41
  %t86 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t87 = sext i16 %t86 to i32
  %t88 = add i32 %t85, %t87
  %t89 = zext i1 true to i32
  %t90 = add i32 %t88, %t89
  store i32 %t90, ptr %v236, align 4
  %t91 = load i32, ptr %v236, align 4
  %t92 = mul i32 %t91, 31
  %t93 = call ptr @"?rf@@YAPEBUB2@@AEBUF@@@Z"(ptr @"?f1@@3UF@@B")
  %t94 = call i32 @"?far@@YAHPEBX@Z"(ptr %t93)
  %t95 = add i32 %t92, %t94
  %t96 = call ptr @"?rf@@YAPEBUB2@@AEBUF@@@Z"(ptr @"?f1@@3UF@@B")
  %t97 = call i32 @"?far@@YAHPEBX@Z"(ptr %t96)
  %t98 = mul nsw i32 %t97, 3
  %t99 = add i32 %t95, %t98
  %t100 = add i32 %t99, 41
  %t101 = add i32 %t100, 41
  %t102 = call ptr @"?rf@@YAPEBUB2@@AEBUF@@@Z"(ptr @"?f1@@3UF@@B")
  %t103 = load i16, ptr %t102, align 2
  %t104 = sext i16 %t103 to i32
  %t105 = add i32 %t101, %t104
  %t106 = zext i1 true to i32
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v236, align 4
  %t108 = load i32, ptr %v236, align 4
  %t109 = mul i32 %t108, 31
  %t110 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t111 = add i32 %t109, %t110
  %t112 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t113 = mul nsw i32 %t112, 3
  %t114 = add i32 %t111, %t113
  %t115 = add i32 %t114, 7
  %t116 = add i32 %t115, 7
  %t117 = load i16, ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36), align 2
  %t118 = sext i16 %t117 to i32
  %t119 = add i32 %t116, %t118
  %t120 = zext i1 true to i32
  %t121 = add i32 %t119, %t120
  store i32 %t121, ptr %v236, align 4
  %t122 = load i32, ptr %v236, align 4
  %t123 = mul i32 %t122, 31
  %t124 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t125 = add i32 %t123, %t124
  %t126 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t127 = mul nsw i32 %t126, 3
  %t128 = add i32 %t125, %t127
  %t129 = add i32 %t128, 7
  %t130 = add i32 %t129, 7
  %t131 = load i16, ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36), align 2
  %t132 = sext i16 %t131 to i32
  %t133 = add i32 %t130, %t132
  %t134 = zext i1 true to i32
  %t135 = add i32 %t133, %t134
  store i32 %t135, ptr %v236, align 4
  %t136 = load i32, ptr %v236, align 4
  %t137 = mul i32 %t136, 31
  %t138 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t139 = add i32 %t137, %t138
  %t140 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t141 = mul nsw i32 %t140, 3
  %t142 = add i32 %t139, %t141
  %t143 = add i32 %t142, 70
  %t144 = add i32 %t143, 70
  %t145 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t146 = sext i16 %t145 to i32
  %t147 = add i32 %t144, %t146
  %t148 = zext i1 true to i32
  %t149 = add i32 %t147, %t148
  store i32 %t149, ptr %v236, align 4
  %t150 = load i32, ptr %v236, align 4
  %t151 = mul i32 %t150, 31
  %t152 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t153 = add i32 %t151, %t152
  %t154 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t155 = mul nsw i32 %t154, 3
  %t156 = add i32 %t153, %t155
  %t157 = add i32 %t156, 70
  %t158 = add i32 %t157, 70
  %t159 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t160 = sext i16 %t159 to i32
  %t161 = add i32 %t158, %t160
  %t162 = zext i1 true to i32
  %t163 = add i32 %t161, %t162
  store i32 %t163, ptr %v236, align 4
  %t164 = load i32, ptr %v236, align 4
  %t165 = mul i32 %t164, 31
  %t166 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t167 = add i32 %t165, %t166
  %t168 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t169 = mul nsw i32 %t168, 3
  %t170 = add i32 %t167, %t169
  %t171 = add i32 %t170, 70
  %t172 = add i32 %t171, 70
  %t173 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t174 = sext i16 %t173 to i32
  %t175 = add i32 %t172, %t174
  %t176 = zext i1 true to i32
  %t177 = add i32 %t175, %t176
  store i32 %t177, ptr %v236, align 4
  %t178 = load i32, ptr %v236, align 4
  %t179 = mul i32 %t178, 31
  %t180 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t181 = add i32 %t179, %t180
  %t182 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t183 = mul nsw i32 %t182, 3
  %t184 = add i32 %t181, %t183
  %t185 = add i32 %t184, 83
  %t186 = add i32 %t185, 83
  %t187 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t188 = sext i16 %t187 to i32
  %t189 = add i32 %t186, %t188
  %t190 = zext i1 true to i32
  %t191 = add i32 %t189, %t190
  store i32 %t191, ptr %v236, align 4
  %t192 = load i32, ptr %v236, align 4
  %t193 = mul i32 %t192, 31
  %t194 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t195 = add i32 %t193, %t194
  %t196 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t197 = mul nsw i32 %t196, 3
  %t198 = add i32 %t195, %t197
  %t199 = add i32 %t198, 83
  %t200 = add i32 %t199, 83
  %t201 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t202 = sext i16 %t201 to i32
  %t203 = add i32 %t200, %t202
  %t204 = zext i1 true to i32
  %t205 = add i32 %t203, %t204
  store i32 %t205, ptr %v236, align 4
  %t206 = load i32, ptr %v236, align 4
  %t207 = mul i32 %t206, 31
  %t208 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t209 = add i32 %t207, %t208
  %t210 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t211 = mul nsw i32 %t210, 3
  %t212 = add i32 %t209, %t211
  %t213 = add i32 %t212, 83
  %t214 = add i32 %t213, 83
  %t215 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t216 = sext i16 %t215 to i32
  %t217 = add i32 %t214, %t216
  %t218 = zext i1 true to i32
  %t219 = add i32 %t217, %t218
  store i32 %t219, ptr %v236, align 4
  %t220 = load i32, ptr %v236, align 4
  %t221 = mul i32 %t220, 31
  %t222 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t223 = add i32 %t221, %t222
  %t224 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t225 = mul nsw i32 %t224, 3
  %t226 = add i32 %t223, %t225
  %t227 = add i32 %t226, 41
  %t228 = add i32 %t227, 41
  %t229 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t230 = sext i16 %t229 to i32
  %t231 = add i32 %t228, %t230
  %t232 = zext i1 true to i32
  %t233 = add i32 %t231, %t232
  store i32 %t233, ptr %v236, align 4
  %t234 = load i32, ptr %v236, align 4
  %t235 = mul i32 %t234, 31
  %t236 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t237 = add i32 %t235, %t236
  %t238 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t239 = mul nsw i32 %t238, 3
  %t240 = add i32 %t237, %t239
  %t241 = add i32 %t240, 41
  %t242 = add i32 %t241, 41
  %t243 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t244 = sext i16 %t243 to i32
  %t245 = add i32 %t242, %t244
  %t246 = zext i1 true to i32
  %t247 = add i32 %t245, %t246
  store i32 %t247, ptr %v236, align 4
  %t248 = load i32, ptr %v236, align 4
  %t249 = mul i32 %t248, 31
  %t250 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t251 = add i32 %t249, %t250
  %t252 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t253 = mul nsw i32 %t252, 3
  %t254 = add i32 %t251, %t253
  %t255 = add i32 %t254, 41
  %t256 = add i32 %t255, 41
  %t257 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t258 = sext i16 %t257 to i32
  %t259 = add i32 %t256, %t258
  %t260 = zext i1 true to i32
  %t261 = add i32 %t259, %t260
  store i32 %t261, ptr %v236, align 4
  %t262 = load i32, ptr %v236, align 4
  %t263 = mul i32 %t262, 31
  %t264 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t265 = add i32 %t263, %t264
  %t266 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t267 = mul nsw i32 %t266, 3
  %t268 = add i32 %t265, %t267
  %t269 = add i32 %t268, 41
  %t270 = add i32 %t269, 41
  %t271 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t272 = sext i16 %t271 to i32
  %t273 = add i32 %t270, %t272
  %t274 = zext i1 true to i32
  %t275 = add i32 %t273, %t274
  store i32 %t275, ptr %v236, align 4
  %t276 = load i32, ptr %v236, align 4
  %t277 = mul i32 %t276, 31
  %t278 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t279 = add i32 %t277, %t278
  %t280 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t281 = mul nsw i32 %t280, 3
  %t282 = add i32 %t279, %t281
  %t283 = add i32 %t282, 83
  %t284 = add i32 %t283, 83
  %t285 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t286 = sext i16 %t285 to i32
  %t287 = add i32 %t284, %t286
  %t288 = zext i1 true to i32
  %t289 = add i32 %t287, %t288
  store i32 %t289, ptr %v236, align 4
  %t290 = load i32, ptr %v236, align 4
  %t291 = mul i32 %t290, 31
  %t292 = sext i32 1 to i64
  %t293 = mul i64 %t292, 48
  %t294 = getelementptr inbounds i8, ptr @"?zz@@3QBUZ@@B", i64 %t293
  %t295 = sext i32 1 to i64
  %t296 = mul i64 %t295, 24
  %t297 = getelementptr inbounds i8, ptr %t294, i64 %t296
  %t298 = getelementptr inbounds i8, ptr %t297, i64 8
  %t299 = icmp eq ptr %t298, null
  %t300 = getelementptr inbounds i8, ptr %t298, i64 4
  %t301 = select i1 %t299, ptr null, ptr %t300
  %t302 = call i32 @"?far@@YAHPEBX@Z"(ptr %t301)
  %t303 = add i32 %t291, %t302
  %t304 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 84))
  %t305 = mul nsw i32 %t304, 3
  %t306 = add i32 %t303, %t305
  %t307 = add i32 %t306, 71
  %t308 = add i32 %t307, 71
  %t309 = sext i32 1 to i64
  %t310 = mul i64 %t309, 48
  %t311 = getelementptr inbounds i8, ptr @"?zz@@3QBUZ@@B", i64 %t310
  %t312 = sext i32 1 to i64
  %t313 = mul i64 %t312, 24
  %t314 = getelementptr inbounds i8, ptr %t311, i64 %t313
  %t315 = getelementptr inbounds i8, ptr %t314, i64 8
  %t316 = icmp eq ptr %t315, null
  %t317 = getelementptr inbounds i8, ptr %t315, i64 4
  %t318 = select i1 %t316, ptr null, ptr %t317
  %t319 = load i16, ptr %t318, align 2
  %t320 = sext i16 %t319 to i32
  %t321 = add i32 %t308, %t320
  %t322 = zext i1 true to i32
  %t323 = add i32 %t321, %t322
  store i32 %t323, ptr %v236, align 4
  %t324 = load i32, ptr %v236, align 4
  %t325 = mul i32 %t324, 31
  %t326 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 60))
  %t327 = add i32 %t325, %t326
  %t328 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 60))
  %t329 = mul nsw i32 %t328, 3
  %t330 = add i32 %t327, %t329
  %t331 = add i32 %t330, 71
  %t332 = add i32 %t331, 71
  %t333 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 60), align 2
  %t334 = sext i16 %t333 to i32
  %t335 = add i32 %t332, %t334
  %t336 = zext i1 true to i32
  %t337 = add i32 %t335, %t336
  store i32 %t337, ptr %v236, align 4
  %t338 = load i32, ptr %v236, align 4
  %t339 = mul i32 %t338, 31
  %t340 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t341 = add i32 %t339, %t340
  %t342 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t343 = mul nsw i32 %t342, 3
  %t344 = add i32 %t341, %t343
  %t345 = add i32 %t344, 41
  %t346 = add i32 %t345, 41
  %t347 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t348 = sext i16 %t347 to i32
  %t349 = add i32 %t346, %t348
  %t350 = zext i1 true to i32
  %t351 = add i32 %t349, %t350
  store i32 %t351, ptr %v236, align 4
  %t352 = load i32, ptr %v236, align 4
  %t353 = mul i32 %t352, 31
  %t354 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t355 = add i32 %t353, %t354
  %t356 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t357 = mul nsw i32 %t356, 3
  %t358 = add i32 %t355, %t357
  %t359 = add i32 %t358, 41
  %t360 = add i32 %t359, 41
  %t361 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t362 = sext i16 %t361 to i32
  %t363 = add i32 %t360, %t362
  %t364 = zext i1 true to i32
  %t365 = add i32 %t363, %t364
  store i32 %t365, ptr %v236, align 4
  %t366 = load i32, ptr %v236, align 4
  %t367 = mul i32 %t366, 31
  %t368 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t369 = add i32 %t367, %t368
  %t370 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t371 = mul nsw i32 %t370, 3
  %t372 = add i32 %t369, %t371
  %t373 = add i32 %t372, 70
  %t374 = add i32 %t373, 70
  %t375 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t376 = sext i16 %t375 to i32
  %t377 = add i32 %t374, %t376
  %t378 = zext i1 true to i32
  %t379 = add i32 %t377, %t378
  store i32 %t379, ptr %v236, align 4
  %t380 = load i32, ptr %v236, align 4
  %t381 = mul i32 %t380, 31
  %t382 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t383 = add i32 %t381, %t382
  %t384 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t385 = mul nsw i32 %t384, 3
  %t386 = add i32 %t383, %t385
  %t387 = add i32 %t386, 41
  %t388 = add i32 %t387, 41
  %t389 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t390 = sext i16 %t389 to i32
  %t391 = add i32 %t388, %t390
  %t392 = zext i1 true to i32
  %t393 = add i32 %t391, %t392
  store i32 %t393, ptr %v236, align 4
  %t394 = load i32, ptr %v236, align 4
  %t395 = mul i32 %t394, 31
  %t396 = sext i32 1 to i64
  %t397 = mul i64 %t396, 20
  %t398 = getelementptr inbounds i8, ptr @"?ff@@3QBUF@@B", i64 %t397
  %t399 = sext i32 1 to i64
  %t400 = mul i64 %t399, 8
  %t401 = getelementptr inbounds i8, ptr %t398, i64 %t400
  %t402 = icmp eq ptr %t401, null
  %t403 = getelementptr inbounds i8, ptr %t401, i64 4
  %t404 = select i1 %t402, ptr null, ptr %t403
  %t405 = call i32 @"?far@@YAHPEBX@Z"(ptr %t404)
  %t406 = add i32 %t395, %t405
  %t407 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32))
  %t408 = mul nsw i32 %t407, 3
  %t409 = add i32 %t406, %t408
  %t410 = add i32 %t409, 42
  %t411 = add i32 %t410, 42
  %t412 = sext i32 1 to i64
  %t413 = mul i64 %t412, 20
  %t414 = getelementptr inbounds i8, ptr @"?ff@@3QBUF@@B", i64 %t413
  %t415 = sext i32 1 to i64
  %t416 = mul i64 %t415, 8
  %t417 = getelementptr inbounds i8, ptr %t414, i64 %t416
  %t418 = icmp eq ptr %t417, null
  %t419 = getelementptr inbounds i8, ptr %t417, i64 4
  %t420 = select i1 %t418, ptr null, ptr %t419
  %t421 = load i16, ptr %t420, align 2
  %t422 = sext i16 %t421 to i32
  %t423 = add i32 %t411, %t422
  %t424 = zext i1 true to i32
  %t425 = add i32 %t423, %t424
  store i32 %t425, ptr %v236, align 4
  %t426 = load i32, ptr %v236, align 4
  %t427 = mul i32 %t426, 31
  %t428 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t429 = add i32 %t427, %t428
  %t430 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t431 = mul nsw i32 %t430, 3
  %t432 = add i32 %t429, %t431
  %t433 = add i32 %t432, 41
  %t434 = add i32 %t433, 41
  %t435 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t436 = sext i16 %t435 to i32
  %t437 = add i32 %t434, %t436
  %t438 = zext i1 true to i32
  %t439 = add i32 %t437, %t438
  store i32 %t439, ptr %v236, align 4
  %t440 = load i32, ptr %v236, align 4
  %t441 = mul i32 %t440, 31
  %t442 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32))
  %t443 = add i32 %t441, %t442
  %t444 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32))
  %t445 = mul nsw i32 %t444, 3
  %t446 = add i32 %t443, %t445
  %t447 = add i32 %t446, 42
  %t448 = add i32 %t447, 42
  %t449 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32), align 2
  %t450 = sext i16 %t449 to i32
  %t451 = add i32 %t448, %t450
  %t452 = zext i1 true to i32
  %t453 = add i32 %t451, %t452
  store i32 %t453, ptr %v236, align 4
  %t454 = load i32, ptr %v236, align 4
  %t455 = mul i32 %t454, 31
  %t456 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 28))
  %t457 = add i32 %t455, %t456
  %t458 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 28))
  %t459 = mul nsw i32 %t458, 3
  %t460 = add i32 %t457, %t459
  %t461 = add i32 %t460, 84
  %t462 = add i32 %t461, 84
  %t463 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 28), align 2
  %t464 = sext i16 %t463 to i32
  %t465 = add i32 %t462, %t464
  %t466 = zext i1 true to i32
  %t467 = add i32 %t465, %t466
  store i32 %t467, ptr %v236, align 4
  %t468 = load i32, ptr %v236, align 4
  %t469 = mul i32 %t468, 31
  %t470 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t471 = add i32 %t469, %t470
  %t472 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t473 = mul nsw i32 %t472, 3
  %t474 = add i32 %t471, %t473
  %t475 = add i32 %t474, 41
  %t476 = add i32 %t475, 41
  %t477 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t478 = sext i16 %t477 to i32
  %t479 = add i32 %t476, %t478
  %t480 = zext i1 true to i32
  %t481 = add i32 %t479, %t480
  store i32 %t481, ptr %v236, align 4
  %t482 = load i32, ptr %v236, align 4
  %t483 = and i32 %t482, 16777215
  ret i32 %t483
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

define linkonce_odr dso_local ptr @"?same@@YAPEBUB2@@PEBU1@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  ret ptr %t0
}

$"?same@@YAPEBUB2@@PEBU1@@Z" = comdat any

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

