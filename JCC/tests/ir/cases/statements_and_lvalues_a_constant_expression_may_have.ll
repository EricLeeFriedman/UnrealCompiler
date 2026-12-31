target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v241 = alloca i32, align 4
  %v242 = alloca i32, align 4
  store i32 0, ptr %v241, align 4
  store i32 0, ptr %v242, align 4
  %t0 = call i32 @"?f@n0@@YAH_N@Z"(i1 zeroext true)
  %t1 = icmp eq i32 404, %t0
  %t2 = load i32, ptr %v241, align 4
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v241, align 4
  %t5 = load i32, ptr %v242, align 4
  %t6 = mul nsw i32 %t5, 31
  %t7 = add nsw i32 %t6, 404
  %t8 = and i32 %t7, 65535
  store i32 %t8, ptr %v242, align 4
  %t9 = call i32 @"?f@n1@@YAH_N@Z"(i1 zeroext true)
  %t10 = icmp eq i32 5, %t9
  %t11 = load i32, ptr %v241, align 4
  %t12 = zext i1 %t10 to i32
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v241, align 4
  %t14 = load i32, ptr %v242, align 4
  %t15 = mul nsw i32 %t14, 31
  %t16 = add nsw i32 %t15, 5
  %t17 = and i32 %t16, 65535
  store i32 %t17, ptr %v242, align 4
  %t18 = call i32 @"?f@n2@@YAH_N@Z"(i1 zeroext true)
  %t19 = icmp eq i32 4, %t18
  %t20 = load i32, ptr %v241, align 4
  %t21 = zext i1 %t19 to i32
  %t22 = add nsw i32 %t20, %t21
  store i32 %t22, ptr %v241, align 4
  %t23 = load i32, ptr %v242, align 4
  %t24 = mul nsw i32 %t23, 31
  %t25 = add nsw i32 %t24, 4
  %t26 = and i32 %t25, 65535
  store i32 %t26, ptr %v242, align 4
  %t27 = call i32 @"?f@n3@@YAH_N@Z"(i1 zeroext true)
  %t28 = icmp eq i32 405, %t27
  %t29 = load i32, ptr %v241, align 4
  %t30 = zext i1 %t28 to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v241, align 4
  %t32 = load i32, ptr %v242, align 4
  %t33 = mul nsw i32 %t32, 31
  %t34 = add nsw i32 %t33, 405
  %t35 = and i32 %t34, 65535
  store i32 %t35, ptr %v242, align 4
  %t36 = call i32 @"?f@n4@@YAH_N@Z"(i1 zeroext true)
  %t37 = icmp eq i32 405, %t36
  %t38 = load i32, ptr %v241, align 4
  %t39 = zext i1 %t37 to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v241, align 4
  %t41 = load i32, ptr %v242, align 4
  %t42 = mul nsw i32 %t41, 31
  %t43 = add nsw i32 %t42, 405
  %t44 = and i32 %t43, 65535
  store i32 %t44, ptr %v242, align 4
  %t45 = call i32 @"?f@n5@@YAH_N@Z"(i1 zeroext true)
  %t46 = icmp eq i32 5, %t45
  %t47 = load i32, ptr %v241, align 4
  %t48 = zext i1 %t46 to i32
  %t49 = add nsw i32 %t47, %t48
  store i32 %t49, ptr %v241, align 4
  %t50 = load i32, ptr %v242, align 4
  %t51 = mul nsw i32 %t50, 31
  %t52 = add nsw i32 %t51, 5
  %t53 = and i32 %t52, 65535
  store i32 %t53, ptr %v242, align 4
  %t54 = call i32 @"?f@n6@@YAH_N@Z"(i1 zeroext true)
  %t55 = icmp eq i32 4, %t54
  %t56 = load i32, ptr %v241, align 4
  %t57 = zext i1 %t55 to i32
  %t58 = add nsw i32 %t56, %t57
  store i32 %t58, ptr %v241, align 4
  %t59 = load i32, ptr %v242, align 4
  %t60 = mul nsw i32 %t59, 31
  %t61 = add nsw i32 %t60, 4
  %t62 = and i32 %t61, 65535
  store i32 %t62, ptr %v242, align 4
  %t63 = call i32 @"?f@n7@@YAH_N@Z"(i1 zeroext true)
  %t64 = icmp eq i32 4, %t63
  %t65 = load i32, ptr %v241, align 4
  %t66 = zext i1 %t64 to i32
  %t67 = add nsw i32 %t65, %t66
  store i32 %t67, ptr %v241, align 4
  %t68 = load i32, ptr %v242, align 4
  %t69 = mul nsw i32 %t68, 31
  %t70 = add nsw i32 %t69, 4
  %t71 = and i32 %t70, 65535
  store i32 %t71, ptr %v242, align 4
  %t72 = call i32 @"?f@n8@@YAH_N@Z"(i1 zeroext true)
  %t73 = icmp eq i32 4, %t72
  %t74 = load i32, ptr %v241, align 4
  %t75 = zext i1 %t73 to i32
  %t76 = add nsw i32 %t74, %t75
  store i32 %t76, ptr %v241, align 4
  %t77 = load i32, ptr %v242, align 4
  %t78 = mul nsw i32 %t77, 31
  %t79 = add nsw i32 %t78, 4
  %t80 = and i32 %t79, 65535
  store i32 %t80, ptr %v242, align 4
  %t81 = call i32 @"?f@n9@@YAH_N@Z"(i1 zeroext true)
  %t82 = icmp eq i32 1, %t81
  %t83 = load i32, ptr %v241, align 4
  %t84 = zext i1 %t82 to i32
  %t85 = add nsw i32 %t83, %t84
  store i32 %t85, ptr %v241, align 4
  %t86 = load i32, ptr %v242, align 4
  %t87 = mul nsw i32 %t86, 31
  %t88 = add nsw i32 %t87, 1
  %t89 = and i32 %t88, 65535
  store i32 %t89, ptr %v242, align 4
  %t90 = call i32 @"?f@n10@@YAH_N@Z"(i1 zeroext true)
  %t91 = icmp eq i32 2222, %t90
  %t92 = load i32, ptr %v241, align 4
  %t93 = zext i1 %t91 to i32
  %t94 = add nsw i32 %t92, %t93
  store i32 %t94, ptr %v241, align 4
  %t95 = load i32, ptr %v242, align 4
  %t96 = mul nsw i32 %t95, 31
  %t97 = add nsw i32 %t96, 2222
  %t98 = and i32 %t97, 65535
  store i32 %t98, ptr %v242, align 4
  %t99 = call i32 @"?f@n11@@YAH_N@Z"(i1 zeroext true)
  %t100 = icmp eq i32 508, %t99
  %t101 = load i32, ptr %v241, align 4
  %t102 = zext i1 %t100 to i32
  %t103 = add nsw i32 %t101, %t102
  store i32 %t103, ptr %v241, align 4
  %t104 = load i32, ptr %v242, align 4
  %t105 = mul nsw i32 %t104, 31
  %t106 = add nsw i32 %t105, 508
  %t107 = and i32 %t106, 65535
  store i32 %t107, ptr %v242, align 4
  %t108 = call i32 @"?f@n12@@YAH_N@Z"(i1 zeroext true)
  %t109 = icmp eq i32 21, %t108
  %t110 = load i32, ptr %v241, align 4
  %t111 = zext i1 %t109 to i32
  %t112 = add nsw i32 %t110, %t111
  store i32 %t112, ptr %v241, align 4
  %t113 = load i32, ptr %v242, align 4
  %t114 = mul nsw i32 %t113, 31
  %t115 = add nsw i32 %t114, 21
  %t116 = and i32 %t115, 65535
  store i32 %t116, ptr %v242, align 4
  %t117 = call i32 @"?f@n13@@YAH_N@Z"(i1 zeroext true)
  %t118 = icmp eq i32 4, %t117
  %t119 = load i32, ptr %v241, align 4
  %t120 = zext i1 %t118 to i32
  %t121 = add nsw i32 %t119, %t120
  store i32 %t121, ptr %v241, align 4
  %t122 = load i32, ptr %v242, align 4
  %t123 = mul nsw i32 %t122, 31
  %t124 = add nsw i32 %t123, 4
  %t125 = and i32 %t124, 65535
  store i32 %t125, ptr %v242, align 4
  %t126 = call i32 @"?f@n14@@YAH_N@Z"(i1 zeroext true)
  %t127 = icmp eq i32 4, %t126
  %t128 = load i32, ptr %v241, align 4
  %t129 = zext i1 %t127 to i32
  %t130 = add nsw i32 %t128, %t129
  store i32 %t130, ptr %v241, align 4
  %t131 = load i32, ptr %v242, align 4
  %t132 = mul nsw i32 %t131, 31
  %t133 = add nsw i32 %t132, 4
  %t134 = and i32 %t133, 65535
  store i32 %t134, ptr %v242, align 4
  %t135 = call i32 @"?f@n15@@YAH_N@Z"(i1 zeroext true)
  %t136 = icmp eq i32 4, %t135
  %t137 = load i32, ptr %v241, align 4
  %t138 = zext i1 %t136 to i32
  %t139 = add nsw i32 %t137, %t138
  store i32 %t139, ptr %v241, align 4
  %t140 = load i32, ptr %v242, align 4
  %t141 = mul nsw i32 %t140, 31
  %t142 = add nsw i32 %t141, 4
  %t143 = and i32 %t142, 65535
  store i32 %t143, ptr %v242, align 4
  %t144 = call i32 @"?f@n16@@YAH_N@Z"(i1 zeroext true)
  %t145 = icmp eq i32 4, %t144
  %t146 = load i32, ptr %v241, align 4
  %t147 = zext i1 %t145 to i32
  %t148 = add nsw i32 %t146, %t147
  store i32 %t148, ptr %v241, align 4
  %t149 = load i32, ptr %v242, align 4
  %t150 = mul nsw i32 %t149, 31
  %t151 = add nsw i32 %t150, 4
  %t152 = and i32 %t151, 65535
  store i32 %t152, ptr %v242, align 4
  %t153 = call i32 @"?f@n17@@YAH_N@Z"(i1 zeroext true)
  %t154 = icmp eq i32 36, %t153
  %t155 = load i32, ptr %v241, align 4
  %t156 = zext i1 %t154 to i32
  %t157 = add nsw i32 %t155, %t156
  store i32 %t157, ptr %v241, align 4
  %t158 = load i32, ptr %v242, align 4
  %t159 = mul nsw i32 %t158, 31
  %t160 = add nsw i32 %t159, 36
  %t161 = and i32 %t160, 65535
  store i32 %t161, ptr %v242, align 4
  %t162 = call i32 @"?f@n18@@YAH_N@Z"(i1 zeroext true)
  %t163 = icmp eq i32 3, %t162
  %t164 = load i32, ptr %v241, align 4
  %t165 = zext i1 %t163 to i32
  %t166 = add nsw i32 %t164, %t165
  store i32 %t166, ptr %v241, align 4
  %t167 = load i32, ptr %v242, align 4
  %t168 = mul nsw i32 %t167, 31
  %t169 = add nsw i32 %t168, 3
  %t170 = and i32 %t169, 65535
  store i32 %t170, ptr %v242, align 4
  %t171 = load i32, ptr %v241, align 4
  %t172 = mul nsw i32 %t171, 1000
  %t173 = load i32, ptr %v242, align 4
  %t174 = and i32 %t173, 511
  %t175 = add nsw i32 %t172, %t174
  ret i32 %t175
}

define linkonce_odr dso_local i32 @"?f@n0@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v26 = alloca i8, align 1
  %v28 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v26, align 1
  store i32 1, ptr %v28, align 4
  store i32 4, ptr %m0, align 4
  %t1 = call ptr @"?r@S@n0@@QEAAAEAHXZ"(ptr %v28)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 3
  store i32 %t3, ptr %t1, align 4
  %t4 = call i32 @"?two@n0@@YAHAEBH0@Z"(ptr %t1, ptr %m0)
  ret i32 %t4
}

$"?f@n0@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n1@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v34 = alloca i8, align 1
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v34, align 1
  store i32 1, ptr %v36, align 4
  %t1 = call ptr @"?r@S@n1@@QEAAAEAHXZ"(ptr %v36)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 3
  store i32 %t3, ptr %t1, align 4
  store ptr %t1, ptr %v37, align 8
  %t4 = load ptr, ptr %v37, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr %v36, align 4
  ret i32 %t7
}

$"?f@n1@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n2@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v43 = alloca i8, align 1
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v43, align 1
  store i32 1, ptr %v45, align 4
  %t1 = call ptr @"?r@S@n2@@QEAAAEAHXZ"(ptr %v45)
  store i32 3, ptr %t1, align 4
  store ptr %t1, ptr %v46, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = load i32, ptr %v45, align 4
  ret i32 %t5
}

$"?f@n2@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n3@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v52 = alloca i8, align 1
  %v54 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v52, align 1
  store i32 1, ptr %v54, align 4
  %t1 = call ptr @"?r@n3@@YAAEAHAEAH@Z"(ptr %v54)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 3
  store i32 %t3, ptr %t1, align 4
  %t4 = call i32 @"?w@n3@@YAHAEAH@Z"(ptr %t1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v54, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"?f@n3@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n4@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v60 = alloca i8, align 1
  %v62 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v60, align 1
  store i32 1, ptr %v62, align 4
  %t1 = call ptr @"?r@n4@@YAAEAHAEAH@Z"(ptr %v62)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 3
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %t1, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t1, align 4
  %t6 = mul nsw i32 %t4, 100
  %t7 = load i32, ptr %v62, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"?f@n4@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n5@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v66 = alloca i8, align 1
  %v68 = alloca i32, align 4
  %v69 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v66, align 1
  store i32 1, ptr %v68, align 4
  %t1 = call ptr @"?r@n5@@YAAEAHAEAH@Z"(ptr %v68)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 3
  store i32 %t3, ptr %t1, align 4
  store ptr %t1, ptr %v69, align 8
  %t4 = load ptr, ptr %v69, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr %v68, align 4
  ret i32 %t7
}

$"?f@n5@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n6@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v77 = alloca i8, align 1
  %v79 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v77, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 8, i1 false)
  store i32 4, ptr %v79, align 4
  %t1 = getelementptr inbounds i8, ptr %v79, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = call i32 @"?f@S@n6@@QEAAHXZ"(ptr %v79)
  ret i32 %t2
}

$"?f@n6@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n7@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v90 = alloca i8, align 1
  %v92 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v90, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 4, i1 false)
  store i32 4, ptr %v92, align 4
  %t1 = getelementptr inbounds i8, ptr %v92, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = call i32 @"?f@S@n7@@QEAAHXZ"(ptr %v92)
  ret i32 %t2
}

$"?f@n7@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n8@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v98 = alloca i8, align 1
  %v100 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v98, align 1
  store i32 4, ptr %v100, align 4
  %t1 = call i32 @"?f@S@n8@@QEAAHXZ"(ptr %v100)
  ret i32 %t1
}

$"?f@n8@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n9@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v115 = alloca i8, align 1
  %v117 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v115, align 1
  %t1 = call ptr @"??0H@n9@@QEAA@H@Z"(ptr %v117, i32 30)
  ret i32 1
}

$"?f@n9@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n10@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v134 = alloca i8, align 1
  %v136 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v134, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v136, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v136, i8 0, i64 4, i1 false)
  store i32 4, ptr %v136, align 4
  %t1 = getelementptr inbounds i8, ptr %v136, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = call i32 @"?f@S@n10@@QEAAHXZ"(ptr %v136)
  ret i32 %t2
}

$"?f@n10@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n11@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v146 = alloca i8, align 1
  %v148 = alloca [4 x i8], align 4
  %v149 = alloca [4 x i8], align 4
  %v150 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v146, align 1
  store i32 1, ptr %v148, align 4
  store i32 2, ptr %v149, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v149, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??AS@n11@@QEAAAEAHUT1@1@@Z"(ptr %v148, i32 %t1)
  store i32 3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v149, i64 4, i1 false)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call ptr @"??AS@n11@@QEAAAEAHUT1@1@@Z"(ptr %v148, i32 %t3)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  store i32 %t5, ptr %m2, align 4
  %t7 = call i32 @"??$one@H@@YAHAEBH@Z"(ptr %m2)
  store i32 %t7, ptr %v150, align 4
  %t8 = load i32, ptr %v150, align 4
  %t9 = mul nsw i32 %t8, 100
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v149, i64 4, i1 false)
  %t10 = load i32, ptr %m3, align 4
  %t11 = call ptr @"??AS@n11@@QEAAAEAHUT1@1@@Z"(ptr %v148, i32 %t10)
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

$"?f@n11@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n12@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v160 = alloca i8, align 1
  %v162 = alloca [4 x i8], align 4
  %v163 = alloca [4 x i8], align 4
  %v164 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v160, align 1
  store i32 1, ptr %v162, align 4
  store i32 2, ptr %v163, align 4
  %t1 = call ptr @"??AS@n12@@QEAAAEAHAEBUT1@1@@Z"(ptr %v162, ptr %v163)
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 4, ptr %m0, align 4
  %t2 = call ptr @"??AS@n12@@QEAAAEAHAEBUT1@1@@Z"(ptr %v162, ptr %m0)
  store ptr %t2, ptr %v164, align 8
  %t3 = load ptr, ptr %v164, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load i32, ptr %v162, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 5, ptr %m1, align 4
  %t7 = call ptr @"??AS@n12@@QEAAAEAHAEBUT1@1@@Z"(ptr %v162, ptr %m1)
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"?f@n12@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n13@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v172 = alloca i8, align 1
  %v174 = alloca [4 x i8], align 4
  %v175 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v172, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v174, i8 0, i64 4, i1 false)
  store i32 3, ptr %v174, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v175, i8 0, i64 4, i1 false)
  store i32 4, ptr %v175, align 4
  %t1 = call ptr @"?self@P@n13@@QEAAAEAU12@XZ"(ptr %v174)
  %t2 = call ptr @"??4P@n13@@QEAAAEAU01@AEBU01@@Z"(ptr %t1, ptr %v175)
  %t3 = load i32, ptr %v174, align 4
  ret i32 %t3
}

$"?f@n13@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n14@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v183 = alloca i8, align 1
  %v185 = alloca [4 x i8], align 4
  %v186 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v183, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v185, i8 0, i64 4, i1 false)
  store i32 3, ptr %v185, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v186, i8 0, i64 4, i1 false)
  store i32 4, ptr %v186, align 4
  %t1 = call ptr @"??4P@n14@@QEAAAEAU01@AEBU01@@Z"(ptr %v185, ptr %v186)
  %t2 = load i32, ptr %v185, align 4
  ret i32 %t2
}

$"?f@n14@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n15@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v194 = alloca i8, align 1
  %v196 = alloca [4 x i8], align 4
  %v197 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v194, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v196, i8 0, i64 4, i1 false)
  store i32 3, ptr %v196, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v197, i8 0, i64 4, i1 false)
  store i32 4, ptr %v197, align 4
  %t1 = call ptr @"?self@P@n15@@QEAAAEAU12@XZ"(ptr %v196)
  call void @"??YP@n15@@QEAAXAEBU01@@Z"(ptr %t1, ptr %v197)
  %t2 = load i32, ptr %v196, align 4
  ret i32 %t2
}

$"?f@n15@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n16@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v203 = alloca i8, align 1
  %v205 = alloca [4 x i8], align 4
  %v206 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v203, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v205, i8 0, i64 4, i1 false)
  store i32 3, ptr %v205, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v206, i8 0, i64 4, i1 false)
  store i32 4, ptr %v206, align 4
  %t1 = call ptr @"?self@P@n16@@QEAAAEAU12@XZ"(ptr %v205)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v206, i64 4, i1 false)
  %t2 = load i32, ptr %v205, align 4
  ret i32 %t2
}

$"?f@n16@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n17@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v221 = alloca i8, align 1
  %v223 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v221, align 1
  %t1 = call ptr @"??0?$S@UB@n17@@UC@2@@n17@@QEAA@H@Z"(ptr %v223, i32 3)
  %t2 = call i32 @"?g@?$S@UB@n17@@UC@2@@n17@@QEAAHXZ"(ptr %v223)
  ret i32 %t2
}

$"?f@n17@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n18@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v237 = alloca i8, align 1
  %v239 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v237, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v239, i8 0, i64 8, i1 false)
  store i32 1, ptr %v239, align 4
  %t1 = getelementptr inbounds i8, ptr %v239, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = call i32 @"?g@?$S@UB@n18@@UC@2@@n18@@QEBAHXZ"(ptr %v239)
  ret i32 %t2
}

$"?f@n18@@YAH_N@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n0@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n0@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?two@n0@@YAHAEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v24, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"?two@n0@@YAHAEBH0@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n1@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n1@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n2@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n2@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?r@n3@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  ret ptr %t0
}

$"?r@n3@@YAAEAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?w@n3@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret i32 %t1
}

$"?w@n3@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@n4@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  ret ptr %t0
}

$"?r@n4@@YAAEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@n5@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  ret ptr %t0
}

$"?r@n5@@YAAEAHAEAH@Z" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@S@n6@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v76 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v76, ptr align 4 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %v76)
  ret i32 %t1
}

$"?f@S@n6@@QEAAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@S@n7@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v89 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v89, ptr align 4 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.1"(ptr %v89)
  ret i32 %t1
}

$"?f@S@n7@@QEAAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@S@n8@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  %t1 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t1
}

$"?f@S@n8@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0H@n9@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v113, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v113, align 4
  %t3 = call ptr @"??0D@n9@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0H@n9@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?g@P@n10@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?kk@n10@@YAHAEBUP@1@@Z"(ptr %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = call i32 @"?kk@n10@@YAHAEBUP@1@@Z"(ptr %t6)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = call i32 @"?g@P@n10@@QEBAHXZ"(ptr %t10)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?f@S@n10@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v133 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v133, ptr align 4 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.3"(ptr %v133)
  ret i32 %t1
}

$"?f@S@n10@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??AS@n11@@QEAAAEAHUT1@1@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v144 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v144, align 4
  %t0 = load i32, ptr %v144, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??AS@n11@@QEAAAEAHUT1@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$one@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$one@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??AS@n12@@QEAAAEAHAEBUT1@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v158 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v158, align 8
  %t0 = load ptr, ptr %v158, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??AS@n12@@QEAAAEAHAEBUT1@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4P@n13@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v169 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v169, align 8
  %t0 = load ptr, ptr %v169, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4P@n13@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"?self@P@n13@@QEAAAEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?self@P@n13@@QEAAAEAU12@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4P@n14@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v180 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v180, align 8
  %t0 = load ptr, ptr %v180, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4P@n14@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local void @"??YP@n15@@QEAAXAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v191 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v191, align 8
  %t0 = load ptr, ptr %v191, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"??YP@n15@@QEAAXAEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"?self@P@n15@@QEAAAEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?self@P@n15@@QEAAAEAU12@XZ" = comdat any

define linkonce_odr dso_local ptr @"?self@P@n16@@QEAAAEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?self@P@n16@@QEAAAEAU12@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@UB@n17@@UC@2@@n17@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v218 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v218, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %v218, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  %t3 = load i32, ptr %v218, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$S@UB@n17@@UC@2@@n17@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@UB@n17@@UC@2@@n17@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 3
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t8, %t11
  ret i32 %t12
}

$"?g@?$S@UB@n17@@UC@2@@n17@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@UB@n18@@UC@2@@n18@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v236 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v236, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v236, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v236, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v236, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v236, align 4
  %t9 = load i32, ptr %v236, align 4
  ret i32 %t9
}

$"?g@?$S@UB@n18@@UC@2@@n18@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@n9@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v108 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v108, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %v108, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  %t4 = load i32, ptr %v108, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0D@n9@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@P@n10@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?g@P@n10@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?kk@n10@@YAHAEBUP@1@@Z"(ptr %a0) comdat {
L0:
  %v126 = alloca ptr, align 8
  store ptr %a0, ptr %v126, align 8
  ret i32 2
}

$"?kk@n10@@YAHAEBUP@1@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

