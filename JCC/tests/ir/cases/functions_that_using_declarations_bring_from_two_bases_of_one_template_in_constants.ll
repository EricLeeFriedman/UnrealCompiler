target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v350 = alloca i32, align 4
  %v351 = alloca i32, align 4
  store i32 0, ptr %v350, align 4
  store i32 0, ptr %v351, align 4
  %t0 = call i32 @"?f@n0@@YAH_N@Z"(i1 zeroext true)
  %t1 = icmp eq i32 8, %t0
  %t2 = load i32, ptr %v350, align 4
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v350, align 4
  %t5 = load i32, ptr %v351, align 4
  %t6 = mul nsw i32 %t5, 31
  %t7 = add nsw i32 %t6, 8
  %t8 = and i32 %t7, 65535
  store i32 %t8, ptr %v351, align 4
  %t9 = call i32 @"?f@n1@@YAH_N@Z"(i1 zeroext true)
  %t10 = icmp eq i32 8, %t9
  %t11 = load i32, ptr %v350, align 4
  %t12 = zext i1 %t10 to i32
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v350, align 4
  %t14 = load i32, ptr %v351, align 4
  %t15 = mul nsw i32 %t14, 31
  %t16 = add nsw i32 %t15, 8
  %t17 = and i32 %t16, 65535
  store i32 %t17, ptr %v351, align 4
  %t18 = call i32 @"?f@n2@@YAH_N@Z"(i1 zeroext true)
  %t19 = icmp eq i32 801, %t18
  %t20 = load i32, ptr %v350, align 4
  %t21 = zext i1 %t19 to i32
  %t22 = add nsw i32 %t20, %t21
  store i32 %t22, ptr %v350, align 4
  %t23 = load i32, ptr %v351, align 4
  %t24 = mul nsw i32 %t23, 31
  %t25 = add nsw i32 %t24, 801
  %t26 = and i32 %t25, 65535
  store i32 %t26, ptr %v351, align 4
  %t27 = call i32 @"?f@n3@@YAH_N@Z"(i1 zeroext true)
  %t28 = icmp eq i32 408, %t27
  %t29 = load i32, ptr %v350, align 4
  %t30 = zext i1 %t28 to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v350, align 4
  %t32 = load i32, ptr %v351, align 4
  %t33 = mul nsw i32 %t32, 31
  %t34 = add nsw i32 %t33, 408
  %t35 = and i32 %t34, 65535
  store i32 %t35, ptr %v351, align 4
  %t36 = call i32 @"?f@n4@@YAH_N@Z"(i1 zeroext true)
  %t37 = icmp eq i32 8, %t36
  %t38 = load i32, ptr %v350, align 4
  %t39 = zext i1 %t37 to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v350, align 4
  %t41 = load i32, ptr %v351, align 4
  %t42 = mul nsw i32 %t41, 31
  %t43 = add nsw i32 %t42, 8
  %t44 = and i32 %t43, 65535
  store i32 %t44, ptr %v351, align 4
  %t45 = call i32 @"?f@n5@@YAH_N@Z"(i1 zeroext true)
  %t46 = icmp eq i32 1224, %t45
  %t47 = load i32, ptr %v350, align 4
  %t48 = zext i1 %t46 to i32
  %t49 = add nsw i32 %t47, %t48
  store i32 %t49, ptr %v350, align 4
  %t50 = load i32, ptr %v351, align 4
  %t51 = mul nsw i32 %t50, 31
  %t52 = add nsw i32 %t51, 1224
  %t53 = and i32 %t52, 65535
  store i32 %t53, ptr %v351, align 4
  %t54 = call i32 @"?f@n6@@YAH_N@Z"(i1 zeroext true)
  %t55 = icmp eq i32 801, %t54
  %t56 = load i32, ptr %v350, align 4
  %t57 = zext i1 %t55 to i32
  %t58 = add nsw i32 %t56, %t57
  store i32 %t58, ptr %v350, align 4
  %t59 = load i32, ptr %v351, align 4
  %t60 = mul nsw i32 %t59, 31
  %t61 = add nsw i32 %t60, 801
  %t62 = and i32 %t61, 65535
  store i32 %t62, ptr %v351, align 4
  %t63 = call i32 @"?f@n7@@YAH_N@Z"(i1 zeroext true)
  %t64 = icmp eq i32 101251251, %t63
  %t65 = load i32, ptr %v350, align 4
  %t66 = zext i1 %t64 to i32
  %t67 = add nsw i32 %t65, %t66
  store i32 %t67, ptr %v350, align 4
  %t68 = load i32, ptr %v351, align 4
  %t69 = mul nsw i32 %t68, 31
  %t70 = add nsw i32 %t69, 101251251
  %t71 = and i32 %t70, 65535
  store i32 %t71, ptr %v351, align 4
  %t72 = call i32 @"?f@n8@@YAH_N@Z"(i1 zeroext true)
  %t73 = icmp eq i32 1207, %t72
  %t74 = load i32, ptr %v350, align 4
  %t75 = zext i1 %t73 to i32
  %t76 = add nsw i32 %t74, %t75
  store i32 %t76, ptr %v350, align 4
  %t77 = load i32, ptr %v351, align 4
  %t78 = mul nsw i32 %t77, 31
  %t79 = add nsw i32 %t78, 1207
  %t80 = and i32 %t79, 65535
  store i32 %t80, ptr %v351, align 4
  %t81 = call i32 @"?f@n9@@YAH_N@Z"(i1 zeroext true)
  %t82 = icmp eq i32 7612, %t81
  %t83 = load i32, ptr %v350, align 4
  %t84 = zext i1 %t82 to i32
  %t85 = add nsw i32 %t83, %t84
  store i32 %t85, ptr %v350, align 4
  %t86 = load i32, ptr %v351, align 4
  %t87 = mul nsw i32 %t86, 31
  %t88 = add nsw i32 %t87, 7612
  %t89 = and i32 %t88, 65535
  store i32 %t89, ptr %v351, align 4
  %t90 = call i32 @"?f@n10@@YAH_N@Z"(i1 zeroext true)
  %t91 = icmp eq i32 805, %t90
  %t92 = load i32, ptr %v350, align 4
  %t93 = zext i1 %t91 to i32
  %t94 = add nsw i32 %t92, %t93
  store i32 %t94, ptr %v350, align 4
  %t95 = load i32, ptr %v351, align 4
  %t96 = mul nsw i32 %t95, 31
  %t97 = add nsw i32 %t96, 805
  %t98 = and i32 %t97, 65535
  store i32 %t98, ptr %v351, align 4
  %t99 = call i32 @"?f@n11@@YAH_N@Z"(i1 zeroext true)
  %t100 = icmp eq i32 801, %t99
  %t101 = load i32, ptr %v350, align 4
  %t102 = zext i1 %t100 to i32
  %t103 = add nsw i32 %t101, %t102
  store i32 %t103, ptr %v350, align 4
  %t104 = load i32, ptr %v351, align 4
  %t105 = mul nsw i32 %t104, 31
  %t106 = add nsw i32 %t105, 801
  %t107 = and i32 %t106, 65535
  store i32 %t107, ptr %v351, align 4
  %t108 = call i32 @"?f@n12@@YAH_N@Z"(i1 zeroext true)
  %t109 = icmp eq i32 901, %t108
  %t110 = load i32, ptr %v350, align 4
  %t111 = zext i1 %t109 to i32
  %t112 = add nsw i32 %t110, %t111
  store i32 %t112, ptr %v350, align 4
  %t113 = load i32, ptr %v351, align 4
  %t114 = mul nsw i32 %t113, 31
  %t115 = add nsw i32 %t114, 901
  %t116 = and i32 %t115, 65535
  store i32 %t116, ptr %v351, align 4
  %t117 = call i32 @"?f@n13@@YAH_N@Z"(i1 zeroext true)
  %t118 = icmp eq i32 21, %t117
  %t119 = load i32, ptr %v350, align 4
  %t120 = zext i1 %t118 to i32
  %t121 = add nsw i32 %t119, %t120
  store i32 %t121, ptr %v350, align 4
  %t122 = load i32, ptr %v351, align 4
  %t123 = mul nsw i32 %t122, 31
  %t124 = add nsw i32 %t123, 21
  %t125 = and i32 %t124, 65535
  store i32 %t125, ptr %v351, align 4
  %t126 = call i32 @"?f@n14@@YAH_N@Z"(i1 zeroext true)
  %t127 = icmp eq i32 3, %t126
  %t128 = load i32, ptr %v350, align 4
  %t129 = zext i1 %t127 to i32
  %t130 = add nsw i32 %t128, %t129
  store i32 %t130, ptr %v350, align 4
  %t131 = load i32, ptr %v351, align 4
  %t132 = mul nsw i32 %t131, 31
  %t133 = add nsw i32 %t132, 3
  %t134 = and i32 %t133, 65535
  store i32 %t134, ptr %v351, align 4
  %t135 = call i32 @"?f@n15@@YAH_N@Z"(i1 zeroext true)
  %t136 = icmp eq i32 21, %t135
  %t137 = load i32, ptr %v350, align 4
  %t138 = zext i1 %t136 to i32
  %t139 = add nsw i32 %t137, %t138
  store i32 %t139, ptr %v350, align 4
  %t140 = load i32, ptr %v351, align 4
  %t141 = mul nsw i32 %t140, 31
  %t142 = add nsw i32 %t141, 21
  %t143 = and i32 %t142, 65535
  store i32 %t143, ptr %v351, align 4
  %t144 = call i32 @"?f@n16@@YAH_N@Z"(i1 zeroext true)
  %t145 = icmp eq i32 12, %t144
  %t146 = load i32, ptr %v350, align 4
  %t147 = zext i1 %t145 to i32
  %t148 = add nsw i32 %t146, %t147
  store i32 %t148, ptr %v350, align 4
  %t149 = load i32, ptr %v351, align 4
  %t150 = mul nsw i32 %t149, 31
  %t151 = add nsw i32 %t150, 12
  %t152 = and i32 %t151, 65535
  store i32 %t152, ptr %v351, align 4
  %t153 = call i32 @"?f@n17@@YAH_N@Z"(i1 zeroext true)
  %t154 = icmp eq i32 41, %t153
  %t155 = load i32, ptr %v350, align 4
  %t156 = zext i1 %t154 to i32
  %t157 = add nsw i32 %t155, %t156
  store i32 %t157, ptr %v350, align 4
  %t158 = load i32, ptr %v351, align 4
  %t159 = mul nsw i32 %t158, 31
  %t160 = add nsw i32 %t159, 41
  %t161 = and i32 %t160, 65535
  store i32 %t161, ptr %v351, align 4
  %t162 = call i32 @"?f@n18@@YAH_N@Z"(i1 zeroext true)
  %t163 = icmp eq i32 2, %t162
  %t164 = load i32, ptr %v350, align 4
  %t165 = zext i1 %t163 to i32
  %t166 = add nsw i32 %t164, %t165
  store i32 %t166, ptr %v350, align 4
  %t167 = load i32, ptr %v351, align 4
  %t168 = mul nsw i32 %t167, 31
  %t169 = add nsw i32 %t168, 2
  %t170 = and i32 %t169, 65535
  store i32 %t170, ptr %v351, align 4
  %t171 = load i32, ptr %v350, align 4
  %t172 = mul nsw i32 %t171, 1000
  %t173 = load i32, ptr %v351, align 4
  %t174 = and i32 %t173, 511
  %t175 = add nsw i32 %t172, %t174
  ret i32 %t175
}

define linkonce_odr dso_local i32 @"?f@n0@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v26 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v26, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 1
  %t2 = getelementptr inbounds i8, ptr %m0, i64 1
  %t3 = call i32 @"?f@?$B@_J@n0@@QEBAH_J@Z"(ptr %t2, i64 3)
  ret i32 %t3
}

$"?f@n0@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n1@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v40 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v40, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 1
  %t2 = getelementptr inbounds i8, ptr %m0, i64 1
  %t3 = call i32 @"?f@?$B@N@n1@@QEBAHN@Z"(ptr %t2, double 0x4008000000000000)
  ret i32 %t3
}

$"?f@n1@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n2@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v54 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v54, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 1
  %t2 = call i32 @"?g@S@n2@@QEBAHXZ"(ptr %m0)
  ret i32 %t2
}

$"?f@n2@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n3@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v68 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v68, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 1
  %t2 = getelementptr inbounds i8, ptr %m0, i64 1
  %t3 = call i32 @"??R?$B@_J@n3@@QEBAH_J@Z"(ptr %t2, i64 3)
  %t4 = getelementptr inbounds i8, ptr %m1, i64 1
  %t5 = call i32 @"??R?$B@H@n3@@QEBAHH@Z"(ptr %m1, i32 3)
  %t6 = mul nsw i32 100, %t5
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?f@n3@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n4@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v82 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v82, align 1
  %t1 = call i32 @"?f@?$B@_J@n4@@SAH_J@Z"(i64 3)
  ret i32 %t1
}

$"?f@n4@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n5@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v97 = alloca i8, align 1
  %v99 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v97, align 1
  %t1 = sext i32 3 to i64
  %t2 = mul i64 4, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %v99, align 4
  %t4 = getelementptr inbounds i8, ptr %v99, i64 4
  %t5 = sext i32 3 to i64
  %t6 = mul i64 8, %t5
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %t4, align 4
  %t8 = getelementptr inbounds i8, ptr %v99, i64 4
  %t9 = call i32 @"?f@?$B@_J@n5@@QEBAH_J@Z"(ptr %t8, i64 3)
  %t10 = call i32 @"?f@?$B@H@n5@@QEBAHH@Z"(ptr %v99, i32 3)
  %t11 = mul nsw i32 100, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"?f@n5@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n6@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v118 = alloca i8, align 1
  %v120 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v118, align 1
  %t1 = getelementptr inbounds i8, ptr %v120, i64 4
  store i32 1, ptr %v120, align 4
  %t2 = call ptr @"??0?$B@_J@n6@@QEAA@_J@Z"(ptr %t1, i64 3)
  %t3 = load i32, ptr %v120, align 4
  %t4 = getelementptr inbounds i8, ptr %v120, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 100, %t5
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?f@n6@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n7@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v147 = alloca i8, align 1
  %v149 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v147, align 1
  %t1 = sext i32 3 to i64
  %t2 = mul i64 4, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %v149, align 4
  %t4 = getelementptr inbounds i8, ptr %v149, i64 4
  %t5 = sext i32 3 to i64
  %t6 = mul i64 8, %t5
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %t4, align 4
  %t8 = getelementptr inbounds i8, ptr %v149, i64 4
  %t9 = call i32 @"??R?$B@_J@n7@@QEAAH_J@Z"(ptr %t8, i64 3)
  %t10 = call i32 @"??R?$B@H@n7@@QEAAHH@Z"(ptr %v149, i32 3)
  %t11 = mul nsw i32 100, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr %v149, i64 4
  %t14 = call i32 @"??D?$B@_J@n7@@QEBAH_J@Z"(ptr %t13, i64 3)
  %t15 = mul nsw i32 10000, %t14
  %t16 = add nsw i32 %t12, %t15
  %t17 = call i32 @"??D?$B@H@n7@@QEBAHH@Z"(ptr %v149, i32 3)
  %t18 = add nsw i32 %t16, %t17
  %t19 = getelementptr inbounds i8, ptr %v149, i64 4
  %t20 = call i32 @"??$t@H@?$B@_J@n7@@QEBAH_JH@Z"(ptr %t19, i64 3, i32 1)
  %t21 = mul nsw i32 1000000, %t20
  %t22 = add nsw i32 %t18, %t21
  %t23 = call i32 @"??$t@H@?$B@H@n7@@QEBAHHH@Z"(ptr %v149, i32 3, i32 1)
  %t24 = add nsw i32 %t22, %t23
  %t25 = getelementptr inbounds i8, ptr %v149, i64 4
  %t26 = call i32 @"?i@?$B@_J@n7@@QEBAH_J@Z"(ptr %t25, i64 4)
  %t27 = mul nsw i32 %t26, 3000000
  %t28 = add nsw i32 %t24, %t27
  ret i32 %t28
}

$"?f@n7@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n8@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v168 = alloca i8, align 1
  %v170 = alloca [40 x i8], align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v168, align 1
  store ptr @"??_7?$B@H@n8@@6B@", ptr %v170, align 8
  %t1 = getelementptr inbounds i8, ptr %v170, i64 8
  %t2 = sext i32 3 to i64
  %t3 = mul i64 4, %t2
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %v170, i64 16
  store ptr @"??_7?$B@_J@n8@@6B@", ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = sext i32 3 to i64
  %t8 = mul i64 8, %t7
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %t6, align 4
  store ptr @"??_7?$S@U?$B@H@n8@@U?$B@_J@2@@n8@@6B?$B@H@1@@", ptr %v170, align 8
  %t10 = getelementptr inbounds i8, ptr %v170, i64 16
  store ptr @"??_7?$S@U?$B@H@n8@@U?$B@_J@2@@n8@@6B?$B@_J@1@@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %v170, i64 32
  store i32 7, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v170, i64 16
  %t13 = call i32 @"?g@?$B@_J@n8@@QEAAH_J@Z"(ptr %t12, i64 3)
  %t14 = call i32 @"?g@?$B@H@n8@@QEAAHH@Z"(ptr %v170, i32 3)
  %t15 = mul nsw i32 100, %t14
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

$"?f@n8@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n9@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v195 = alloca i8, align 1
  %v197 = alloca [12 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v195, align 1
  %t1 = sext i32 3 to i64
  %t2 = mul i64 4, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %v197, align 4
  %t4 = getelementptr inbounds i8, ptr %v197, i64 4
  store i32 5, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v197, i64 8
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v197, i64 8
  store i32 6, ptr %t6, align 4
  %t7 = call i32 @"?g@?$B@H@n9@@QEBAHH@Z"(ptr %v197, i32 3)
  %t8 = getelementptr inbounds i8, ptr %v197, i64 8
  %t9 = call i32 @"?g@?$B@PEAH@n9@@QEBAHPEAH@Z"(ptr %t8, ptr null)
  %t10 = mul nsw i32 100, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr %v197, i64 8
  %t13 = call i32 @"??$g@H@?$B@PEAH@n9@@QEBAHPEAHH@Z"(ptr %t12, ptr null, i32 1)
  %t14 = mul nsw i32 1000, %t13
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

$"?f@n9@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n10@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v218 = alloca i8, align 1
  %v220 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v218, align 1
  %t1 = getelementptr inbounds i8, ptr %v220, i64 4
  store i32 5, ptr %v220, align 4
  %t2 = call ptr @"??0?$B@PEA_J@n10@@QEAA@PEA_J@Z"(ptr %t1, ptr null)
  %t3 = load i32, ptr %v220, align 4
  %t4 = getelementptr inbounds i8, ptr %v220, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 100, %t5
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?f@n10@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n11@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v235 = alloca i8, align 1
  %v237 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v235, align 1
  %t1 = getelementptr inbounds i8, ptr %v237, i64 4
  store i32 1, ptr %v237, align 4
  %t2 = call ptr @"??0?$B@_J@n11@@QEAA@_J@Z"(ptr %t1, i64 3)
  %t3 = load i32, ptr %v237, align 4
  %t4 = getelementptr inbounds i8, ptr %v237, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 100, %t5
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?f@n11@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n12@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v254 = alloca i8, align 1
  %v256 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v254, align 1
  %t1 = getelementptr inbounds i8, ptr %v256, i64 4
  store i32 1, ptr %v256, align 4
  %t2 = call ptr @"??$?0D@?$B@_J@n12@@QEAA@_JD@Z"(ptr %t1, i64 3, i8 97)
  %t3 = load i32, ptr %v256, align 4
  %t4 = getelementptr inbounds i8, ptr %v256, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 100, %t5
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?f@n12@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n13@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v270 = alloca i8, align 1
  %v272 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v270, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v272, i8 0, i64 8, i1 false)
  store i32 1, ptr %v272, align 4
  %t1 = getelementptr inbounds i8, ptr %v272, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = call i32 @"?g@?$S@UB@n13@@UC@2@@n13@@QEBAHXZ"(ptr %v272)
  ret i32 %t2
}

$"?f@n13@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n14@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v285 = alloca i8, align 1
  %v287 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v285, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v287, i8 0, i64 8, i1 false)
  store i32 1, ptr %v287, align 4
  %t1 = getelementptr inbounds i8, ptr %v287, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = call i32 @"?g@?$S@UB@n14@@UC@2@@n14@@QEBAHXZ"(ptr %v287)
  ret i32 %t2
}

$"?f@n14@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n15@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v300 = alloca i8, align 1
  %v302 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v300, align 1
  store i32 1, ptr %v302, align 4
  %t1 = getelementptr inbounds i8, ptr %v302, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = call i32 @"?g@?$S@U?$B@$00@n15@@U?$B@$01@2@@n15@@QEBAHXZ"(ptr %v302)
  ret i32 %t2
}

$"?f@n15@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n16@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v311 = alloca i8, align 1
  %v313 = alloca [8 x i8], align 4
  %v314 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v311, align 1
  store i32 1, ptr %v313, align 4
  %t1 = getelementptr inbounds i8, ptr %v313, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = icmp eq ptr %v313, null
  %t3 = getelementptr inbounds i8, ptr %v313, i64 4
  %t4 = select i1 %t2, ptr null, ptr %t3
  store ptr %t4, ptr %v314, align 8
  %t5 = load ptr, ptr %v314, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v313, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"?f@n16@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n17@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v330 = alloca i8, align 1
  %v332 = alloca [12 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v330, align 1
  store i32 1, ptr %v332, align 4
  %t1 = getelementptr inbounds i8, ptr %v332, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  call void @"?set@S@n17@@QEAAXXZ"(ptr %v332)
  %t3 = call i32 @"?g@S@n17@@QEBAHXZ"(ptr %v332)
  ret i32 %t3
}

$"?f@n17@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n18@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v346 = alloca i8, align 1
  %v348 = alloca [12 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v346, align 1
  store i32 1, ptr %v348, align 4
  %t1 = getelementptr inbounds i8, ptr %v348, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v348, i64 4
  %t4 = sext i32 4 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"?f@n18@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@_J@n0@@QEBAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v19, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?f@?$B@_J@n0@@QEBAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@N@n1@@QEBAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v33, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?f@?$B@N@n1@@QEBAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@S@n2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 1
  %t2 = call i32 @"?f@?$B@D@n2@@QEBAHD@Z"(ptr %t1, i8 97)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?f@?$B@_J@n2@@QEBAH_J@Z"(ptr %t3, i64 3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?g@S@n2@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$B@_J@n3@@QEBAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v61, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??R?$B@_J@n3@@QEBAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$B@H@n3@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v61, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??R?$B@H@n3@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@_J@n4@@SAH_J@Z"(i64 %a0) comdat {
L0:
  %v75 = alloca i64, align 8
  store i64 %a0, ptr %v75, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?f@?$B@_J@n4@@SAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@_J@n5@@QEBAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v90 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v90, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?f@?$B@_J@n5@@QEBAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@H@n5@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v90 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v90, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?f@?$B@H@n5@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$B@_J@n6@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v106 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v106, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$B@_J@n6@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$B@_J@n7@@QEAAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v127 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v127, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret i32 %t1
}

$"??R?$B@_J@n7@@QEAAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$B@H@n7@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v127 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v127, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret i32 %t1
}

$"??R?$B@H@n7@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??D?$B@_J@n7@@QEBAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v129 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v129, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??D?$B@_J@n7@@QEBAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??D?$B@H@n7@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v129 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v129, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??D?$B@H@n7@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$B@_J@n7@@QEBAH_JH@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v132 = alloca i64, align 8
  %v133 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v132, align 8
  store i32 %a1, ptr %v133, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v133, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$t@H@?$B@_J@n7@@QEBAH_JH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$B@H@n7@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v132 = alloca i32, align 4
  %v133 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v132, align 4
  store i32 %a1, ptr %v133, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v133, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$t@H@?$B@H@n7@@QEBAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?i@?$B@_J@n7@@QEBAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v137 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v137, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?h@?$B@_J@n7@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?i@?$B@_J@n7@@QEBAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$B@_J@n8@@QEAAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v158 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v158, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %v158, align 8
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t0, i64 %t1)
  ret i32 %t5
}

$"?g@?$B@_J@n8@@QEAAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$B@H@n8@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v158 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v158, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v158, align 4
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t0, i32 %t1)
  ret i32 %t5
}

$"?g@?$B@H@n8@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$B@H@n9@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v177 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v177, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?g@?$B@H@n9@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$B@PEAH@n9@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v183 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v183, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?g@?$B@PEAH@n9@@QEBAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$B@PEAH@n9@@QEBAHPEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v186 = alloca ptr, align 8
  %v187 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v186, align 8
  store i32 %a1, ptr %v187, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$g@H@?$B@PEAH@n9@@QEBAHPEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$B@PEA_J@n10@@QEAA@PEA_J@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v212 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v212, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$B@PEA_J@n10@@QEAA@PEA_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$B@_J@n11@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v227 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v227, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$B@_J@n11@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0D@?$B@_J@n12@@QEAA@_JD@Z"(ptr %this, i64 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v245 = alloca i64, align 8
  %v246 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v245, align 8
  store i8 %a1, ptr %v246, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = add i64 8, 1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0D@?$B@_J@n12@@QEAA@_JD@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@UB@n13@@UC@2@@n13@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"?g@?$S@UB@n13@@UC@2@@n13@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@UB@n14@@UC@2@@n14@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 0
  %t5 = load i32, ptr %t0, align 4
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

$"?g@?$S@UB@n14@@UC@2@@n14@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@U?$B@$00@n15@@U?$B@$01@2@@n15@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = icmp eq ptr %t2, null
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = select i1 %t3, ptr null, ptr %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 10, %t6
  %t8 = add nsw i32 %t1, %t7
  ret i32 %t8
}

$"?g@?$S@U?$B@$00@n15@@U?$B@$01@2@@n15@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?set@S@n17@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?set@S@n17@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@S@n17@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"?g@S@n17@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@D@n2@@QEBAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v47, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"?f@?$B@D@n2@@QEBAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@_J@n2@@QEBAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v47, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?f@?$B@_J@n2@@QEBAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@?$B@_J@n7@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?h@?$B@_J@n7@@QEBAHXZ" = comdat any

@"??_7?$B@H@n8@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@?$B@H@n8@@UEAAHH@Z"], comdat, align 8

$"??_7?$B@H@n8@@6B@" = comdat any

@"??_7?$B@_J@n8@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@?$B@_J@n8@@UEAAH_J@Z"], comdat, align 8

$"??_7?$B@_J@n8@@6B@" = comdat any

@"??_7?$S@U?$B@H@n8@@U?$B@_J@2@@n8@@6B?$B@H@1@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@?$B@H@n8@@UEAAHH@Z"], comdat, align 8

$"??_7?$S@U?$B@H@n8@@U?$B@_J@2@@n8@@6B?$B@H@1@@" = comdat any

@"??_7?$S@U?$B@H@n8@@U?$B@_J@2@@n8@@6B?$B@_J@1@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@?$S@U?$B@H@n8@@U?$B@_J@2@@n8@@UEAAH_J@Z"], comdat, align 8

$"??_7?$S@U?$B@H@n8@@U?$B@_J@2@@n8@@6B?$B@_J@1@@" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@H@n8@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v156 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v156, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@?$B@H@n8@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@_J@n8@@UEAAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v156 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v156, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@?$B@_J@n8@@UEAAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$S@U?$B@H@n8@@U?$B@_J@2@@n8@@UEAAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v166 = alloca i64, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  store i64 %a0, ptr %v166, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@?$S@U?$B@H@n8@@U?$B@_J@2@@n8@@UEAAH_J@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

