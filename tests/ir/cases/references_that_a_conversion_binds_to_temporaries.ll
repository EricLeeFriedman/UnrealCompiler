target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  call void @"?part1@@YAXXZ"()
  call void @"?part2@@YAXXZ"()
  call void @"?part3@@YAXXZ"()
  call void @"?part4@@YAXXZ"()
  call void @"?part5@@YAXXZ"()
  call void @"?part6@@YAXXZ"()
  call void @"?part7@@YAXXZ"()
  call void @"?part8@@YAXXZ"()
  call void @"?part9@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 0
  %t2 = zext i1 true to i32
  %t3 = shl i32 %t2, 1
  %t4 = or i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 true to i32
  %t9 = shl i32 %t8, 0
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 1
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 2
  %t15 = or i32 %t12, %t14
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 0
  %t18 = zext i1 false to i32
  %t19 = shl i32 %t18, 1
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 2
  %t23 = or i32 %t20, %t22
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 true to i32
  %t25 = shl i32 %t24, 0
  %t26 = zext i1 true to i32
  %t27 = shl i32 %t26, 1
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 false to i32
  %t30 = shl i32 %t29, 2
  %t31 = or i32 %t28, %t30
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 0
  %t34 = zext i1 false to i32
  %t35 = shl i32 %t34, 1
  %t36 = or i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = shl i32 %t37, 2
  %t39 = or i32 %t36, %t38
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = zext i1 false to i32
  %t41 = shl i32 %t40, 0
  %t42 = zext i1 false to i32
  %t43 = shl i32 %t42, 1
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 false to i32
  %t46 = shl i32 %t45, 2
  %t47 = or i32 %t44, %t46
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = zext i1 true to i32
  %t49 = shl i32 %t48, 0
  %t50 = zext i1 true to i32
  %t51 = shl i32 %t50, 1
  %t52 = or i32 %t49, %t51
  %t53 = zext i1 true to i32
  %t54 = shl i32 %t53, 2
  %t55 = or i32 %t52, %t54
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = zext i1 true to i32
  %t57 = shl i32 %t56, 0
  %t58 = zext i1 true to i32
  %t59 = shl i32 %t58, 1
  %t60 = or i32 %t57, %t59
  %t61 = zext i1 false to i32
  %t62 = shl i32 %t61, 2
  %t63 = or i32 %t60, %t62
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = zext i1 false to i32
  %t65 = shl i32 %t64, 0
  %t66 = zext i1 false to i32
  %t67 = shl i32 %t66, 1
  %t68 = or i32 %t65, %t67
  %t69 = zext i1 false to i32
  %t70 = shl i32 %t69, 2
  %t71 = or i32 %t68, %t70
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = zext i1 true to i32
  %t73 = shl i32 %t72, 0
  %t74 = zext i1 true to i32
  %t75 = shl i32 %t74, 1
  %t76 = or i32 %t73, %t75
  %t77 = zext i1 true to i32
  %t78 = shl i32 %t77, 2
  %t79 = or i32 %t76, %t78
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = zext i1 true to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 true to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 true to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 0
  %t90 = zext i1 false to i32
  %t91 = shl i32 %t90, 1
  %t92 = or i32 %t89, %t91
  %t93 = zext i1 false to i32
  %t94 = shl i32 %t93, 2
  %t95 = or i32 %t92, %t94
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = zext i1 true to i32
  %t97 = shl i32 %t96, 0
  %t98 = zext i1 true to i32
  %t99 = shl i32 %t98, 1
  %t100 = or i32 %t97, %t99
  %t101 = zext i1 true to i32
  %t102 = shl i32 %t101, 2
  %t103 = or i32 %t100, %t102
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = zext i1 false to i32
  %t105 = shl i32 %t104, 0
  %t106 = zext i1 false to i32
  %t107 = shl i32 %t106, 1
  %t108 = or i32 %t105, %t107
  %t109 = zext i1 false to i32
  %t110 = shl i32 %t109, 2
  %t111 = or i32 %t108, %t110
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = zext i1 false to i32
  %t113 = shl i32 %t112, 0
  %t114 = zext i1 false to i32
  %t115 = shl i32 %t114, 1
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 false to i32
  %t118 = shl i32 %t117, 2
  %t119 = or i32 %t116, %t118
  call void @"?told@@YAXH@Z"(i32 %t119)
  %t120 = zext i1 true to i32
  %t121 = shl i32 %t120, 0
  %t122 = zext i1 true to i32
  %t123 = shl i32 %t122, 1
  %t124 = or i32 %t121, %t123
  %t125 = zext i1 true to i32
  %t126 = shl i32 %t125, 2
  %t127 = or i32 %t124, %t126
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = zext i1 false to i32
  %t129 = shl i32 %t128, 0
  %t130 = zext i1 false to i32
  %t131 = shl i32 %t130, 1
  %t132 = or i32 %t129, %t131
  %t133 = zext i1 false to i32
  %t134 = shl i32 %t133, 2
  %t135 = or i32 %t132, %t134
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = zext i1 false to i32
  %t137 = shl i32 %t136, 0
  %t138 = zext i1 false to i32
  %t139 = shl i32 %t138, 1
  %t140 = or i32 %t137, %t139
  %t141 = zext i1 false to i32
  %t142 = shl i32 %t141, 2
  %t143 = or i32 %t140, %t142
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = zext i1 false to i32
  %t145 = shl i32 %t144, 0
  %t146 = zext i1 false to i32
  %t147 = shl i32 %t146, 1
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 false to i32
  %t150 = shl i32 %t149, 2
  %t151 = or i32 %t148, %t150
  call void @"?told@@YAXH@Z"(i32 %t151)
  %t152 = zext i1 false to i32
  %t153 = shl i32 %t152, 0
  %t154 = zext i1 false to i32
  %t155 = shl i32 %t154, 1
  %t156 = or i32 %t153, %t155
  %t157 = zext i1 false to i32
  %t158 = shl i32 %t157, 2
  %t159 = or i32 %t156, %t158
  call void @"?told@@YAXH@Z"(i32 %t159)
  %t160 = zext i1 false to i32
  %t161 = shl i32 %t160, 0
  %t162 = zext i1 false to i32
  %t163 = shl i32 %t162, 1
  %t164 = or i32 %t161, %t163
  %t165 = zext i1 false to i32
  %t166 = shl i32 %t165, 2
  %t167 = or i32 %t164, %t166
  call void @"?told@@YAXH@Z"(i32 %t167)
  %t168 = zext i1 false to i32
  %t169 = shl i32 %t168, 0
  %t170 = zext i1 false to i32
  %t171 = shl i32 %t170, 1
  %t172 = or i32 %t169, %t171
  %t173 = zext i1 false to i32
  %t174 = shl i32 %t173, 2
  %t175 = or i32 %t172, %t174
  call void @"?told@@YAXH@Z"(i32 %t175)
  %t176 = zext i1 false to i32
  %t177 = shl i32 %t176, 0
  %t178 = zext i1 false to i32
  %t179 = shl i32 %t178, 1
  %t180 = or i32 %t177, %t179
  %t181 = zext i1 false to i32
  %t182 = shl i32 %t181, 2
  %t183 = or i32 %t180, %t182
  call void @"?told@@YAXH@Z"(i32 %t183)
  %t184 = zext i1 false to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 false to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 false to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  call void @"?told@@YAXH@Z"(i32 %t191)
  %t192 = zext i1 false to i32
  %t193 = shl i32 %t192, 0
  %t194 = zext i1 false to i32
  %t195 = shl i32 %t194, 1
  %t196 = or i32 %t193, %t195
  %t197 = zext i1 false to i32
  %t198 = shl i32 %t197, 2
  %t199 = or i32 %t196, %t198
  call void @"?told@@YAXH@Z"(i32 %t199)
  %t200 = zext i1 false to i32
  %t201 = shl i32 %t200, 0
  %t202 = zext i1 false to i32
  %t203 = shl i32 %t202, 1
  %t204 = or i32 %t201, %t203
  %t205 = zext i1 false to i32
  %t206 = shl i32 %t205, 2
  %t207 = or i32 %t204, %t206
  call void @"?told@@YAXH@Z"(i32 %t207)
  %t208 = zext i1 false to i32
  %t209 = shl i32 %t208, 0
  %t210 = zext i1 false to i32
  %t211 = shl i32 %t210, 1
  %t212 = or i32 %t209, %t211
  %t213 = zext i1 false to i32
  %t214 = shl i32 %t213, 2
  %t215 = or i32 %t212, %t214
  call void @"?told@@YAXH@Z"(i32 %t215)
  %t216 = zext i1 true to i32
  %t217 = shl i32 %t216, 0
  %t218 = zext i1 true to i32
  %t219 = shl i32 %t218, 1
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 false to i32
  %t222 = shl i32 %t221, 2
  %t223 = or i32 %t220, %t222
  call void @"?told@@YAXH@Z"(i32 %t223)
  %t224 = zext i1 true to i32
  %t225 = shl i32 %t224, 0
  %t226 = zext i1 true to i32
  %t227 = shl i32 %t226, 1
  %t228 = or i32 %t225, %t227
  %t229 = zext i1 false to i32
  %t230 = shl i32 %t229, 2
  %t231 = or i32 %t228, %t230
  call void @"?told@@YAXH@Z"(i32 %t231)
  %t232 = zext i1 false to i32
  %t233 = shl i32 %t232, 0
  %t234 = zext i1 false to i32
  %t235 = shl i32 %t234, 1
  %t236 = or i32 %t233, %t235
  %t237 = zext i1 false to i32
  %t238 = shl i32 %t237, 2
  %t239 = or i32 %t236, %t238
  call void @"?told@@YAXH@Z"(i32 %t239)
  %t240 = zext i1 true to i32
  %t241 = shl i32 %t240, 0
  %t242 = zext i1 true to i32
  %t243 = shl i32 %t242, 1
  %t244 = or i32 %t241, %t243
  %t245 = zext i1 false to i32
  %t246 = shl i32 %t245, 2
  %t247 = or i32 %t244, %t246
  call void @"?told@@YAXH@Z"(i32 %t247)
  %t248 = zext i1 false to i32
  %t249 = shl i32 %t248, 0
  %t250 = zext i1 false to i32
  %t251 = shl i32 %t250, 1
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 2
  %t255 = or i32 %t252, %t254
  call void @"?told@@YAXH@Z"(i32 %t255)
  %t256 = zext i1 false to i32
  %t257 = shl i32 %t256, 0
  %t258 = zext i1 false to i32
  %t259 = shl i32 %t258, 1
  %t260 = or i32 %t257, %t259
  %t261 = zext i1 false to i32
  %t262 = shl i32 %t261, 2
  %t263 = or i32 %t260, %t262
  call void @"?told@@YAXH@Z"(i32 %t263)
  %t264 = zext i1 true to i32
  %t265 = shl i32 %t264, 0
  %t266 = zext i1 true to i32
  %t267 = shl i32 %t266, 1
  %t268 = or i32 %t265, %t267
  %t269 = zext i1 true to i32
  %t270 = shl i32 %t269, 2
  %t271 = or i32 %t268, %t270
  call void @"?told@@YAXH@Z"(i32 %t271)
  %t272 = zext i1 true to i32
  %t273 = shl i32 %t272, 0
  %t274 = zext i1 true to i32
  %t275 = shl i32 %t274, 1
  %t276 = or i32 %t273, %t275
  %t277 = zext i1 false to i32
  %t278 = shl i32 %t277, 2
  %t279 = or i32 %t276, %t278
  call void @"?told@@YAXH@Z"(i32 %t279)
  %t280 = zext i1 false to i32
  %t281 = shl i32 %t280, 0
  %t282 = zext i1 false to i32
  %t283 = shl i32 %t282, 1
  %t284 = or i32 %t281, %t283
  %t285 = zext i1 false to i32
  %t286 = shl i32 %t285, 2
  %t287 = or i32 %t284, %t286
  call void @"?told@@YAXH@Z"(i32 %t287)
  %t288 = zext i1 false to i32
  %t289 = shl i32 %t288, 0
  %t290 = zext i1 false to i32
  %t291 = shl i32 %t290, 1
  %t292 = or i32 %t289, %t291
  %t293 = zext i1 false to i32
  %t294 = shl i32 %t293, 2
  %t295 = or i32 %t292, %t294
  call void @"?told@@YAXH@Z"(i32 %t295)
  %t296 = zext i1 false to i32
  %t297 = shl i32 %t296, 0
  %t298 = zext i1 false to i32
  %t299 = shl i32 %t298, 1
  %t300 = or i32 %t297, %t299
  %t301 = zext i1 false to i32
  %t302 = shl i32 %t301, 2
  %t303 = or i32 %t300, %t302
  call void @"?told@@YAXH@Z"(i32 %t303)
  %t304 = zext i1 false to i32
  %t305 = shl i32 %t304, 0
  %t306 = zext i1 false to i32
  %t307 = shl i32 %t306, 1
  %t308 = or i32 %t305, %t307
  %t309 = zext i1 false to i32
  %t310 = shl i32 %t309, 2
  %t311 = or i32 %t308, %t310
  call void @"?told@@YAXH@Z"(i32 %t311)
  %t312 = zext i1 false to i32
  %t313 = shl i32 %t312, 0
  %t314 = zext i1 false to i32
  %t315 = shl i32 %t314, 1
  %t316 = or i32 %t313, %t315
  %t317 = zext i1 false to i32
  %t318 = shl i32 %t317, 2
  %t319 = or i32 %t316, %t318
  call void @"?told@@YAXH@Z"(i32 %t319)
  ret void
}

define internal void @"?part1@@YAXXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 0
  %t2 = zext i1 false to i32
  %t3 = shl i32 %t2, 1
  %t4 = or i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 false to i32
  %t9 = shl i32 %t8, 0
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 1
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 2
  %t15 = or i32 %t12, %t14
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 0
  %t18 = zext i1 false to i32
  %t19 = shl i32 %t18, 1
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 2
  %t23 = or i32 %t20, %t22
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 false to i32
  %t25 = shl i32 %t24, 0
  %t26 = zext i1 false to i32
  %t27 = shl i32 %t26, 1
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 false to i32
  %t30 = shl i32 %t29, 2
  %t31 = or i32 %t28, %t30
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 0
  %t34 = zext i1 false to i32
  %t35 = shl i32 %t34, 1
  %t36 = or i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = shl i32 %t37, 2
  %t39 = or i32 %t36, %t38
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = zext i1 false to i32
  %t41 = shl i32 %t40, 0
  %t42 = zext i1 false to i32
  %t43 = shl i32 %t42, 1
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 false to i32
  %t46 = shl i32 %t45, 2
  %t47 = or i32 %t44, %t46
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = zext i1 false to i32
  %t49 = shl i32 %t48, 0
  %t50 = zext i1 false to i32
  %t51 = shl i32 %t50, 1
  %t52 = or i32 %t49, %t51
  %t53 = zext i1 false to i32
  %t54 = shl i32 %t53, 2
  %t55 = or i32 %t52, %t54
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = zext i1 false to i32
  %t57 = shl i32 %t56, 0
  %t58 = zext i1 false to i32
  %t59 = shl i32 %t58, 1
  %t60 = or i32 %t57, %t59
  %t61 = zext i1 false to i32
  %t62 = shl i32 %t61, 2
  %t63 = or i32 %t60, %t62
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = zext i1 false to i32
  %t65 = shl i32 %t64, 0
  %t66 = zext i1 false to i32
  %t67 = shl i32 %t66, 1
  %t68 = or i32 %t65, %t67
  %t69 = zext i1 false to i32
  %t70 = shl i32 %t69, 2
  %t71 = or i32 %t68, %t70
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = zext i1 false to i32
  %t73 = shl i32 %t72, 0
  %t74 = zext i1 false to i32
  %t75 = shl i32 %t74, 1
  %t76 = or i32 %t73, %t75
  %t77 = zext i1 false to i32
  %t78 = shl i32 %t77, 2
  %t79 = or i32 %t76, %t78
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = zext i1 false to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 false to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 false to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 0
  %t90 = zext i1 false to i32
  %t91 = shl i32 %t90, 1
  %t92 = or i32 %t89, %t91
  %t93 = zext i1 false to i32
  %t94 = shl i32 %t93, 2
  %t95 = or i32 %t92, %t94
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = zext i1 false to i32
  %t97 = shl i32 %t96, 0
  %t98 = zext i1 false to i32
  %t99 = shl i32 %t98, 1
  %t100 = or i32 %t97, %t99
  %t101 = zext i1 false to i32
  %t102 = shl i32 %t101, 2
  %t103 = or i32 %t100, %t102
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = zext i1 false to i32
  %t105 = shl i32 %t104, 0
  %t106 = zext i1 false to i32
  %t107 = shl i32 %t106, 1
  %t108 = or i32 %t105, %t107
  %t109 = zext i1 false to i32
  %t110 = shl i32 %t109, 2
  %t111 = or i32 %t108, %t110
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = zext i1 true to i32
  %t113 = shl i32 %t112, 0
  %t114 = zext i1 true to i32
  %t115 = shl i32 %t114, 1
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 false to i32
  %t118 = shl i32 %t117, 2
  %t119 = or i32 %t116, %t118
  call void @"?told@@YAXH@Z"(i32 %t119)
  %t120 = zext i1 true to i32
  %t121 = shl i32 %t120, 0
  %t122 = zext i1 true to i32
  %t123 = shl i32 %t122, 1
  %t124 = or i32 %t121, %t123
  %t125 = zext i1 false to i32
  %t126 = shl i32 %t125, 2
  %t127 = or i32 %t124, %t126
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = zext i1 false to i32
  %t129 = shl i32 %t128, 0
  %t130 = zext i1 false to i32
  %t131 = shl i32 %t130, 1
  %t132 = or i32 %t129, %t131
  %t133 = zext i1 false to i32
  %t134 = shl i32 %t133, 2
  %t135 = or i32 %t132, %t134
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = zext i1 true to i32
  %t137 = shl i32 %t136, 0
  %t138 = zext i1 true to i32
  %t139 = shl i32 %t138, 1
  %t140 = or i32 %t137, %t139
  %t141 = zext i1 false to i32
  %t142 = shl i32 %t141, 2
  %t143 = or i32 %t140, %t142
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = zext i1 false to i32
  %t145 = shl i32 %t144, 0
  %t146 = zext i1 false to i32
  %t147 = shl i32 %t146, 1
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 false to i32
  %t150 = shl i32 %t149, 2
  %t151 = or i32 %t148, %t150
  call void @"?told@@YAXH@Z"(i32 %t151)
  %t152 = zext i1 false to i32
  %t153 = shl i32 %t152, 0
  %t154 = zext i1 false to i32
  %t155 = shl i32 %t154, 1
  %t156 = or i32 %t153, %t155
  %t157 = zext i1 false to i32
  %t158 = shl i32 %t157, 2
  %t159 = or i32 %t156, %t158
  call void @"?told@@YAXH@Z"(i32 %t159)
  %t160 = zext i1 true to i32
  %t161 = shl i32 %t160, 0
  %t162 = zext i1 true to i32
  %t163 = shl i32 %t162, 1
  %t164 = or i32 %t161, %t163
  %t165 = zext i1 true to i32
  %t166 = shl i32 %t165, 2
  %t167 = or i32 %t164, %t166
  call void @"?told@@YAXH@Z"(i32 %t167)
  %t168 = zext i1 false to i32
  %t169 = shl i32 %t168, 0
  %t170 = zext i1 false to i32
  %t171 = shl i32 %t170, 1
  %t172 = or i32 %t169, %t171
  %t173 = zext i1 false to i32
  %t174 = shl i32 %t173, 2
  %t175 = or i32 %t172, %t174
  call void @"?told@@YAXH@Z"(i32 %t175)
  %t176 = zext i1 false to i32
  %t177 = shl i32 %t176, 0
  %t178 = zext i1 false to i32
  %t179 = shl i32 %t178, 1
  %t180 = or i32 %t177, %t179
  %t181 = zext i1 false to i32
  %t182 = shl i32 %t181, 2
  %t183 = or i32 %t180, %t182
  call void @"?told@@YAXH@Z"(i32 %t183)
  %t184 = zext i1 true to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 true to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 true to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  call void @"?told@@YAXH@Z"(i32 %t191)
  %t192 = zext i1 true to i32
  %t193 = shl i32 %t192, 0
  %t194 = zext i1 true to i32
  %t195 = shl i32 %t194, 1
  %t196 = or i32 %t193, %t195
  %t197 = zext i1 true to i32
  %t198 = shl i32 %t197, 2
  %t199 = or i32 %t196, %t198
  call void @"?told@@YAXH@Z"(i32 %t199)
  %t200 = zext i1 false to i32
  %t201 = shl i32 %t200, 0
  %t202 = zext i1 false to i32
  %t203 = shl i32 %t202, 1
  %t204 = or i32 %t201, %t203
  %t205 = zext i1 false to i32
  %t206 = shl i32 %t205, 2
  %t207 = or i32 %t204, %t206
  call void @"?told@@YAXH@Z"(i32 %t207)
  %t208 = zext i1 true to i32
  %t209 = shl i32 %t208, 0
  %t210 = zext i1 true to i32
  %t211 = shl i32 %t210, 1
  %t212 = or i32 %t209, %t211
  %t213 = zext i1 true to i32
  %t214 = shl i32 %t213, 2
  %t215 = or i32 %t212, %t214
  call void @"?told@@YAXH@Z"(i32 %t215)
  %t216 = zext i1 false to i32
  %t217 = shl i32 %t216, 0
  %t218 = zext i1 false to i32
  %t219 = shl i32 %t218, 1
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 false to i32
  %t222 = shl i32 %t221, 2
  %t223 = or i32 %t220, %t222
  call void @"?told@@YAXH@Z"(i32 %t223)
  %t224 = zext i1 false to i32
  %t225 = shl i32 %t224, 0
  %t226 = zext i1 false to i32
  %t227 = shl i32 %t226, 1
  %t228 = or i32 %t225, %t227
  %t229 = zext i1 false to i32
  %t230 = shl i32 %t229, 2
  %t231 = or i32 %t228, %t230
  call void @"?told@@YAXH@Z"(i32 %t231)
  %t232 = zext i1 true to i32
  %t233 = shl i32 %t232, 0
  %t234 = zext i1 true to i32
  %t235 = shl i32 %t234, 1
  %t236 = or i32 %t233, %t235
  %t237 = zext i1 true to i32
  %t238 = shl i32 %t237, 2
  %t239 = or i32 %t236, %t238
  call void @"?told@@YAXH@Z"(i32 %t239)
  %t240 = zext i1 false to i32
  %t241 = shl i32 %t240, 0
  %t242 = zext i1 false to i32
  %t243 = shl i32 %t242, 1
  %t244 = or i32 %t241, %t243
  %t245 = zext i1 false to i32
  %t246 = shl i32 %t245, 2
  %t247 = or i32 %t244, %t246
  call void @"?told@@YAXH@Z"(i32 %t247)
  %t248 = zext i1 false to i32
  %t249 = shl i32 %t248, 0
  %t250 = zext i1 false to i32
  %t251 = shl i32 %t250, 1
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 2
  %t255 = or i32 %t252, %t254
  call void @"?told@@YAXH@Z"(i32 %t255)
  %t256 = zext i1 false to i32
  %t257 = shl i32 %t256, 0
  %t258 = zext i1 false to i32
  %t259 = shl i32 %t258, 1
  %t260 = or i32 %t257, %t259
  %t261 = zext i1 false to i32
  %t262 = shl i32 %t261, 2
  %t263 = or i32 %t260, %t262
  call void @"?told@@YAXH@Z"(i32 %t263)
  %t264 = zext i1 false to i32
  %t265 = shl i32 %t264, 0
  %t266 = zext i1 false to i32
  %t267 = shl i32 %t266, 1
  %t268 = or i32 %t265, %t267
  %t269 = zext i1 false to i32
  %t270 = shl i32 %t269, 2
  %t271 = or i32 %t268, %t270
  call void @"?told@@YAXH@Z"(i32 %t271)
  %t272 = zext i1 false to i32
  %t273 = shl i32 %t272, 0
  %t274 = zext i1 false to i32
  %t275 = shl i32 %t274, 1
  %t276 = or i32 %t273, %t275
  %t277 = zext i1 false to i32
  %t278 = shl i32 %t277, 2
  %t279 = or i32 %t276, %t278
  call void @"?told@@YAXH@Z"(i32 %t279)
  %t280 = zext i1 false to i32
  %t281 = shl i32 %t280, 0
  %t282 = zext i1 false to i32
  %t283 = shl i32 %t282, 1
  %t284 = or i32 %t281, %t283
  %t285 = zext i1 false to i32
  %t286 = shl i32 %t285, 2
  %t287 = or i32 %t284, %t286
  call void @"?told@@YAXH@Z"(i32 %t287)
  %t288 = zext i1 false to i32
  %t289 = shl i32 %t288, 0
  %t290 = zext i1 false to i32
  %t291 = shl i32 %t290, 1
  %t292 = or i32 %t289, %t291
  %t293 = zext i1 false to i32
  %t294 = shl i32 %t293, 2
  %t295 = or i32 %t292, %t294
  call void @"?told@@YAXH@Z"(i32 %t295)
  %t296 = zext i1 false to i32
  %t297 = shl i32 %t296, 0
  %t298 = zext i1 false to i32
  %t299 = shl i32 %t298, 1
  %t300 = or i32 %t297, %t299
  %t301 = zext i1 false to i32
  %t302 = shl i32 %t301, 2
  %t303 = or i32 %t300, %t302
  call void @"?told@@YAXH@Z"(i32 %t303)
  %t304 = zext i1 false to i32
  %t305 = shl i32 %t304, 0
  %t306 = zext i1 false to i32
  %t307 = shl i32 %t306, 1
  %t308 = or i32 %t305, %t307
  %t309 = zext i1 false to i32
  %t310 = shl i32 %t309, 2
  %t311 = or i32 %t308, %t310
  call void @"?told@@YAXH@Z"(i32 %t311)
  %t312 = zext i1 false to i32
  %t313 = shl i32 %t312, 0
  %t314 = zext i1 false to i32
  %t315 = shl i32 %t314, 1
  %t316 = or i32 %t313, %t315
  %t317 = zext i1 false to i32
  %t318 = shl i32 %t317, 2
  %t319 = or i32 %t316, %t318
  call void @"?told@@YAXH@Z"(i32 %t319)
  ret void
}

define internal void @"?part2@@YAXXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 0
  %t2 = zext i1 false to i32
  %t3 = shl i32 %t2, 1
  %t4 = or i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 true to i32
  %t9 = shl i32 %t8, 0
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 1
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 2
  %t15 = or i32 %t12, %t14
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 0
  %t18 = zext i1 false to i32
  %t19 = shl i32 %t18, 1
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 2
  %t23 = or i32 %t20, %t22
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 false to i32
  %t25 = shl i32 %t24, 0
  %t26 = zext i1 false to i32
  %t27 = shl i32 %t26, 1
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 false to i32
  %t30 = shl i32 %t29, 2
  %t31 = or i32 %t28, %t30
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 0
  %t34 = zext i1 false to i32
  %t35 = shl i32 %t34, 1
  %t36 = or i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = shl i32 %t37, 2
  %t39 = or i32 %t36, %t38
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = zext i1 true to i32
  %t41 = shl i32 %t40, 0
  %t42 = zext i1 true to i32
  %t43 = shl i32 %t42, 1
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 true to i32
  %t46 = shl i32 %t45, 2
  %t47 = or i32 %t44, %t46
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = zext i1 true to i32
  %t49 = shl i32 %t48, 0
  %t50 = zext i1 true to i32
  %t51 = shl i32 %t50, 1
  %t52 = or i32 %t49, %t51
  %t53 = zext i1 false to i32
  %t54 = shl i32 %t53, 2
  %t55 = or i32 %t52, %t54
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = zext i1 false to i32
  %t57 = shl i32 %t56, 0
  %t58 = zext i1 false to i32
  %t59 = shl i32 %t58, 1
  %t60 = or i32 %t57, %t59
  %t61 = zext i1 false to i32
  %t62 = shl i32 %t61, 2
  %t63 = or i32 %t60, %t62
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = zext i1 true to i32
  %t65 = shl i32 %t64, 0
  %t66 = zext i1 true to i32
  %t67 = shl i32 %t66, 1
  %t68 = or i32 %t65, %t67
  %t69 = zext i1 true to i32
  %t70 = shl i32 %t69, 2
  %t71 = or i32 %t68, %t70
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = zext i1 true to i32
  %t73 = shl i32 %t72, 0
  %t74 = zext i1 true to i32
  %t75 = shl i32 %t74, 1
  %t76 = or i32 %t73, %t75
  %t77 = zext i1 true to i32
  %t78 = shl i32 %t77, 2
  %t79 = or i32 %t76, %t78
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = zext i1 false to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 false to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 false to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = zext i1 true to i32
  %t89 = shl i32 %t88, 0
  %t90 = zext i1 true to i32
  %t91 = shl i32 %t90, 1
  %t92 = or i32 %t89, %t91
  %t93 = zext i1 true to i32
  %t94 = shl i32 %t93, 2
  %t95 = or i32 %t92, %t94
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = zext i1 false to i32
  %t97 = shl i32 %t96, 0
  %t98 = zext i1 false to i32
  %t99 = shl i32 %t98, 1
  %t100 = or i32 %t97, %t99
  %t101 = zext i1 false to i32
  %t102 = shl i32 %t101, 2
  %t103 = or i32 %t100, %t102
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = zext i1 false to i32
  %t105 = shl i32 %t104, 0
  %t106 = zext i1 false to i32
  %t107 = shl i32 %t106, 1
  %t108 = or i32 %t105, %t107
  %t109 = zext i1 false to i32
  %t110 = shl i32 %t109, 2
  %t111 = or i32 %t108, %t110
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = zext i1 true to i32
  %t113 = shl i32 %t112, 0
  %t114 = zext i1 true to i32
  %t115 = shl i32 %t114, 1
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 true to i32
  %t118 = shl i32 %t117, 2
  %t119 = or i32 %t116, %t118
  call void @"?told@@YAXH@Z"(i32 %t119)
  %t120 = zext i1 false to i32
  %t121 = shl i32 %t120, 0
  %t122 = zext i1 false to i32
  %t123 = shl i32 %t122, 1
  %t124 = or i32 %t121, %t123
  %t125 = zext i1 false to i32
  %t126 = shl i32 %t125, 2
  %t127 = or i32 %t124, %t126
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = zext i1 false to i32
  %t129 = shl i32 %t128, 0
  %t130 = zext i1 false to i32
  %t131 = shl i32 %t130, 1
  %t132 = or i32 %t129, %t131
  %t133 = zext i1 false to i32
  %t134 = shl i32 %t133, 2
  %t135 = or i32 %t132, %t134
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = zext i1 false to i32
  %t137 = shl i32 %t136, 0
  %t138 = zext i1 false to i32
  %t139 = shl i32 %t138, 1
  %t140 = or i32 %t137, %t139
  %t141 = zext i1 false to i32
  %t142 = shl i32 %t141, 2
  %t143 = or i32 %t140, %t142
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = zext i1 false to i32
  %t145 = shl i32 %t144, 0
  %t146 = zext i1 false to i32
  %t147 = shl i32 %t146, 1
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 false to i32
  %t150 = shl i32 %t149, 2
  %t151 = or i32 %t148, %t150
  call void @"?told@@YAXH@Z"(i32 %t151)
  %t152 = zext i1 false to i32
  %t153 = shl i32 %t152, 0
  %t154 = zext i1 false to i32
  %t155 = shl i32 %t154, 1
  %t156 = or i32 %t153, %t155
  %t157 = zext i1 false to i32
  %t158 = shl i32 %t157, 2
  %t159 = or i32 %t156, %t158
  call void @"?told@@YAXH@Z"(i32 %t159)
  %t160 = zext i1 false to i32
  %t161 = shl i32 %t160, 0
  %t162 = zext i1 false to i32
  %t163 = shl i32 %t162, 1
  %t164 = or i32 %t161, %t163
  %t165 = zext i1 false to i32
  %t166 = shl i32 %t165, 2
  %t167 = or i32 %t164, %t166
  call void @"?told@@YAXH@Z"(i32 %t167)
  %t168 = zext i1 false to i32
  %t169 = shl i32 %t168, 0
  %t170 = zext i1 false to i32
  %t171 = shl i32 %t170, 1
  %t172 = or i32 %t169, %t171
  %t173 = zext i1 false to i32
  %t174 = shl i32 %t173, 2
  %t175 = or i32 %t172, %t174
  call void @"?told@@YAXH@Z"(i32 %t175)
  %t176 = zext i1 false to i32
  %t177 = shl i32 %t176, 0
  %t178 = zext i1 false to i32
  %t179 = shl i32 %t178, 1
  %t180 = or i32 %t177, %t179
  %t181 = zext i1 false to i32
  %t182 = shl i32 %t181, 2
  %t183 = or i32 %t180, %t182
  call void @"?told@@YAXH@Z"(i32 %t183)
  %t184 = zext i1 false to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 false to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 false to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  call void @"?told@@YAXH@Z"(i32 %t191)
  %t192 = zext i1 false to i32
  %t193 = shl i32 %t192, 0
  %t194 = zext i1 false to i32
  %t195 = shl i32 %t194, 1
  %t196 = or i32 %t193, %t195
  %t197 = zext i1 false to i32
  %t198 = shl i32 %t197, 2
  %t199 = or i32 %t196, %t198
  call void @"?told@@YAXH@Z"(i32 %t199)
  %t200 = zext i1 false to i32
  %t201 = shl i32 %t200, 0
  %t202 = zext i1 false to i32
  %t203 = shl i32 %t202, 1
  %t204 = or i32 %t201, %t203
  %t205 = zext i1 false to i32
  %t206 = shl i32 %t205, 2
  %t207 = or i32 %t204, %t206
  call void @"?told@@YAXH@Z"(i32 %t207)
  %t208 = zext i1 true to i32
  %t209 = shl i32 %t208, 0
  %t210 = zext i1 true to i32
  %t211 = shl i32 %t210, 1
  %t212 = or i32 %t209, %t211
  %t213 = zext i1 false to i32
  %t214 = shl i32 %t213, 2
  %t215 = or i32 %t212, %t214
  call void @"?told@@YAXH@Z"(i32 %t215)
  %t216 = zext i1 true to i32
  %t217 = shl i32 %t216, 0
  %t218 = zext i1 true to i32
  %t219 = shl i32 %t218, 1
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 true to i32
  %t222 = shl i32 %t221, 2
  %t223 = or i32 %t220, %t222
  call void @"?told@@YAXH@Z"(i32 %t223)
  %t224 = zext i1 true to i32
  %t225 = shl i32 %t224, 0
  %t226 = zext i1 true to i32
  %t227 = shl i32 %t226, 1
  %t228 = or i32 %t225, %t227
  %t229 = zext i1 false to i32
  %t230 = shl i32 %t229, 2
  %t231 = or i32 %t228, %t230
  call void @"?told@@YAXH@Z"(i32 %t231)
  %t232 = zext i1 true to i32
  %t233 = shl i32 %t232, 0
  %t234 = zext i1 true to i32
  %t235 = shl i32 %t234, 1
  %t236 = or i32 %t233, %t235
  %t237 = zext i1 true to i32
  %t238 = shl i32 %t237, 2
  %t239 = or i32 %t236, %t238
  call void @"?told@@YAXH@Z"(i32 %t239)
  %t240 = zext i1 false to i32
  %t241 = shl i32 %t240, 0
  %t242 = zext i1 false to i32
  %t243 = shl i32 %t242, 1
  %t244 = or i32 %t241, %t243
  %t245 = zext i1 false to i32
  %t246 = shl i32 %t245, 2
  %t247 = or i32 %t244, %t246
  call void @"?told@@YAXH@Z"(i32 %t247)
  %t248 = zext i1 false to i32
  %t249 = shl i32 %t248, 0
  %t250 = zext i1 false to i32
  %t251 = shl i32 %t250, 1
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 2
  %t255 = or i32 %t252, %t254
  call void @"?told@@YAXH@Z"(i32 %t255)
  %t256 = zext i1 true to i32
  %t257 = shl i32 %t256, 0
  %t258 = zext i1 true to i32
  %t259 = shl i32 %t258, 1
  %t260 = or i32 %t257, %t259
  %t261 = zext i1 true to i32
  %t262 = shl i32 %t261, 2
  %t263 = or i32 %t260, %t262
  call void @"?told@@YAXH@Z"(i32 %t263)
  %t264 = zext i1 true to i32
  %t265 = shl i32 %t264, 0
  %t266 = zext i1 true to i32
  %t267 = shl i32 %t266, 1
  %t268 = or i32 %t265, %t267
  %t269 = zext i1 false to i32
  %t270 = shl i32 %t269, 2
  %t271 = or i32 %t268, %t270
  call void @"?told@@YAXH@Z"(i32 %t271)
  %t272 = zext i1 false to i32
  %t273 = shl i32 %t272, 0
  %t274 = zext i1 false to i32
  %t275 = shl i32 %t274, 1
  %t276 = or i32 %t273, %t275
  %t277 = zext i1 false to i32
  %t278 = shl i32 %t277, 2
  %t279 = or i32 %t276, %t278
  call void @"?told@@YAXH@Z"(i32 %t279)
  %t280 = zext i1 true to i32
  %t281 = shl i32 %t280, 0
  %t282 = zext i1 true to i32
  %t283 = shl i32 %t282, 1
  %t284 = or i32 %t281, %t283
  %t285 = zext i1 false to i32
  %t286 = shl i32 %t285, 2
  %t287 = or i32 %t284, %t286
  call void @"?told@@YAXH@Z"(i32 %t287)
  %t288 = zext i1 true to i32
  %t289 = shl i32 %t288, 0
  %t290 = zext i1 true to i32
  %t291 = shl i32 %t290, 1
  %t292 = or i32 %t289, %t291
  %t293 = zext i1 true to i32
  %t294 = shl i32 %t293, 2
  %t295 = or i32 %t292, %t294
  call void @"?told@@YAXH@Z"(i32 %t295)
  %t296 = zext i1 true to i32
  %t297 = shl i32 %t296, 0
  %t298 = zext i1 true to i32
  %t299 = shl i32 %t298, 1
  %t300 = or i32 %t297, %t299
  %t301 = zext i1 false to i32
  %t302 = shl i32 %t301, 2
  %t303 = or i32 %t300, %t302
  call void @"?told@@YAXH@Z"(i32 %t303)
  %t304 = zext i1 true to i32
  %t305 = shl i32 %t304, 0
  %t306 = zext i1 true to i32
  %t307 = shl i32 %t306, 1
  %t308 = or i32 %t305, %t307
  %t309 = zext i1 true to i32
  %t310 = shl i32 %t309, 2
  %t311 = or i32 %t308, %t310
  call void @"?told@@YAXH@Z"(i32 %t311)
  %t312 = zext i1 false to i32
  %t313 = shl i32 %t312, 0
  %t314 = zext i1 false to i32
  %t315 = shl i32 %t314, 1
  %t316 = or i32 %t313, %t315
  %t317 = zext i1 false to i32
  %t318 = shl i32 %t317, 2
  %t319 = or i32 %t316, %t318
  call void @"?told@@YAXH@Z"(i32 %t319)
  ret void
}

define internal void @"?part3@@YAXXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 0
  %t2 = zext i1 false to i32
  %t3 = shl i32 %t2, 1
  %t4 = or i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 true to i32
  %t9 = shl i32 %t8, 0
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 1
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 2
  %t15 = or i32 %t12, %t14
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 0
  %t18 = zext i1 true to i32
  %t19 = shl i32 %t18, 1
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 2
  %t23 = or i32 %t20, %t22
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 false to i32
  %t25 = shl i32 %t24, 0
  %t26 = zext i1 false to i32
  %t27 = shl i32 %t26, 1
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 false to i32
  %t30 = shl i32 %t29, 2
  %t31 = or i32 %t28, %t30
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 true to i32
  %t33 = shl i32 %t32, 0
  %t34 = zext i1 true to i32
  %t35 = shl i32 %t34, 1
  %t36 = or i32 %t33, %t35
  %t37 = zext i1 true to i32
  %t38 = shl i32 %t37, 2
  %t39 = or i32 %t36, %t38
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = zext i1 true to i32
  %t41 = shl i32 %t40, 0
  %t42 = zext i1 true to i32
  %t43 = shl i32 %t42, 1
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 true to i32
  %t46 = shl i32 %t45, 2
  %t47 = or i32 %t44, %t46
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = zext i1 false to i32
  %t49 = shl i32 %t48, 0
  %t50 = zext i1 false to i32
  %t51 = shl i32 %t50, 1
  %t52 = or i32 %t49, %t51
  %t53 = zext i1 false to i32
  %t54 = shl i32 %t53, 2
  %t55 = or i32 %t52, %t54
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = zext i1 true to i32
  %t57 = shl i32 %t56, 0
  %t58 = zext i1 true to i32
  %t59 = shl i32 %t58, 1
  %t60 = or i32 %t57, %t59
  %t61 = zext i1 true to i32
  %t62 = shl i32 %t61, 2
  %t63 = or i32 %t60, %t62
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = zext i1 false to i32
  %t65 = shl i32 %t64, 0
  %t66 = zext i1 false to i32
  %t67 = shl i32 %t66, 1
  %t68 = or i32 %t65, %t67
  %t69 = zext i1 false to i32
  %t70 = shl i32 %t69, 2
  %t71 = or i32 %t68, %t70
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = zext i1 false to i32
  %t73 = shl i32 %t72, 0
  %t74 = zext i1 false to i32
  %t75 = shl i32 %t74, 1
  %t76 = or i32 %t73, %t75
  %t77 = zext i1 false to i32
  %t78 = shl i32 %t77, 2
  %t79 = or i32 %t76, %t78
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = zext i1 true to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 true to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 true to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 0
  %t90 = zext i1 false to i32
  %t91 = shl i32 %t90, 1
  %t92 = or i32 %t89, %t91
  %t93 = zext i1 false to i32
  %t94 = shl i32 %t93, 2
  %t95 = or i32 %t92, %t94
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = zext i1 false to i32
  %t97 = shl i32 %t96, 0
  %t98 = zext i1 false to i32
  %t99 = shl i32 %t98, 1
  %t100 = or i32 %t97, %t99
  %t101 = zext i1 false to i32
  %t102 = shl i32 %t101, 2
  %t103 = or i32 %t100, %t102
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = zext i1 true to i32
  %t105 = shl i32 %t104, 0
  %t106 = zext i1 true to i32
  %t107 = shl i32 %t106, 1
  %t108 = or i32 %t105, %t107
  %t109 = zext i1 false to i32
  %t110 = shl i32 %t109, 2
  %t111 = or i32 %t108, %t110
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = zext i1 true to i32
  %t113 = shl i32 %t112, 0
  %t114 = zext i1 true to i32
  %t115 = shl i32 %t114, 1
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 false to i32
  %t118 = shl i32 %t117, 2
  %t119 = or i32 %t116, %t118
  call void @"?told@@YAXH@Z"(i32 %t119)
  %t120 = zext i1 false to i32
  %t121 = shl i32 %t120, 0
  %t122 = zext i1 false to i32
  %t123 = shl i32 %t122, 1
  %t124 = or i32 %t121, %t123
  %t125 = zext i1 false to i32
  %t126 = shl i32 %t125, 2
  %t127 = or i32 %t124, %t126
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = zext i1 true to i32
  %t129 = shl i32 %t128, 0
  %t130 = zext i1 true to i32
  %t131 = shl i32 %t130, 1
  %t132 = or i32 %t129, %t131
  %t133 = zext i1 false to i32
  %t134 = shl i32 %t133, 2
  %t135 = or i32 %t132, %t134
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = zext i1 false to i32
  %t137 = shl i32 %t136, 0
  %t138 = zext i1 false to i32
  %t139 = shl i32 %t138, 1
  %t140 = or i32 %t137, %t139
  %t141 = zext i1 false to i32
  %t142 = shl i32 %t141, 2
  %t143 = or i32 %t140, %t142
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = zext i1 false to i32
  %t145 = shl i32 %t144, 0
  %t146 = zext i1 false to i32
  %t147 = shl i32 %t146, 1
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 false to i32
  %t150 = shl i32 %t149, 2
  %t151 = or i32 %t148, %t150
  call void @"?told@@YAXH@Z"(i32 %t151)
  %t152 = zext i1 true to i32
  %t153 = shl i32 %t152, 0
  %t154 = zext i1 true to i32
  %t155 = shl i32 %t154, 1
  %t156 = or i32 %t153, %t155
  %t157 = zext i1 true to i32
  %t158 = shl i32 %t157, 2
  %t159 = or i32 %t156, %t158
  call void @"?told@@YAXH@Z"(i32 %t159)
  %t160 = zext i1 true to i32
  %t161 = shl i32 %t160, 0
  %t162 = zext i1 true to i32
  %t163 = shl i32 %t162, 1
  %t164 = or i32 %t161, %t163
  %t165 = zext i1 false to i32
  %t166 = shl i32 %t165, 2
  %t167 = or i32 %t164, %t166
  call void @"?told@@YAXH@Z"(i32 %t167)
  %t168 = zext i1 false to i32
  %t169 = shl i32 %t168, 0
  %t170 = zext i1 false to i32
  %t171 = shl i32 %t170, 1
  %t172 = or i32 %t169, %t171
  %t173 = zext i1 false to i32
  %t174 = shl i32 %t173, 2
  %t175 = or i32 %t172, %t174
  call void @"?told@@YAXH@Z"(i32 %t175)
  %t176 = zext i1 true to i32
  %t177 = shl i32 %t176, 0
  %t178 = zext i1 true to i32
  %t179 = shl i32 %t178, 1
  %t180 = or i32 %t177, %t179
  %t181 = zext i1 false to i32
  %t182 = shl i32 %t181, 2
  %t183 = or i32 %t180, %t182
  call void @"?told@@YAXH@Z"(i32 %t183)
  %t184 = zext i1 true to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 true to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 false to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  call void @"?told@@YAXH@Z"(i32 %t191)
  %t192 = zext i1 false to i32
  %t193 = shl i32 %t192, 0
  %t194 = zext i1 false to i32
  %t195 = shl i32 %t194, 1
  %t196 = or i32 %t193, %t195
  %t197 = zext i1 false to i32
  %t198 = shl i32 %t197, 2
  %t199 = or i32 %t196, %t198
  call void @"?told@@YAXH@Z"(i32 %t199)
  %t200 = zext i1 true to i32
  %t201 = shl i32 %t200, 0
  %t202 = zext i1 true to i32
  %t203 = shl i32 %t202, 1
  %t204 = or i32 %t201, %t203
  %t205 = zext i1 false to i32
  %t206 = shl i32 %t205, 2
  %t207 = or i32 %t204, %t206
  call void @"?told@@YAXH@Z"(i32 %t207)
  %t208 = zext i1 false to i32
  %t209 = shl i32 %t208, 0
  %t210 = zext i1 false to i32
  %t211 = shl i32 %t210, 1
  %t212 = or i32 %t209, %t211
  %t213 = zext i1 false to i32
  %t214 = shl i32 %t213, 2
  %t215 = or i32 %t212, %t214
  call void @"?told@@YAXH@Z"(i32 %t215)
  %t216 = zext i1 false to i32
  %t217 = shl i32 %t216, 0
  %t218 = zext i1 false to i32
  %t219 = shl i32 %t218, 1
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 false to i32
  %t222 = shl i32 %t221, 2
  %t223 = or i32 %t220, %t222
  call void @"?told@@YAXH@Z"(i32 %t223)
  %t224 = zext i1 true to i32
  %t225 = shl i32 %t224, 0
  %t226 = zext i1 true to i32
  %t227 = shl i32 %t226, 1
  %t228 = or i32 %t225, %t227
  %t229 = zext i1 true to i32
  %t230 = shl i32 %t229, 2
  %t231 = or i32 %t228, %t230
  call void @"?told@@YAXH@Z"(i32 %t231)
  %t232 = zext i1 true to i32
  %t233 = shl i32 %t232, 0
  %t234 = zext i1 true to i32
  %t235 = shl i32 %t234, 1
  %t236 = or i32 %t233, %t235
  %t237 = zext i1 false to i32
  %t238 = shl i32 %t237, 2
  %t239 = or i32 %t236, %t238
  call void @"?told@@YAXH@Z"(i32 %t239)
  %t240 = zext i1 false to i32
  %t241 = shl i32 %t240, 0
  %t242 = zext i1 false to i32
  %t243 = shl i32 %t242, 1
  %t244 = or i32 %t241, %t243
  %t245 = zext i1 false to i32
  %t246 = shl i32 %t245, 2
  %t247 = or i32 %t244, %t246
  call void @"?told@@YAXH@Z"(i32 %t247)
  %t248 = zext i1 true to i32
  %t249 = shl i32 %t248, 0
  %t250 = zext i1 true to i32
  %t251 = shl i32 %t250, 1
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 2
  %t255 = or i32 %t252, %t254
  call void @"?told@@YAXH@Z"(i32 %t255)
  %t256 = zext i1 false to i32
  %t257 = shl i32 %t256, 0
  %t258 = zext i1 false to i32
  %t259 = shl i32 %t258, 1
  %t260 = or i32 %t257, %t259
  %t261 = zext i1 false to i32
  %t262 = shl i32 %t261, 2
  %t263 = or i32 %t260, %t262
  call void @"?told@@YAXH@Z"(i32 %t263)
  %t264 = zext i1 false to i32
  %t265 = shl i32 %t264, 0
  %t266 = zext i1 false to i32
  %t267 = shl i32 %t266, 1
  %t268 = or i32 %t265, %t267
  %t269 = zext i1 false to i32
  %t270 = shl i32 %t269, 2
  %t271 = or i32 %t268, %t270
  call void @"?told@@YAXH@Z"(i32 %t271)
  %t272 = zext i1 false to i32
  %t273 = shl i32 %t272, 0
  %t274 = zext i1 false to i32
  %t275 = shl i32 %t274, 1
  %t276 = or i32 %t273, %t275
  %t277 = zext i1 false to i32
  %t278 = shl i32 %t277, 2
  %t279 = or i32 %t276, %t278
  call void @"?told@@YAXH@Z"(i32 %t279)
  %t280 = zext i1 false to i32
  %t281 = shl i32 %t280, 0
  %t282 = zext i1 false to i32
  %t283 = shl i32 %t282, 1
  %t284 = or i32 %t281, %t283
  %t285 = zext i1 false to i32
  %t286 = shl i32 %t285, 2
  %t287 = or i32 %t284, %t286
  call void @"?told@@YAXH@Z"(i32 %t287)
  %t288 = zext i1 false to i32
  %t289 = shl i32 %t288, 0
  %t290 = zext i1 false to i32
  %t291 = shl i32 %t290, 1
  %t292 = or i32 %t289, %t291
  %t293 = zext i1 false to i32
  %t294 = shl i32 %t293, 2
  %t295 = or i32 %t292, %t294
  call void @"?told@@YAXH@Z"(i32 %t295)
  %t296 = zext i1 true to i32
  %t297 = shl i32 %t296, 0
  %t298 = zext i1 true to i32
  %t299 = shl i32 %t298, 1
  %t300 = or i32 %t297, %t299
  %t301 = zext i1 true to i32
  %t302 = shl i32 %t301, 2
  %t303 = or i32 %t300, %t302
  call void @"?told@@YAXH@Z"(i32 %t303)
  %t304 = zext i1 true to i32
  %t305 = shl i32 %t304, 0
  %t306 = zext i1 true to i32
  %t307 = shl i32 %t306, 1
  %t308 = or i32 %t305, %t307
  %t309 = zext i1 false to i32
  %t310 = shl i32 %t309, 2
  %t311 = or i32 %t308, %t310
  call void @"?told@@YAXH@Z"(i32 %t311)
  %t312 = zext i1 false to i32
  %t313 = shl i32 %t312, 0
  %t314 = zext i1 false to i32
  %t315 = shl i32 %t314, 1
  %t316 = or i32 %t313, %t315
  %t317 = zext i1 false to i32
  %t318 = shl i32 %t317, 2
  %t319 = or i32 %t316, %t318
  call void @"?told@@YAXH@Z"(i32 %t319)
  ret void
}

define internal void @"?part4@@YAXXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 0
  %t2 = zext i1 true to i32
  %t3 = shl i32 %t2, 1
  %t4 = or i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 true to i32
  %t9 = shl i32 %t8, 0
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 1
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 2
  %t15 = or i32 %t12, %t14
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 0
  %t18 = zext i1 false to i32
  %t19 = shl i32 %t18, 1
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 2
  %t23 = or i32 %t20, %t22
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 true to i32
  %t25 = shl i32 %t24, 0
  %t26 = zext i1 true to i32
  %t27 = shl i32 %t26, 1
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 true to i32
  %t30 = shl i32 %t29, 2
  %t31 = or i32 %t28, %t30
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 0
  %t34 = zext i1 false to i32
  %t35 = shl i32 %t34, 1
  %t36 = or i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = shl i32 %t37, 2
  %t39 = or i32 %t36, %t38
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = zext i1 false to i32
  %t41 = shl i32 %t40, 0
  %t42 = zext i1 false to i32
  %t43 = shl i32 %t42, 1
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 false to i32
  %t46 = shl i32 %t45, 2
  %t47 = or i32 %t44, %t46
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = zext i1 true to i32
  %t49 = shl i32 %t48, 0
  %t50 = zext i1 true to i32
  %t51 = shl i32 %t50, 1
  %t52 = or i32 %t49, %t51
  %t53 = zext i1 true to i32
  %t54 = shl i32 %t53, 2
  %t55 = or i32 %t52, %t54
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = zext i1 false to i32
  %t57 = shl i32 %t56, 0
  %t58 = zext i1 false to i32
  %t59 = shl i32 %t58, 1
  %t60 = or i32 %t57, %t59
  %t61 = zext i1 false to i32
  %t62 = shl i32 %t61, 2
  %t63 = or i32 %t60, %t62
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = zext i1 false to i32
  %t65 = shl i32 %t64, 0
  %t66 = zext i1 false to i32
  %t67 = shl i32 %t66, 1
  %t68 = or i32 %t65, %t67
  %t69 = zext i1 false to i32
  %t70 = shl i32 %t69, 2
  %t71 = or i32 %t68, %t70
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = zext i1 true to i32
  %t73 = shl i32 %t72, 0
  %t74 = zext i1 true to i32
  %t75 = shl i32 %t74, 1
  %t76 = or i32 %t73, %t75
  %t77 = zext i1 true to i32
  %t78 = shl i32 %t77, 2
  %t79 = or i32 %t76, %t78
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = zext i1 true to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 true to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 true to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 0
  %t90 = zext i1 false to i32
  %t91 = shl i32 %t90, 1
  %t92 = or i32 %t89, %t91
  %t93 = zext i1 false to i32
  %t94 = shl i32 %t93, 2
  %t95 = or i32 %t92, %t94
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = zext i1 true to i32
  %t97 = shl i32 %t96, 0
  %t98 = zext i1 true to i32
  %t99 = shl i32 %t98, 1
  %t100 = or i32 %t97, %t99
  %t101 = zext i1 true to i32
  %t102 = shl i32 %t101, 2
  %t103 = or i32 %t100, %t102
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = zext i1 false to i32
  %t105 = shl i32 %t104, 0
  %t106 = zext i1 false to i32
  %t107 = shl i32 %t106, 1
  %t108 = or i32 %t105, %t107
  %t109 = zext i1 false to i32
  %t110 = shl i32 %t109, 2
  %t111 = or i32 %t108, %t110
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = zext i1 false to i32
  %t113 = shl i32 %t112, 0
  %t114 = zext i1 false to i32
  %t115 = shl i32 %t114, 1
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 false to i32
  %t118 = shl i32 %t117, 2
  %t119 = or i32 %t116, %t118
  call void @"?told@@YAXH@Z"(i32 %t119)
  %t120 = zext i1 true to i32
  %t121 = shl i32 %t120, 0
  %t122 = zext i1 true to i32
  %t123 = shl i32 %t122, 1
  %t124 = or i32 %t121, %t123
  %t125 = zext i1 true to i32
  %t126 = shl i32 %t125, 2
  %t127 = or i32 %t124, %t126
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = zext i1 false to i32
  %t129 = shl i32 %t128, 0
  %t130 = zext i1 false to i32
  %t131 = shl i32 %t130, 1
  %t132 = or i32 %t129, %t131
  %t133 = zext i1 false to i32
  %t134 = shl i32 %t133, 2
  %t135 = or i32 %t132, %t134
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = zext i1 false to i32
  %t137 = shl i32 %t136, 0
  %t138 = zext i1 false to i32
  %t139 = shl i32 %t138, 1
  %t140 = or i32 %t137, %t139
  %t141 = zext i1 false to i32
  %t142 = shl i32 %t141, 2
  %t143 = or i32 %t140, %t142
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = zext i1 false to i32
  %t145 = shl i32 %t144, 0
  %t146 = zext i1 false to i32
  %t147 = shl i32 %t146, 1
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 false to i32
  %t150 = shl i32 %t149, 2
  %t151 = or i32 %t148, %t150
  call void @"?told@@YAXH@Z"(i32 %t151)
  %t152 = zext i1 false to i32
  %t153 = shl i32 %t152, 0
  %t154 = zext i1 false to i32
  %t155 = shl i32 %t154, 1
  %t156 = or i32 %t153, %t155
  %t157 = zext i1 false to i32
  %t158 = shl i32 %t157, 2
  %t159 = or i32 %t156, %t158
  call void @"?told@@YAXH@Z"(i32 %t159)
  %t160 = zext i1 false to i32
  %t161 = shl i32 %t160, 0
  %t162 = zext i1 false to i32
  %t163 = shl i32 %t162, 1
  %t164 = or i32 %t161, %t163
  %t165 = zext i1 false to i32
  %t166 = shl i32 %t165, 2
  %t167 = or i32 %t164, %t166
  call void @"?told@@YAXH@Z"(i32 %t167)
  %t168 = zext i1 false to i32
  %t169 = shl i32 %t168, 0
  %t170 = zext i1 false to i32
  %t171 = shl i32 %t170, 1
  %t172 = or i32 %t169, %t171
  %t173 = zext i1 false to i32
  %t174 = shl i32 %t173, 2
  %t175 = or i32 %t172, %t174
  call void @"?told@@YAXH@Z"(i32 %t175)
  %t176 = zext i1 false to i32
  %t177 = shl i32 %t176, 0
  %t178 = zext i1 false to i32
  %t179 = shl i32 %t178, 1
  %t180 = or i32 %t177, %t179
  %t181 = zext i1 false to i32
  %t182 = shl i32 %t181, 2
  %t183 = or i32 %t180, %t182
  call void @"?told@@YAXH@Z"(i32 %t183)
  %t184 = zext i1 false to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 false to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 false to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  call void @"?told@@YAXH@Z"(i32 %t191)
  %t192 = zext i1 false to i32
  %t193 = shl i32 %t192, 0
  %t194 = zext i1 false to i32
  %t195 = shl i32 %t194, 1
  %t196 = or i32 %t193, %t195
  %t197 = zext i1 false to i32
  %t198 = shl i32 %t197, 2
  %t199 = or i32 %t196, %t198
  call void @"?told@@YAXH@Z"(i32 %t199)
  %t200 = zext i1 false to i32
  %t201 = shl i32 %t200, 0
  %t202 = zext i1 false to i32
  %t203 = shl i32 %t202, 1
  %t204 = or i32 %t201, %t203
  %t205 = zext i1 false to i32
  %t206 = shl i32 %t205, 2
  %t207 = or i32 %t204, %t206
  call void @"?told@@YAXH@Z"(i32 %t207)
  %t208 = zext i1 false to i32
  %t209 = shl i32 %t208, 0
  %t210 = zext i1 false to i32
  %t211 = shl i32 %t210, 1
  %t212 = or i32 %t209, %t211
  %t213 = zext i1 false to i32
  %t214 = shl i32 %t213, 2
  %t215 = or i32 %t212, %t214
  call void @"?told@@YAXH@Z"(i32 %t215)
  %t216 = zext i1 false to i32
  %t217 = shl i32 %t216, 0
  %t218 = zext i1 false to i32
  %t219 = shl i32 %t218, 1
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 false to i32
  %t222 = shl i32 %t221, 2
  %t223 = or i32 %t220, %t222
  call void @"?told@@YAXH@Z"(i32 %t223)
  %t224 = zext i1 false to i32
  %t225 = shl i32 %t224, 0
  %t226 = zext i1 false to i32
  %t227 = shl i32 %t226, 1
  %t228 = or i32 %t225, %t227
  %t229 = zext i1 false to i32
  %t230 = shl i32 %t229, 2
  %t231 = or i32 %t228, %t230
  call void @"?told@@YAXH@Z"(i32 %t231)
  %t232 = zext i1 false to i32
  %t233 = shl i32 %t232, 0
  %t234 = zext i1 false to i32
  %t235 = shl i32 %t234, 1
  %t236 = or i32 %t233, %t235
  %t237 = zext i1 false to i32
  %t238 = shl i32 %t237, 2
  %t239 = or i32 %t236, %t238
  call void @"?told@@YAXH@Z"(i32 %t239)
  %t240 = zext i1 false to i32
  %t241 = shl i32 %t240, 0
  %t242 = zext i1 false to i32
  %t243 = shl i32 %t242, 1
  %t244 = or i32 %t241, %t243
  %t245 = zext i1 false to i32
  %t246 = shl i32 %t245, 2
  %t247 = or i32 %t244, %t246
  call void @"?told@@YAXH@Z"(i32 %t247)
  %t248 = zext i1 true to i32
  %t249 = shl i32 %t248, 0
  %t250 = zext i1 true to i32
  %t251 = shl i32 %t250, 1
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 2
  %t255 = or i32 %t252, %t254
  call void @"?told@@YAXH@Z"(i32 %t255)
  %t256 = zext i1 false to i32
  %t257 = shl i32 %t256, 0
  %t258 = zext i1 false to i32
  %t259 = shl i32 %t258, 1
  %t260 = or i32 %t257, %t259
  %t261 = zext i1 false to i32
  %t262 = shl i32 %t261, 2
  %t263 = or i32 %t260, %t262
  call void @"?told@@YAXH@Z"(i32 %t263)
  %t264 = zext i1 false to i32
  %t265 = shl i32 %t264, 0
  %t266 = zext i1 false to i32
  %t267 = shl i32 %t266, 1
  %t268 = or i32 %t265, %t267
  %t269 = zext i1 false to i32
  %t270 = shl i32 %t269, 2
  %t271 = or i32 %t268, %t270
  call void @"?told@@YAXH@Z"(i32 %t271)
  %t272 = zext i1 false to i32
  %t273 = shl i32 %t272, 0
  %t274 = zext i1 false to i32
  %t275 = shl i32 %t274, 1
  %t276 = or i32 %t273, %t275
  %t277 = zext i1 false to i32
  %t278 = shl i32 %t277, 2
  %t279 = or i32 %t276, %t278
  call void @"?told@@YAXH@Z"(i32 %t279)
  %t280 = zext i1 false to i32
  %t281 = shl i32 %t280, 0
  %t282 = zext i1 false to i32
  %t283 = shl i32 %t282, 1
  %t284 = or i32 %t281, %t283
  %t285 = zext i1 false to i32
  %t286 = shl i32 %t285, 2
  %t287 = or i32 %t284, %t286
  call void @"?told@@YAXH@Z"(i32 %t287)
  %t288 = zext i1 false to i32
  %t289 = shl i32 %t288, 0
  %t290 = zext i1 false to i32
  %t291 = shl i32 %t290, 1
  %t292 = or i32 %t289, %t291
  %t293 = zext i1 false to i32
  %t294 = shl i32 %t293, 2
  %t295 = or i32 %t292, %t294
  call void @"?told@@YAXH@Z"(i32 %t295)
  %t296 = zext i1 false to i32
  %t297 = shl i32 %t296, 0
  %t298 = zext i1 false to i32
  %t299 = shl i32 %t298, 1
  %t300 = or i32 %t297, %t299
  %t301 = zext i1 false to i32
  %t302 = shl i32 %t301, 2
  %t303 = or i32 %t300, %t302
  call void @"?told@@YAXH@Z"(i32 %t303)
  %t304 = zext i1 false to i32
  %t305 = shl i32 %t304, 0
  %t306 = zext i1 false to i32
  %t307 = shl i32 %t306, 1
  %t308 = or i32 %t305, %t307
  %t309 = zext i1 false to i32
  %t310 = shl i32 %t309, 2
  %t311 = or i32 %t308, %t310
  call void @"?told@@YAXH@Z"(i32 %t311)
  %t312 = zext i1 false to i32
  %t313 = shl i32 %t312, 0
  %t314 = zext i1 false to i32
  %t315 = shl i32 %t314, 1
  %t316 = or i32 %t313, %t315
  %t317 = zext i1 false to i32
  %t318 = shl i32 %t317, 2
  %t319 = or i32 %t316, %t318
  call void @"?told@@YAXH@Z"(i32 %t319)
  ret void
}

define internal void @"?part5@@YAXXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 0
  %t2 = zext i1 true to i32
  %t3 = shl i32 %t2, 1
  %t4 = or i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 false to i32
  %t9 = shl i32 %t8, 0
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 1
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 2
  %t15 = or i32 %t12, %t14
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 0
  %t18 = zext i1 false to i32
  %t19 = shl i32 %t18, 1
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 2
  %t23 = or i32 %t20, %t22
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 false to i32
  %t25 = shl i32 %t24, 0
  %t26 = zext i1 false to i32
  %t27 = shl i32 %t26, 1
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 false to i32
  %t30 = shl i32 %t29, 2
  %t31 = or i32 %t28, %t30
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 0
  %t34 = zext i1 false to i32
  %t35 = shl i32 %t34, 1
  %t36 = or i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = shl i32 %t37, 2
  %t39 = or i32 %t36, %t38
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = zext i1 false to i32
  %t41 = shl i32 %t40, 0
  %t42 = zext i1 false to i32
  %t43 = shl i32 %t42, 1
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 false to i32
  %t46 = shl i32 %t45, 2
  %t47 = or i32 %t44, %t46
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = zext i1 false to i32
  %t49 = shl i32 %t48, 0
  %t50 = zext i1 false to i32
  %t51 = shl i32 %t50, 1
  %t52 = or i32 %t49, %t51
  %t53 = zext i1 false to i32
  %t54 = shl i32 %t53, 2
  %t55 = or i32 %t52, %t54
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = zext i1 false to i32
  %t57 = shl i32 %t56, 0
  %t58 = zext i1 false to i32
  %t59 = shl i32 %t58, 1
  %t60 = or i32 %t57, %t59
  %t61 = zext i1 false to i32
  %t62 = shl i32 %t61, 2
  %t63 = or i32 %t60, %t62
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = zext i1 false to i32
  %t65 = shl i32 %t64, 0
  %t66 = zext i1 false to i32
  %t67 = shl i32 %t66, 1
  %t68 = or i32 %t65, %t67
  %t69 = zext i1 false to i32
  %t70 = shl i32 %t69, 2
  %t71 = or i32 %t68, %t70
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = zext i1 false to i32
  %t73 = shl i32 %t72, 0
  %t74 = zext i1 false to i32
  %t75 = shl i32 %t74, 1
  %t76 = or i32 %t73, %t75
  %t77 = zext i1 false to i32
  %t78 = shl i32 %t77, 2
  %t79 = or i32 %t76, %t78
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = zext i1 false to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 false to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 false to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 0
  %t90 = zext i1 false to i32
  %t91 = shl i32 %t90, 1
  %t92 = or i32 %t89, %t91
  %t93 = zext i1 false to i32
  %t94 = shl i32 %t93, 2
  %t95 = or i32 %t92, %t94
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = zext i1 false to i32
  %t97 = shl i32 %t96, 0
  %t98 = zext i1 false to i32
  %t99 = shl i32 %t98, 1
  %t100 = or i32 %t97, %t99
  %t101 = zext i1 false to i32
  %t102 = shl i32 %t101, 2
  %t103 = or i32 %t100, %t102
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = zext i1 false to i32
  %t105 = shl i32 %t104, 0
  %t106 = zext i1 false to i32
  %t107 = shl i32 %t106, 1
  %t108 = or i32 %t105, %t107
  %t109 = zext i1 false to i32
  %t110 = shl i32 %t109, 2
  %t111 = or i32 %t108, %t110
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = zext i1 false to i32
  %t113 = shl i32 %t112, 0
  %t114 = zext i1 false to i32
  %t115 = shl i32 %t114, 1
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 false to i32
  %t118 = shl i32 %t117, 2
  %t119 = or i32 %t116, %t118
  call void @"?told@@YAXH@Z"(i32 %t119)
  %t120 = zext i1 false to i32
  %t121 = shl i32 %t120, 0
  %t122 = zext i1 false to i32
  %t123 = shl i32 %t122, 1
  %t124 = or i32 %t121, %t123
  %t125 = zext i1 false to i32
  %t126 = shl i32 %t125, 2
  %t127 = or i32 %t124, %t126
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = zext i1 false to i32
  %t129 = shl i32 %t128, 0
  %t130 = zext i1 false to i32
  %t131 = shl i32 %t130, 1
  %t132 = or i32 %t129, %t131
  %t133 = zext i1 false to i32
  %t134 = shl i32 %t133, 2
  %t135 = or i32 %t132, %t134
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = zext i1 false to i32
  %t137 = shl i32 %t136, 0
  %t138 = zext i1 false to i32
  %t139 = shl i32 %t138, 1
  %t140 = or i32 %t137, %t139
  %t141 = zext i1 false to i32
  %t142 = shl i32 %t141, 2
  %t143 = or i32 %t140, %t142
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = zext i1 true to i32
  %t145 = shl i32 %t144, 0
  %t146 = zext i1 true to i32
  %t147 = shl i32 %t146, 1
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 false to i32
  %t150 = shl i32 %t149, 2
  %t151 = or i32 %t148, %t150
  call void @"?told@@YAXH@Z"(i32 %t151)
  %t152 = zext i1 true to i32
  %t153 = shl i32 %t152, 0
  %t154 = zext i1 true to i32
  %t155 = shl i32 %t154, 1
  %t156 = or i32 %t153, %t155
  %t157 = zext i1 true to i32
  %t158 = shl i32 %t157, 2
  %t159 = or i32 %t156, %t158
  call void @"?told@@YAXH@Z"(i32 %t159)
  %t160 = zext i1 false to i32
  %t161 = shl i32 %t160, 0
  %t162 = zext i1 false to i32
  %t163 = shl i32 %t162, 1
  %t164 = or i32 %t161, %t163
  %t165 = zext i1 false to i32
  %t166 = shl i32 %t165, 2
  %t167 = or i32 %t164, %t166
  call void @"?told@@YAXH@Z"(i32 %t167)
  %t168 = zext i1 false to i32
  %t169 = shl i32 %t168, 0
  %t170 = zext i1 false to i32
  %t171 = shl i32 %t170, 1
  %t172 = or i32 %t169, %t171
  %t173 = zext i1 false to i32
  %t174 = shl i32 %t173, 2
  %t175 = or i32 %t172, %t174
  call void @"?told@@YAXH@Z"(i32 %t175)
  %t176 = zext i1 false to i32
  %t177 = shl i32 %t176, 0
  %t178 = zext i1 false to i32
  %t179 = shl i32 %t178, 1
  %t180 = or i32 %t177, %t179
  %t181 = zext i1 false to i32
  %t182 = shl i32 %t181, 2
  %t183 = or i32 %t180, %t182
  call void @"?told@@YAXH@Z"(i32 %t183)
  %t184 = zext i1 false to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 false to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 false to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  call void @"?told@@YAXH@Z"(i32 %t191)
  %t192 = zext i1 false to i32
  %t193 = shl i32 %t192, 0
  %t194 = zext i1 false to i32
  %t195 = shl i32 %t194, 1
  %t196 = or i32 %t193, %t195
  %t197 = zext i1 false to i32
  %t198 = shl i32 %t197, 2
  %t199 = or i32 %t196, %t198
  call void @"?told@@YAXH@Z"(i32 %t199)
  %t200 = zext i1 false to i32
  %t201 = shl i32 %t200, 0
  %t202 = zext i1 false to i32
  %t203 = shl i32 %t202, 1
  %t204 = or i32 %t201, %t203
  %t205 = zext i1 false to i32
  %t206 = shl i32 %t205, 2
  %t207 = or i32 %t204, %t206
  call void @"?told@@YAXH@Z"(i32 %t207)
  %t208 = zext i1 false to i32
  %t209 = shl i32 %t208, 0
  %t210 = zext i1 false to i32
  %t211 = shl i32 %t210, 1
  %t212 = or i32 %t209, %t211
  %t213 = zext i1 false to i32
  %t214 = shl i32 %t213, 2
  %t215 = or i32 %t212, %t214
  call void @"?told@@YAXH@Z"(i32 %t215)
  %t216 = zext i1 true to i32
  %t217 = shl i32 %t216, 0
  %t218 = zext i1 true to i32
  %t219 = shl i32 %t218, 1
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 false to i32
  %t222 = shl i32 %t221, 2
  %t223 = or i32 %t220, %t222
  call void @"?told@@YAXH@Z"(i32 %t223)
  %t224 = zext i1 true to i32
  %t225 = shl i32 %t224, 0
  %t226 = zext i1 true to i32
  %t227 = shl i32 %t226, 1
  %t228 = or i32 %t225, %t227
  %t229 = zext i1 true to i32
  %t230 = shl i32 %t229, 2
  %t231 = or i32 %t228, %t230
  call void @"?told@@YAXH@Z"(i32 %t231)
  %t232 = zext i1 false to i32
  %t233 = shl i32 %t232, 0
  %t234 = zext i1 false to i32
  %t235 = shl i32 %t234, 1
  %t236 = or i32 %t233, %t235
  %t237 = zext i1 false to i32
  %t238 = shl i32 %t237, 2
  %t239 = or i32 %t236, %t238
  call void @"?told@@YAXH@Z"(i32 %t239)
  %t240 = zext i1 false to i32
  %t241 = shl i32 %t240, 0
  %t242 = zext i1 false to i32
  %t243 = shl i32 %t242, 1
  %t244 = or i32 %t241, %t243
  %t245 = zext i1 false to i32
  %t246 = shl i32 %t245, 2
  %t247 = or i32 %t244, %t246
  call void @"?told@@YAXH@Z"(i32 %t247)
  %t248 = zext i1 false to i32
  %t249 = shl i32 %t248, 0
  %t250 = zext i1 false to i32
  %t251 = shl i32 %t250, 1
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 2
  %t255 = or i32 %t252, %t254
  call void @"?told@@YAXH@Z"(i32 %t255)
  %t256 = zext i1 false to i32
  %t257 = shl i32 %t256, 0
  %t258 = zext i1 false to i32
  %t259 = shl i32 %t258, 1
  %t260 = or i32 %t257, %t259
  %t261 = zext i1 false to i32
  %t262 = shl i32 %t261, 2
  %t263 = or i32 %t260, %t262
  call void @"?told@@YAXH@Z"(i32 %t263)
  %t264 = zext i1 false to i32
  %t265 = shl i32 %t264, 0
  %t266 = zext i1 false to i32
  %t267 = shl i32 %t266, 1
  %t268 = or i32 %t265, %t267
  %t269 = zext i1 false to i32
  %t270 = shl i32 %t269, 2
  %t271 = or i32 %t268, %t270
  call void @"?told@@YAXH@Z"(i32 %t271)
  %t272 = zext i1 false to i32
  %t273 = shl i32 %t272, 0
  %t274 = zext i1 false to i32
  %t275 = shl i32 %t274, 1
  %t276 = or i32 %t273, %t275
  %t277 = zext i1 false to i32
  %t278 = shl i32 %t277, 2
  %t279 = or i32 %t276, %t278
  call void @"?told@@YAXH@Z"(i32 %t279)
  %t280 = zext i1 false to i32
  %t281 = shl i32 %t280, 0
  %t282 = zext i1 false to i32
  %t283 = shl i32 %t282, 1
  %t284 = or i32 %t281, %t283
  %t285 = zext i1 false to i32
  %t286 = shl i32 %t285, 2
  %t287 = or i32 %t284, %t286
  call void @"?told@@YAXH@Z"(i32 %t287)
  %t288 = zext i1 true to i32
  %t289 = shl i32 %t288, 0
  %t290 = zext i1 true to i32
  %t291 = shl i32 %t290, 1
  %t292 = or i32 %t289, %t291
  %t293 = zext i1 false to i32
  %t294 = shl i32 %t293, 2
  %t295 = or i32 %t292, %t294
  call void @"?told@@YAXH@Z"(i32 %t295)
  %t296 = zext i1 false to i32
  %t297 = shl i32 %t296, 0
  %t298 = zext i1 false to i32
  %t299 = shl i32 %t298, 1
  %t300 = or i32 %t297, %t299
  %t301 = zext i1 false to i32
  %t302 = shl i32 %t301, 2
  %t303 = or i32 %t300, %t302
  call void @"?told@@YAXH@Z"(i32 %t303)
  %t304 = zext i1 false to i32
  %t305 = shl i32 %t304, 0
  %t306 = zext i1 false to i32
  %t307 = shl i32 %t306, 1
  %t308 = or i32 %t305, %t307
  %t309 = zext i1 false to i32
  %t310 = shl i32 %t309, 2
  %t311 = or i32 %t308, %t310
  call void @"?told@@YAXH@Z"(i32 %t311)
  %t312 = zext i1 false to i32
  %t313 = shl i32 %t312, 0
  %t314 = zext i1 false to i32
  %t315 = shl i32 %t314, 1
  %t316 = or i32 %t313, %t315
  %t317 = zext i1 false to i32
  %t318 = shl i32 %t317, 2
  %t319 = or i32 %t316, %t318
  call void @"?told@@YAXH@Z"(i32 %t319)
  ret void
}

define internal void @"?part6@@YAXXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 0
  %t2 = zext i1 false to i32
  %t3 = shl i32 %t2, 1
  %t4 = or i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 true to i32
  %t9 = shl i32 %t8, 0
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 1
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 2
  %t15 = or i32 %t12, %t14
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 0
  %t18 = zext i1 true to i32
  %t19 = shl i32 %t18, 1
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 true to i32
  %t22 = shl i32 %t21, 2
  %t23 = or i32 %t20, %t22
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 true to i32
  %t25 = shl i32 %t24, 0
  %t26 = zext i1 true to i32
  %t27 = shl i32 %t26, 1
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 true to i32
  %t30 = shl i32 %t29, 2
  %t31 = or i32 %t28, %t30
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 0
  %t34 = zext i1 false to i32
  %t35 = shl i32 %t34, 1
  %t36 = or i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = shl i32 %t37, 2
  %t39 = or i32 %t36, %t38
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = zext i1 false to i32
  %t41 = shl i32 %t40, 0
  %t42 = zext i1 false to i32
  %t43 = shl i32 %t42, 1
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 false to i32
  %t46 = shl i32 %t45, 2
  %t47 = or i32 %t44, %t46
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = zext i1 true to i32
  %t49 = shl i32 %t48, 0
  %t50 = zext i1 true to i32
  %t51 = shl i32 %t50, 1
  %t52 = or i32 %t49, %t51
  %t53 = zext i1 true to i32
  %t54 = shl i32 %t53, 2
  %t55 = or i32 %t52, %t54
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = zext i1 false to i32
  %t57 = shl i32 %t56, 0
  %t58 = zext i1 false to i32
  %t59 = shl i32 %t58, 1
  %t60 = or i32 %t57, %t59
  %t61 = zext i1 false to i32
  %t62 = shl i32 %t61, 2
  %t63 = or i32 %t60, %t62
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = zext i1 true to i32
  %t65 = shl i32 %t64, 0
  %t66 = zext i1 true to i32
  %t67 = shl i32 %t66, 1
  %t68 = or i32 %t65, %t67
  %t69 = zext i1 false to i32
  %t70 = shl i32 %t69, 2
  %t71 = or i32 %t68, %t70
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = zext i1 true to i32
  %t73 = shl i32 %t72, 0
  %t74 = zext i1 true to i32
  %t75 = shl i32 %t74, 1
  %t76 = or i32 %t73, %t75
  %t77 = zext i1 true to i32
  %t78 = shl i32 %t77, 2
  %t79 = or i32 %t76, %t78
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = zext i1 true to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 true to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 true to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 0
  %t90 = zext i1 false to i32
  %t91 = shl i32 %t90, 1
  %t92 = or i32 %t89, %t91
  %t93 = zext i1 false to i32
  %t94 = shl i32 %t93, 2
  %t95 = or i32 %t92, %t94
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = zext i1 false to i32
  %t97 = shl i32 %t96, 0
  %t98 = zext i1 false to i32
  %t99 = shl i32 %t98, 1
  %t100 = or i32 %t97, %t99
  %t101 = zext i1 false to i32
  %t102 = shl i32 %t101, 2
  %t103 = or i32 %t100, %t102
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = zext i1 true to i32
  %t105 = shl i32 %t104, 0
  %t106 = zext i1 true to i32
  %t107 = shl i32 %t106, 1
  %t108 = or i32 %t105, %t107
  %t109 = zext i1 true to i32
  %t110 = shl i32 %t109, 2
  %t111 = or i32 %t108, %t110
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = zext i1 false to i32
  %t113 = shl i32 %t112, 0
  %t114 = zext i1 false to i32
  %t115 = shl i32 %t114, 1
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 false to i32
  %t118 = shl i32 %t117, 2
  %t119 = or i32 %t116, %t118
  call void @"?told@@YAXH@Z"(i32 %t119)
  %t120 = zext i1 false to i32
  %t121 = shl i32 %t120, 0
  %t122 = zext i1 false to i32
  %t123 = shl i32 %t122, 1
  %t124 = or i32 %t121, %t123
  %t125 = zext i1 false to i32
  %t126 = shl i32 %t125, 2
  %t127 = or i32 %t124, %t126
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = zext i1 false to i32
  %t129 = shl i32 %t128, 0
  %t130 = zext i1 false to i32
  %t131 = shl i32 %t130, 1
  %t132 = or i32 %t129, %t131
  %t133 = zext i1 false to i32
  %t134 = shl i32 %t133, 2
  %t135 = or i32 %t132, %t134
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = zext i1 false to i32
  %t137 = shl i32 %t136, 0
  %t138 = zext i1 false to i32
  %t139 = shl i32 %t138, 1
  %t140 = or i32 %t137, %t139
  %t141 = zext i1 false to i32
  %t142 = shl i32 %t141, 2
  %t143 = or i32 %t140, %t142
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = zext i1 false to i32
  %t145 = shl i32 %t144, 0
  %t146 = zext i1 false to i32
  %t147 = shl i32 %t146, 1
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 false to i32
  %t150 = shl i32 %t149, 2
  %t151 = or i32 %t148, %t150
  call void @"?told@@YAXH@Z"(i32 %t151)
  %t152 = zext i1 false to i32
  %t153 = shl i32 %t152, 0
  %t154 = zext i1 false to i32
  %t155 = shl i32 %t154, 1
  %t156 = or i32 %t153, %t155
  %t157 = zext i1 false to i32
  %t158 = shl i32 %t157, 2
  %t159 = or i32 %t156, %t158
  call void @"?told@@YAXH@Z"(i32 %t159)
  %t160 = zext i1 false to i32
  %t161 = shl i32 %t160, 0
  %t162 = zext i1 false to i32
  %t163 = shl i32 %t162, 1
  %t164 = or i32 %t161, %t163
  %t165 = zext i1 false to i32
  %t166 = shl i32 %t165, 2
  %t167 = or i32 %t164, %t166
  call void @"?told@@YAXH@Z"(i32 %t167)
  %t168 = zext i1 false to i32
  %t169 = shl i32 %t168, 0
  %t170 = zext i1 false to i32
  %t171 = shl i32 %t170, 1
  %t172 = or i32 %t169, %t171
  %t173 = zext i1 false to i32
  %t174 = shl i32 %t173, 2
  %t175 = or i32 %t172, %t174
  call void @"?told@@YAXH@Z"(i32 %t175)
  %t176 = zext i1 false to i32
  %t177 = shl i32 %t176, 0
  %t178 = zext i1 false to i32
  %t179 = shl i32 %t178, 1
  %t180 = or i32 %t177, %t179
  %t181 = zext i1 false to i32
  %t182 = shl i32 %t181, 2
  %t183 = or i32 %t180, %t182
  call void @"?told@@YAXH@Z"(i32 %t183)
  %t184 = zext i1 false to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 false to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 false to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  call void @"?told@@YAXH@Z"(i32 %t191)
  %t192 = zext i1 false to i32
  %t193 = shl i32 %t192, 0
  %t194 = zext i1 false to i32
  %t195 = shl i32 %t194, 1
  %t196 = or i32 %t193, %t195
  %t197 = zext i1 false to i32
  %t198 = shl i32 %t197, 2
  %t199 = or i32 %t196, %t198
  call void @"?told@@YAXH@Z"(i32 %t199)
  %t200 = zext i1 false to i32
  %t201 = shl i32 %t200, 0
  %t202 = zext i1 false to i32
  %t203 = shl i32 %t202, 1
  %t204 = or i32 %t201, %t203
  %t205 = zext i1 false to i32
  %t206 = shl i32 %t205, 2
  %t207 = or i32 %t204, %t206
  call void @"?told@@YAXH@Z"(i32 %t207)
  %t208 = zext i1 false to i32
  %t209 = shl i32 %t208, 0
  %t210 = zext i1 false to i32
  %t211 = shl i32 %t210, 1
  %t212 = or i32 %t209, %t211
  %t213 = zext i1 false to i32
  %t214 = shl i32 %t213, 2
  %t215 = or i32 %t212, %t214
  call void @"?told@@YAXH@Z"(i32 %t215)
  %t216 = zext i1 false to i32
  %t217 = shl i32 %t216, 0
  %t218 = zext i1 false to i32
  %t219 = shl i32 %t218, 1
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 false to i32
  %t222 = shl i32 %t221, 2
  %t223 = or i32 %t220, %t222
  call void @"?told@@YAXH@Z"(i32 %t223)
  %t224 = zext i1 false to i32
  %t225 = shl i32 %t224, 0
  %t226 = zext i1 false to i32
  %t227 = shl i32 %t226, 1
  %t228 = or i32 %t225, %t227
  %t229 = zext i1 false to i32
  %t230 = shl i32 %t229, 2
  %t231 = or i32 %t228, %t230
  call void @"?told@@YAXH@Z"(i32 %t231)
  %t232 = zext i1 true to i32
  %t233 = shl i32 %t232, 0
  %t234 = zext i1 true to i32
  %t235 = shl i32 %t234, 1
  %t236 = or i32 %t233, %t235
  %t237 = zext i1 true to i32
  %t238 = shl i32 %t237, 2
  %t239 = or i32 %t236, %t238
  call void @"?told@@YAXH@Z"(i32 %t239)
  %t240 = zext i1 true to i32
  %t241 = shl i32 %t240, 0
  %t242 = zext i1 true to i32
  %t243 = shl i32 %t242, 1
  %t244 = or i32 %t241, %t243
  %t245 = zext i1 false to i32
  %t246 = shl i32 %t245, 2
  %t247 = or i32 %t244, %t246
  call void @"?told@@YAXH@Z"(i32 %t247)
  %t248 = zext i1 false to i32
  %t249 = shl i32 %t248, 0
  %t250 = zext i1 false to i32
  %t251 = shl i32 %t250, 1
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 2
  %t255 = or i32 %t252, %t254
  call void @"?told@@YAXH@Z"(i32 %t255)
  %t256 = zext i1 false to i32
  %t257 = shl i32 %t256, 0
  %t258 = zext i1 false to i32
  %t259 = shl i32 %t258, 1
  %t260 = or i32 %t257, %t259
  %t261 = zext i1 false to i32
  %t262 = shl i32 %t261, 2
  %t263 = or i32 %t260, %t262
  call void @"?told@@YAXH@Z"(i32 %t263)
  %t264 = zext i1 false to i32
  %t265 = shl i32 %t264, 0
  %t266 = zext i1 false to i32
  %t267 = shl i32 %t266, 1
  %t268 = or i32 %t265, %t267
  %t269 = zext i1 false to i32
  %t270 = shl i32 %t269, 2
  %t271 = or i32 %t268, %t270
  call void @"?told@@YAXH@Z"(i32 %t271)
  %t272 = zext i1 false to i32
  %t273 = shl i32 %t272, 0
  %t274 = zext i1 false to i32
  %t275 = shl i32 %t274, 1
  %t276 = or i32 %t273, %t275
  %t277 = zext i1 false to i32
  %t278 = shl i32 %t277, 2
  %t279 = or i32 %t276, %t278
  call void @"?told@@YAXH@Z"(i32 %t279)
  %t280 = zext i1 false to i32
  %t281 = shl i32 %t280, 0
  %t282 = zext i1 false to i32
  %t283 = shl i32 %t282, 1
  %t284 = or i32 %t281, %t283
  %t285 = zext i1 false to i32
  %t286 = shl i32 %t285, 2
  %t287 = or i32 %t284, %t286
  call void @"?told@@YAXH@Z"(i32 %t287)
  %t288 = zext i1 false to i32
  %t289 = shl i32 %t288, 0
  %t290 = zext i1 false to i32
  %t291 = shl i32 %t290, 1
  %t292 = or i32 %t289, %t291
  %t293 = zext i1 false to i32
  %t294 = shl i32 %t293, 2
  %t295 = or i32 %t292, %t294
  call void @"?told@@YAXH@Z"(i32 %t295)
  %t296 = zext i1 true to i32
  %t297 = shl i32 %t296, 0
  %t298 = zext i1 true to i32
  %t299 = shl i32 %t298, 1
  %t300 = or i32 %t297, %t299
  %t301 = zext i1 true to i32
  %t302 = shl i32 %t301, 2
  %t303 = or i32 %t300, %t302
  call void @"?told@@YAXH@Z"(i32 %t303)
  %t304 = zext i1 true to i32
  %t305 = shl i32 %t304, 0
  %t306 = zext i1 true to i32
  %t307 = shl i32 %t306, 1
  %t308 = or i32 %t305, %t307
  %t309 = zext i1 false to i32
  %t310 = shl i32 %t309, 2
  %t311 = or i32 %t308, %t310
  call void @"?told@@YAXH@Z"(i32 %t311)
  %t312 = zext i1 false to i32
  %t313 = shl i32 %t312, 0
  %t314 = zext i1 false to i32
  %t315 = shl i32 %t314, 1
  %t316 = or i32 %t313, %t315
  %t317 = zext i1 false to i32
  %t318 = shl i32 %t317, 2
  %t319 = or i32 %t316, %t318
  call void @"?told@@YAXH@Z"(i32 %t319)
  ret void
}

define internal void @"?part7@@YAXXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 0
  %t2 = zext i1 false to i32
  %t3 = shl i32 %t2, 1
  %t4 = or i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 false to i32
  %t9 = shl i32 %t8, 0
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 1
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 2
  %t15 = or i32 %t12, %t14
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 0
  %t18 = zext i1 false to i32
  %t19 = shl i32 %t18, 1
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 2
  %t23 = or i32 %t20, %t22
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 false to i32
  %t25 = shl i32 %t24, 0
  %t26 = zext i1 false to i32
  %t27 = shl i32 %t26, 1
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 false to i32
  %t30 = shl i32 %t29, 2
  %t31 = or i32 %t28, %t30
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 0
  %t34 = zext i1 false to i32
  %t35 = shl i32 %t34, 1
  %t36 = or i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = shl i32 %t37, 2
  %t39 = or i32 %t36, %t38
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = zext i1 false to i32
  %t41 = shl i32 %t40, 0
  %t42 = zext i1 false to i32
  %t43 = shl i32 %t42, 1
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 false to i32
  %t46 = shl i32 %t45, 2
  %t47 = or i32 %t44, %t46
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = zext i1 false to i32
  %t49 = shl i32 %t48, 0
  %t50 = zext i1 false to i32
  %t51 = shl i32 %t50, 1
  %t52 = or i32 %t49, %t51
  %t53 = zext i1 false to i32
  %t54 = shl i32 %t53, 2
  %t55 = or i32 %t52, %t54
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = zext i1 false to i32
  %t57 = shl i32 %t56, 0
  %t58 = zext i1 false to i32
  %t59 = shl i32 %t58, 1
  %t60 = or i32 %t57, %t59
  %t61 = zext i1 false to i32
  %t62 = shl i32 %t61, 2
  %t63 = or i32 %t60, %t62
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = zext i1 false to i32
  %t65 = shl i32 %t64, 0
  %t66 = zext i1 false to i32
  %t67 = shl i32 %t66, 1
  %t68 = or i32 %t65, %t67
  %t69 = zext i1 false to i32
  %t70 = shl i32 %t69, 2
  %t71 = or i32 %t68, %t70
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = zext i1 false to i32
  %t73 = shl i32 %t72, 0
  %t74 = zext i1 false to i32
  %t75 = shl i32 %t74, 1
  %t76 = or i32 %t73, %t75
  %t77 = zext i1 false to i32
  %t78 = shl i32 %t77, 2
  %t79 = or i32 %t76, %t78
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = zext i1 false to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 false to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 false to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 0
  %t90 = zext i1 false to i32
  %t91 = shl i32 %t90, 1
  %t92 = or i32 %t89, %t91
  %t93 = zext i1 false to i32
  %t94 = shl i32 %t93, 2
  %t95 = or i32 %t92, %t94
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = zext i1 false to i32
  %t97 = shl i32 %t96, 0
  %t98 = zext i1 false to i32
  %t99 = shl i32 %t98, 1
  %t100 = or i32 %t97, %t99
  %t101 = zext i1 false to i32
  %t102 = shl i32 %t101, 2
  %t103 = or i32 %t100, %t102
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = zext i1 false to i32
  %t105 = shl i32 %t104, 0
  %t106 = zext i1 false to i32
  %t107 = shl i32 %t106, 1
  %t108 = or i32 %t105, %t107
  %t109 = zext i1 false to i32
  %t110 = shl i32 %t109, 2
  %t111 = or i32 %t108, %t110
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = zext i1 false to i32
  %t113 = shl i32 %t112, 0
  %t114 = zext i1 false to i32
  %t115 = shl i32 %t114, 1
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 false to i32
  %t118 = shl i32 %t117, 2
  %t119 = or i32 %t116, %t118
  call void @"?told@@YAXH@Z"(i32 %t119)
  %t120 = zext i1 false to i32
  %t121 = shl i32 %t120, 0
  %t122 = zext i1 false to i32
  %t123 = shl i32 %t122, 1
  %t124 = or i32 %t121, %t123
  %t125 = zext i1 false to i32
  %t126 = shl i32 %t125, 2
  %t127 = or i32 %t124, %t126
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = zext i1 false to i32
  %t129 = shl i32 %t128, 0
  %t130 = zext i1 false to i32
  %t131 = shl i32 %t130, 1
  %t132 = or i32 %t129, %t131
  %t133 = zext i1 false to i32
  %t134 = shl i32 %t133, 2
  %t135 = or i32 %t132, %t134
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = zext i1 false to i32
  %t137 = shl i32 %t136, 0
  %t138 = zext i1 false to i32
  %t139 = shl i32 %t138, 1
  %t140 = or i32 %t137, %t139
  %t141 = zext i1 false to i32
  %t142 = shl i32 %t141, 2
  %t143 = or i32 %t140, %t142
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = zext i1 false to i32
  %t145 = shl i32 %t144, 0
  %t146 = zext i1 false to i32
  %t147 = shl i32 %t146, 1
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 false to i32
  %t150 = shl i32 %t149, 2
  %t151 = or i32 %t148, %t150
  call void @"?told@@YAXH@Z"(i32 %t151)
  %t152 = zext i1 false to i32
  %t153 = shl i32 %t152, 0
  %t154 = zext i1 false to i32
  %t155 = shl i32 %t154, 1
  %t156 = or i32 %t153, %t155
  %t157 = zext i1 false to i32
  %t158 = shl i32 %t157, 2
  %t159 = or i32 %t156, %t158
  call void @"?told@@YAXH@Z"(i32 %t159)
  %t160 = zext i1 false to i32
  %t161 = shl i32 %t160, 0
  %t162 = zext i1 false to i32
  %t163 = shl i32 %t162, 1
  %t164 = or i32 %t161, %t163
  %t165 = zext i1 false to i32
  %t166 = shl i32 %t165, 2
  %t167 = or i32 %t164, %t166
  call void @"?told@@YAXH@Z"(i32 %t167)
  %t168 = zext i1 false to i32
  %t169 = shl i32 %t168, 0
  %t170 = zext i1 false to i32
  %t171 = shl i32 %t170, 1
  %t172 = or i32 %t169, %t171
  %t173 = zext i1 false to i32
  %t174 = shl i32 %t173, 2
  %t175 = or i32 %t172, %t174
  call void @"?told@@YAXH@Z"(i32 %t175)
  %t176 = zext i1 false to i32
  %t177 = shl i32 %t176, 0
  %t178 = zext i1 false to i32
  %t179 = shl i32 %t178, 1
  %t180 = or i32 %t177, %t179
  %t181 = zext i1 false to i32
  %t182 = shl i32 %t181, 2
  %t183 = or i32 %t180, %t182
  call void @"?told@@YAXH@Z"(i32 %t183)
  %t184 = zext i1 false to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 false to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 false to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  call void @"?told@@YAXH@Z"(i32 %t191)
  %t192 = zext i1 false to i32
  %t193 = shl i32 %t192, 0
  %t194 = zext i1 false to i32
  %t195 = shl i32 %t194, 1
  %t196 = or i32 %t193, %t195
  %t197 = zext i1 false to i32
  %t198 = shl i32 %t197, 2
  %t199 = or i32 %t196, %t198
  call void @"?told@@YAXH@Z"(i32 %t199)
  %t200 = zext i1 false to i32
  %t201 = shl i32 %t200, 0
  %t202 = zext i1 false to i32
  %t203 = shl i32 %t202, 1
  %t204 = or i32 %t201, %t203
  %t205 = zext i1 false to i32
  %t206 = shl i32 %t205, 2
  %t207 = or i32 %t204, %t206
  call void @"?told@@YAXH@Z"(i32 %t207)
  %t208 = zext i1 false to i32
  %t209 = shl i32 %t208, 0
  %t210 = zext i1 false to i32
  %t211 = shl i32 %t210, 1
  %t212 = or i32 %t209, %t211
  %t213 = zext i1 false to i32
  %t214 = shl i32 %t213, 2
  %t215 = or i32 %t212, %t214
  call void @"?told@@YAXH@Z"(i32 %t215)
  %t216 = zext i1 false to i32
  %t217 = shl i32 %t216, 0
  %t218 = zext i1 false to i32
  %t219 = shl i32 %t218, 1
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 false to i32
  %t222 = shl i32 %t221, 2
  %t223 = or i32 %t220, %t222
  call void @"?told@@YAXH@Z"(i32 %t223)
  %t224 = zext i1 false to i32
  %t225 = shl i32 %t224, 0
  %t226 = zext i1 false to i32
  %t227 = shl i32 %t226, 1
  %t228 = or i32 %t225, %t227
  %t229 = zext i1 false to i32
  %t230 = shl i32 %t229, 2
  %t231 = or i32 %t228, %t230
  call void @"?told@@YAXH@Z"(i32 %t231)
  %t232 = zext i1 false to i32
  %t233 = shl i32 %t232, 0
  %t234 = zext i1 false to i32
  %t235 = shl i32 %t234, 1
  %t236 = or i32 %t233, %t235
  %t237 = zext i1 false to i32
  %t238 = shl i32 %t237, 2
  %t239 = or i32 %t236, %t238
  call void @"?told@@YAXH@Z"(i32 %t239)
  %t240 = zext i1 false to i32
  %t241 = shl i32 %t240, 0
  %t242 = zext i1 false to i32
  %t243 = shl i32 %t242, 1
  %t244 = or i32 %t241, %t243
  %t245 = zext i1 false to i32
  %t246 = shl i32 %t245, 2
  %t247 = or i32 %t244, %t246
  call void @"?told@@YAXH@Z"(i32 %t247)
  %t248 = zext i1 false to i32
  %t249 = shl i32 %t248, 0
  %t250 = zext i1 false to i32
  %t251 = shl i32 %t250, 1
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 2
  %t255 = or i32 %t252, %t254
  call void @"?told@@YAXH@Z"(i32 %t255)
  %t256 = zext i1 false to i32
  %t257 = shl i32 %t256, 0
  %t258 = zext i1 false to i32
  %t259 = shl i32 %t258, 1
  %t260 = or i32 %t257, %t259
  %t261 = zext i1 false to i32
  %t262 = shl i32 %t261, 2
  %t263 = or i32 %t260, %t262
  call void @"?told@@YAXH@Z"(i32 %t263)
  %t264 = zext i1 false to i32
  %t265 = shl i32 %t264, 0
  %t266 = zext i1 false to i32
  %t267 = shl i32 %t266, 1
  %t268 = or i32 %t265, %t267
  %t269 = zext i1 false to i32
  %t270 = shl i32 %t269, 2
  %t271 = or i32 %t268, %t270
  call void @"?told@@YAXH@Z"(i32 %t271)
  %t272 = zext i1 false to i32
  %t273 = shl i32 %t272, 0
  %t274 = zext i1 false to i32
  %t275 = shl i32 %t274, 1
  %t276 = or i32 %t273, %t275
  %t277 = zext i1 false to i32
  %t278 = shl i32 %t277, 2
  %t279 = or i32 %t276, %t278
  call void @"?told@@YAXH@Z"(i32 %t279)
  %t280 = zext i1 false to i32
  %t281 = shl i32 %t280, 0
  %t282 = zext i1 false to i32
  %t283 = shl i32 %t282, 1
  %t284 = or i32 %t281, %t283
  %t285 = zext i1 false to i32
  %t286 = shl i32 %t285, 2
  %t287 = or i32 %t284, %t286
  call void @"?told@@YAXH@Z"(i32 %t287)
  %t288 = zext i1 false to i32
  %t289 = shl i32 %t288, 0
  %t290 = zext i1 false to i32
  %t291 = shl i32 %t290, 1
  %t292 = or i32 %t289, %t291
  %t293 = zext i1 false to i32
  %t294 = shl i32 %t293, 2
  %t295 = or i32 %t292, %t294
  call void @"?told@@YAXH@Z"(i32 %t295)
  %t296 = zext i1 false to i32
  %t297 = shl i32 %t296, 0
  %t298 = zext i1 false to i32
  %t299 = shl i32 %t298, 1
  %t300 = or i32 %t297, %t299
  %t301 = zext i1 false to i32
  %t302 = shl i32 %t301, 2
  %t303 = or i32 %t300, %t302
  call void @"?told@@YAXH@Z"(i32 %t303)
  %t304 = zext i1 false to i32
  %t305 = shl i32 %t304, 0
  %t306 = zext i1 false to i32
  %t307 = shl i32 %t306, 1
  %t308 = or i32 %t305, %t307
  %t309 = zext i1 false to i32
  %t310 = shl i32 %t309, 2
  %t311 = or i32 %t308, %t310
  call void @"?told@@YAXH@Z"(i32 %t311)
  %t312 = zext i1 true to i32
  %t313 = shl i32 %t312, 0
  %t314 = zext i1 true to i32
  %t315 = shl i32 %t314, 1
  %t316 = or i32 %t313, %t315
  %t317 = zext i1 true to i32
  %t318 = shl i32 %t317, 2
  %t319 = or i32 %t316, %t318
  call void @"?told@@YAXH@Z"(i32 %t319)
  ret void
}

define internal void @"?part8@@YAXXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 0
  %t2 = zext i1 true to i32
  %t3 = shl i32 %t2, 1
  %t4 = or i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 false to i32
  %t9 = shl i32 %t8, 0
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 1
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 2
  %t15 = or i32 %t12, %t14
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 0
  %t18 = zext i1 false to i32
  %t19 = shl i32 %t18, 1
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 2
  %t23 = or i32 %t20, %t22
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 true to i32
  %t25 = shl i32 %t24, 0
  %t26 = zext i1 true to i32
  %t27 = shl i32 %t26, 1
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 true to i32
  %t30 = shl i32 %t29, 2
  %t31 = or i32 %t28, %t30
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 0
  %t34 = zext i1 false to i32
  %t35 = shl i32 %t34, 1
  %t36 = or i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = shl i32 %t37, 2
  %t39 = or i32 %t36, %t38
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = zext i1 false to i32
  %t41 = shl i32 %t40, 0
  %t42 = zext i1 false to i32
  %t43 = shl i32 %t42, 1
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 false to i32
  %t46 = shl i32 %t45, 2
  %t47 = or i32 %t44, %t46
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = zext i1 false to i32
  %t49 = shl i32 %t48, 0
  %t50 = zext i1 false to i32
  %t51 = shl i32 %t50, 1
  %t52 = or i32 %t49, %t51
  %t53 = zext i1 false to i32
  %t54 = shl i32 %t53, 2
  %t55 = or i32 %t52, %t54
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = zext i1 false to i32
  %t57 = shl i32 %t56, 0
  %t58 = zext i1 false to i32
  %t59 = shl i32 %t58, 1
  %t60 = or i32 %t57, %t59
  %t61 = zext i1 false to i32
  %t62 = shl i32 %t61, 2
  %t63 = or i32 %t60, %t62
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = zext i1 true to i32
  %t65 = shl i32 %t64, 0
  %t66 = zext i1 true to i32
  %t67 = shl i32 %t66, 1
  %t68 = or i32 %t65, %t67
  %t69 = zext i1 false to i32
  %t70 = shl i32 %t69, 2
  %t71 = or i32 %t68, %t70
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = zext i1 false to i32
  %t73 = shl i32 %t72, 0
  %t74 = zext i1 false to i32
  %t75 = shl i32 %t74, 1
  %t76 = or i32 %t73, %t75
  %t77 = zext i1 false to i32
  %t78 = shl i32 %t77, 2
  %t79 = or i32 %t76, %t78
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = zext i1 false to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 false to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 false to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 0
  %t90 = zext i1 false to i32
  %t91 = shl i32 %t90, 1
  %t92 = or i32 %t89, %t91
  %t93 = zext i1 false to i32
  %t94 = shl i32 %t93, 2
  %t95 = or i32 %t92, %t94
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = zext i1 true to i32
  %t97 = shl i32 %t96, 0
  %t98 = zext i1 true to i32
  %t99 = shl i32 %t98, 1
  %t100 = or i32 %t97, %t99
  %t101 = zext i1 true to i32
  %t102 = shl i32 %t101, 2
  %t103 = or i32 %t100, %t102
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = zext i1 false to i32
  %t105 = shl i32 %t104, 0
  %t106 = zext i1 false to i32
  %t107 = shl i32 %t106, 1
  %t108 = or i32 %t105, %t107
  %t109 = zext i1 false to i32
  %t110 = shl i32 %t109, 2
  %t111 = or i32 %t108, %t110
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = zext i1 false to i32
  %t113 = shl i32 %t112, 0
  %t114 = zext i1 false to i32
  %t115 = shl i32 %t114, 1
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 false to i32
  %t118 = shl i32 %t117, 2
  %t119 = or i32 %t116, %t118
  call void @"?told@@YAXH@Z"(i32 %t119)
  %t120 = zext i1 false to i32
  %t121 = shl i32 %t120, 0
  %t122 = zext i1 false to i32
  %t123 = shl i32 %t122, 1
  %t124 = or i32 %t121, %t123
  %t125 = zext i1 false to i32
  %t126 = shl i32 %t125, 2
  %t127 = or i32 %t124, %t126
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = zext i1 false to i32
  %t129 = shl i32 %t128, 0
  %t130 = zext i1 false to i32
  %t131 = shl i32 %t130, 1
  %t132 = or i32 %t129, %t131
  %t133 = zext i1 false to i32
  %t134 = shl i32 %t133, 2
  %t135 = or i32 %t132, %t134
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = zext i1 true to i32
  %t137 = shl i32 %t136, 0
  %t138 = zext i1 true to i32
  %t139 = shl i32 %t138, 1
  %t140 = or i32 %t137, %t139
  %t141 = zext i1 false to i32
  %t142 = shl i32 %t141, 2
  %t143 = or i32 %t140, %t142
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = zext i1 false to i32
  %t145 = shl i32 %t144, 0
  %t146 = zext i1 false to i32
  %t147 = shl i32 %t146, 1
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 false to i32
  %t150 = shl i32 %t149, 2
  %t151 = or i32 %t148, %t150
  call void @"?told@@YAXH@Z"(i32 %t151)
  %t152 = zext i1 false to i32
  %t153 = shl i32 %t152, 0
  %t154 = zext i1 false to i32
  %t155 = shl i32 %t154, 1
  %t156 = or i32 %t153, %t155
  %t157 = zext i1 false to i32
  %t158 = shl i32 %t157, 2
  %t159 = or i32 %t156, %t158
  call void @"?told@@YAXH@Z"(i32 %t159)
  %t160 = zext i1 false to i32
  %t161 = shl i32 %t160, 0
  %t162 = zext i1 false to i32
  %t163 = shl i32 %t162, 1
  %t164 = or i32 %t161, %t163
  %t165 = zext i1 false to i32
  %t166 = shl i32 %t165, 2
  %t167 = or i32 %t164, %t166
  call void @"?told@@YAXH@Z"(i32 %t167)
  %t168 = zext i1 true to i32
  %t169 = shl i32 %t168, 0
  %t170 = zext i1 true to i32
  %t171 = shl i32 %t170, 1
  %t172 = or i32 %t169, %t171
  %t173 = zext i1 true to i32
  %t174 = shl i32 %t173, 2
  %t175 = or i32 %t172, %t174
  call void @"?told@@YAXH@Z"(i32 %t175)
  %t176 = zext i1 true to i32
  %t177 = shl i32 %t176, 0
  %t178 = zext i1 true to i32
  %t179 = shl i32 %t178, 1
  %t180 = or i32 %t177, %t179
  %t181 = zext i1 true to i32
  %t182 = shl i32 %t181, 2
  %t183 = or i32 %t180, %t182
  call void @"?told@@YAXH@Z"(i32 %t183)
  %t184 = zext i1 true to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 true to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 true to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  call void @"?told@@YAXH@Z"(i32 %t191)
  %t192 = zext i1 false to i32
  %t193 = shl i32 %t192, 0
  %t194 = zext i1 false to i32
  %t195 = shl i32 %t194, 1
  %t196 = or i32 %t193, %t195
  %t197 = zext i1 false to i32
  %t198 = shl i32 %t197, 2
  %t199 = or i32 %t196, %t198
  call void @"?told@@YAXH@Z"(i32 %t199)
  %t200 = zext i1 true to i32
  %t201 = shl i32 %t200, 0
  %t202 = zext i1 true to i32
  %t203 = shl i32 %t202, 1
  %t204 = or i32 %t201, %t203
  %t205 = zext i1 true to i32
  %t206 = shl i32 %t205, 2
  %t207 = or i32 %t204, %t206
  call void @"?told@@YAXH@Z"(i32 %t207)
  %t208 = zext i1 false to i32
  %t209 = shl i32 %t208, 0
  %t210 = zext i1 false to i32
  %t211 = shl i32 %t210, 1
  %t212 = or i32 %t209, %t211
  %t213 = zext i1 false to i32
  %t214 = shl i32 %t213, 2
  %t215 = or i32 %t212, %t214
  call void @"?told@@YAXH@Z"(i32 %t215)
  %t216 = zext i1 false to i32
  %t217 = shl i32 %t216, 0
  %t218 = zext i1 false to i32
  %t219 = shl i32 %t218, 1
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 false to i32
  %t222 = shl i32 %t221, 2
  %t223 = or i32 %t220, %t222
  call void @"?told@@YAXH@Z"(i32 %t223)
  %t224 = zext i1 true to i32
  %t225 = shl i32 %t224, 0
  %t226 = zext i1 true to i32
  %t227 = shl i32 %t226, 1
  %t228 = or i32 %t225, %t227
  %t229 = zext i1 true to i32
  %t230 = shl i32 %t229, 2
  %t231 = or i32 %t228, %t230
  call void @"?told@@YAXH@Z"(i32 %t231)
  %t232 = zext i1 false to i32
  %t233 = shl i32 %t232, 0
  %t234 = zext i1 false to i32
  %t235 = shl i32 %t234, 1
  %t236 = or i32 %t233, %t235
  %t237 = zext i1 false to i32
  %t238 = shl i32 %t237, 2
  %t239 = or i32 %t236, %t238
  call void @"?told@@YAXH@Z"(i32 %t239)
  %t240 = zext i1 true to i32
  %t241 = shl i32 %t240, 0
  %t242 = zext i1 true to i32
  %t243 = shl i32 %t242, 1
  %t244 = or i32 %t241, %t243
  %t245 = zext i1 true to i32
  %t246 = shl i32 %t245, 2
  %t247 = or i32 %t244, %t246
  call void @"?told@@YAXH@Z"(i32 %t247)
  %t248 = zext i1 true to i32
  %t249 = shl i32 %t248, 0
  %t250 = zext i1 true to i32
  %t251 = shl i32 %t250, 1
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 2
  %t255 = or i32 %t252, %t254
  call void @"?told@@YAXH@Z"(i32 %t255)
  %t256 = zext i1 false to i32
  %t257 = shl i32 %t256, 0
  %t258 = zext i1 false to i32
  %t259 = shl i32 %t258, 1
  %t260 = or i32 %t257, %t259
  %t261 = zext i1 false to i32
  %t262 = shl i32 %t261, 2
  %t263 = or i32 %t260, %t262
  call void @"?told@@YAXH@Z"(i32 %t263)
  %t264 = zext i1 true to i32
  %t265 = shl i32 %t264, 0
  %t266 = zext i1 true to i32
  %t267 = shl i32 %t266, 1
  %t268 = or i32 %t265, %t267
  %t269 = zext i1 false to i32
  %t270 = shl i32 %t269, 2
  %t271 = or i32 %t268, %t270
  call void @"?told@@YAXH@Z"(i32 %t271)
  %t272 = zext i1 false to i32
  %t273 = shl i32 %t272, 0
  %t274 = zext i1 false to i32
  %t275 = shl i32 %t274, 1
  %t276 = or i32 %t273, %t275
  %t277 = zext i1 false to i32
  %t278 = shl i32 %t277, 2
  %t279 = or i32 %t276, %t278
  call void @"?told@@YAXH@Z"(i32 %t279)
  %t280 = zext i1 false to i32
  %t281 = shl i32 %t280, 0
  %t282 = zext i1 false to i32
  %t283 = shl i32 %t282, 1
  %t284 = or i32 %t281, %t283
  %t285 = zext i1 false to i32
  %t286 = shl i32 %t285, 2
  %t287 = or i32 %t284, %t286
  call void @"?told@@YAXH@Z"(i32 %t287)
  %t288 = zext i1 false to i32
  %t289 = shl i32 %t288, 0
  %t290 = zext i1 false to i32
  %t291 = shl i32 %t290, 1
  %t292 = or i32 %t289, %t291
  %t293 = zext i1 false to i32
  %t294 = shl i32 %t293, 2
  %t295 = or i32 %t292, %t294
  call void @"?told@@YAXH@Z"(i32 %t295)
  %t296 = zext i1 true to i32
  %t297 = shl i32 %t296, 0
  %t298 = zext i1 true to i32
  %t299 = shl i32 %t298, 1
  %t300 = or i32 %t297, %t299
  %t301 = zext i1 true to i32
  %t302 = shl i32 %t301, 2
  %t303 = or i32 %t300, %t302
  call void @"?told@@YAXH@Z"(i32 %t303)
  %t304 = zext i1 true to i32
  %t305 = shl i32 %t304, 0
  %t306 = zext i1 true to i32
  %t307 = shl i32 %t306, 1
  %t308 = or i32 %t305, %t307
  %t309 = zext i1 false to i32
  %t310 = shl i32 %t309, 2
  %t311 = or i32 %t308, %t310
  call void @"?told@@YAXH@Z"(i32 %t311)
  %t312 = zext i1 true to i32
  %t313 = shl i32 %t312, 0
  %t314 = zext i1 true to i32
  %t315 = shl i32 %t314, 1
  %t316 = or i32 %t313, %t315
  %t317 = zext i1 true to i32
  %t318 = shl i32 %t317, 2
  %t319 = or i32 %t316, %t318
  call void @"?told@@YAXH@Z"(i32 %t319)
  ret void
}

define internal void @"?part9@@YAXXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 0
  %t2 = zext i1 true to i32
  %t3 = shl i32 %t2, 1
  %t4 = or i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 false to i32
  %t9 = shl i32 %t8, 0
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 1
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 2
  %t15 = or i32 %t12, %t14
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 0
  %t18 = zext i1 false to i32
  %t19 = shl i32 %t18, 1
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 2
  %t23 = or i32 %t20, %t22
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 false to i32
  %t25 = shl i32 %t24, 0
  %t26 = zext i1 false to i32
  %t27 = shl i32 %t26, 1
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 false to i32
  %t30 = shl i32 %t29, 2
  %t31 = or i32 %t28, %t30
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 0
  %t34 = zext i1 false to i32
  %t35 = shl i32 %t34, 1
  %t36 = or i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = shl i32 %t37, 2
  %t39 = or i32 %t36, %t38
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = zext i1 false to i32
  %t41 = shl i32 %t40, 0
  %t42 = zext i1 false to i32
  %t43 = shl i32 %t42, 1
  %t44 = or i32 %t41, %t43
  %t45 = zext i1 false to i32
  %t46 = shl i32 %t45, 2
  %t47 = or i32 %t44, %t46
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = zext i1 true to i32
  %t49 = shl i32 %t48, 0
  %t50 = zext i1 true to i32
  %t51 = shl i32 %t50, 1
  %t52 = or i32 %t49, %t51
  %t53 = zext i1 true to i32
  %t54 = shl i32 %t53, 2
  %t55 = or i32 %t52, %t54
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = zext i1 true to i32
  %t57 = shl i32 %t56, 0
  %t58 = zext i1 true to i32
  %t59 = shl i32 %t58, 1
  %t60 = or i32 %t57, %t59
  %t61 = zext i1 false to i32
  %t62 = shl i32 %t61, 2
  %t63 = or i32 %t60, %t62
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = zext i1 true to i32
  %t65 = shl i32 %t64, 0
  %t66 = zext i1 true to i32
  %t67 = shl i32 %t66, 1
  %t68 = or i32 %t65, %t67
  %t69 = zext i1 true to i32
  %t70 = shl i32 %t69, 2
  %t71 = or i32 %t68, %t70
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = zext i1 false to i32
  %t73 = shl i32 %t72, 0
  %t74 = zext i1 false to i32
  %t75 = shl i32 %t74, 1
  %t76 = or i32 %t73, %t75
  %t77 = zext i1 false to i32
  %t78 = shl i32 %t77, 2
  %t79 = or i32 %t76, %t78
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = zext i1 false to i32
  %t81 = shl i32 %t80, 0
  %t82 = zext i1 false to i32
  %t83 = shl i32 %t82, 1
  %t84 = or i32 %t81, %t83
  %t85 = zext i1 false to i32
  %t86 = shl i32 %t85, 2
  %t87 = or i32 %t84, %t86
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = zext i1 false to i32
  %t89 = shl i32 %t88, 0
  %t90 = zext i1 false to i32
  %t91 = shl i32 %t90, 1
  %t92 = or i32 %t89, %t91
  %t93 = zext i1 false to i32
  %t94 = shl i32 %t93, 2
  %t95 = or i32 %t92, %t94
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = zext i1 true to i32
  %t97 = shl i32 %t96, 0
  %t98 = zext i1 true to i32
  %t99 = shl i32 %t98, 1
  %t100 = or i32 %t97, %t99
  %t101 = zext i1 true to i32
  %t102 = shl i32 %t101, 2
  %t103 = or i32 %t100, %t102
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = zext i1 false to i32
  %t105 = shl i32 %t104, 0
  %t106 = zext i1 false to i32
  %t107 = shl i32 %t106, 1
  %t108 = or i32 %t105, %t107
  %t109 = zext i1 false to i32
  %t110 = shl i32 %t109, 2
  %t111 = or i32 %t108, %t110
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = zext i1 true to i32
  %t113 = shl i32 %t112, 0
  %t114 = zext i1 true to i32
  %t115 = shl i32 %t114, 1
  %t116 = or i32 %t113, %t115
  %t117 = zext i1 true to i32
  %t118 = shl i32 %t117, 2
  %t119 = or i32 %t116, %t118
  call void @"?told@@YAXH@Z"(i32 %t119)
  %t120 = zext i1 false to i32
  %t121 = shl i32 %t120, 0
  %t122 = zext i1 false to i32
  %t123 = shl i32 %t122, 1
  %t124 = or i32 %t121, %t123
  %t125 = zext i1 false to i32
  %t126 = shl i32 %t125, 2
  %t127 = or i32 %t124, %t126
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = zext i1 false to i32
  %t129 = shl i32 %t128, 0
  %t130 = zext i1 false to i32
  %t131 = shl i32 %t130, 1
  %t132 = or i32 %t129, %t131
  %t133 = zext i1 false to i32
  %t134 = shl i32 %t133, 2
  %t135 = or i32 %t132, %t134
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = zext i1 false to i32
  %t137 = shl i32 %t136, 0
  %t138 = zext i1 false to i32
  %t139 = shl i32 %t138, 1
  %t140 = or i32 %t137, %t139
  %t141 = zext i1 false to i32
  %t142 = shl i32 %t141, 2
  %t143 = or i32 %t140, %t142
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = zext i1 false to i32
  %t145 = shl i32 %t144, 0
  %t146 = zext i1 false to i32
  %t147 = shl i32 %t146, 1
  %t148 = or i32 %t145, %t147
  %t149 = zext i1 false to i32
  %t150 = shl i32 %t149, 2
  %t151 = or i32 %t148, %t150
  call void @"?told@@YAXH@Z"(i32 %t151)
  %t152 = zext i1 false to i32
  %t153 = shl i32 %t152, 0
  %t154 = zext i1 false to i32
  %t155 = shl i32 %t154, 1
  %t156 = or i32 %t153, %t155
  %t157 = zext i1 false to i32
  %t158 = shl i32 %t157, 2
  %t159 = or i32 %t156, %t158
  call void @"?told@@YAXH@Z"(i32 %t159)
  %t160 = zext i1 false to i32
  %t161 = shl i32 %t160, 0
  %t162 = zext i1 false to i32
  %t163 = shl i32 %t162, 1
  %t164 = or i32 %t161, %t163
  %t165 = zext i1 false to i32
  %t166 = shl i32 %t165, 2
  %t167 = or i32 %t164, %t166
  call void @"?told@@YAXH@Z"(i32 %t167)
  %t168 = zext i1 false to i32
  %t169 = shl i32 %t168, 0
  %t170 = zext i1 false to i32
  %t171 = shl i32 %t170, 1
  %t172 = or i32 %t169, %t171
  %t173 = zext i1 false to i32
  %t174 = shl i32 %t173, 2
  %t175 = or i32 %t172, %t174
  call void @"?told@@YAXH@Z"(i32 %t175)
  %t176 = zext i1 false to i32
  %t177 = shl i32 %t176, 0
  %t178 = zext i1 false to i32
  %t179 = shl i32 %t178, 1
  %t180 = or i32 %t177, %t179
  %t181 = zext i1 false to i32
  %t182 = shl i32 %t181, 2
  %t183 = or i32 %t180, %t182
  call void @"?told@@YAXH@Z"(i32 %t183)
  %t184 = zext i1 false to i32
  %t185 = shl i32 %t184, 0
  %t186 = zext i1 false to i32
  %t187 = shl i32 %t186, 1
  %t188 = or i32 %t185, %t187
  %t189 = zext i1 false to i32
  %t190 = shl i32 %t189, 2
  %t191 = or i32 %t188, %t190
  call void @"?told@@YAXH@Z"(i32 %t191)
  %t192 = zext i1 false to i32
  %t193 = shl i32 %t192, 0
  %t194 = zext i1 false to i32
  %t195 = shl i32 %t194, 1
  %t196 = or i32 %t193, %t195
  %t197 = zext i1 false to i32
  %t198 = shl i32 %t197, 2
  %t199 = or i32 %t196, %t198
  call void @"?told@@YAXH@Z"(i32 %t199)
  %t200 = zext i1 false to i32
  %t201 = shl i32 %t200, 0
  %t202 = zext i1 false to i32
  %t203 = shl i32 %t202, 1
  %t204 = or i32 %t201, %t203
  %t205 = zext i1 false to i32
  %t206 = shl i32 %t205, 2
  %t207 = or i32 %t204, %t206
  call void @"?told@@YAXH@Z"(i32 %t207)
  %t208 = zext i1 false to i32
  %t209 = shl i32 %t208, 0
  %t210 = zext i1 false to i32
  %t211 = shl i32 %t210, 1
  %t212 = or i32 %t209, %t211
  %t213 = zext i1 false to i32
  %t214 = shl i32 %t213, 2
  %t215 = or i32 %t212, %t214
  call void @"?told@@YAXH@Z"(i32 %t215)
  %t216 = zext i1 false to i32
  %t217 = shl i32 %t216, 0
  %t218 = zext i1 false to i32
  %t219 = shl i32 %t218, 1
  %t220 = or i32 %t217, %t219
  %t221 = zext i1 false to i32
  %t222 = shl i32 %t221, 2
  %t223 = or i32 %t220, %t222
  call void @"?told@@YAXH@Z"(i32 %t223)
  %t224 = zext i1 false to i32
  %t225 = shl i32 %t224, 0
  %t226 = zext i1 false to i32
  %t227 = shl i32 %t226, 1
  %t228 = or i32 %t225, %t227
  %t229 = zext i1 false to i32
  %t230 = shl i32 %t229, 2
  %t231 = or i32 %t228, %t230
  call void @"?told@@YAXH@Z"(i32 %t231)
  %t232 = zext i1 false to i32
  %t233 = shl i32 %t232, 0
  %t234 = zext i1 false to i32
  %t235 = shl i32 %t234, 1
  %t236 = or i32 %t233, %t235
  %t237 = zext i1 false to i32
  %t238 = shl i32 %t237, 2
  %t239 = or i32 %t236, %t238
  call void @"?told@@YAXH@Z"(i32 %t239)
  %t240 = zext i1 false to i32
  %t241 = shl i32 %t240, 0
  %t242 = zext i1 false to i32
  %t243 = shl i32 %t242, 1
  %t244 = or i32 %t241, %t243
  %t245 = zext i1 false to i32
  %t246 = shl i32 %t245, 2
  %t247 = or i32 %t244, %t246
  call void @"?told@@YAXH@Z"(i32 %t247)
  %t248 = zext i1 false to i32
  %t249 = shl i32 %t248, 0
  %t250 = zext i1 false to i32
  %t251 = shl i32 %t250, 1
  %t252 = or i32 %t249, %t251
  %t253 = zext i1 false to i32
  %t254 = shl i32 %t253, 2
  %t255 = or i32 %t252, %t254
  call void @"?told@@YAXH@Z"(i32 %t255)
  %t256 = zext i1 false to i32
  %t257 = shl i32 %t256, 0
  %t258 = zext i1 false to i32
  %t259 = shl i32 %t258, 1
  %t260 = or i32 %t257, %t259
  %t261 = zext i1 false to i32
  %t262 = shl i32 %t261, 2
  %t263 = or i32 %t260, %t262
  call void @"?told@@YAXH@Z"(i32 %t263)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v75, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

