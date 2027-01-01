target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v256 = alloca i32, align 4
  %v257 = alloca i32, align 4
  store i32 0, ptr %v256, align 4
  store i32 0, ptr %v257, align 4
  %t0 = call i32 @"?f@n0@@YAH_N@Z"(i1 zeroext true)
  %t1 = icmp eq i32 4, %t0
  %t2 = load i32, ptr %v256, align 4
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v256, align 4
  %t5 = load i32, ptr %v257, align 4
  %t6 = mul nsw i32 %t5, 31
  %t7 = add nsw i32 %t6, 4
  %t8 = and i32 %t7, 65535
  store i32 %t8, ptr %v257, align 4
  %t9 = call i32 @"?f@n1@@YAH_N@Z"(i1 zeroext true)
  %t10 = icmp eq i32 6, %t9
  %t11 = load i32, ptr %v256, align 4
  %t12 = zext i1 %t10 to i32
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v256, align 4
  %t14 = load i32, ptr %v257, align 4
  %t15 = mul nsw i32 %t14, 31
  %t16 = add nsw i32 %t15, 6
  %t17 = and i32 %t16, 65535
  store i32 %t17, ptr %v257, align 4
  %t18 = call i32 @"?f@n2@@YAH_N@Z"(i1 zeroext true)
  %t19 = icmp eq i32 6, %t18
  %t20 = load i32, ptr %v256, align 4
  %t21 = zext i1 %t19 to i32
  %t22 = add nsw i32 %t20, %t21
  store i32 %t22, ptr %v256, align 4
  %t23 = load i32, ptr %v257, align 4
  %t24 = mul nsw i32 %t23, 31
  %t25 = add nsw i32 %t24, 6
  %t26 = and i32 %t25, 65535
  store i32 %t26, ptr %v257, align 4
  %t27 = call i32 @"?f@n3@@YAH_N@Z"(i1 zeroext true)
  %t28 = icmp eq i32 66, %t27
  %t29 = load i32, ptr %v256, align 4
  %t30 = zext i1 %t28 to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v256, align 4
  %t32 = load i32, ptr %v257, align 4
  %t33 = mul nsw i32 %t32, 31
  %t34 = add nsw i32 %t33, 66
  %t35 = and i32 %t34, 65535
  store i32 %t35, ptr %v257, align 4
  %t36 = call i32 @"?f@n4@@YAH_N@Z"(i1 zeroext true)
  %t37 = icmp eq i32 3, %t36
  %t38 = load i32, ptr %v256, align 4
  %t39 = zext i1 %t37 to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v256, align 4
  %t41 = load i32, ptr %v257, align 4
  %t42 = mul nsw i32 %t41, 31
  %t43 = add nsw i32 %t42, 3
  %t44 = and i32 %t43, 65535
  store i32 %t44, ptr %v257, align 4
  %t45 = call i32 @"?f@n5@@YAH_N@Z"(i1 zeroext true)
  %t46 = icmp eq i32 8, %t45
  %t47 = load i32, ptr %v256, align 4
  %t48 = zext i1 %t46 to i32
  %t49 = add nsw i32 %t47, %t48
  store i32 %t49, ptr %v256, align 4
  %t50 = load i32, ptr %v257, align 4
  %t51 = mul nsw i32 %t50, 31
  %t52 = add nsw i32 %t51, 8
  %t53 = and i32 %t52, 65535
  store i32 %t53, ptr %v257, align 4
  %t54 = call i32 @"?f@n6@@YAH_N@Z"(i1 zeroext true)
  %t55 = icmp eq i32 7, %t54
  %t56 = load i32, ptr %v256, align 4
  %t57 = zext i1 %t55 to i32
  %t58 = add nsw i32 %t56, %t57
  store i32 %t58, ptr %v256, align 4
  %t59 = load i32, ptr %v257, align 4
  %t60 = mul nsw i32 %t59, 31
  %t61 = add nsw i32 %t60, 7
  %t62 = and i32 %t61, 65535
  store i32 %t62, ptr %v257, align 4
  %t63 = call i32 @"?f@n7@@YAH_N@Z"(i1 zeroext true)
  %t64 = icmp eq i32 7, %t63
  %t65 = load i32, ptr %v256, align 4
  %t66 = zext i1 %t64 to i32
  %t67 = add nsw i32 %t65, %t66
  store i32 %t67, ptr %v256, align 4
  %t68 = load i32, ptr %v257, align 4
  %t69 = mul nsw i32 %t68, 31
  %t70 = add nsw i32 %t69, 7
  %t71 = and i32 %t70, 65535
  store i32 %t71, ptr %v257, align 4
  %t72 = call i32 @"?f@n8@@YAH_N@Z"(i1 zeroext true)
  %t73 = icmp eq i32 8, %t72
  %t74 = load i32, ptr %v256, align 4
  %t75 = zext i1 %t73 to i32
  %t76 = add nsw i32 %t74, %t75
  store i32 %t76, ptr %v256, align 4
  %t77 = load i32, ptr %v257, align 4
  %t78 = mul nsw i32 %t77, 31
  %t79 = add nsw i32 %t78, 8
  %t80 = and i32 %t79, 65535
  store i32 %t80, ptr %v257, align 4
  %t81 = call i32 @"?f@n9@@YAH_N@Z"(i1 zeroext true)
  %t82 = icmp eq i32 63643, %t81
  %t83 = load i32, ptr %v256, align 4
  %t84 = zext i1 %t82 to i32
  %t85 = add nsw i32 %t83, %t84
  store i32 %t85, ptr %v256, align 4
  %t86 = load i32, ptr %v257, align 4
  %t87 = mul nsw i32 %t86, 31
  %t88 = add nsw i32 %t87, 63643
  %t89 = and i32 %t88, 65535
  store i32 %t89, ptr %v257, align 4
  %t90 = call i32 @"?f@n10@@YAH_N@Z"(i1 zeroext true)
  %t91 = icmp eq i32 446, %t90
  %t92 = load i32, ptr %v256, align 4
  %t93 = zext i1 %t91 to i32
  %t94 = add nsw i32 %t92, %t93
  store i32 %t94, ptr %v256, align 4
  %t95 = load i32, ptr %v257, align 4
  %t96 = mul nsw i32 %t95, 31
  %t97 = add nsw i32 %t96, 446
  %t98 = and i32 %t97, 65535
  store i32 %t98, ptr %v257, align 4
  %t99 = call i32 @"?f@n11@@YAH_N@Z"(i1 zeroext true)
  %t100 = icmp eq i32 443, %t99
  %t101 = load i32, ptr %v256, align 4
  %t102 = zext i1 %t100 to i32
  %t103 = add nsw i32 %t101, %t102
  store i32 %t103, ptr %v256, align 4
  %t104 = load i32, ptr %v257, align 4
  %t105 = mul nsw i32 %t104, 31
  %t106 = add nsw i32 %t105, 443
  %t107 = and i32 %t106, 65535
  store i32 %t107, ptr %v257, align 4
  %t108 = call i32 @"?f@n12@@YAH_N@Z"(i1 zeroext true)
  %t109 = icmp eq i32 12908, %t108
  %t110 = load i32, ptr %v256, align 4
  %t111 = zext i1 %t109 to i32
  %t112 = add nsw i32 %t110, %t111
  store i32 %t112, ptr %v256, align 4
  %t113 = load i32, ptr %v257, align 4
  %t114 = mul nsw i32 %t113, 31
  %t115 = add nsw i32 %t114, 12908
  %t116 = and i32 %t115, 65535
  store i32 %t116, ptr %v257, align 4
  %t117 = call i32 @"?f@n13@@YAH_N@Z"(i1 zeroext true)
  %t118 = icmp eq i32 610, %t117
  %t119 = load i32, ptr %v256, align 4
  %t120 = zext i1 %t118 to i32
  %t121 = add nsw i32 %t119, %t120
  store i32 %t121, ptr %v256, align 4
  %t122 = load i32, ptr %v257, align 4
  %t123 = mul nsw i32 %t122, 31
  %t124 = add nsw i32 %t123, 610
  %t125 = and i32 %t124, 65535
  store i32 %t125, ptr %v257, align 4
  %t126 = call i32 @"?f@n14@@YAH_N@Z"(i1 zeroext true)
  %t127 = icmp eq i32 569, %t126
  %t128 = load i32, ptr %v256, align 4
  %t129 = zext i1 %t127 to i32
  %t130 = add nsw i32 %t128, %t129
  store i32 %t130, ptr %v256, align 4
  %t131 = load i32, ptr %v257, align 4
  %t132 = mul nsw i32 %t131, 31
  %t133 = add nsw i32 %t132, 569
  %t134 = and i32 %t133, 65535
  store i32 %t134, ptr %v257, align 4
  %t135 = call i32 @"?f@n15@@YAH_N@Z"(i1 zeroext true)
  %t136 = icmp eq i32 656, %t135
  %t137 = load i32, ptr %v256, align 4
  %t138 = zext i1 %t136 to i32
  %t139 = add nsw i32 %t137, %t138
  store i32 %t139, ptr %v256, align 4
  %t140 = load i32, ptr %v257, align 4
  %t141 = mul nsw i32 %t140, 31
  %t142 = add nsw i32 %t141, 656
  %t143 = and i32 %t142, 65535
  store i32 %t143, ptr %v257, align 4
  %t144 = call i32 @"?f@n16@@YAH_N@Z"(i1 zeroext true)
  %t145 = icmp eq i32 3, %t144
  %t146 = load i32, ptr %v256, align 4
  %t147 = zext i1 %t145 to i32
  %t148 = add nsw i32 %t146, %t147
  store i32 %t148, ptr %v256, align 4
  %t149 = load i32, ptr %v257, align 4
  %t150 = mul nsw i32 %t149, 31
  %t151 = add nsw i32 %t150, 3
  %t152 = and i32 %t151, 65535
  store i32 %t152, ptr %v257, align 4
  %t153 = call i32 @"?f@n17@@YAH_N@Z"(i1 zeroext true)
  %t154 = icmp eq i32 4, %t153
  %t155 = load i32, ptr %v256, align 4
  %t156 = zext i1 %t154 to i32
  %t157 = add nsw i32 %t155, %t156
  store i32 %t157, ptr %v256, align 4
  %t158 = load i32, ptr %v257, align 4
  %t159 = mul nsw i32 %t158, 31
  %t160 = add nsw i32 %t159, 4
  %t161 = and i32 %t160, 65535
  store i32 %t161, ptr %v257, align 4
  %t162 = call i32 @"?f@n18@@YAH_N@Z"(i1 zeroext true)
  %t163 = icmp eq i32 12, %t162
  %t164 = load i32, ptr %v256, align 4
  %t165 = zext i1 %t163 to i32
  %t166 = add nsw i32 %t164, %t165
  store i32 %t166, ptr %v256, align 4
  %t167 = load i32, ptr %v257, align 4
  %t168 = mul nsw i32 %t167, 31
  %t169 = add nsw i32 %t168, 12
  %t170 = and i32 %t169, 65535
  store i32 %t170, ptr %v257, align 4
  %t171 = call i32 @"?f@n19@@YAH_N@Z"(i1 zeroext true)
  %t172 = icmp eq i32 6, %t171
  %t173 = load i32, ptr %v256, align 4
  %t174 = zext i1 %t172 to i32
  %t175 = add nsw i32 %t173, %t174
  store i32 %t175, ptr %v256, align 4
  %t176 = load i32, ptr %v257, align 4
  %t177 = mul nsw i32 %t176, 31
  %t178 = add nsw i32 %t177, 6
  %t179 = and i32 %t178, 65535
  store i32 %t179, ptr %v257, align 4
  %t180 = call i32 @"?f@n20@@YAH_N@Z"(i1 zeroext true)
  %t181 = icmp eq i32 9, %t180
  %t182 = load i32, ptr %v256, align 4
  %t183 = zext i1 %t181 to i32
  %t184 = add nsw i32 %t182, %t183
  store i32 %t184, ptr %v256, align 4
  %t185 = load i32, ptr %v257, align 4
  %t186 = mul nsw i32 %t185, 31
  %t187 = add nsw i32 %t186, 9
  %t188 = and i32 %t187, 65535
  store i32 %t188, ptr %v257, align 4
  %t189 = call i32 @"?f@n21@@YAH_N@Z"(i1 zeroext true)
  %t190 = icmp eq i32 6, %t189
  %t191 = load i32, ptr %v256, align 4
  %t192 = zext i1 %t190 to i32
  %t193 = add nsw i32 %t191, %t192
  store i32 %t193, ptr %v256, align 4
  %t194 = load i32, ptr %v257, align 4
  %t195 = mul nsw i32 %t194, 31
  %t196 = add nsw i32 %t195, 6
  %t197 = and i32 %t196, 65535
  store i32 %t197, ptr %v257, align 4
  %t198 = call i32 @"?f@n22@@YAH_N@Z"(i1 zeroext true)
  %t199 = icmp eq i32 9, %t198
  %t200 = load i32, ptr %v256, align 4
  %t201 = zext i1 %t199 to i32
  %t202 = add nsw i32 %t200, %t201
  store i32 %t202, ptr %v256, align 4
  %t203 = load i32, ptr %v257, align 4
  %t204 = mul nsw i32 %t203, 31
  %t205 = add nsw i32 %t204, 9
  %t206 = and i32 %t205, 65535
  store i32 %t206, ptr %v257, align 4
  %t207 = load i32, ptr %v256, align 4
  %t208 = mul nsw i32 %t207, 1000
  %t209 = load i32, ptr %v257, align 4
  %t210 = and i32 %t209, 511
  %t211 = add nsw i32 %t208, %t210
  ret i32 %t211
}

define linkonce_odr dso_local i32 @"?f@n0@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v19 = alloca i8, align 1
  %v21 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v19, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 8, i1 false)
  store i32 3, ptr %v21, align 4
  %t1 = getelementptr inbounds i8, ptr %v21, i64 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %v21, i64 4
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?f@n0@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n1@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v31 = alloca i8, align 1
  %v33 = alloca [12 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v31, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 12, i1 false)
  store i32 1, ptr %v33, align 4
  %t1 = getelementptr inbounds i8, ptr %v33, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t1, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v33, i64 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

$"?f@n1@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n2@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v39 = alloca i8, align 1
  %v41 = alloca [2 x [8 x i8]], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v39, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  store i32 1, ptr %v41, align 4
  %t1 = getelementptr inbounds i8, ptr %v41, i64 4
  %t2 = load i32, ptr %v41, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %v41, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 5, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %v41, i64 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  ret i32 %t12
}

$"?f@n2@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n3@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v50 = alloca i8, align 1
  %v52 = alloca [12 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v50, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  store i32 5, ptr %v52, align 4
  %t1 = getelementptr inbounds i8, ptr %v52, i64 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %v52, i64 8
  %t5 = getelementptr inbounds i8, ptr %v52, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = getelementptr inbounds i8, ptr %v52, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = getelementptr inbounds i8, ptr %v52, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"?f@n3@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n4@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v61 = alloca i8, align 1
  %v63 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v61, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 8, i1 false)
  store i32 3, ptr %v63, align 4
  %t1 = getelementptr inbounds i8, ptr %v63, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v63, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v63, i64 4
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?f@n4@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n5@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v71 = alloca i8, align 1
  %v73 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v71, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 8, i1 false)
  store i32 3, ptr %v73, align 4
  %t1 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 9, ptr %t1, align 4
  %t2 = call i32 @"?f@A@n5@@QEBAHXZ"(ptr %v73)
  ret i32 %t2
}

$"?f@n5@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n6@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v81 = alloca i8, align 1
  %v83 = alloca [12 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v81, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v83, i8 0, i64 12, i1 false)
  store i32 3, ptr %v83, align 4
  %t1 = getelementptr inbounds i8, ptr %v83, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 5, ptr %t2, align 4
  %t3 = call i32 @"?f@A@n6@@QEBAHXZ"(ptr %v83)
  ret i32 %t3
}

$"?f@n6@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n7@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v93 = alloca i8, align 1
  %v95 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v93, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 8, i1 false)
  store i32 3, ptr %v95, align 4
  %t1 = getelementptr inbounds i8, ptr %v95, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 4, ptr %t1, align 4
  %t2 = call i32 @"?f@A@n7@@QEBAHXZ"(ptr %v95)
  ret i32 %t2
}

$"?f@n7@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n8@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v106 = alloca i8, align 1
  %v108 = alloca [24 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v106, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v108, i8 0, i64 24, i1 false)
  %t1 = sext i32 4095 to i64
  %t2 = and i64 3, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %v108, align 4
  %t4 = getelementptr inbounds i8, ptr %v108, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v108, i64 8
  call void @llvm.memset.p0.i64(ptr align 2 %t5, i8 0, i64 6, i1 false)
  %t6 = trunc i32 7 to i16
  store i16 %t6, ptr %t5, align 2
  %t7 = getelementptr inbounds i8, ptr %t5, i64 2
  call void @llvm.memset.p0.i64(ptr align 1 %t7, i8 0, i64 3, i1 false)
  %t8 = getelementptr inbounds i8, ptr %v108, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  %t9 = getelementptr inbounds i8, ptr %v108, i64 4
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t8, align 4
  %t11 = getelementptr inbounds i8, ptr %v108, i64 16
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = getelementptr inbounds i8, ptr %v108, i64 8
  %t17 = load i16, ptr %t16, align 2
  %t18 = sext i16 %t17 to i32
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

$"?f@n8@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n9@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v120 = alloca i8, align 1
  %v122 = alloca [24 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v120, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v122, i8 0, i64 24, i1 false)
  store i32 3, ptr %v122, align 4
  %t1 = getelementptr inbounds i8, ptr %v122, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = load i32, ptr %v122, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %t1, align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %v122, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  %t7 = load i32, ptr %v122, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 4
  %t10 = load i32, ptr %v122, align 4
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v122, i64 20
  %t12 = getelementptr inbounds i8, ptr %v122, i64 4
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %t11, align 4
  %t15 = getelementptr inbounds i8, ptr %v122, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 1000
  %t18 = getelementptr inbounds i8, ptr %v122, i64 4
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t17, %t21
  %t23 = getelementptr inbounds i8, ptr %v122, i64 12
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t22, %t25
  %t27 = getelementptr inbounds i8, ptr %v122, i64 12
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t26, %t29
  %t31 = getelementptr inbounds i8, ptr %v122, i64 20
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 10000
  %t34 = add nsw i32 %t30, %t33
  ret i32 %t34
}

$"?f@n9@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n10@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v130 = alloca i8, align 1
  %v132 = alloca [32 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v130, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v132, i8 0, i64 32, i1 false)
  store i32 3, ptr %v132, align 4
  %t1 = getelementptr inbounds i8, ptr %v132, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = load i32, ptr %v132, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v132, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %v132, i64 12
  %t7 = getelementptr inbounds i8, ptr %v132, i64 4
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %t6, align 4
  %t12 = getelementptr inbounds i8, ptr %v132, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t12, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t12, i8 0, i64 8, i1 false)
  %t13 = getelementptr inbounds i8, ptr %v132, i64 12
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %t12, align 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t15, i8 0, i64 8, i1 false)
  %t16 = load i32, ptr %v132, align 4
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %t15, i64 4
  %t18 = getelementptr inbounds i8, ptr %v132, i64 4
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %t17, align 4
  %t23 = getelementptr inbounds i8, ptr %v132, i64 12
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 100
  %t26 = getelementptr inbounds i8, ptr %v132, i64 16
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = sext i32 0 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 10
  %t35 = add nsw i32 %t25, %t34
  %t36 = getelementptr inbounds i8, ptr %v132, i64 16
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 8
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = sext i32 0 to i64
  %t41 = mul i64 %t40, 4
  %t42 = getelementptr inbounds i8, ptr %t39, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  %t44 = add nsw i32 %t35, %t43
  %t45 = getelementptr inbounds i8, ptr %v132, i64 16
  %t46 = sext i32 1 to i64
  %t47 = mul i64 %t46, 8
  %t48 = getelementptr inbounds i8, ptr %t45, i64 %t47
  %t49 = sext i32 1 to i64
  %t50 = mul i64 %t49, 4
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = load i32, ptr %t51, align 4
  %t53 = add nsw i32 %t44, %t52
  ret i32 %t53
}

$"?f@n10@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n11@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v141 = alloca i8, align 1
  %v143 = alloca [40 x i8], align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v141, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v143, i8 0, i64 40, i1 false)
  store i32 3, ptr %v143, align 4
  %t1 = getelementptr inbounds i8, ptr %v143, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = load i32, ptr %v143, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v143, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %v143, i64 16
  %t7 = getelementptr inbounds i8, ptr %v143, i64 4
  store ptr %t7, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %v143, i64 24
  %t9 = getelementptr inbounds i8, ptr %v143, i64 4
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  store ptr %t12, ptr %t8, align 8
  %t13 = getelementptr inbounds i8, ptr %v143, i64 32
  store ptr %v143, ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %v143, i64 16
  %t15 = load ptr, ptr %t14, align 8
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = getelementptr inbounds i8, ptr %v143, i64 24
  %t22 = load ptr, ptr %t21, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t20, %t24
  %t26 = getelementptr inbounds i8, ptr %v143, i64 32
  %t27 = load ptr, ptr %t26, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t25, %t28
  ret i32 %t29
}

$"?f@n11@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n12@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v154 = alloca i8, align 1
  %v156 = alloca [20 x i8], align 4
  %v157 = alloca [20 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v154, align 1
  store i32 6, ptr %v156, align 4
  %t1 = getelementptr inbounds i8, ptr %v156, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = load i32, ptr %v156, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %t1, align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  store i32 4, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t6, align 4
  %t9 = mul nsw i32 %t8, 2
  store i32 %t9, ptr %t7, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v157, i8 0, i64 20, i1 false)
  store i32 5, ptr %v157, align 4
  %t10 = getelementptr inbounds i8, ptr %v157, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 8, i1 false)
  %t11 = load i32, ptr %v157, align 4
  store i32 %t11, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %t10, i64 4
  %t13 = load i32, ptr %t10, align 4
  %t14 = mul nsw i32 %t13, 2
  store i32 %t14, ptr %t12, align 4
  %t15 = getelementptr inbounds i8, ptr %t10, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t15, i8 0, i64 8, i1 false)
  store i32 4, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t15, align 4
  %t18 = mul nsw i32 %t17, 2
  store i32 %t18, ptr %t16, align 4
  %t19 = call i32 @"?f@A@n12@@QEBAHXZ"(ptr %v156)
  %t20 = mul nsw i32 %t19, 100
  %t21 = call i32 @"?f@A@n12@@QEBAHXZ"(ptr %v157)
  %t22 = add nsw i32 %t20, %t21
  ret i32 %t22
}

$"?f@n12@@YAH_N@Z" = comdat any

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v166 = alloca i32, align 4
  store i32 %a0, ptr %v166, align 4
  %t0 = load i32, ptr %v166, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?f@n13@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v167 = alloca i8, align 1
  %v169 = alloca [24 x i8], align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v167, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v169, i8 0, i64 24, i1 false)
  store i32 5, ptr %v169, align 4
  %t1 = getelementptr inbounds i8, ptr %v169, i64 8
  store ptr @"lambda.0.invoke", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v169, i64 16
  %t3 = getelementptr inbounds i8, ptr %v169, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %v169, align 4
  %t6 = call i32 %t4(i32 %t5)
  store i32 %t6, ptr %t2, align 4
  %t7 = getelementptr inbounds i8, ptr %v169, i64 20
  store ptr %v169, ptr %m1, align 8
  %t8 = call i32 @"lambda.1"(ptr %m1)
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v169, i64 16
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = getelementptr inbounds i8, ptr %v169, i64 20
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

$"?f@n13@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n14@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v182 = alloca i8, align 1
  %v184 = alloca [20 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v182, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v184, i8 0, i64 20, i1 false)
  store i32 5, ptr %v184, align 4
  %t1 = getelementptr inbounds i8, ptr %v184, i64 4
  %t2 = load i32, ptr %v184, align 4
  %t3 = call ptr @"??0I@n14@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %v184, i64 8
  %t5 = load i32, ptr %v184, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = call ptr @"??0I@n14@@QEAA@H@Z"(ptr %t4, i32 %t6)
  %t8 = getelementptr inbounds i8, ptr %v184, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  %t9 = load i32, ptr %v184, align 4
  %t10 = call ptr @"??0I@n14@@QEAA@H@Z"(ptr %t8, i32 %t9)
  %t11 = getelementptr inbounds i8, ptr %t8, i64 4
  %t12 = getelementptr inbounds i8, ptr %v184, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, 4
  %t15 = call ptr @"??0I@n14@@QEAA@H@Z"(ptr %t11, i32 %t14)
  %t16 = getelementptr inbounds i8, ptr %v184, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = getelementptr inbounds i8, ptr %v184, i64 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t18, %t21
  %t23 = getelementptr inbounds i8, ptr %v184, i64 12
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t22, %t27
  ret i32 %t28
}

$"?f@n14@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n15@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v193 = alloca i8, align 1
  %v195 = alloca [16 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v193, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v195, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v195, i8 0, i64 4, i1 false)
  store i32 5, ptr %v195, align 4
  %t1 = getelementptr inbounds i8, ptr %v195, i64 4
  %t2 = load i32, ptr %v195, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %v195, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = load i32, ptr %v195, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  %t7 = getelementptr inbounds i8, ptr %v195, i64 4
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  %t9 = getelementptr inbounds i8, ptr %v195, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = getelementptr inbounds i8, ptr %v195, i64 8
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t11, %t17
  %t19 = getelementptr inbounds i8, ptr %v195, i64 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t18, %t23
  ret i32 %t24
}

$"?f@n15@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n16@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v201 = alloca i8, align 1
  %v203 = alloca [16 x i8], align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v201, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v203, i8 0, i64 16, i1 false)
  store i32 3, ptr %v203, align 4
  %t1 = getelementptr inbounds i8, ptr %v203, i64 8
  store ptr %v203, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v203, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?f@n16@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n17@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v209 = alloca i8, align 1
  %v211 = alloca [16 x i8], align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v209, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v211, i8 0, i64 16, i1 false)
  store i32 4, ptr %v211, align 4
  %t1 = getelementptr inbounds i8, ptr %v211, i64 8
  store ptr %v211, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v211, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?f@n17@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n18@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v218 = alloca i8, align 1
  %v220 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v218, align 1
  %t1 = call ptr @"??0A@n18@@QEAA@XZ"(ptr %v220)
  %t2 = getelementptr inbounds i8, ptr %v220, i64 4
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"?f@n18@@YAH_N@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?f@n19@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v226 = alloca i8, align 1
  %v228 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v226, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v228, i8 0, i64 8, i1 false)
  store i32 3, ptr %v228, align 4
  %t1 = getelementptr inbounds i8, ptr %v228, i64 4
  store ptr %v228, ptr %m0, align 8
  %t2 = call i32 @"lambda.2"(ptr %m0)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v228, i64 4
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?f@n19@@YAH_N@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@n20@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v234 = alloca i8, align 1
  %v236 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v234, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v236, i8 0, i64 8, i1 false)
  store i32 3, ptr %v236, align 4
  %t1 = getelementptr inbounds i8, ptr %v236, i64 4
  store ptr %v236, ptr %m0, align 8
  %t2 = call i32 @"lambda.3"(ptr %m0)
  store ptr %v236, ptr %m1, align 8
  %t3 = call i32 @"lambda.4"(ptr %m1)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %v236, i64 4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"?f@n20@@YAH_N@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v242 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v242, align 8
  %t0 = load ptr, ptr %v242, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?f@n21@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v243 = alloca i8, align 1
  %v245 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v243, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v245, i8 0, i64 8, i1 false)
  store i32 3, ptr %v245, align 4
  %t1 = getelementptr inbounds i8, ptr %v245, i64 4
  %t2 = load i32, ptr %v245, align 4
  store i32 %t2, ptr %m0, align 4
  %t3 = call i32 @"lambda.5"(ptr %m0)
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %v245, i64 4
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?f@n21@@YAH_N@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?k@A@n22@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@n22@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v252 = alloca i8, align 1
  %v254 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v252, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v254, i8 0, i64 8, i1 false)
  store i32 3, ptr %v254, align 4
  %t1 = getelementptr inbounds i8, ptr %v254, i64 4
  %t2 = call i32 @"?k@A@n22@@QEBAHXZ"(ptr %v254)
  %t3 = call i32 @"?k@A@n22@@QEBAHXZ"(ptr %v254)
  %t4 = add nsw i32 %t2, %t3
  store ptr %v254, ptr %m0, align 8
  %t5 = call i32 @"lambda.6"(ptr %m0)
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = getelementptr inbounds i8, ptr %v254, i64 4
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

$"?f@n22@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@A@n5@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 8, i1 false)
  store i32 7, ptr %v70, align 4
  %t0 = getelementptr inbounds i8, ptr %v70, i64 4
  %t1 = load i32, ptr %v70, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %v70, i64 4
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?f@A@n5@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@A@n6@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca [12 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 12, i1 false)
  store i32 7, ptr %v80, align 4
  %t0 = getelementptr inbounds i8, ptr %v80, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  %t1 = load i32, ptr %v80, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v80, i64 4
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

$"?f@A@n6@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@A@n7@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"?f@A@n7@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@A@n12@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t7, %t14
  ret i32 %t15
}

$"?f@A@n12@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0I@n14@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v174 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v174, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v174, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0I@n14@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0A@n18@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 6, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %this.addr, align 8
  store ptr %t3, ptr %m0, align 8
  %t4 = call i32 @"lambda.7"(ptr %m0)
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@n18@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?k@A@n22@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?k@A@n22@@QEBAHXZ" = comdat any

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

