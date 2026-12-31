target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0C@t2@@QEAA@XZ"(ptr @"?c@t2@@3UC@1@A", i32 1)
  ret void
}

@"?c@t2@@3UC@1@A" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v1019 = alloca i32, align 4
  store i32 0, ptr %v1019, align 4
  %t0 = load i32, ptr %v1019, align 4
  %t1 = mul i32 %t0, 257
  %t2 = zext i1 true to i32
  %t3 = shl i32 %t2, 0
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 1
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 2
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 3
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 4
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 5
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 6
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 7
  %t24 = or i32 %t21, %t23
  %t25 = add i32 %t1, %t24
  store i32 %t25, ptr %v1019, align 4
  %t26 = load i32, ptr %v1019, align 4
  %t27 = mul i32 %t26, 257
  %t28 = zext i1 true to i32
  %t29 = shl i32 %t28, 0
  %t30 = zext i1 true to i32
  %t31 = shl i32 %t30, 1
  %t32 = or i32 %t29, %t31
  %t33 = zext i1 true to i32
  %t34 = shl i32 %t33, 2
  %t35 = or i32 %t32, %t34
  %t36 = zext i1 false to i32
  %t37 = shl i32 %t36, 3
  %t38 = or i32 %t35, %t37
  %t39 = zext i1 true to i32
  %t40 = shl i32 %t39, 4
  %t41 = or i32 %t38, %t40
  %t42 = zext i1 true to i32
  %t43 = shl i32 %t42, 5
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 true to i32
  %t46 = shl i32 %t45, 6
  %t47 = or i32 %t44, %t46
  %t48 = zext i1 true to i32
  %t49 = shl i32 %t48, 7
  %t50 = or i32 %t47, %t49
  %t51 = add i32 %t27, %t50
  store i32 %t51, ptr %v1019, align 4
  %t52 = load i32, ptr %v1019, align 4
  %t53 = mul i32 %t52, 257
  %t54 = zext i1 true to i32
  %t55 = shl i32 %t54, 0
  %t56 = zext i1 true to i32
  %t57 = shl i32 %t56, 1
  %t58 = or i32 %t55, %t57
  %t59 = zext i1 true to i32
  %t60 = shl i32 %t59, 2
  %t61 = or i32 %t58, %t60
  %t62 = zext i1 true to i32
  %t63 = shl i32 %t62, 3
  %t64 = or i32 %t61, %t63
  %t65 = zext i1 true to i32
  %t66 = shl i32 %t65, 4
  %t67 = or i32 %t64, %t66
  %t68 = zext i1 true to i32
  %t69 = shl i32 %t68, 5
  %t70 = or i32 %t67, %t69
  %t71 = zext i1 true to i32
  %t72 = shl i32 %t71, 6
  %t73 = or i32 %t70, %t72
  %t74 = zext i1 false to i32
  %t75 = shl i32 %t74, 7
  %t76 = or i32 %t73, %t75
  %t77 = add i32 %t53, %t76
  store i32 %t77, ptr %v1019, align 4
  %t78 = load i32, ptr %v1019, align 4
  %t79 = mul i32 %t78, 257
  %t80 = zext i1 true to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 true to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 false to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 3
  %t90 = or i32 %t87, %t89
  %t91 = zext i1 false to i32
  %t92 = shl i32 %t91, 4
  %t93 = or i32 %t90, %t92
  %t94 = zext i1 false to i32
  %t95 = shl i32 %t94, 5
  %t96 = or i32 %t93, %t95
  %t97 = zext i1 false to i32
  %t98 = shl i32 %t97, 6
  %t99 = or i32 %t96, %t98
  %t100 = zext i1 false to i32
  %t101 = shl i32 %t100, 7
  %t102 = or i32 %t99, %t101
  %t103 = add i32 %t79, %t102
  store i32 %t103, ptr %v1019, align 4
  %t104 = load i32, ptr %v1019, align 4
  %t105 = mul i32 %t104, 257
  %t106 = zext i1 false to i32
  %t107 = shl i32 %t106, 0
  %t108 = zext i1 false to i32
  %t109 = shl i32 %t108, 1
  %t110 = or i32 %t107, %t109
  %t111 = zext i1 false to i32
  %t112 = shl i32 %t111, 2
  %t113 = or i32 %t110, %t112
  %t114 = zext i1 false to i32
  %t115 = shl i32 %t114, 3
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 false to i32
  %t118 = shl i32 %t117, 4
  %t119 = or i32 %t116, %t118
  %t120 = zext i1 false to i32
  %t121 = shl i32 %t120, 5
  %t122 = or i32 %t119, %t121
  %t123 = zext i1 false to i32
  %t124 = shl i32 %t123, 6
  %t125 = or i32 %t122, %t124
  %t126 = zext i1 false to i32
  %t127 = shl i32 %t126, 7
  %t128 = or i32 %t125, %t127
  %t129 = add i32 %t105, %t128
  store i32 %t129, ptr %v1019, align 4
  %t130 = load i32, ptr %v1019, align 4
  %t131 = mul i32 %t130, 257
  %t132 = zext i1 true to i32
  %t133 = shl i32 %t132, 0
  %t134 = zext i1 true to i32
  %t135 = shl i32 %t134, 1
  %t136 = or i32 %t133, %t135
  %t137 = zext i1 true to i32
  %t138 = shl i32 %t137, 2
  %t139 = or i32 %t136, %t138
  %t140 = zext i1 true to i32
  %t141 = shl i32 %t140, 3
  %t142 = or i32 %t139, %t141
  %t143 = zext i1 true to i32
  %t144 = shl i32 %t143, 4
  %t145 = or i32 %t142, %t144
  %t146 = zext i1 true to i32
  %t147 = shl i32 %t146, 5
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 true to i32
  %t150 = shl i32 %t149, 6
  %t151 = or i32 %t148, %t150
  %t152 = zext i1 true to i32
  %t153 = shl i32 %t152, 7
  %t154 = or i32 %t151, %t153
  %t155 = add i32 %t131, %t154
  store i32 %t155, ptr %v1019, align 4
  %t156 = load i32, ptr %v1019, align 4
  %t157 = mul i32 %t156, 257
  %t158 = zext i1 true to i32
  %t159 = shl i32 %t158, 0
  %t160 = zext i1 true to i32
  %t161 = shl i32 %t160, 1
  %t162 = or i32 %t159, %t161
  %t163 = zext i1 true to i32
  %t164 = shl i32 %t163, 2
  %t165 = or i32 %t162, %t164
  %t166 = zext i1 true to i32
  %t167 = shl i32 %t166, 3
  %t168 = or i32 %t165, %t167
  %t169 = zext i1 true to i32
  %t170 = shl i32 %t169, 4
  %t171 = or i32 %t168, %t170
  %t172 = zext i1 true to i32
  %t173 = shl i32 %t172, 5
  %t174 = or i32 %t171, %t173
  %t175 = zext i1 false to i32
  %t176 = shl i32 %t175, 6
  %t177 = or i32 %t174, %t176
  %t178 = zext i1 false to i32
  %t179 = shl i32 %t178, 7
  %t180 = or i32 %t177, %t179
  %t181 = add i32 %t157, %t180
  store i32 %t181, ptr %v1019, align 4
  %t182 = load i32, ptr %v1019, align 4
  %t183 = mul i32 %t182, 257
  %t184 = zext i1 false to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 true to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 true to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  %t192 = zext i1 true to i32
  %t193 = shl i32 %t192, 3
  %t194 = or i32 %t191, %t193
  %t195 = zext i1 true to i32
  %t196 = shl i32 %t195, 4
  %t197 = or i32 %t194, %t196
  %t198 = zext i1 false to i32
  %t199 = shl i32 %t198, 5
  %t200 = or i32 %t197, %t199
  %t201 = zext i1 true to i32
  %t202 = shl i32 %t201, 6
  %t203 = or i32 %t200, %t202
  %t204 = zext i1 false to i32
  %t205 = shl i32 %t204, 7
  %t206 = or i32 %t203, %t205
  %t207 = add i32 %t183, %t206
  store i32 %t207, ptr %v1019, align 4
  %t208 = load i32, ptr %v1019, align 4
  %t209 = mul i32 %t208, 257
  %t210 = zext i1 false to i32
  %t211 = shl i32 %t210, 0
  %t212 = zext i1 false to i32
  %t213 = shl i32 %t212, 1
  %t214 = or i32 %t211, %t213
  %t215 = zext i1 false to i32
  %t216 = shl i32 %t215, 2
  %t217 = or i32 %t214, %t216
  %t218 = zext i1 false to i32
  %t219 = shl i32 %t218, 3
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 false to i32
  %t222 = shl i32 %t221, 4
  %t223 = or i32 %t220, %t222
  %t224 = zext i1 false to i32
  %t225 = shl i32 %t224, 5
  %t226 = or i32 %t223, %t225
  %t227 = zext i1 false to i32
  %t228 = shl i32 %t227, 6
  %t229 = or i32 %t226, %t228
  %t230 = zext i1 true to i32
  %t231 = shl i32 %t230, 7
  %t232 = or i32 %t229, %t231
  %t233 = add i32 %t209, %t232
  store i32 %t233, ptr %v1019, align 4
  %t234 = load i32, ptr %v1019, align 4
  %t235 = mul i32 %t234, 257
  %t236 = zext i1 false to i32
  %t237 = shl i32 %t236, 0
  %t238 = zext i1 true to i32
  %t239 = shl i32 %t238, 1
  %t240 = or i32 %t237, %t239
  %t241 = zext i1 false to i32
  %t242 = shl i32 %t241, 2
  %t243 = or i32 %t240, %t242
  %t244 = zext i1 true to i32
  %t245 = shl i32 %t244, 3
  %t246 = or i32 %t243, %t245
  %t247 = zext i1 true to i32
  %t248 = shl i32 %t247, 4
  %t249 = or i32 %t246, %t248
  %t250 = zext i1 true to i32
  %t251 = shl i32 %t250, 5
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 6
  %t255 = or i32 %t252, %t254
  %t256 = zext i1 false to i32
  %t257 = shl i32 %t256, 7
  %t258 = or i32 %t255, %t257
  %t259 = add i32 %t235, %t258
  store i32 %t259, ptr %v1019, align 4
  %t260 = load i32, ptr %v1019, align 4
  %t261 = mul i32 %t260, 257
  %t262 = zext i1 false to i32
  %t263 = shl i32 %t262, 0
  %t264 = zext i1 false to i32
  %t265 = shl i32 %t264, 1
  %t266 = or i32 %t263, %t265
  %t267 = zext i1 true to i32
  %t268 = shl i32 %t267, 2
  %t269 = or i32 %t266, %t268
  %t270 = zext i1 true to i32
  %t271 = shl i32 %t270, 3
  %t272 = or i32 %t269, %t271
  %t273 = zext i1 true to i32
  %t274 = shl i32 %t273, 4
  %t275 = or i32 %t272, %t274
  %t276 = zext i1 true to i32
  %t277 = shl i32 %t276, 5
  %t278 = or i32 %t275, %t277
  %t279 = zext i1 true to i32
  %t280 = shl i32 %t279, 6
  %t281 = or i32 %t278, %t280
  %t282 = zext i1 true to i32
  %t283 = shl i32 %t282, 7
  %t284 = or i32 %t281, %t283
  %t285 = add i32 %t261, %t284
  store i32 %t285, ptr %v1019, align 4
  %t286 = load i32, ptr %v1019, align 4
  %t287 = mul i32 %t286, 257
  %t288 = zext i1 true to i32
  %t289 = shl i32 %t288, 0
  %t290 = zext i1 true to i32
  %t291 = shl i32 %t290, 1
  %t292 = or i32 %t289, %t291
  %t293 = zext i1 true to i32
  %t294 = shl i32 %t293, 2
  %t295 = or i32 %t292, %t294
  %t296 = zext i1 true to i32
  %t297 = shl i32 %t296, 3
  %t298 = or i32 %t295, %t297
  %t299 = zext i1 true to i32
  %t300 = shl i32 %t299, 4
  %t301 = or i32 %t298, %t300
  %t302 = zext i1 true to i32
  %t303 = shl i32 %t302, 5
  %t304 = or i32 %t301, %t303
  %t305 = zext i1 true to i32
  %t306 = shl i32 %t305, 6
  %t307 = or i32 %t304, %t306
  %t308 = zext i1 true to i32
  %t309 = shl i32 %t308, 7
  %t310 = or i32 %t307, %t309
  %t311 = add i32 %t287, %t310
  store i32 %t311, ptr %v1019, align 4
  %t312 = load i32, ptr %v1019, align 4
  %t313 = mul i32 %t312, 257
  %t314 = zext i1 true to i32
  %t315 = shl i32 %t314, 0
  %t316 = zext i1 false to i32
  %t317 = shl i32 %t316, 1
  %t318 = or i32 %t315, %t317
  %t319 = zext i1 false to i32
  %t320 = shl i32 %t319, 2
  %t321 = or i32 %t318, %t320
  %t322 = zext i1 false to i32
  %t323 = shl i32 %t322, 3
  %t324 = or i32 %t321, %t323
  %t325 = zext i1 false to i32
  %t326 = shl i32 %t325, 4
  %t327 = or i32 %t324, %t326
  %t328 = zext i1 false to i32
  %t329 = shl i32 %t328, 5
  %t330 = or i32 %t327, %t329
  %t331 = zext i1 false to i32
  %t332 = shl i32 %t331, 6
  %t333 = or i32 %t330, %t332
  %t334 = zext i1 false to i32
  %t335 = shl i32 %t334, 7
  %t336 = or i32 %t333, %t335
  %t337 = add i32 %t313, %t336
  store i32 %t337, ptr %v1019, align 4
  %t338 = load i32, ptr %v1019, align 4
  %t339 = mul i32 %t338, 257
  %t340 = zext i1 false to i32
  %t341 = shl i32 %t340, 0
  %t342 = zext i1 false to i32
  %t343 = shl i32 %t342, 1
  %t344 = or i32 %t341, %t343
  %t345 = zext i1 false to i32
  %t346 = shl i32 %t345, 2
  %t347 = or i32 %t344, %t346
  %t348 = zext i1 false to i32
  %t349 = shl i32 %t348, 3
  %t350 = or i32 %t347, %t349
  %t351 = zext i1 false to i32
  %t352 = shl i32 %t351, 4
  %t353 = or i32 %t350, %t352
  %t354 = zext i1 false to i32
  %t355 = shl i32 %t354, 5
  %t356 = or i32 %t353, %t355
  %t357 = zext i1 true to i32
  %t358 = shl i32 %t357, 6
  %t359 = or i32 %t356, %t358
  %t360 = zext i1 true to i32
  %t361 = shl i32 %t360, 7
  %t362 = or i32 %t359, %t361
  %t363 = add i32 %t339, %t362
  store i32 %t363, ptr %v1019, align 4
  %t364 = load i32, ptr %v1019, align 4
  %t365 = mul i32 %t364, 257
  %t366 = zext i1 true to i32
  %t367 = shl i32 %t366, 0
  %t368 = zext i1 false to i32
  %t369 = shl i32 %t368, 1
  %t370 = or i32 %t367, %t369
  %t371 = zext i1 false to i32
  %t372 = shl i32 %t371, 2
  %t373 = or i32 %t370, %t372
  %t374 = zext i1 false to i32
  %t375 = shl i32 %t374, 3
  %t376 = or i32 %t373, %t375
  %t377 = zext i1 true to i32
  %t378 = shl i32 %t377, 4
  %t379 = or i32 %t376, %t378
  %t380 = zext i1 true to i32
  %t381 = shl i32 %t380, 5
  %t382 = or i32 %t379, %t381
  %t383 = zext i1 false to i32
  %t384 = shl i32 %t383, 6
  %t385 = or i32 %t382, %t384
  %t386 = add i32 %t365, %t385
  store i32 %t386, ptr %v1019, align 4
  %t387 = load i32, ptr %v1019, align 4
  %t388 = urem i32 %t387, 1000003
  ret i32 %t388
}

define linkonce_odr dso_local ptr @"??0C@t2@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8C@t2@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  br label %L2
L2:
  ret ptr %this
}

$"??0C@t2@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"??_8C@t2@@7B@" = comdat any

@"??_8C@t2@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

