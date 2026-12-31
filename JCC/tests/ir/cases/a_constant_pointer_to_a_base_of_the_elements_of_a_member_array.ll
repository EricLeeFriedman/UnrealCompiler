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
  %t78 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?f1@@3UF@@B", i64 4))
  %t79 = add i32 %t77, %t78
  %t80 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?f1@@3UF@@B", i64 4))
  %t81 = mul nsw i32 %t80, 3
  %t82 = add i32 %t79, %t81
  %t83 = add i32 %t82, 41
  %t84 = add i32 %t83, 41
  %t85 = load i16, ptr getelementptr inbounds (i8, ptr @"?f1@@3UF@@B", i64 4), align 2
  %t86 = sext i16 %t85 to i32
  %t87 = add i32 %t84, %t86
  %t88 = zext i1 true to i32
  %t89 = add i32 %t87, %t88
  store i32 %t89, ptr %v236, align 4
  %t90 = load i32, ptr %v236, align 4
  %t91 = mul i32 %t90, 31
  %t92 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t93 = add i32 %t91, %t92
  %t94 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t95 = mul nsw i32 %t94, 3
  %t96 = add i32 %t93, %t95
  %t97 = add i32 %t96, 7
  %t98 = add i32 %t97, 7
  %t99 = load i16, ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36), align 2
  %t100 = sext i16 %t99 to i32
  %t101 = add i32 %t98, %t100
  %t102 = zext i1 true to i32
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v236, align 4
  %t104 = load i32, ptr %v236, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t107 = add i32 %t105, %t106
  %t108 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36))
  %t109 = mul nsw i32 %t108, 3
  %t110 = add i32 %t107, %t109
  %t111 = add i32 %t110, 7
  %t112 = add i32 %t111, 7
  %t113 = load i16, ptr getelementptr inbounds (i8, ptr @"?hh@@3QBUH@@B", i64 36), align 2
  %t114 = sext i16 %t113 to i32
  %t115 = add i32 %t112, %t114
  %t116 = zext i1 true to i32
  %t117 = add i32 %t115, %t116
  store i32 %t117, ptr %v236, align 4
  %t118 = load i32, ptr %v236, align 4
  %t119 = mul i32 %t118, 31
  %t120 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t121 = add i32 %t119, %t120
  %t122 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t123 = mul nsw i32 %t122, 3
  %t124 = add i32 %t121, %t123
  %t125 = add i32 %t124, 70
  %t126 = add i32 %t125, 70
  %t127 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t128 = sext i16 %t127 to i32
  %t129 = add i32 %t126, %t128
  %t130 = zext i1 true to i32
  %t131 = add i32 %t129, %t130
  store i32 %t131, ptr %v236, align 4
  %t132 = load i32, ptr %v236, align 4
  %t133 = mul i32 %t132, 31
  %t134 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t135 = add i32 %t133, %t134
  %t136 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t137 = mul nsw i32 %t136, 3
  %t138 = add i32 %t135, %t137
  %t139 = add i32 %t138, 70
  %t140 = add i32 %t139, 70
  %t141 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t142 = sext i16 %t141 to i32
  %t143 = add i32 %t140, %t142
  %t144 = zext i1 true to i32
  %t145 = add i32 %t143, %t144
  store i32 %t145, ptr %v236, align 4
  %t146 = load i32, ptr %v236, align 4
  %t147 = mul i32 %t146, 31
  %t148 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t149 = add i32 %t147, %t148
  %t150 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t151 = mul nsw i32 %t150, 3
  %t152 = add i32 %t149, %t151
  %t153 = add i32 %t152, 70
  %t154 = add i32 %t153, 70
  %t155 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t156 = sext i16 %t155 to i32
  %t157 = add i32 %t154, %t156
  %t158 = zext i1 true to i32
  %t159 = add i32 %t157, %t158
  store i32 %t159, ptr %v236, align 4
  %t160 = load i32, ptr %v236, align 4
  %t161 = mul i32 %t160, 31
  %t162 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t163 = add i32 %t161, %t162
  %t164 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t165 = mul nsw i32 %t164, 3
  %t166 = add i32 %t163, %t165
  %t167 = add i32 %t166, 83
  %t168 = add i32 %t167, 83
  %t169 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t170 = sext i16 %t169 to i32
  %t171 = add i32 %t168, %t170
  %t172 = zext i1 true to i32
  %t173 = add i32 %t171, %t172
  store i32 %t173, ptr %v236, align 4
  %t174 = load i32, ptr %v236, align 4
  %t175 = mul i32 %t174, 31
  %t176 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t177 = add i32 %t175, %t176
  %t178 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t179 = mul nsw i32 %t178, 3
  %t180 = add i32 %t177, %t179
  %t181 = add i32 %t180, 83
  %t182 = add i32 %t181, 83
  %t183 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t184 = sext i16 %t183 to i32
  %t185 = add i32 %t182, %t184
  %t186 = zext i1 true to i32
  %t187 = add i32 %t185, %t186
  store i32 %t187, ptr %v236, align 4
  %t188 = load i32, ptr %v236, align 4
  %t189 = mul i32 %t188, 31
  %t190 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t191 = add i32 %t189, %t190
  %t192 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t193 = mul nsw i32 %t192, 3
  %t194 = add i32 %t191, %t193
  %t195 = add i32 %t194, 83
  %t196 = add i32 %t195, 83
  %t197 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t198 = sext i16 %t197 to i32
  %t199 = add i32 %t196, %t198
  %t200 = zext i1 true to i32
  %t201 = add i32 %t199, %t200
  store i32 %t201, ptr %v236, align 4
  %t202 = load i32, ptr %v236, align 4
  %t203 = mul i32 %t202, 31
  %t204 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t205 = add i32 %t203, %t204
  %t206 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t207 = mul nsw i32 %t206, 3
  %t208 = add i32 %t205, %t207
  %t209 = add i32 %t208, 41
  %t210 = add i32 %t209, 41
  %t211 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t212 = sext i16 %t211 to i32
  %t213 = add i32 %t210, %t212
  %t214 = zext i1 true to i32
  %t215 = add i32 %t213, %t214
  store i32 %t215, ptr %v236, align 4
  %t216 = load i32, ptr %v236, align 4
  %t217 = mul i32 %t216, 31
  %t218 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t219 = add i32 %t217, %t218
  %t220 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t221 = mul nsw i32 %t220, 3
  %t222 = add i32 %t219, %t221
  %t223 = add i32 %t222, 41
  %t224 = add i32 %t223, 41
  %t225 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t226 = sext i16 %t225 to i32
  %t227 = add i32 %t224, %t226
  %t228 = zext i1 true to i32
  %t229 = add i32 %t227, %t228
  store i32 %t229, ptr %v236, align 4
  %t230 = load i32, ptr %v236, align 4
  %t231 = mul i32 %t230, 31
  %t232 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t233 = add i32 %t231, %t232
  %t234 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t235 = mul nsw i32 %t234, 3
  %t236 = add i32 %t233, %t235
  %t237 = add i32 %t236, 41
  %t238 = add i32 %t237, 41
  %t239 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t240 = sext i16 %t239 to i32
  %t241 = add i32 %t238, %t240
  %t242 = zext i1 true to i32
  %t243 = add i32 %t241, %t242
  store i32 %t243, ptr %v236, align 4
  %t244 = load i32, ptr %v236, align 4
  %t245 = mul i32 %t244, 31
  %t246 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t247 = add i32 %t245, %t246
  %t248 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t249 = mul nsw i32 %t248, 3
  %t250 = add i32 %t247, %t249
  %t251 = add i32 %t250, 41
  %t252 = add i32 %t251, 41
  %t253 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t254 = sext i16 %t253 to i32
  %t255 = add i32 %t252, %t254
  %t256 = zext i1 true to i32
  %t257 = add i32 %t255, %t256
  store i32 %t257, ptr %v236, align 4
  %t258 = load i32, ptr %v236, align 4
  %t259 = mul i32 %t258, 31
  %t260 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t261 = add i32 %t259, %t260
  %t262 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20))
  %t263 = mul nsw i32 %t262, 3
  %t264 = add i32 %t261, %t263
  %t265 = add i32 %t264, 83
  %t266 = add i32 %t265, 83
  %t267 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 20), align 2
  %t268 = sext i16 %t267 to i32
  %t269 = add i32 %t266, %t268
  %t270 = zext i1 true to i32
  %t271 = add i32 %t269, %t270
  store i32 %t271, ptr %v236, align 4
  %t272 = load i32, ptr %v236, align 4
  %t273 = mul i32 %t272, 31
  %t274 = sext i32 1 to i64
  %t275 = mul i64 %t274, 48
  %t276 = getelementptr inbounds i8, ptr @"?zz@@3QBUZ@@B", i64 %t275
  %t277 = sext i32 1 to i64
  %t278 = mul i64 %t277, 24
  %t279 = getelementptr inbounds i8, ptr %t276, i64 %t278
  %t280 = getelementptr inbounds i8, ptr %t279, i64 8
  %t281 = icmp eq ptr %t280, null
  %t282 = getelementptr inbounds i8, ptr %t280, i64 4
  %t283 = select i1 %t281, ptr null, ptr %t282
  %t284 = call i32 @"?far@@YAHPEBX@Z"(ptr %t283)
  %t285 = add i32 %t273, %t284
  %t286 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 84))
  %t287 = mul nsw i32 %t286, 3
  %t288 = add i32 %t285, %t287
  %t289 = add i32 %t288, 71
  %t290 = add i32 %t289, 71
  %t291 = sext i32 1 to i64
  %t292 = mul i64 %t291, 48
  %t293 = getelementptr inbounds i8, ptr @"?zz@@3QBUZ@@B", i64 %t292
  %t294 = sext i32 1 to i64
  %t295 = mul i64 %t294, 24
  %t296 = getelementptr inbounds i8, ptr %t293, i64 %t295
  %t297 = getelementptr inbounds i8, ptr %t296, i64 8
  %t298 = icmp eq ptr %t297, null
  %t299 = getelementptr inbounds i8, ptr %t297, i64 4
  %t300 = select i1 %t298, ptr null, ptr %t299
  %t301 = load i16, ptr %t300, align 2
  %t302 = sext i16 %t301 to i32
  %t303 = add i32 %t290, %t302
  %t304 = zext i1 true to i32
  %t305 = add i32 %t303, %t304
  store i32 %t305, ptr %v236, align 4
  %t306 = load i32, ptr %v236, align 4
  %t307 = mul i32 %t306, 31
  %t308 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 60))
  %t309 = add i32 %t307, %t308
  %t310 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 60))
  %t311 = mul nsw i32 %t310, 3
  %t312 = add i32 %t309, %t311
  %t313 = add i32 %t312, 71
  %t314 = add i32 %t313, 71
  %t315 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 60), align 2
  %t316 = sext i16 %t315 to i32
  %t317 = add i32 %t314, %t316
  %t318 = zext i1 true to i32
  %t319 = add i32 %t317, %t318
  store i32 %t319, ptr %v236, align 4
  %t320 = load i32, ptr %v236, align 4
  %t321 = mul i32 %t320, 31
  %t322 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t323 = add i32 %t321, %t322
  %t324 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t325 = mul nsw i32 %t324, 3
  %t326 = add i32 %t323, %t325
  %t327 = add i32 %t326, 41
  %t328 = add i32 %t327, 41
  %t329 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t330 = sext i16 %t329 to i32
  %t331 = add i32 %t328, %t330
  %t332 = zext i1 true to i32
  %t333 = add i32 %t331, %t332
  store i32 %t333, ptr %v236, align 4
  %t334 = load i32, ptr %v236, align 4
  %t335 = mul i32 %t334, 31
  %t336 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t337 = add i32 %t335, %t336
  %t338 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t339 = mul nsw i32 %t338, 3
  %t340 = add i32 %t337, %t339
  %t341 = add i32 %t340, 41
  %t342 = add i32 %t341, 41
  %t343 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t344 = sext i16 %t343 to i32
  %t345 = add i32 %t342, %t344
  %t346 = zext i1 true to i32
  %t347 = add i32 %t345, %t346
  store i32 %t347, ptr %v236, align 4
  %t348 = load i32, ptr %v236, align 4
  %t349 = mul i32 %t348, 31
  %t350 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t351 = add i32 %t349, %t350
  %t352 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52))
  %t353 = mul nsw i32 %t352, 3
  %t354 = add i32 %t351, %t353
  %t355 = add i32 %t354, 70
  %t356 = add i32 %t355, 70
  %t357 = load i16, ptr getelementptr inbounds (i8, ptr @"?zz@@3QBUZ@@B", i64 52), align 2
  %t358 = sext i16 %t357 to i32
  %t359 = add i32 %t356, %t358
  %t360 = zext i1 true to i32
  %t361 = add i32 %t359, %t360
  store i32 %t361, ptr %v236, align 4
  %t362 = load i32, ptr %v236, align 4
  %t363 = mul i32 %t362, 31
  %t364 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t365 = add i32 %t363, %t364
  %t366 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t367 = mul nsw i32 %t366, 3
  %t368 = add i32 %t365, %t367
  %t369 = add i32 %t368, 41
  %t370 = add i32 %t369, 41
  %t371 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t372 = sext i16 %t371 to i32
  %t373 = add i32 %t370, %t372
  %t374 = zext i1 true to i32
  %t375 = add i32 %t373, %t374
  store i32 %t375, ptr %v236, align 4
  %t376 = load i32, ptr %v236, align 4
  %t377 = mul i32 %t376, 31
  %t378 = sext i32 1 to i64
  %t379 = mul i64 %t378, 20
  %t380 = getelementptr inbounds i8, ptr @"?ff@@3QBUF@@B", i64 %t379
  %t381 = sext i32 1 to i64
  %t382 = mul i64 %t381, 8
  %t383 = getelementptr inbounds i8, ptr %t380, i64 %t382
  %t384 = icmp eq ptr %t383, null
  %t385 = getelementptr inbounds i8, ptr %t383, i64 4
  %t386 = select i1 %t384, ptr null, ptr %t385
  %t387 = call i32 @"?far@@YAHPEBX@Z"(ptr %t386)
  %t388 = add i32 %t377, %t387
  %t389 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32))
  %t390 = mul nsw i32 %t389, 3
  %t391 = add i32 %t388, %t390
  %t392 = add i32 %t391, 42
  %t393 = add i32 %t392, 42
  %t394 = sext i32 1 to i64
  %t395 = mul i64 %t394, 20
  %t396 = getelementptr inbounds i8, ptr @"?ff@@3QBUF@@B", i64 %t395
  %t397 = sext i32 1 to i64
  %t398 = mul i64 %t397, 8
  %t399 = getelementptr inbounds i8, ptr %t396, i64 %t398
  %t400 = icmp eq ptr %t399, null
  %t401 = getelementptr inbounds i8, ptr %t399, i64 4
  %t402 = select i1 %t400, ptr null, ptr %t401
  %t403 = load i16, ptr %t402, align 2
  %t404 = sext i16 %t403 to i32
  %t405 = add i32 %t393, %t404
  %t406 = zext i1 true to i32
  %t407 = add i32 %t405, %t406
  store i32 %t407, ptr %v236, align 4
  %t408 = load i32, ptr %v236, align 4
  %t409 = mul i32 %t408, 31
  %t410 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t411 = add i32 %t409, %t410
  %t412 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t413 = mul nsw i32 %t412, 3
  %t414 = add i32 %t411, %t413
  %t415 = add i32 %t414, 41
  %t416 = add i32 %t415, 41
  %t417 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t418 = sext i16 %t417 to i32
  %t419 = add i32 %t416, %t418
  %t420 = zext i1 true to i32
  %t421 = add i32 %t419, %t420
  store i32 %t421, ptr %v236, align 4
  %t422 = load i32, ptr %v236, align 4
  %t423 = mul i32 %t422, 31
  %t424 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32))
  %t425 = add i32 %t423, %t424
  %t426 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32))
  %t427 = mul nsw i32 %t426, 3
  %t428 = add i32 %t425, %t427
  %t429 = add i32 %t428, 42
  %t430 = add i32 %t429, 42
  %t431 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 32), align 2
  %t432 = sext i16 %t431 to i32
  %t433 = add i32 %t430, %t432
  %t434 = zext i1 true to i32
  %t435 = add i32 %t433, %t434
  store i32 %t435, ptr %v236, align 4
  %t436 = load i32, ptr %v236, align 4
  %t437 = mul i32 %t436, 31
  %t438 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 28))
  %t439 = add i32 %t437, %t438
  %t440 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 28))
  %t441 = mul nsw i32 %t440, 3
  %t442 = add i32 %t439, %t441
  %t443 = add i32 %t442, 84
  %t444 = add i32 %t443, 84
  %t445 = load i16, ptr getelementptr inbounds (i8, ptr @"?m@@3QAY01$$CBUD@@A", i64 28), align 2
  %t446 = sext i16 %t445 to i32
  %t447 = add i32 %t444, %t446
  %t448 = zext i1 true to i32
  %t449 = add i32 %t447, %t448
  store i32 %t449, ptr %v236, align 4
  %t450 = load i32, ptr %v236, align 4
  %t451 = mul i32 %t450, 31
  %t452 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t453 = add i32 %t451, %t452
  %t454 = call i32 @"?far@@YAHPEBX@Z"(ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24))
  %t455 = mul nsw i32 %t454, 3
  %t456 = add i32 %t453, %t455
  %t457 = add i32 %t456, 41
  %t458 = add i32 %t457, 41
  %t459 = load i16, ptr getelementptr inbounds (i8, ptr @"?ff@@3QBUF@@B", i64 24), align 2
  %t460 = sext i16 %t459 to i32
  %t461 = add i32 %t458, %t460
  %t462 = zext i1 true to i32
  %t463 = add i32 %t461, %t462
  store i32 %t463, ptr %v236, align 4
  %t464 = load i32, ptr %v236, align 4
  %t465 = and i32 %t464, 16777215
  ret i32 %t465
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

