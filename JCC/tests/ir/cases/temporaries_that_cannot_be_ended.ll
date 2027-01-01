target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 1 to i64
  %t6 = icmp eq i64 1, %t5
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = add nsw i32 %t4, %t8
  %t10 = zext i1 true to i32
  %t11 = add nsw i32 %t9, %t10
  %t12 = zext i1 false to i32
  %t13 = mul nsw i32 %t12, 8
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = sext i32 1 to i64
  %t18 = icmp eq i64 1, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 2
  %t21 = add nsw i32 %t16, %t20
  %t22 = zext i1 true to i32
  %t23 = add nsw i32 %t21, %t22
  %t24 = zext i1 false to i32
  %t25 = mul nsw i32 %t24, 8
  %t26 = zext i1 true to i32
  %t27 = mul nsw i32 %t26, 4
  %t28 = add nsw i32 %t25, %t27
  %t29 = sext i32 1 to i64
  %t30 = icmp eq i64 1, %t29
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 %t31, 2
  %t33 = add nsw i32 %t28, %t32
  %t34 = zext i1 true to i32
  %t35 = add nsw i32 %t33, %t34
  %t36 = zext i1 false to i32
  %t37 = mul nsw i32 %t36, 8
  %t38 = zext i1 true to i32
  %t39 = mul nsw i32 %t38, 4
  %t40 = add nsw i32 %t37, %t39
  %t41 = sext i32 1 to i64
  %t42 = icmp eq i64 1, %t41
  %t43 = zext i1 %t42 to i32
  %t44 = mul nsw i32 %t43, 2
  %t45 = add nsw i32 %t40, %t44
  %t46 = zext i1 true to i32
  %t47 = add nsw i32 %t45, %t46
  %t48 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t47, i32 %t35, i32 %t23, i32 %t11)
  %t49 = zext i1 true to i32
  %t50 = mul nsw i32 %t49, 8
  %t51 = zext i1 true to i32
  %t52 = mul nsw i32 %t51, 4
  %t53 = add nsw i32 %t50, %t52
  %t54 = sext i32 1 to i64
  %t55 = icmp eq i64 1, %t54
  %t56 = zext i1 %t55 to i32
  %t57 = mul nsw i32 %t56, 2
  %t58 = add nsw i32 %t53, %t57
  %t59 = zext i1 true to i32
  %t60 = add nsw i32 %t58, %t59
  %t61 = zext i1 false to i32
  %t62 = mul nsw i32 %t61, 8
  %t63 = zext i1 true to i32
  %t64 = mul nsw i32 %t63, 4
  %t65 = add nsw i32 %t62, %t64
  %t66 = sext i32 1 to i64
  %t67 = icmp eq i64 1, %t66
  %t68 = zext i1 %t67 to i32
  %t69 = mul nsw i32 %t68, 2
  %t70 = add nsw i32 %t65, %t69
  %t71 = zext i1 true to i32
  %t72 = add nsw i32 %t70, %t71
  %t73 = zext i1 false to i32
  %t74 = mul nsw i32 %t73, 8
  %t75 = zext i1 true to i32
  %t76 = mul nsw i32 %t75, 4
  %t77 = add nsw i32 %t74, %t76
  %t78 = sext i32 1 to i64
  %t79 = icmp eq i64 1, %t78
  %t80 = zext i1 %t79 to i32
  %t81 = mul nsw i32 %t80, 2
  %t82 = add nsw i32 %t77, %t81
  %t83 = zext i1 true to i32
  %t84 = add nsw i32 %t82, %t83
  %t85 = zext i1 false to i32
  %t86 = mul nsw i32 %t85, 8
  %t87 = zext i1 true to i32
  %t88 = mul nsw i32 %t87, 4
  %t89 = add nsw i32 %t86, %t88
  %t90 = sext i32 1 to i64
  %t91 = icmp eq i64 1, %t90
  %t92 = zext i1 %t91 to i32
  %t93 = mul nsw i32 %t92, 2
  %t94 = add nsw i32 %t89, %t93
  %t95 = zext i1 true to i32
  %t96 = add nsw i32 %t94, %t95
  %t97 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t96, i32 %t84, i32 %t72, i32 %t60)
  %t98 = zext i1 true to i32
  %t99 = mul nsw i32 %t98, 8
  %t100 = zext i1 true to i32
  %t101 = mul nsw i32 %t100, 4
  %t102 = add nsw i32 %t99, %t101
  %t103 = sext i32 1 to i64
  %t104 = icmp eq i64 1, %t103
  %t105 = zext i1 %t104 to i32
  %t106 = mul nsw i32 %t105, 2
  %t107 = add nsw i32 %t102, %t106
  %t108 = zext i1 true to i32
  %t109 = add nsw i32 %t107, %t108
  %t110 = zext i1 false to i32
  %t111 = mul nsw i32 %t110, 8
  %t112 = zext i1 true to i32
  %t113 = mul nsw i32 %t112, 4
  %t114 = add nsw i32 %t111, %t113
  %t115 = sext i32 1 to i64
  %t116 = icmp eq i64 1, %t115
  %t117 = zext i1 %t116 to i32
  %t118 = mul nsw i32 %t117, 2
  %t119 = add nsw i32 %t114, %t118
  %t120 = zext i1 true to i32
  %t121 = add nsw i32 %t119, %t120
  %t122 = zext i1 false to i32
  %t123 = mul nsw i32 %t122, 8
  %t124 = zext i1 true to i32
  %t125 = mul nsw i32 %t124, 4
  %t126 = add nsw i32 %t123, %t125
  %t127 = sext i32 1 to i64
  %t128 = icmp eq i64 1, %t127
  %t129 = zext i1 %t128 to i32
  %t130 = mul nsw i32 %t129, 2
  %t131 = add nsw i32 %t126, %t130
  %t132 = zext i1 true to i32
  %t133 = add nsw i32 %t131, %t132
  %t134 = zext i1 false to i32
  %t135 = mul nsw i32 %t134, 8
  %t136 = zext i1 true to i32
  %t137 = mul nsw i32 %t136, 4
  %t138 = add nsw i32 %t135, %t137
  %t139 = sext i32 1 to i64
  %t140 = icmp eq i64 1, %t139
  %t141 = zext i1 %t140 to i32
  %t142 = mul nsw i32 %t141, 2
  %t143 = add nsw i32 %t138, %t142
  %t144 = zext i1 true to i32
  %t145 = add nsw i32 %t143, %t144
  %t146 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t145, i32 %t133, i32 %t121, i32 %t109)
  %t147 = zext i1 true to i32
  %t148 = mul nsw i32 %t147, 8
  %t149 = zext i1 true to i32
  %t150 = mul nsw i32 %t149, 4
  %t151 = add nsw i32 %t148, %t150
  %t152 = sext i32 1 to i64
  %t153 = icmp eq i64 1, %t152
  %t154 = zext i1 %t153 to i32
  %t155 = mul nsw i32 %t154, 2
  %t156 = add nsw i32 %t151, %t155
  %t157 = zext i1 true to i32
  %t158 = add nsw i32 %t156, %t157
  %t159 = zext i1 false to i32
  %t160 = mul nsw i32 %t159, 8
  %t161 = zext i1 true to i32
  %t162 = mul nsw i32 %t161, 4
  %t163 = add nsw i32 %t160, %t162
  %t164 = sext i32 1 to i64
  %t165 = icmp eq i64 1, %t164
  %t166 = zext i1 %t165 to i32
  %t167 = mul nsw i32 %t166, 2
  %t168 = add nsw i32 %t163, %t167
  %t169 = zext i1 true to i32
  %t170 = add nsw i32 %t168, %t169
  %t171 = zext i1 false to i32
  %t172 = mul nsw i32 %t171, 8
  %t173 = zext i1 true to i32
  %t174 = mul nsw i32 %t173, 4
  %t175 = add nsw i32 %t172, %t174
  %t176 = sext i32 1 to i64
  %t177 = icmp eq i64 1, %t176
  %t178 = zext i1 %t177 to i32
  %t179 = mul nsw i32 %t178, 2
  %t180 = add nsw i32 %t175, %t179
  %t181 = zext i1 true to i32
  %t182 = add nsw i32 %t180, %t181
  %t183 = zext i1 false to i32
  %t184 = mul nsw i32 %t183, 8
  %t185 = zext i1 true to i32
  %t186 = mul nsw i32 %t185, 4
  %t187 = add nsw i32 %t184, %t186
  %t188 = sext i32 1 to i64
  %t189 = icmp eq i64 1, %t188
  %t190 = zext i1 %t189 to i32
  %t191 = mul nsw i32 %t190, 2
  %t192 = add nsw i32 %t187, %t191
  %t193 = zext i1 true to i32
  %t194 = add nsw i32 %t192, %t193
  %t195 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t194, i32 %t182, i32 %t170, i32 %t158)
  %t196 = zext i1 true to i32
  %t197 = mul nsw i32 %t196, 8
  %t198 = zext i1 true to i32
  %t199 = mul nsw i32 %t198, 4
  %t200 = add nsw i32 %t197, %t199
  %t201 = sext i32 1 to i64
  %t202 = icmp eq i64 1, %t201
  %t203 = zext i1 %t202 to i32
  %t204 = mul nsw i32 %t203, 2
  %t205 = add nsw i32 %t200, %t204
  %t206 = zext i1 true to i32
  %t207 = add nsw i32 %t205, %t206
  %t208 = zext i1 false to i32
  %t209 = mul nsw i32 %t208, 8
  %t210 = zext i1 true to i32
  %t211 = mul nsw i32 %t210, 4
  %t212 = add nsw i32 %t209, %t211
  %t213 = sext i32 1 to i64
  %t214 = icmp eq i64 1, %t213
  %t215 = zext i1 %t214 to i32
  %t216 = mul nsw i32 %t215, 2
  %t217 = add nsw i32 %t212, %t216
  %t218 = zext i1 true to i32
  %t219 = add nsw i32 %t217, %t218
  %t220 = zext i1 false to i32
  %t221 = mul nsw i32 %t220, 8
  %t222 = zext i1 true to i32
  %t223 = mul nsw i32 %t222, 4
  %t224 = add nsw i32 %t221, %t223
  %t225 = sext i32 1 to i64
  %t226 = icmp eq i64 1, %t225
  %t227 = zext i1 %t226 to i32
  %t228 = mul nsw i32 %t227, 2
  %t229 = add nsw i32 %t224, %t228
  %t230 = zext i1 true to i32
  %t231 = add nsw i32 %t229, %t230
  %t232 = zext i1 false to i32
  %t233 = mul nsw i32 %t232, 8
  %t234 = zext i1 true to i32
  %t235 = mul nsw i32 %t234, 4
  %t236 = add nsw i32 %t233, %t235
  %t237 = sext i32 1 to i64
  %t238 = icmp eq i64 1, %t237
  %t239 = zext i1 %t238 to i32
  %t240 = mul nsw i32 %t239, 2
  %t241 = add nsw i32 %t236, %t240
  %t242 = zext i1 true to i32
  %t243 = add nsw i32 %t241, %t242
  %t244 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t243, i32 %t231, i32 %t219, i32 %t207)
  %t245 = zext i1 true to i32
  %t246 = mul nsw i32 %t245, 8
  %t247 = zext i1 true to i32
  %t248 = mul nsw i32 %t247, 4
  %t249 = add nsw i32 %t246, %t248
  %t250 = sext i32 1 to i64
  %t251 = icmp eq i64 1, %t250
  %t252 = zext i1 %t251 to i32
  %t253 = mul nsw i32 %t252, 2
  %t254 = add nsw i32 %t249, %t253
  %t255 = zext i1 true to i32
  %t256 = add nsw i32 %t254, %t255
  %t257 = zext i1 false to i32
  %t258 = mul nsw i32 %t257, 8
  %t259 = zext i1 true to i32
  %t260 = mul nsw i32 %t259, 4
  %t261 = add nsw i32 %t258, %t260
  %t262 = sext i32 1 to i64
  %t263 = icmp eq i64 1, %t262
  %t264 = zext i1 %t263 to i32
  %t265 = mul nsw i32 %t264, 2
  %t266 = add nsw i32 %t261, %t265
  %t267 = zext i1 true to i32
  %t268 = add nsw i32 %t266, %t267
  %t269 = zext i1 false to i32
  %t270 = mul nsw i32 %t269, 8
  %t271 = zext i1 true to i32
  %t272 = mul nsw i32 %t271, 4
  %t273 = add nsw i32 %t270, %t272
  %t274 = sext i32 1 to i64
  %t275 = icmp eq i64 1, %t274
  %t276 = zext i1 %t275 to i32
  %t277 = mul nsw i32 %t276, 2
  %t278 = add nsw i32 %t273, %t277
  %t279 = zext i1 true to i32
  %t280 = add nsw i32 %t278, %t279
  %t281 = zext i1 false to i32
  %t282 = mul nsw i32 %t281, 8
  %t283 = zext i1 true to i32
  %t284 = mul nsw i32 %t283, 4
  %t285 = add nsw i32 %t282, %t284
  %t286 = sext i32 1 to i64
  %t287 = icmp eq i64 1, %t286
  %t288 = zext i1 %t287 to i32
  %t289 = mul nsw i32 %t288, 2
  %t290 = add nsw i32 %t285, %t289
  %t291 = zext i1 true to i32
  %t292 = add nsw i32 %t290, %t291
  %t293 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t292, i32 %t280, i32 %t268, i32 %t256)
  %t294 = zext i1 true to i32
  %t295 = mul nsw i32 %t294, 8
  %t296 = zext i1 true to i32
  %t297 = mul nsw i32 %t296, 4
  %t298 = add nsw i32 %t295, %t297
  %t299 = sext i32 1 to i64
  %t300 = icmp eq i64 1, %t299
  %t301 = zext i1 %t300 to i32
  %t302 = mul nsw i32 %t301, 2
  %t303 = add nsw i32 %t298, %t302
  %t304 = zext i1 true to i32
  %t305 = add nsw i32 %t303, %t304
  %t306 = zext i1 false to i32
  %t307 = mul nsw i32 %t306, 8
  %t308 = zext i1 true to i32
  %t309 = mul nsw i32 %t308, 4
  %t310 = add nsw i32 %t307, %t309
  %t311 = sext i32 1 to i64
  %t312 = icmp eq i64 1, %t311
  %t313 = zext i1 %t312 to i32
  %t314 = mul nsw i32 %t313, 2
  %t315 = add nsw i32 %t310, %t314
  %t316 = zext i1 true to i32
  %t317 = add nsw i32 %t315, %t316
  %t318 = zext i1 false to i32
  %t319 = mul nsw i32 %t318, 8
  %t320 = zext i1 true to i32
  %t321 = mul nsw i32 %t320, 4
  %t322 = add nsw i32 %t319, %t321
  %t323 = sext i32 1 to i64
  %t324 = icmp eq i64 1, %t323
  %t325 = zext i1 %t324 to i32
  %t326 = mul nsw i32 %t325, 2
  %t327 = add nsw i32 %t322, %t326
  %t328 = zext i1 true to i32
  %t329 = add nsw i32 %t327, %t328
  %t330 = zext i1 false to i32
  %t331 = mul nsw i32 %t330, 8
  %t332 = zext i1 true to i32
  %t333 = mul nsw i32 %t332, 4
  %t334 = add nsw i32 %t331, %t333
  %t335 = sext i32 1 to i64
  %t336 = icmp eq i64 1, %t335
  %t337 = zext i1 %t336 to i32
  %t338 = mul nsw i32 %t337, 2
  %t339 = add nsw i32 %t334, %t338
  %t340 = zext i1 true to i32
  %t341 = add nsw i32 %t339, %t340
  %t342 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t341, i32 %t329, i32 %t317, i32 %t305)
  %t343 = zext i1 true to i32
  %t344 = mul nsw i32 %t343, 8
  %t345 = zext i1 true to i32
  %t346 = mul nsw i32 %t345, 4
  %t347 = add nsw i32 %t344, %t346
  %t348 = sext i32 1 to i64
  %t349 = icmp eq i64 1, %t348
  %t350 = zext i1 %t349 to i32
  %t351 = mul nsw i32 %t350, 2
  %t352 = add nsw i32 %t347, %t351
  %t353 = zext i1 true to i32
  %t354 = add nsw i32 %t352, %t353
  %t355 = zext i1 false to i32
  %t356 = mul nsw i32 %t355, 8
  %t357 = zext i1 true to i32
  %t358 = mul nsw i32 %t357, 4
  %t359 = add nsw i32 %t356, %t358
  %t360 = sext i32 1 to i64
  %t361 = icmp eq i64 1, %t360
  %t362 = zext i1 %t361 to i32
  %t363 = mul nsw i32 %t362, 2
  %t364 = add nsw i32 %t359, %t363
  %t365 = zext i1 true to i32
  %t366 = add nsw i32 %t364, %t365
  %t367 = zext i1 false to i32
  %t368 = mul nsw i32 %t367, 8
  %t369 = zext i1 true to i32
  %t370 = mul nsw i32 %t369, 4
  %t371 = add nsw i32 %t368, %t370
  %t372 = sext i32 1 to i64
  %t373 = icmp eq i64 1, %t372
  %t374 = zext i1 %t373 to i32
  %t375 = mul nsw i32 %t374, 2
  %t376 = add nsw i32 %t371, %t375
  %t377 = zext i1 true to i32
  %t378 = add nsw i32 %t376, %t377
  %t379 = zext i1 false to i32
  %t380 = mul nsw i32 %t379, 8
  %t381 = zext i1 true to i32
  %t382 = mul nsw i32 %t381, 4
  %t383 = add nsw i32 %t380, %t382
  %t384 = sext i32 1 to i64
  %t385 = icmp eq i64 1, %t384
  %t386 = zext i1 %t385 to i32
  %t387 = mul nsw i32 %t386, 2
  %t388 = add nsw i32 %t383, %t387
  %t389 = zext i1 true to i32
  %t390 = add nsw i32 %t388, %t389
  %t391 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t390, i32 %t378, i32 %t366, i32 %t354)
  %t392 = zext i1 true to i32
  %t393 = mul nsw i32 %t392, 8
  %t394 = zext i1 true to i32
  %t395 = mul nsw i32 %t394, 4
  %t396 = add nsw i32 %t393, %t395
  %t397 = sext i32 1 to i64
  %t398 = icmp eq i64 1, %t397
  %t399 = zext i1 %t398 to i32
  %t400 = mul nsw i32 %t399, 2
  %t401 = add nsw i32 %t396, %t400
  %t402 = zext i1 true to i32
  %t403 = add nsw i32 %t401, %t402
  %t404 = zext i1 false to i32
  %t405 = mul nsw i32 %t404, 8
  %t406 = zext i1 true to i32
  %t407 = mul nsw i32 %t406, 4
  %t408 = add nsw i32 %t405, %t407
  %t409 = sext i32 1 to i64
  %t410 = icmp eq i64 1, %t409
  %t411 = zext i1 %t410 to i32
  %t412 = mul nsw i32 %t411, 2
  %t413 = add nsw i32 %t408, %t412
  %t414 = zext i1 true to i32
  %t415 = add nsw i32 %t413, %t414
  %t416 = zext i1 false to i32
  %t417 = mul nsw i32 %t416, 8
  %t418 = zext i1 true to i32
  %t419 = mul nsw i32 %t418, 4
  %t420 = add nsw i32 %t417, %t419
  %t421 = sext i32 1 to i64
  %t422 = icmp eq i64 1, %t421
  %t423 = zext i1 %t422 to i32
  %t424 = mul nsw i32 %t423, 2
  %t425 = add nsw i32 %t420, %t424
  %t426 = zext i1 true to i32
  %t427 = add nsw i32 %t425, %t426
  %t428 = zext i1 false to i32
  %t429 = mul nsw i32 %t428, 8
  %t430 = zext i1 true to i32
  %t431 = mul nsw i32 %t430, 4
  %t432 = add nsw i32 %t429, %t431
  %t433 = sext i32 1 to i64
  %t434 = icmp eq i64 1, %t433
  %t435 = zext i1 %t434 to i32
  %t436 = mul nsw i32 %t435, 2
  %t437 = add nsw i32 %t432, %t436
  %t438 = zext i1 true to i32
  %t439 = add nsw i32 %t437, %t438
  %t440 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t439, i32 %t427, i32 %t415, i32 %t403)
  %t441 = zext i1 true to i32
  %t442 = mul nsw i32 %t441, 8
  %t443 = zext i1 true to i32
  %t444 = mul nsw i32 %t443, 4
  %t445 = add nsw i32 %t442, %t444
  %t446 = sext i32 1 to i64
  %t447 = icmp eq i64 1, %t446
  %t448 = zext i1 %t447 to i32
  %t449 = mul nsw i32 %t448, 2
  %t450 = add nsw i32 %t445, %t449
  %t451 = zext i1 true to i32
  %t452 = add nsw i32 %t450, %t451
  %t453 = zext i1 false to i32
  %t454 = mul nsw i32 %t453, 8
  %t455 = zext i1 true to i32
  %t456 = mul nsw i32 %t455, 4
  %t457 = add nsw i32 %t454, %t456
  %t458 = sext i32 1 to i64
  %t459 = icmp eq i64 1, %t458
  %t460 = zext i1 %t459 to i32
  %t461 = mul nsw i32 %t460, 2
  %t462 = add nsw i32 %t457, %t461
  %t463 = zext i1 true to i32
  %t464 = add nsw i32 %t462, %t463
  %t465 = zext i1 false to i32
  %t466 = mul nsw i32 %t465, 8
  %t467 = zext i1 true to i32
  %t468 = mul nsw i32 %t467, 4
  %t469 = add nsw i32 %t466, %t468
  %t470 = sext i32 1 to i64
  %t471 = icmp eq i64 1, %t470
  %t472 = zext i1 %t471 to i32
  %t473 = mul nsw i32 %t472, 2
  %t474 = add nsw i32 %t469, %t473
  %t475 = zext i1 true to i32
  %t476 = add nsw i32 %t474, %t475
  %t477 = zext i1 false to i32
  %t478 = mul nsw i32 %t477, 8
  %t479 = zext i1 true to i32
  %t480 = mul nsw i32 %t479, 4
  %t481 = add nsw i32 %t478, %t480
  %t482 = sext i32 1 to i64
  %t483 = icmp eq i64 1, %t482
  %t484 = zext i1 %t483 to i32
  %t485 = mul nsw i32 %t484, 2
  %t486 = add nsw i32 %t481, %t485
  %t487 = zext i1 true to i32
  %t488 = add nsw i32 %t486, %t487
  %t489 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t488, i32 %t476, i32 %t464, i32 %t452)
  %t490 = zext i1 true to i32
  %t491 = mul nsw i32 %t490, 8
  %t492 = zext i1 true to i32
  %t493 = mul nsw i32 %t492, 4
  %t494 = add nsw i32 %t491, %t493
  %t495 = sext i32 1 to i64
  %t496 = icmp eq i64 1, %t495
  %t497 = zext i1 %t496 to i32
  %t498 = mul nsw i32 %t497, 2
  %t499 = add nsw i32 %t494, %t498
  %t500 = zext i1 true to i32
  %t501 = add nsw i32 %t499, %t500
  %t502 = zext i1 false to i32
  %t503 = mul nsw i32 %t502, 8
  %t504 = zext i1 true to i32
  %t505 = mul nsw i32 %t504, 4
  %t506 = add nsw i32 %t503, %t505
  %t507 = sext i32 1 to i64
  %t508 = icmp eq i64 1, %t507
  %t509 = zext i1 %t508 to i32
  %t510 = mul nsw i32 %t509, 2
  %t511 = add nsw i32 %t506, %t510
  %t512 = zext i1 true to i32
  %t513 = add nsw i32 %t511, %t512
  %t514 = zext i1 false to i32
  %t515 = mul nsw i32 %t514, 8
  %t516 = zext i1 true to i32
  %t517 = mul nsw i32 %t516, 4
  %t518 = add nsw i32 %t515, %t517
  %t519 = sext i32 1 to i64
  %t520 = icmp eq i64 1, %t519
  %t521 = zext i1 %t520 to i32
  %t522 = mul nsw i32 %t521, 2
  %t523 = add nsw i32 %t518, %t522
  %t524 = zext i1 true to i32
  %t525 = add nsw i32 %t523, %t524
  %t526 = zext i1 false to i32
  %t527 = mul nsw i32 %t526, 8
  %t528 = zext i1 true to i32
  %t529 = mul nsw i32 %t528, 4
  %t530 = add nsw i32 %t527, %t529
  %t531 = sext i32 1 to i64
  %t532 = icmp eq i64 1, %t531
  %t533 = zext i1 %t532 to i32
  %t534 = mul nsw i32 %t533, 2
  %t535 = add nsw i32 %t530, %t534
  %t536 = zext i1 true to i32
  %t537 = add nsw i32 %t535, %t536
  %t538 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t537, i32 %t525, i32 %t513, i32 %t501)
  %t539 = zext i1 true to i32
  %t540 = mul nsw i32 %t539, 8
  %t541 = zext i1 true to i32
  %t542 = mul nsw i32 %t541, 4
  %t543 = add nsw i32 %t540, %t542
  %t544 = sext i32 1 to i64
  %t545 = icmp eq i64 1, %t544
  %t546 = zext i1 %t545 to i32
  %t547 = mul nsw i32 %t546, 2
  %t548 = add nsw i32 %t543, %t547
  %t549 = zext i1 true to i32
  %t550 = add nsw i32 %t548, %t549
  %t551 = zext i1 false to i32
  %t552 = mul nsw i32 %t551, 8
  %t553 = zext i1 true to i32
  %t554 = mul nsw i32 %t553, 4
  %t555 = add nsw i32 %t552, %t554
  %t556 = sext i32 1 to i64
  %t557 = icmp eq i64 1, %t556
  %t558 = zext i1 %t557 to i32
  %t559 = mul nsw i32 %t558, 2
  %t560 = add nsw i32 %t555, %t559
  %t561 = zext i1 true to i32
  %t562 = add nsw i32 %t560, %t561
  %t563 = zext i1 false to i32
  %t564 = mul nsw i32 %t563, 8
  %t565 = zext i1 true to i32
  %t566 = mul nsw i32 %t565, 4
  %t567 = add nsw i32 %t564, %t566
  %t568 = sext i32 1 to i64
  %t569 = icmp eq i64 1, %t568
  %t570 = zext i1 %t569 to i32
  %t571 = mul nsw i32 %t570, 2
  %t572 = add nsw i32 %t567, %t571
  %t573 = zext i1 true to i32
  %t574 = add nsw i32 %t572, %t573
  %t575 = zext i1 false to i32
  %t576 = mul nsw i32 %t575, 8
  %t577 = zext i1 true to i32
  %t578 = mul nsw i32 %t577, 4
  %t579 = add nsw i32 %t576, %t578
  %t580 = sext i32 1 to i64
  %t581 = icmp eq i64 1, %t580
  %t582 = zext i1 %t581 to i32
  %t583 = mul nsw i32 %t582, 2
  %t584 = add nsw i32 %t579, %t583
  %t585 = zext i1 true to i32
  %t586 = add nsw i32 %t584, %t585
  %t587 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t586, i32 %t574, i32 %t562, i32 %t550)
  %t588 = zext i1 true to i32
  %t589 = mul nsw i32 %t588, 8
  %t590 = zext i1 true to i32
  %t591 = mul nsw i32 %t590, 4
  %t592 = add nsw i32 %t589, %t591
  %t593 = sext i32 1 to i64
  %t594 = icmp eq i64 1, %t593
  %t595 = zext i1 %t594 to i32
  %t596 = mul nsw i32 %t595, 2
  %t597 = add nsw i32 %t592, %t596
  %t598 = zext i1 true to i32
  %t599 = add nsw i32 %t597, %t598
  %t600 = zext i1 false to i32
  %t601 = mul nsw i32 %t600, 8
  %t602 = zext i1 true to i32
  %t603 = mul nsw i32 %t602, 4
  %t604 = add nsw i32 %t601, %t603
  %t605 = sext i32 1 to i64
  %t606 = icmp eq i64 1, %t605
  %t607 = zext i1 %t606 to i32
  %t608 = mul nsw i32 %t607, 2
  %t609 = add nsw i32 %t604, %t608
  %t610 = zext i1 true to i32
  %t611 = add nsw i32 %t609, %t610
  %t612 = zext i1 false to i32
  %t613 = mul nsw i32 %t612, 8
  %t614 = zext i1 true to i32
  %t615 = mul nsw i32 %t614, 4
  %t616 = add nsw i32 %t613, %t615
  %t617 = sext i32 1 to i64
  %t618 = icmp eq i64 1, %t617
  %t619 = zext i1 %t618 to i32
  %t620 = mul nsw i32 %t619, 2
  %t621 = add nsw i32 %t616, %t620
  %t622 = zext i1 true to i32
  %t623 = add nsw i32 %t621, %t622
  %t624 = zext i1 false to i32
  %t625 = mul nsw i32 %t624, 8
  %t626 = zext i1 true to i32
  %t627 = mul nsw i32 %t626, 4
  %t628 = add nsw i32 %t625, %t627
  %t629 = sext i32 1 to i64
  %t630 = icmp eq i64 1, %t629
  %t631 = zext i1 %t630 to i32
  %t632 = mul nsw i32 %t631, 2
  %t633 = add nsw i32 %t628, %t632
  %t634 = zext i1 true to i32
  %t635 = add nsw i32 %t633, %t634
  %t636 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t635, i32 %t623, i32 %t611, i32 %t599)
  %t637 = zext i1 true to i32
  %t638 = mul nsw i32 %t637, 8
  %t639 = zext i1 false to i32
  %t640 = mul nsw i32 %t639, 4
  %t641 = add nsw i32 %t638, %t640
  %t642 = sext i32 1 to i64
  %t643 = icmp eq i64 1, %t642
  %t644 = zext i1 %t643 to i32
  %t645 = mul nsw i32 %t644, 2
  %t646 = add nsw i32 %t641, %t645
  %t647 = zext i1 true to i32
  %t648 = add nsw i32 %t646, %t647
  %t649 = zext i1 false to i32
  %t650 = mul nsw i32 %t649, 8
  %t651 = zext i1 false to i32
  %t652 = mul nsw i32 %t651, 4
  %t653 = add nsw i32 %t650, %t652
  %t654 = sext i32 1 to i64
  %t655 = icmp eq i64 1, %t654
  %t656 = zext i1 %t655 to i32
  %t657 = mul nsw i32 %t656, 2
  %t658 = add nsw i32 %t653, %t657
  %t659 = zext i1 true to i32
  %t660 = add nsw i32 %t658, %t659
  %t661 = zext i1 false to i32
  %t662 = mul nsw i32 %t661, 8
  %t663 = zext i1 false to i32
  %t664 = mul nsw i32 %t663, 4
  %t665 = add nsw i32 %t662, %t664
  %t666 = sext i32 1 to i64
  %t667 = icmp eq i64 1, %t666
  %t668 = zext i1 %t667 to i32
  %t669 = mul nsw i32 %t668, 2
  %t670 = add nsw i32 %t665, %t669
  %t671 = zext i1 true to i32
  %t672 = add nsw i32 %t670, %t671
  %t673 = zext i1 false to i32
  %t674 = mul nsw i32 %t673, 8
  %t675 = zext i1 false to i32
  %t676 = mul nsw i32 %t675, 4
  %t677 = add nsw i32 %t674, %t676
  %t678 = sext i32 1 to i64
  %t679 = icmp eq i64 1, %t678
  %t680 = zext i1 %t679 to i32
  %t681 = mul nsw i32 %t680, 2
  %t682 = add nsw i32 %t677, %t681
  %t683 = zext i1 true to i32
  %t684 = add nsw i32 %t682, %t683
  %t685 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t684, i32 %t672, i32 %t660, i32 %t648)
  %t686 = zext i1 true to i32
  %t687 = mul nsw i32 %t686, 8
  %t688 = zext i1 false to i32
  %t689 = mul nsw i32 %t688, 4
  %t690 = add nsw i32 %t687, %t689
  %t691 = sext i32 1 to i64
  %t692 = icmp eq i64 1, %t691
  %t693 = zext i1 %t692 to i32
  %t694 = mul nsw i32 %t693, 2
  %t695 = add nsw i32 %t690, %t694
  %t696 = zext i1 true to i32
  %t697 = add nsw i32 %t695, %t696
  %t698 = zext i1 false to i32
  %t699 = mul nsw i32 %t698, 8
  %t700 = zext i1 false to i32
  %t701 = mul nsw i32 %t700, 4
  %t702 = add nsw i32 %t699, %t701
  %t703 = sext i32 1 to i64
  %t704 = icmp eq i64 1, %t703
  %t705 = zext i1 %t704 to i32
  %t706 = mul nsw i32 %t705, 2
  %t707 = add nsw i32 %t702, %t706
  %t708 = zext i1 true to i32
  %t709 = add nsw i32 %t707, %t708
  %t710 = zext i1 false to i32
  %t711 = mul nsw i32 %t710, 8
  %t712 = zext i1 false to i32
  %t713 = mul nsw i32 %t712, 4
  %t714 = add nsw i32 %t711, %t713
  %t715 = sext i32 1 to i64
  %t716 = icmp eq i64 1, %t715
  %t717 = zext i1 %t716 to i32
  %t718 = mul nsw i32 %t717, 2
  %t719 = add nsw i32 %t714, %t718
  %t720 = zext i1 true to i32
  %t721 = add nsw i32 %t719, %t720
  %t722 = zext i1 false to i32
  %t723 = mul nsw i32 %t722, 8
  %t724 = zext i1 false to i32
  %t725 = mul nsw i32 %t724, 4
  %t726 = add nsw i32 %t723, %t725
  %t727 = sext i32 1 to i64
  %t728 = icmp eq i64 1, %t727
  %t729 = zext i1 %t728 to i32
  %t730 = mul nsw i32 %t729, 2
  %t731 = add nsw i32 %t726, %t730
  %t732 = zext i1 true to i32
  %t733 = add nsw i32 %t731, %t732
  %t734 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t733, i32 %t721, i32 %t709, i32 %t697)
  %t735 = zext i1 false to i32
  %t736 = mul nsw i32 %t735, 8
  %t737 = zext i1 false to i32
  %t738 = mul nsw i32 %t737, 4
  %t739 = add nsw i32 %t736, %t738
  %t740 = sext i32 1 to i64
  %t741 = icmp eq i64 8, %t740
  %t742 = zext i1 %t741 to i32
  %t743 = mul nsw i32 %t742, 2
  %t744 = add nsw i32 %t739, %t743
  %t745 = zext i1 false to i32
  %t746 = add nsw i32 %t744, %t745
  %t747 = zext i1 false to i32
  %t748 = mul nsw i32 %t747, 8
  %t749 = zext i1 false to i32
  %t750 = mul nsw i32 %t749, 4
  %t751 = add nsw i32 %t748, %t750
  %t752 = sext i32 1 to i64
  %t753 = icmp eq i64 8, %t752
  %t754 = zext i1 %t753 to i32
  %t755 = mul nsw i32 %t754, 2
  %t756 = add nsw i32 %t751, %t755
  %t757 = zext i1 false to i32
  %t758 = add nsw i32 %t756, %t757
  %t759 = zext i1 false to i32
  %t760 = mul nsw i32 %t759, 8
  %t761 = zext i1 false to i32
  %t762 = mul nsw i32 %t761, 4
  %t763 = add nsw i32 %t760, %t762
  %t764 = sext i32 1 to i64
  %t765 = icmp eq i64 8, %t764
  %t766 = zext i1 %t765 to i32
  %t767 = mul nsw i32 %t766, 2
  %t768 = add nsw i32 %t763, %t767
  %t769 = zext i1 false to i32
  %t770 = add nsw i32 %t768, %t769
  %t771 = zext i1 false to i32
  %t772 = mul nsw i32 %t771, 8
  %t773 = zext i1 false to i32
  %t774 = mul nsw i32 %t773, 4
  %t775 = add nsw i32 %t772, %t774
  %t776 = sext i32 1 to i64
  %t777 = icmp eq i64 8, %t776
  %t778 = zext i1 %t777 to i32
  %t779 = mul nsw i32 %t778, 2
  %t780 = add nsw i32 %t775, %t779
  %t781 = zext i1 false to i32
  %t782 = add nsw i32 %t780, %t781
  %t783 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t782, i32 %t770, i32 %t758, i32 %t746)
  %t784 = zext i1 true to i32
  %t785 = mul nsw i32 %t784, 8
  %t786 = zext i1 true to i32
  %t787 = mul nsw i32 %t786, 4
  %t788 = add nsw i32 %t785, %t787
  %t789 = sext i32 1 to i64
  %t790 = icmp eq i64 1, %t789
  %t791 = zext i1 %t790 to i32
  %t792 = mul nsw i32 %t791, 2
  %t793 = add nsw i32 %t788, %t792
  %t794 = zext i1 true to i32
  %t795 = add nsw i32 %t793, %t794
  %t796 = zext i1 false to i32
  %t797 = mul nsw i32 %t796, 8
  %t798 = zext i1 true to i32
  %t799 = mul nsw i32 %t798, 4
  %t800 = add nsw i32 %t797, %t799
  %t801 = sext i32 1 to i64
  %t802 = icmp eq i64 1, %t801
  %t803 = zext i1 %t802 to i32
  %t804 = mul nsw i32 %t803, 2
  %t805 = add nsw i32 %t800, %t804
  %t806 = zext i1 true to i32
  %t807 = add nsw i32 %t805, %t806
  %t808 = zext i1 false to i32
  %t809 = mul nsw i32 %t808, 8
  %t810 = zext i1 true to i32
  %t811 = mul nsw i32 %t810, 4
  %t812 = add nsw i32 %t809, %t811
  %t813 = sext i32 1 to i64
  %t814 = icmp eq i64 1, %t813
  %t815 = zext i1 %t814 to i32
  %t816 = mul nsw i32 %t815, 2
  %t817 = add nsw i32 %t812, %t816
  %t818 = zext i1 true to i32
  %t819 = add nsw i32 %t817, %t818
  %t820 = zext i1 false to i32
  %t821 = mul nsw i32 %t820, 8
  %t822 = zext i1 true to i32
  %t823 = mul nsw i32 %t822, 4
  %t824 = add nsw i32 %t821, %t823
  %t825 = sext i32 1 to i64
  %t826 = icmp eq i64 1, %t825
  %t827 = zext i1 %t826 to i32
  %t828 = mul nsw i32 %t827, 2
  %t829 = add nsw i32 %t824, %t828
  %t830 = zext i1 true to i32
  %t831 = add nsw i32 %t829, %t830
  %t832 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t831, i32 %t819, i32 %t807, i32 %t795)
  %t833 = zext i1 true to i32
  %t834 = mul nsw i32 %t833, 8
  %t835 = zext i1 true to i32
  %t836 = mul nsw i32 %t835, 4
  %t837 = add nsw i32 %t834, %t836
  %t838 = sext i32 1 to i64
  %t839 = icmp eq i64 1, %t838
  %t840 = zext i1 %t839 to i32
  %t841 = mul nsw i32 %t840, 2
  %t842 = add nsw i32 %t837, %t841
  %t843 = zext i1 true to i32
  %t844 = add nsw i32 %t842, %t843
  %t845 = zext i1 false to i32
  %t846 = mul nsw i32 %t845, 8
  %t847 = zext i1 true to i32
  %t848 = mul nsw i32 %t847, 4
  %t849 = add nsw i32 %t846, %t848
  %t850 = sext i32 1 to i64
  %t851 = icmp eq i64 1, %t850
  %t852 = zext i1 %t851 to i32
  %t853 = mul nsw i32 %t852, 2
  %t854 = add nsw i32 %t849, %t853
  %t855 = zext i1 true to i32
  %t856 = add nsw i32 %t854, %t855
  %t857 = zext i1 false to i32
  %t858 = mul nsw i32 %t857, 8
  %t859 = zext i1 true to i32
  %t860 = mul nsw i32 %t859, 4
  %t861 = add nsw i32 %t858, %t860
  %t862 = sext i32 1 to i64
  %t863 = icmp eq i64 1, %t862
  %t864 = zext i1 %t863 to i32
  %t865 = mul nsw i32 %t864, 2
  %t866 = add nsw i32 %t861, %t865
  %t867 = zext i1 true to i32
  %t868 = add nsw i32 %t866, %t867
  %t869 = zext i1 false to i32
  %t870 = mul nsw i32 %t869, 8
  %t871 = zext i1 true to i32
  %t872 = mul nsw i32 %t871, 4
  %t873 = add nsw i32 %t870, %t872
  %t874 = sext i32 1 to i64
  %t875 = icmp eq i64 1, %t874
  %t876 = zext i1 %t875 to i32
  %t877 = mul nsw i32 %t876, 2
  %t878 = add nsw i32 %t873, %t877
  %t879 = zext i1 true to i32
  %t880 = add nsw i32 %t878, %t879
  %t881 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t880, i32 %t868, i32 %t856, i32 %t844)
  %t882 = zext i1 true to i32
  %t883 = mul nsw i32 %t882, 8
  %t884 = zext i1 true to i32
  %t885 = mul nsw i32 %t884, 4
  %t886 = add nsw i32 %t883, %t885
  %t887 = sext i32 1 to i64
  %t888 = icmp eq i64 1, %t887
  %t889 = zext i1 %t888 to i32
  %t890 = mul nsw i32 %t889, 2
  %t891 = add nsw i32 %t886, %t890
  %t892 = zext i1 true to i32
  %t893 = add nsw i32 %t891, %t892
  %t894 = zext i1 false to i32
  %t895 = mul nsw i32 %t894, 8
  %t896 = zext i1 true to i32
  %t897 = mul nsw i32 %t896, 4
  %t898 = add nsw i32 %t895, %t897
  %t899 = sext i32 1 to i64
  %t900 = icmp eq i64 1, %t899
  %t901 = zext i1 %t900 to i32
  %t902 = mul nsw i32 %t901, 2
  %t903 = add nsw i32 %t898, %t902
  %t904 = zext i1 true to i32
  %t905 = add nsw i32 %t903, %t904
  %t906 = zext i1 false to i32
  %t907 = mul nsw i32 %t906, 8
  %t908 = zext i1 true to i32
  %t909 = mul nsw i32 %t908, 4
  %t910 = add nsw i32 %t907, %t909
  %t911 = sext i32 1 to i64
  %t912 = icmp eq i64 1, %t911
  %t913 = zext i1 %t912 to i32
  %t914 = mul nsw i32 %t913, 2
  %t915 = add nsw i32 %t910, %t914
  %t916 = zext i1 true to i32
  %t917 = add nsw i32 %t915, %t916
  %t918 = zext i1 false to i32
  %t919 = mul nsw i32 %t918, 8
  %t920 = zext i1 true to i32
  %t921 = mul nsw i32 %t920, 4
  %t922 = add nsw i32 %t919, %t921
  %t923 = sext i32 1 to i64
  %t924 = icmp eq i64 1, %t923
  %t925 = zext i1 %t924 to i32
  %t926 = mul nsw i32 %t925, 2
  %t927 = add nsw i32 %t922, %t926
  %t928 = zext i1 true to i32
  %t929 = add nsw i32 %t927, %t928
  %t930 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t929, i32 %t917, i32 %t905, i32 %t893)
  %t931 = zext i1 true to i32
  %t932 = mul nsw i32 %t931, 8
  %t933 = zext i1 true to i32
  %t934 = mul nsw i32 %t933, 4
  %t935 = add nsw i32 %t932, %t934
  %t936 = sext i32 1 to i64
  %t937 = icmp eq i64 1, %t936
  %t938 = zext i1 %t937 to i32
  %t939 = mul nsw i32 %t938, 2
  %t940 = add nsw i32 %t935, %t939
  %t941 = zext i1 true to i32
  %t942 = add nsw i32 %t940, %t941
  %t943 = zext i1 false to i32
  %t944 = mul nsw i32 %t943, 8
  %t945 = zext i1 true to i32
  %t946 = mul nsw i32 %t945, 4
  %t947 = add nsw i32 %t944, %t946
  %t948 = sext i32 1 to i64
  %t949 = icmp eq i64 1, %t948
  %t950 = zext i1 %t949 to i32
  %t951 = mul nsw i32 %t950, 2
  %t952 = add nsw i32 %t947, %t951
  %t953 = zext i1 true to i32
  %t954 = add nsw i32 %t952, %t953
  %t955 = zext i1 false to i32
  %t956 = mul nsw i32 %t955, 8
  %t957 = zext i1 true to i32
  %t958 = mul nsw i32 %t957, 4
  %t959 = add nsw i32 %t956, %t958
  %t960 = sext i32 1 to i64
  %t961 = icmp eq i64 1, %t960
  %t962 = zext i1 %t961 to i32
  %t963 = mul nsw i32 %t962, 2
  %t964 = add nsw i32 %t959, %t963
  %t965 = zext i1 true to i32
  %t966 = add nsw i32 %t964, %t965
  %t967 = zext i1 false to i32
  %t968 = mul nsw i32 %t967, 8
  %t969 = zext i1 true to i32
  %t970 = mul nsw i32 %t969, 4
  %t971 = add nsw i32 %t968, %t970
  %t972 = sext i32 1 to i64
  %t973 = icmp eq i64 1, %t972
  %t974 = zext i1 %t973 to i32
  %t975 = mul nsw i32 %t974, 2
  %t976 = add nsw i32 %t971, %t975
  %t977 = zext i1 true to i32
  %t978 = add nsw i32 %t976, %t977
  %t979 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t978, i32 %t966, i32 %t954, i32 %t942)
  %t980 = zext i1 true to i32
  %t981 = mul nsw i32 %t980, 8
  %t982 = zext i1 true to i32
  %t983 = mul nsw i32 %t982, 4
  %t984 = add nsw i32 %t981, %t983
  %t985 = sext i32 1 to i64
  %t986 = icmp eq i64 1, %t985
  %t987 = zext i1 %t986 to i32
  %t988 = mul nsw i32 %t987, 2
  %t989 = add nsw i32 %t984, %t988
  %t990 = zext i1 true to i32
  %t991 = add nsw i32 %t989, %t990
  %t992 = zext i1 false to i32
  %t993 = mul nsw i32 %t992, 8
  %t994 = zext i1 true to i32
  %t995 = mul nsw i32 %t994, 4
  %t996 = add nsw i32 %t993, %t995
  %t997 = sext i32 1 to i64
  %t998 = icmp eq i64 1, %t997
  %t999 = zext i1 %t998 to i32
  %t1000 = mul nsw i32 %t999, 2
  %t1001 = add nsw i32 %t996, %t1000
  %t1002 = zext i1 true to i32
  %t1003 = add nsw i32 %t1001, %t1002
  %t1004 = zext i1 false to i32
  %t1005 = mul nsw i32 %t1004, 8
  %t1006 = zext i1 true to i32
  %t1007 = mul nsw i32 %t1006, 4
  %t1008 = add nsw i32 %t1005, %t1007
  %t1009 = sext i32 1 to i64
  %t1010 = icmp eq i64 1, %t1009
  %t1011 = zext i1 %t1010 to i32
  %t1012 = mul nsw i32 %t1011, 2
  %t1013 = add nsw i32 %t1008, %t1012
  %t1014 = zext i1 true to i32
  %t1015 = add nsw i32 %t1013, %t1014
  %t1016 = zext i1 false to i32
  %t1017 = mul nsw i32 %t1016, 8
  %t1018 = zext i1 true to i32
  %t1019 = mul nsw i32 %t1018, 4
  %t1020 = add nsw i32 %t1017, %t1019
  %t1021 = sext i32 1 to i64
  %t1022 = icmp eq i64 1, %t1021
  %t1023 = zext i1 %t1022 to i32
  %t1024 = mul nsw i32 %t1023, 2
  %t1025 = add nsw i32 %t1020, %t1024
  %t1026 = zext i1 true to i32
  %t1027 = add nsw i32 %t1025, %t1026
  %t1028 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t1027, i32 %t1015, i32 %t1003, i32 %t991)
  %t1029 = zext i1 true to i32
  %t1030 = mul nsw i32 %t1029, 8
  %t1031 = zext i1 true to i32
  %t1032 = mul nsw i32 %t1031, 4
  %t1033 = add nsw i32 %t1030, %t1032
  %t1034 = sext i32 1 to i64
  %t1035 = icmp eq i64 1, %t1034
  %t1036 = zext i1 %t1035 to i32
  %t1037 = mul nsw i32 %t1036, 2
  %t1038 = add nsw i32 %t1033, %t1037
  %t1039 = zext i1 true to i32
  %t1040 = add nsw i32 %t1038, %t1039
  %t1041 = zext i1 false to i32
  %t1042 = mul nsw i32 %t1041, 8
  %t1043 = zext i1 true to i32
  %t1044 = mul nsw i32 %t1043, 4
  %t1045 = add nsw i32 %t1042, %t1044
  %t1046 = sext i32 1 to i64
  %t1047 = icmp eq i64 1, %t1046
  %t1048 = zext i1 %t1047 to i32
  %t1049 = mul nsw i32 %t1048, 2
  %t1050 = add nsw i32 %t1045, %t1049
  %t1051 = zext i1 true to i32
  %t1052 = add nsw i32 %t1050, %t1051
  %t1053 = zext i1 false to i32
  %t1054 = mul nsw i32 %t1053, 8
  %t1055 = zext i1 true to i32
  %t1056 = mul nsw i32 %t1055, 4
  %t1057 = add nsw i32 %t1054, %t1056
  %t1058 = sext i32 1 to i64
  %t1059 = icmp eq i64 1, %t1058
  %t1060 = zext i1 %t1059 to i32
  %t1061 = mul nsw i32 %t1060, 2
  %t1062 = add nsw i32 %t1057, %t1061
  %t1063 = zext i1 true to i32
  %t1064 = add nsw i32 %t1062, %t1063
  %t1065 = zext i1 false to i32
  %t1066 = mul nsw i32 %t1065, 8
  %t1067 = zext i1 true to i32
  %t1068 = mul nsw i32 %t1067, 4
  %t1069 = add nsw i32 %t1066, %t1068
  %t1070 = sext i32 1 to i64
  %t1071 = icmp eq i64 1, %t1070
  %t1072 = zext i1 %t1071 to i32
  %t1073 = mul nsw i32 %t1072, 2
  %t1074 = add nsw i32 %t1069, %t1073
  %t1075 = zext i1 true to i32
  %t1076 = add nsw i32 %t1074, %t1075
  %t1077 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t1076, i32 %t1064, i32 %t1052, i32 %t1040)
  %t1078 = zext i1 true to i32
  %t1079 = mul nsw i32 %t1078, 8
  %t1080 = zext i1 true to i32
  %t1081 = mul nsw i32 %t1080, 4
  %t1082 = add nsw i32 %t1079, %t1081
  %t1083 = sext i32 1 to i64
  %t1084 = icmp eq i64 1, %t1083
  %t1085 = zext i1 %t1084 to i32
  %t1086 = mul nsw i32 %t1085, 2
  %t1087 = add nsw i32 %t1082, %t1086
  %t1088 = zext i1 true to i32
  %t1089 = add nsw i32 %t1087, %t1088
  %t1090 = zext i1 false to i32
  %t1091 = mul nsw i32 %t1090, 8
  %t1092 = zext i1 false to i32
  %t1093 = mul nsw i32 %t1092, 4
  %t1094 = add nsw i32 %t1091, %t1093
  %t1095 = sext i32 1 to i64
  %t1096 = icmp eq i64 8, %t1095
  %t1097 = zext i1 %t1096 to i32
  %t1098 = mul nsw i32 %t1097, 2
  %t1099 = add nsw i32 %t1094, %t1098
  %t1100 = zext i1 false to i32
  %t1101 = add nsw i32 %t1099, %t1100
  %t1102 = zext i1 false to i32
  %t1103 = mul nsw i32 %t1102, 8
  %t1104 = zext i1 true to i32
  %t1105 = mul nsw i32 %t1104, 4
  %t1106 = add nsw i32 %t1103, %t1105
  %t1107 = sext i32 1 to i64
  %t1108 = icmp eq i64 1, %t1107
  %t1109 = zext i1 %t1108 to i32
  %t1110 = mul nsw i32 %t1109, 2
  %t1111 = add nsw i32 %t1106, %t1110
  %t1112 = zext i1 true to i32
  %t1113 = add nsw i32 %t1111, %t1112
  %t1114 = zext i1 false to i32
  %t1115 = mul nsw i32 %t1114, 8
  %t1116 = zext i1 true to i32
  %t1117 = mul nsw i32 %t1116, 4
  %t1118 = add nsw i32 %t1115, %t1117
  %t1119 = sext i32 1 to i64
  %t1120 = icmp eq i64 1, %t1119
  %t1121 = zext i1 %t1120 to i32
  %t1122 = mul nsw i32 %t1121, 2
  %t1123 = add nsw i32 %t1118, %t1122
  %t1124 = zext i1 true to i32
  %t1125 = add nsw i32 %t1123, %t1124
  %t1126 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t1125, i32 %t1113, i32 %t1101, i32 %t1089)
  %t1127 = zext i1 true to i32
  %t1128 = mul nsw i32 %t1127, 8
  %t1129 = zext i1 true to i32
  %t1130 = mul nsw i32 %t1129, 4
  %t1131 = add nsw i32 %t1128, %t1130
  %t1132 = sext i32 1 to i64
  %t1133 = icmp eq i64 1, %t1132
  %t1134 = zext i1 %t1133 to i32
  %t1135 = mul nsw i32 %t1134, 2
  %t1136 = add nsw i32 %t1131, %t1135
  %t1137 = zext i1 true to i32
  %t1138 = add nsw i32 %t1136, %t1137
  %t1139 = zext i1 true to i32
  %t1140 = mul nsw i32 %t1139, 8
  %t1141 = zext i1 true to i32
  %t1142 = mul nsw i32 %t1141, 4
  %t1143 = add nsw i32 %t1140, %t1142
  %t1144 = sext i32 1 to i64
  %t1145 = icmp eq i64 1, %t1144
  %t1146 = zext i1 %t1145 to i32
  %t1147 = mul nsw i32 %t1146, 2
  %t1148 = add nsw i32 %t1143, %t1147
  %t1149 = zext i1 true to i32
  %t1150 = add nsw i32 %t1148, %t1149
  %t1151 = zext i1 true to i32
  %t1152 = mul nsw i32 %t1151, 8
  %t1153 = zext i1 true to i32
  %t1154 = mul nsw i32 %t1153, 4
  %t1155 = add nsw i32 %t1152, %t1154
  %t1156 = sext i32 1 to i64
  %t1157 = icmp eq i64 1, %t1156
  %t1158 = zext i1 %t1157 to i32
  %t1159 = mul nsw i32 %t1158, 2
  %t1160 = add nsw i32 %t1155, %t1159
  %t1161 = zext i1 true to i32
  %t1162 = add nsw i32 %t1160, %t1161
  %t1163 = zext i1 true to i32
  %t1164 = mul nsw i32 %t1163, 8
  %t1165 = zext i1 true to i32
  %t1166 = mul nsw i32 %t1165, 4
  %t1167 = add nsw i32 %t1164, %t1166
  %t1168 = sext i32 1 to i64
  %t1169 = icmp eq i64 1, %t1168
  %t1170 = zext i1 %t1169 to i32
  %t1171 = mul nsw i32 %t1170, 2
  %t1172 = add nsw i32 %t1167, %t1171
  %t1173 = zext i1 true to i32
  %t1174 = add nsw i32 %t1172, %t1173
  %t1175 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t1174, i32 %t1162, i32 %t1150, i32 %t1138)
  %t1176 = zext i1 true to i32
  %t1177 = mul nsw i32 %t1176, 8
  %t1178 = zext i1 true to i32
  %t1179 = mul nsw i32 %t1178, 4
  %t1180 = add nsw i32 %t1177, %t1179
  %t1181 = sext i32 1 to i64
  %t1182 = icmp eq i64 1, %t1181
  %t1183 = zext i1 %t1182 to i32
  %t1184 = mul nsw i32 %t1183, 2
  %t1185 = add nsw i32 %t1180, %t1184
  %t1186 = zext i1 true to i32
  %t1187 = add nsw i32 %t1185, %t1186
  %t1188 = zext i1 true to i32
  %t1189 = mul nsw i32 %t1188, 8
  %t1190 = zext i1 true to i32
  %t1191 = mul nsw i32 %t1190, 4
  %t1192 = add nsw i32 %t1189, %t1191
  %t1193 = sext i32 1 to i64
  %t1194 = icmp eq i64 1, %t1193
  %t1195 = zext i1 %t1194 to i32
  %t1196 = mul nsw i32 %t1195, 2
  %t1197 = add nsw i32 %t1192, %t1196
  %t1198 = zext i1 true to i32
  %t1199 = add nsw i32 %t1197, %t1198
  %t1200 = zext i1 true to i32
  %t1201 = mul nsw i32 %t1200, 8
  %t1202 = zext i1 true to i32
  %t1203 = mul nsw i32 %t1202, 4
  %t1204 = add nsw i32 %t1201, %t1203
  %t1205 = sext i32 1 to i64
  %t1206 = icmp eq i64 1, %t1205
  %t1207 = zext i1 %t1206 to i32
  %t1208 = mul nsw i32 %t1207, 2
  %t1209 = add nsw i32 %t1204, %t1208
  %t1210 = zext i1 true to i32
  %t1211 = add nsw i32 %t1209, %t1210
  %t1212 = zext i1 true to i32
  %t1213 = mul nsw i32 %t1212, 8
  %t1214 = zext i1 true to i32
  %t1215 = mul nsw i32 %t1214, 4
  %t1216 = add nsw i32 %t1213, %t1215
  %t1217 = sext i32 1 to i64
  %t1218 = icmp eq i64 1, %t1217
  %t1219 = zext i1 %t1218 to i32
  %t1220 = mul nsw i32 %t1219, 2
  %t1221 = add nsw i32 %t1216, %t1220
  %t1222 = zext i1 true to i32
  %t1223 = add nsw i32 %t1221, %t1222
  %t1224 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t1223, i32 %t1211, i32 %t1199, i32 %t1187)
  ret i32 0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  call void @"??$p@UA@n1@@@n1@@YAXXZ"()
  call void @"??$p@UB@n1@@@n1@@YAXXZ"()
  call void @"??$p@UC@n1@@@n1@@YAXXZ"()
  call void @"??$p@$$QEAUA@n1@@@n1@@YAXXZ"()
  call void @"??$p@AEBUA@n1@@@n1@@YAXXZ"()
  call void @"??$p@$$QEAUB@n1@@@n1@@YAXXZ"()
  call void @"??$p@AEBUC@n1@@@n1@@YAXXZ"()
  call void @"??$p@AEAUC@n1@@@n1@@YAXXZ"()
  %t0 = call i32 @"??$f@UC@n1@@@n1@@YAHPEAUC@0@@Z"(ptr null)
  %t1 = call i32 (...) @"??$f@UA@n1@@@n1@@YAHZZ"(ptr null)
  %t2 = call i32 @"??$printf@HH@n1@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t1, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 1, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 1, 8
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 0, 16
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 1, 32
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 1, 64
  %t11 = add nsw i32 %t9, %t10
  %t12 = mul nsw i32 0, 128
  %t13 = add nsw i32 %t11, %t12
  %t14 = mul nsw i32 1, 256
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 1, 512
  %t17 = add nsw i32 %t15, %t16
  %t18 = mul nsw i32 0, 1024
  %t19 = add nsw i32 %t17, %t18
  %t20 = mul nsw i32 0, 2048
  %t21 = add nsw i32 %t19, %t20
  %t22 = mul nsw i32 1, 4096
  %t23 = add nsw i32 %t21, %t22
  ret i32 %t23
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v721 = alloca i32, align 4
  store i32 7, ptr %v721, align 4
  %t0 = load i32, ptr %v721, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v721, align 4
  %t4 = load i32, ptr %v721, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v721, align 4
  %t8 = load i32, ptr %v721, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v721, align 4
  %t12 = load i32, ptr %v721, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v721, align 4
  %t16 = load i32, ptr %v721, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v721, align 4
  %t20 = load i32, ptr %v721, align 4
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v723 = alloca i32, align 4
  %v724 = alloca i32, align 4
  %v725 = alloca i32, align 4
  %v726 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v723, align 4
  store i32 %a2, ptr %v724, align 4
  store i32 %a3, ptr %v725, align 4
  store i32 %a4, ptr %v726, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v16, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v16, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v723, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v724, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v725, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v726, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@HHHH@n0@@YAHPEBDHHHH@Z" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n1@@YAHPEBD_N1@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UA@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n1@@YAHPEBD_N1@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n1@@YAHPEBD_N1@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$QEAUA@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n1@@YAHPEBD_N1@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$QEAUA@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEBUA@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n1@@YAHPEBD_N1@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@AEBUA@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$QEAUB@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n1@@YAHPEBD_N1@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$QEAUB@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEBUC@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n1@@YAHPEBD_N1@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@AEBUC@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUC@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n1@@YAHPEBD_N1@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@AEAUC@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UC@n1@@@n1@@YAHPEAUC@0@@Z"(ptr %a0) comdat {
L0:
  %v664 = alloca ptr, align 8
  store ptr %a0, ptr %v664, align 8
  ret i32 1
}

$"??$f@UC@n1@@@n1@@YAHPEAUC@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UA@n1@@@n1@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$f@UA@n1@@@n1@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HH@n1@@YAHPEBDHH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v637 = alloca ptr, align 8
  %v723 = alloca i32, align 4
  %v724 = alloca i32, align 4
  store ptr %a0, ptr %v637, align 8
  store i32 %a1, ptr %v723, align 4
  store i32 %a2, ptr %v724, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v637, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v637, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v637, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v723, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v724, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t9)
  ret i32 0
}

$"??$printf@HH@n1@@YAHPEBDHH@Z" = comdat any

define internal void @"?say@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?said@n0@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v13, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n0@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$printf@_N_N@n1@@YAHPEBD_N1@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2) comdat {
L0:
  %v637 = alloca ptr, align 8
  %v723 = alloca i8, align 1
  %v724 = alloca i8, align 1
  store ptr %a0, ptr %v637, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v723, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v724, align 1
  br label %L1
L1:
  %t2 = load ptr, ptr %v637, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load ptr, ptr %v637, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 1
  store ptr %t7, ptr %v637, align 8
  %t8 = load i8, ptr %t6, align 1
  %t9 = sext i8 %t8 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t9)
  br label %L1
L3:
  %t10 = load i8, ptr %v723, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t12)
  %t13 = load i8, ptr %v724, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t15)
  ret i32 0
}

$"??$printf@_N_N@n1@@YAHPEBD_N1@Z" = comdat any

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v634 = alloca i32, align 4
  store i32 %a0, ptr %v634, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v634, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [9 x i8] c"%x%x%x%x\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"%d%d\00", align 1

@.str.2 = private unnamed_addr constant [6 x i8] c"%d%d \00", align 1

