target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v345 = alloca i32, align 4
  %v346 = alloca i32, align 4
  store i32 0, ptr %v345, align 4
  store i32 0, ptr %v346, align 4
  %t0 = call i32 @"?f@n0@@YAH_N@Z"(i1 zeroext true)
  %t1 = icmp eq i32 10, %t0
  %t2 = load i32, ptr %v345, align 4
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v345, align 4
  %t5 = load i32, ptr %v346, align 4
  %t6 = mul nsw i32 %t5, 31
  %t7 = add nsw i32 %t6, 10
  %t8 = and i32 %t7, 65535
  store i32 %t8, ptr %v346, align 4
  %t9 = call i32 @"?f@n1@@YAH_N@Z"(i1 zeroext true)
  %t10 = icmp eq i32 83, %t9
  %t11 = load i32, ptr %v345, align 4
  %t12 = zext i1 %t10 to i32
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v345, align 4
  %t14 = load i32, ptr %v346, align 4
  %t15 = mul nsw i32 %t14, 31
  %t16 = add nsw i32 %t15, 83
  %t17 = and i32 %t16, 65535
  store i32 %t17, ptr %v346, align 4
  %t18 = call i32 @"?f@n2@@YAH_N@Z"(i1 zeroext true)
  %t19 = icmp eq i32 3333, %t18
  %t20 = load i32, ptr %v345, align 4
  %t21 = zext i1 %t19 to i32
  %t22 = add nsw i32 %t20, %t21
  store i32 %t22, ptr %v345, align 4
  %t23 = load i32, ptr %v346, align 4
  %t24 = mul nsw i32 %t23, 31
  %t25 = add nsw i32 %t24, 3333
  %t26 = and i32 %t25, 65535
  store i32 %t26, ptr %v346, align 4
  %t27 = call i32 @"?f@n3@@YAH_N@Z"(i1 zeroext true)
  %t28 = icmp eq i32 321, %t27
  %t29 = load i32, ptr %v345, align 4
  %t30 = zext i1 %t28 to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v345, align 4
  %t32 = load i32, ptr %v346, align 4
  %t33 = mul nsw i32 %t32, 31
  %t34 = add nsw i32 %t33, 321
  %t35 = and i32 %t34, 65535
  store i32 %t35, ptr %v346, align 4
  %t36 = call i32 @"?f@n4@@YAH_N@Z"(i1 zeroext true)
  %t37 = icmp eq i32 3219, %t36
  %t38 = load i32, ptr %v345, align 4
  %t39 = zext i1 %t37 to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v345, align 4
  %t41 = load i32, ptr %v346, align 4
  %t42 = mul nsw i32 %t41, 31
  %t43 = add nsw i32 %t42, 3219
  %t44 = and i32 %t43, 65535
  store i32 %t44, ptr %v346, align 4
  %t45 = call i32 @"?f@n5@@YAH_N@Z"(i1 zeroext true)
  %t46 = icmp eq i32 4173, %t45
  %t47 = load i32, ptr %v345, align 4
  %t48 = zext i1 %t46 to i32
  %t49 = add nsw i32 %t47, %t48
  store i32 %t49, ptr %v345, align 4
  %t50 = load i32, ptr %v346, align 4
  %t51 = mul nsw i32 %t50, 31
  %t52 = add nsw i32 %t51, 4173
  %t53 = and i32 %t52, 65535
  store i32 %t53, ptr %v346, align 4
  %t54 = call i32 @"?f@n6@@YAH_N@Z"(i1 zeroext true)
  %t55 = icmp eq i32 2233, %t54
  %t56 = load i32, ptr %v345, align 4
  %t57 = zext i1 %t55 to i32
  %t58 = add nsw i32 %t56, %t57
  store i32 %t58, ptr %v345, align 4
  %t59 = load i32, ptr %v346, align 4
  %t60 = mul nsw i32 %t59, 31
  %t61 = add nsw i32 %t60, 2233
  %t62 = and i32 %t61, 65535
  store i32 %t62, ptr %v346, align 4
  %t63 = call i32 @"?f@n7@@YAH_N@Z"(i1 zeroext true)
  %t64 = icmp eq i32 231, %t63
  %t65 = load i32, ptr %v345, align 4
  %t66 = zext i1 %t64 to i32
  %t67 = add nsw i32 %t65, %t66
  store i32 %t67, ptr %v345, align 4
  %t68 = load i32, ptr %v346, align 4
  %t69 = mul nsw i32 %t68, 31
  %t70 = add nsw i32 %t69, 231
  %t71 = and i32 %t70, 65535
  store i32 %t71, ptr %v346, align 4
  %t72 = call i32 @"?f@n8@@YAH_N@Z"(i1 zeroext true)
  %t73 = icmp eq i32 365, %t72
  %t74 = load i32, ptr %v345, align 4
  %t75 = zext i1 %t73 to i32
  %t76 = add nsw i32 %t74, %t75
  store i32 %t76, ptr %v345, align 4
  %t77 = load i32, ptr %v346, align 4
  %t78 = mul nsw i32 %t77, 31
  %t79 = add nsw i32 %t78, 365
  %t80 = and i32 %t79, 65535
  store i32 %t80, ptr %v346, align 4
  %t81 = call i32 @"?f@n9@@YAH_N@Z"(i1 zeroext true)
  %t82 = icmp eq i32 642, %t81
  %t83 = load i32, ptr %v345, align 4
  %t84 = zext i1 %t82 to i32
  %t85 = add nsw i32 %t83, %t84
  store i32 %t85, ptr %v345, align 4
  %t86 = load i32, ptr %v346, align 4
  %t87 = mul nsw i32 %t86, 31
  %t88 = add nsw i32 %t87, 642
  %t89 = and i32 %t88, 65535
  store i32 %t89, ptr %v346, align 4
  %t90 = call i32 @"?f@n10@@YAH_N@Z"(i1 zeroext true)
  %t91 = icmp eq i32 179, %t90
  %t92 = load i32, ptr %v345, align 4
  %t93 = zext i1 %t91 to i32
  %t94 = add nsw i32 %t92, %t93
  store i32 %t94, ptr %v345, align 4
  %t95 = load i32, ptr %v346, align 4
  %t96 = mul nsw i32 %t95, 31
  %t97 = add nsw i32 %t96, 179
  %t98 = and i32 %t97, 65535
  store i32 %t98, ptr %v346, align 4
  %t99 = call i32 @"?f@n11@@YAH_N@Z"(i1 zeroext true)
  %t100 = icmp eq i32 23, %t99
  %t101 = load i32, ptr %v345, align 4
  %t102 = zext i1 %t100 to i32
  %t103 = add nsw i32 %t101, %t102
  store i32 %t103, ptr %v345, align 4
  %t104 = load i32, ptr %v346, align 4
  %t105 = mul nsw i32 %t104, 31
  %t106 = add nsw i32 %t105, 23
  %t107 = and i32 %t106, 65535
  store i32 %t107, ptr %v346, align 4
  %t108 = call i32 @"?f@n12@@YAH_N@Z"(i1 zeroext true)
  %t109 = icmp eq i32 773, %t108
  %t110 = load i32, ptr %v345, align 4
  %t111 = zext i1 %t109 to i32
  %t112 = add nsw i32 %t110, %t111
  store i32 %t112, ptr %v345, align 4
  %t113 = load i32, ptr %v346, align 4
  %t114 = mul nsw i32 %t113, 31
  %t115 = add nsw i32 %t114, 773
  %t116 = and i32 %t115, 65535
  store i32 %t116, ptr %v346, align 4
  %t117 = call i32 @"?f@n13@@YAH_N@Z"(i1 zeroext true)
  %t118 = icmp eq i32 5251, %t117
  %t119 = load i32, ptr %v345, align 4
  %t120 = zext i1 %t118 to i32
  %t121 = add nsw i32 %t119, %t120
  store i32 %t121, ptr %v345, align 4
  %t122 = load i32, ptr %v346, align 4
  %t123 = mul nsw i32 %t122, 31
  %t124 = add nsw i32 %t123, 5251
  %t125 = and i32 %t124, 65535
  store i32 %t125, ptr %v346, align 4
  %t126 = call i32 @"?f@n14@@YAH_N@Z"(i1 zeroext true)
  %t127 = icmp eq i32 71, %t126
  %t128 = load i32, ptr %v345, align 4
  %t129 = zext i1 %t127 to i32
  %t130 = add nsw i32 %t128, %t129
  store i32 %t130, ptr %v345, align 4
  %t131 = load i32, ptr %v346, align 4
  %t132 = mul nsw i32 %t131, 31
  %t133 = add nsw i32 %t132, 71
  %t134 = and i32 %t133, 65535
  store i32 %t134, ptr %v346, align 4
  %t135 = call i32 @"?f@n15@@YAH_N@Z"(i1 zeroext true)
  %t136 = icmp eq i32 23, %t135
  %t137 = load i32, ptr %v345, align 4
  %t138 = zext i1 %t136 to i32
  %t139 = add nsw i32 %t137, %t138
  store i32 %t139, ptr %v345, align 4
  %t140 = load i32, ptr %v346, align 4
  %t141 = mul nsw i32 %t140, 31
  %t142 = add nsw i32 %t141, 23
  %t143 = and i32 %t142, 65535
  store i32 %t143, ptr %v346, align 4
  %t144 = call i32 @"?f@n16@@YAH_N@Z"(i1 zeroext true)
  %t145 = icmp eq i32 4, %t144
  %t146 = load i32, ptr %v345, align 4
  %t147 = zext i1 %t145 to i32
  %t148 = add nsw i32 %t146, %t147
  store i32 %t148, ptr %v345, align 4
  %t149 = load i32, ptr %v346, align 4
  %t150 = mul nsw i32 %t149, 31
  %t151 = add nsw i32 %t150, 4
  %t152 = and i32 %t151, 65535
  store i32 %t152, ptr %v346, align 4
  %t153 = call i32 @"?f@n17@@YAH_N@Z"(i1 zeroext true)
  %t154 = icmp eq i32 3, %t153
  %t155 = load i32, ptr %v345, align 4
  %t156 = zext i1 %t154 to i32
  %t157 = add nsw i32 %t155, %t156
  store i32 %t157, ptr %v345, align 4
  %t158 = load i32, ptr %v346, align 4
  %t159 = mul nsw i32 %t158, 31
  %t160 = add nsw i32 %t159, 3
  %t161 = and i32 %t160, 65535
  store i32 %t161, ptr %v346, align 4
  %t162 = call i32 @"?f@n18@@YAH_N@Z"(i1 zeroext true)
  %t163 = icmp eq i32 331, %t162
  %t164 = load i32, ptr %v345, align 4
  %t165 = zext i1 %t163 to i32
  %t166 = add nsw i32 %t164, %t165
  store i32 %t166, ptr %v345, align 4
  %t167 = load i32, ptr %v346, align 4
  %t168 = mul nsw i32 %t167, 31
  %t169 = add nsw i32 %t168, 331
  %t170 = and i32 %t169, 65535
  store i32 %t170, ptr %v346, align 4
  %t171 = call i32 @"?f@n19@@YAH_N@Z"(i1 zeroext true)
  %t172 = icmp eq i32 4, %t171
  %t173 = load i32, ptr %v345, align 4
  %t174 = zext i1 %t172 to i32
  %t175 = add nsw i32 %t173, %t174
  store i32 %t175, ptr %v345, align 4
  %t176 = load i32, ptr %v346, align 4
  %t177 = mul nsw i32 %t176, 31
  %t178 = add nsw i32 %t177, 4
  %t179 = and i32 %t178, 65535
  store i32 %t179, ptr %v346, align 4
  %t180 = call i32 @"?f@n20@@YAH_N@Z"(i1 zeroext true)
  %t181 = icmp eq i32 6, %t180
  %t182 = load i32, ptr %v345, align 4
  %t183 = zext i1 %t181 to i32
  %t184 = add nsw i32 %t182, %t183
  store i32 %t184, ptr %v345, align 4
  %t185 = load i32, ptr %v346, align 4
  %t186 = mul nsw i32 %t185, 31
  %t187 = add nsw i32 %t186, 6
  %t188 = and i32 %t187, 65535
  store i32 %t188, ptr %v346, align 4
  %t189 = load i32, ptr %v345, align 4
  %t190 = mul nsw i32 %t189, 1000
  %t191 = load i32, ptr %v346, align 4
  %t192 = and i32 %t191, 511
  %t193 = add nsw i32 %t190, %t192
  ret i32 %t193
}

define linkonce_odr dso_local i32 @"?f@n0@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v29 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v29, align 1
  %t1 = call ptr @"??0?$Tu@HHH@n0@@QEAA@HHH@Z"(ptr %m0, i32 0, i32 1, i32 2)
  %t2 = call i32 @"?total@?$Tu@HHH@n0@@QEBAHXZ"(ptr %m0)
  ret i32 %t2
}

$"?f@n0@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n1@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v41 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v41, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = call i32 @"?total@?$Tu@$02@n1@@QEBAHXZ"(ptr %m0)
  ret i32 %t3
}

$"?f@n1@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n2@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [40 x i8], align 8
  %v56 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v56, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 40, i1 false)
  store ptr @"??_7?$Tu@$0A@@n2@@6B@", ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 9, ptr %t1, align 4
  store ptr @"??_7?$Tu@$00@n2@@6B@", ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 16
  store i32 1, ptr %t2, align 4
  store ptr @"??_7?$Tu@$01@n2@@6B@", ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 24
  store i32 2, ptr %t3, align 4
  store ptr @"??_7?$Tu@$02@n2@@6B@", ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 32
  store i32 3, ptr %t4, align 4
  %t5 = call i32 @"?all@?$Tu@$02@n2@@QEBAHXZ"(ptr %m0)
  ret i32 %t5
}

$"?f@n2@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n3@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v70 = alloca i8, align 1
  %v72 = alloca [16 x i8], align 4
  %v73 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v70, align 1
  store i32 9, ptr %v72, align 4
  %t1 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v72, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v72, i64 12
  store i32 3, ptr %t3, align 4
  %t4 = call ptr @"?up@?$Tu@$02@n3@@QEBAAEBU?$Tu@$01@2@XZ"(ptr %v72)
  store ptr %t4, ptr %v73, align 8
  %t5 = load ptr, ptr %v73, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 -0
  %t7 = call i32 @"?h@?$Tu@$02@n3@@QEBAHXZ"(ptr %t6)
  %t8 = mul nsw i32 %t7, 100
  %t9 = load ptr, ptr %v73, align 8
  %t10 = call i32 @"?h@?$Tu@$01@n3@@QEBAHXZ"(ptr %t9)
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t8, %t11
  %t13 = load ptr, ptr %v73, align 8
  %t14 = call ptr @"?up@?$Tu@$01@n3@@QEBAAEBU?$Tu@$00@2@XZ"(ptr %t13)
  %t15 = call i32 @"?h@?$Tu@$00@n3@@QEBAHXZ"(ptr %t14)
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

$"?f@n3@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n4@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v87 = alloca i8, align 1
  %v89 = alloca [16 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v87, align 1
  store i32 9, ptr %v89, align 4
  %t1 = getelementptr inbounds i8, ptr %v89, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v89, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v89, i64 12
  store i32 3, ptr %t3, align 4
  %t4 = call i32 @"??R?$Tu@$02@n4@@QEBAHH@Z"(ptr %v89, i32 0)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = call i32 @"??R?$Tu@$02@n4@@QEBAHH@Z"(ptr %v89, i32 1)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??R?$Tu@$02@n4@@QEBAHH@Z"(ptr %v89, i32 2)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??R?$Tu@$02@n4@@QEBAHH@Z"(ptr %v89, i32 3)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

$"?f@n4@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n5@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v107 = alloca i8, align 1
  %v109 = alloca [16 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v107, align 1
  store i32 9, ptr %v109, align 4
  %t1 = getelementptr inbounds i8, ptr %v109, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v109, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v109, i64 12
  store i32 3, ptr %t3, align 4
  call void @"?set@?$Tu@$02@n5@@QEAAXHH@Z"(ptr %v109, i32 1, i32 7)
  call void @"?set@?$Tu@$02@n5@@QEAAXHH@Z"(ptr %v109, i32 3, i32 4)
  %t4 = call i32 @"?sum@?$Tu@$02@n5@@QEBAHXZ"(ptr %v109)
  ret i32 %t4
}

$"?f@n5@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n6@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v121 = alloca i8, align 1
  %v123 = alloca [16 x i8], align 4
  %v124 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v121, align 1
  store i32 9, ptr %v123, align 4
  %t1 = getelementptr inbounds i8, ptr %v123, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v123, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v123, i64 12
  store i32 3, ptr %t3, align 4
  store ptr %v123, ptr %v124, align 8
  %t4 = load ptr, ptr %v124, align 8
  %t5 = call i32 @"?lam@?$Tu@$01@n6@@QEBAHXZ"(ptr %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = call i32 @"?lam@?$Tu@$02@n6@@QEBAHXZ"(ptr %v123)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"?f@n6@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n7@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v136 = alloca i8, align 1
  %v138 = alloca [16 x i8], align 4
  %v139 = alloca ptr, align 8
  %v140 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v136, align 1
  store i32 9, ptr %v138, align 4
  %t1 = getelementptr inbounds i8, ptr %v138, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v138, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v138, i64 12
  store i32 3, ptr %t3, align 4
  store ptr %v138, ptr %v139, align 8
  store ptr %v138, ptr %v140, align 8
  %t4 = load ptr, ptr %v139, align 8
  %t5 = call i32 @"??B?$Tu@$01@n7@@QEBAHXZ"(ptr %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = call i32 @"??B?$Tu@$02@n7@@QEBAHXZ"(ptr %v138)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v140, align 8
  %t11 = call i32 @"??B?$Tu@$00@n7@@QEBAHXZ"(ptr %t10)
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"?f@n7@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n8@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v154 = alloca i8, align 1
  %v156 = alloca [16 x i8], align 4
  %v157 = alloca ptr, align 8
  %v158 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v154, align 1
  store i32 9, ptr %v156, align 4
  %t1 = getelementptr inbounds i8, ptr %v156, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v156, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v156, i64 12
  store i32 3, ptr %t3, align 4
  store ptr %v156, ptr %v157, align 8
  %t4 = load ptr, ptr %v157, align 8
  %t5 = call ptr @"?add@?$Tu@$00@n8@@QEAAAEAU12@H@Z"(ptr %t4, i32 3)
  %t6 = call ptr @"?add@?$Tu@$00@n8@@QEAAAEAU12@H@Z"(ptr %t5, i32 1)
  store ptr %v156, ptr %v158, align 8
  %t7 = load ptr, ptr %v158, align 8
  %t8 = call ptr @"?add@?$Tu@$01@n8@@QEAAAEAU12@H@Z"(ptr %t7, i32 4)
  %t9 = getelementptr inbounds i8, ptr %v156, i64 12
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = load ptr, ptr %v158, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t11, %t15
  %t17 = load ptr, ptr %v157, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t16, %t19
  ret i32 %t20
}

$"?f@n8@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n9@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v173 = alloca i8, align 1
  %v175 = alloca [16 x i8], align 4
  %v176 = alloca [16 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v173, align 1
  store i32 9, ptr %v175, align 4
  %t1 = getelementptr inbounds i8, ptr %v175, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v175, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v175, i64 12
  store i32 3, ptr %t3, align 4
  store i32 9, ptr %v176, align 4
  %t4 = getelementptr inbounds i8, ptr %v176, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v176, i64 8
  store i32 2, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v176, i64 12
  store i32 3, ptr %t6, align 4
  %t7 = call ptr @"??4?$Tu@$02@n9@@QEAAAEAU01@AEBU01@@Z"(ptr %v175, ptr %v176)
  %t8 = call ptr @"??4?$Tu@$01@n9@@QEAAAEAU01@AEBU01@@Z"(ptr %v175, ptr %v176)
  %t9 = getelementptr inbounds i8, ptr %v175, i64 12
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = getelementptr inbounds i8, ptr %v175, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t11, %t14
  %t16 = getelementptr inbounds i8, ptr %v175, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"?f@n9@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n10@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v199 = alloca i8, align 1
  %v201 = alloca [24 x i8], align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v199, align 1
  %t1 = trunc i32 3 to i8
  %t2 = sext i32 2 to i64
  %t3 = call ptr @"??0?$Tu@H_JD@n10@@QEAA@H_JD@Z"(ptr %v201, i32 1, i64 %t2, i8 %t1)
  %t4 = call ptr @"??$get@$00H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z"(ptr %v201)
  %t5 = load i64, ptr %t4, align 8
  %t6 = sext i32 5 to i64
  %t7 = add nsw i64 %t5, %t6
  store i64 %t7, ptr %t4, align 8
  %t8 = call ptr @"??$get@$01H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z"(ptr %v201)
  %t9 = trunc i32 9 to i8
  store i8 %t9, ptr %t8, align 1
  %t10 = call ptr @"??$get@$0A@H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z"(ptr %v201)
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = call ptr @"??$get@$00H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z"(ptr %v201)
  %t14 = load i64, ptr %t13, align 8
  %t15 = trunc i64 %t14 to i32
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t12, %t16
  %t18 = call ptr @"??$get@$01H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z"(ptr %v201)
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t19 to i32
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

$"?f@n10@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n11@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v215 = alloca i8, align 1
  %v217 = alloca [16 x i8], align 4
  %v218 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v215, align 1
  store i32 9, ptr %v217, align 4
  %t1 = getelementptr inbounds i8, ptr %v217, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v217, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v217, i64 12
  store i32 3, ptr %t3, align 4
  store ptr %v217, ptr %v218, align 8
  %t4 = load ptr, ptr %v218, align 8
  %t5 = call i32 @"?own@?$Tu@$01@n11@@QEBAHXZ"(ptr %t4)
  %t6 = mul nsw i32 %t5, 10
  %t7 = call i32 @"?own@?$Tu@$02@n11@@QEBAHXZ"(ptr %v217)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"?f@n11@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n12@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v235 = alloca i8, align 1
  %v237 = alloca [40 x i8], align 8
  %v238 = alloca ptr, align 8
  %v239 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v235, align 1
  store ptr @"??_7?$Tu@$0A@@n12@@6B@", ptr %v237, align 8
  %t1 = getelementptr inbounds i8, ptr %v237, i64 8
  store i32 9, ptr %t1, align 4
  store ptr @"??_7?$Tu@$00@n12@@6B@", ptr %v237, align 8
  %t2 = getelementptr inbounds i8, ptr %v237, i64 16
  store i32 1, ptr %t2, align 4
  store ptr @"??_7?$Tu@$01@n12@@6B@", ptr %v237, align 8
  %t3 = getelementptr inbounds i8, ptr %v237, i64 24
  store i32 2, ptr %t3, align 4
  store ptr @"??_7?$Tu@$02@n12@@6B@", ptr %v237, align 8
  %t4 = getelementptr inbounds i8, ptr %v237, i64 32
  store i32 3, ptr %t4, align 4
  store ptr @"??_7D@n12@@6B@", ptr %v237, align 8
  store ptr %v237, ptr %v238, align 8
  store ptr %v237, ptr %v239, align 8
  %t5 = load ptr, ptr %v238, align 8
  %t6 = call i32 @"?ask@?$Tu@$00@n12@@QEBAHXZ"(ptr %t5)
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v239, align 8
  %t9 = call i32 @"?ask@?$Tu@$0A@@n12@@QEBAHXZ"(ptr %t8)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr %v238, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 -0
  %t14 = getelementptr inbounds i8, ptr %t13, i64 32
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t11, %t15
  ret i32 %t16
}

$"?f@n12@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n13@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v252 = alloca i8, align 1
  %v254 = alloca [12 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v252, align 1
  store i32 1, ptr %v254, align 4
  %t1 = getelementptr inbounds i8, ptr %v254, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v254, i64 8
  store i32 5, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v254, i64 4
  %t4 = call i32 @"?k@?$B@UD@n13@@$01@n13@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = call i32 @"?k@?$B@UD@n13@@$00@n13@@QEBAHXZ"(ptr %v254)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"?f@n13@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n14@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v268 = alloca i8, align 1
  %v270 = alloca [28 x i8], align 4
  %v271 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v268, align 1
  store i32 1, ptr %v270, align 4
  %t1 = getelementptr inbounds i8, ptr %v270, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 12
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v270, i64 4
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 12
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  store i32 7, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v270, i64 4
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 12
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  store ptr %t16, ptr %v271, align 8
  %t17 = load ptr, ptr %v271, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 -4
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = load ptr, ptr %v271, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 -4
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t21, %t24
  ret i32 %t25
}

$"?f@n14@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n15@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v287 = alloca i8, align 1
  %v289 = alloca [16 x i8], align 4
  %v290 = alloca ptr, align 8
  %v291 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v287, align 1
  store i32 9, ptr %v289, align 4
  %t1 = getelementptr inbounds i8, ptr %v289, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v289, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v289, i64 12
  store i32 3, ptr %t3, align 4
  store ptr %v289, ptr %v290, align 8
  store ptr %v289, ptr %v291, align 8
  %t4 = load ptr, ptr %v290, align 8
  %t5 = call ptr @"??$down@$01@?$Tu@$0A@@n15@@QEBAAEBU?$Tu@$01@1@XZ"(ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %v291, align 8
  %t10 = call ptr @"??$down@$02@?$Tu@$00@n15@@QEBAAEBU?$Tu@$02@1@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t10, i64 12
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

$"?f@n15@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n16@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v299 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v299, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t1 = call i32 @"?own@X@n16@@QEBAHXZ"(ptr %m0)
  ret i32 %t1
}

$"?f@n16@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n17@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v306 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v306, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t1 = call i32 @"?own@X@n17@@QEBAHXZ"(ptr %m0)
  ret i32 %t1
}

$"?f@n17@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n18@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v320 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v320, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 5, ptr %t2, align 4
  %t3 = call i32 @"?own@X@n18@@QEBAHXZ"(ptr %m0)
  ret i32 %t3
}

$"?f@n18@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n19@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v330 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v330, align 1
  %t1 = call ptr @"??0X@n19@@QEAA@XZ"(ptr %m0)
  %t2 = call i32 @"?l@X@n19@@QEBAHXZ"(ptr %m0)
  ret i32 %t2
}

$"?f@n19@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n20@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v342 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v342, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 6, ptr %m0, align 4
  %t1 = call i32 @"?own@X@n20@@QEBAHXZ"(ptr %m0)
  ret i32 %t1
}

$"?f@n20@@YAH_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tu@HHH@n0@@QEAA@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v348 = alloca i32, align 4
  %v349 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  store i32 %a1, ptr %v348, align 4
  store i32 %a2, ptr %v349, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v349, align 4
  %t2 = load i32, ptr %v348, align 4
  %t3 = call ptr @"??0?$Tu@HH@n0@@QEAA@HH@Z"(ptr %t0, i32 %t2, i32 %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %v25, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Tu@HHH@n0@@QEAA@HHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?total@?$Tu@HHH@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?total@?$Tu@HH@n0@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 2, %t4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?total@?$Tu@HHH@n0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?total@?$Tu@$02@n1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?total@?$Tu@$01@n1@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 2, %t4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?total@?$Tu@$02@n1@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?all@?$Tu@$02@n2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call i32 @"?all@?$Tu@$01@n2@@QEBAHXZ"(ptr %t5)
  %t7 = mul nsw i32 10, %t6
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

$"?all@?$Tu@$02@n2@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?up@?$Tu@$02@n3@@QEBAAEBU?$Tu@$01@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?up@?$Tu@$02@n3@@QEBAAEBU?$Tu@$01@2@XZ" = comdat any

define linkonce_odr dso_local i32 @"?h@?$Tu@$02@n3@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?h@?$Tu@$02@n3@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@?$Tu@$01@n3@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?h@?$Tu@$01@n3@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?up@?$Tu@$01@n3@@QEBAAEBU?$Tu@$00@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?up@?$Tu@$01@n3@@QEBAAEBU?$Tu@$00@2@XZ" = comdat any

define linkonce_odr dso_local i32 @"?h@?$Tu@$00@n3@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?h@?$Tu@$00@n3@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$Tu@$02@n4@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v80, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 12
  %t4 = load i32, ptr %t3, align 4
  br label %L3
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v80, align 4
  %t7 = sub nsw i32 %t6, 1
  %t8 = call i32 @"??R?$Tu@$01@n4@@QEBAHH@Z"(ptr %t5, i32 %t7)
  br label %L3
L3:
  %t9 = phi i32 [ %t4, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

$"??R?$Tu@$02@n4@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"?set@?$Tu@$02@n5@@QEAAXHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca i32, align 4
  %v97 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v96, align 4
  store i32 %a1, ptr %v97, align 4
  %t0 = load i32, ptr %v96, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v97, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 12
  store i32 %t2, ptr %t4, align 4
  br label %L3
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v97, align 4
  %t7 = load i32, ptr %v96, align 4
  %t8 = sub nsw i32 %t7, 1
  call void @"?set@?$Tu@$01@n5@@QEAAXHH@Z"(ptr %t5, i32 %t8, i32 %t6)
  br label %L3
L3:
  ret void
}

$"?set@?$Tu@$02@n5@@QEAAXHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$Tu@$02@n5@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?sum@?$Tu@$01@n5@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 10, %t4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?sum@?$Tu@$02@n5@@QEBAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?lam@?$Tu@$01@n6@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.0"(ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t2, i64 12, i1 false)
  %t3 = call i32 @"lambda.1"(ptr %m1)
  %t4 = mul nsw i32 10, %t3
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?lam@?$Tu@$01@n6@@QEBAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?lam@?$Tu@$02@n6@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.2"(ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t2, i64 16, i1 false)
  %t3 = call i32 @"lambda.3"(ptr %m1)
  %t4 = mul nsw i32 10, %t3
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?lam@?$Tu@$02@n6@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Tu@$01@n7@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??B?$Tu@$01@n7@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Tu@$02@n7@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??B?$Tu@$02@n7@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Tu@$00@n7@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??B?$Tu@$00@n7@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?add@?$Tu@$00@n8@@QEAAAEAU12@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v147 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v147, align 4
  %t0 = load i32, ptr %v147, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t0
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"?add@?$Tu@$00@n8@@QEAAAEAU12@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?add@?$Tu@$01@n8@@QEAAAEAU12@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v147 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v147, align 4
  %t0 = load i32, ptr %v147, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t0
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"?add@?$Tu@$01@n8@@QEAAAEAU12@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Tu@$02@n9@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v165, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v165, align 8
  %t2 = call ptr @"??4?$Tu@$01@n9@@QEAAAEAU01@AEBU01@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v165, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 12
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 12
  store i32 %t6, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??4?$Tu@$02@n9@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Tu@$01@n9@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v165, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v165, align 8
  %t2 = call ptr @"??4?$Tu@$00@n9@@QEAAAEAU01@AEBU01@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v165, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 %t6, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??4?$Tu@$01@n9@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tu@H_JD@n10@@QEAA@H_JD@Z"(ptr %this, i32 %a0, i64 %a1, i8 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v188 = alloca i32, align 4
  %v348 = alloca i64, align 8
  %v349 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v188, align 4
  store i64 %a1, ptr %v348, align 8
  store i8 %a2, ptr %v349, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %v349, align 1
  %t2 = load i64, ptr %v348, align 8
  %t3 = call ptr @"??0?$Tu@_JD@n10@@QEAA@_JD@Z"(ptr %t0, i64 %t2, i8 %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load i32, ptr %v188, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Tu@H_JD@n10@@QEAA@H_JD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z"(ptr %a0) comdat {
L0:
  %v196 = alloca ptr, align 8
  store ptr %a0, ptr %v196, align 8
  %t0 = load ptr, ptr %v196, align 8
  %t1 = call ptr @"?rest@?$Tu@H_JD@n10@@QEAAAEAU?$Tu@_JD@2@XZ"(ptr %t0)
  %t2 = call ptr @"??$get@$0A@_JD@n10@@YAAEA_PAEAU?$Tu@_JD@0@@Z"(ptr %t1)
  ret ptr %t2
}

$"??$get@$00H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$01H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z"(ptr %a0) comdat {
L0:
  %v196 = alloca ptr, align 8
  store ptr %a0, ptr %v196, align 8
  %t0 = load ptr, ptr %v196, align 8
  %t1 = call ptr @"?rest@?$Tu@H_JD@n10@@QEAAAEAU?$Tu@_JD@2@XZ"(ptr %t0)
  %t2 = call ptr @"??$get@$00_JD@n10@@YAAEA_PAEAU?$Tu@_JD@0@@Z"(ptr %t1)
  ret ptr %t2
}

$"??$get@$01H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z"(ptr %a0) comdat {
L0:
  %v196 = alloca ptr, align 8
  store ptr %a0, ptr %v196, align 8
  %t0 = load ptr, ptr %v196, align 8
  %t1 = call ptr @"?first@?$Tu@H_JD@n10@@QEAAAEAHXZ"(ptr %t0)
  ret ptr %t1
}

$"??$get@$0A@H_JD@n10@@YAAEA_PAEAU?$Tu@H_JD@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?own@?$Tu@$01@n11@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?by@?$Tu@$01@n11@@QEBAHPEQ12@H@Z"(ptr %t0, i32 8)
  ret i32 %t1
}

$"?own@?$Tu@$01@n11@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?own@?$Tu@$02@n11@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?by@?$Tu@$02@n11@@QEBAHPEQ12@H@Z"(ptr %t0, i32 12)
  ret i32 %t1
}

$"?own@?$Tu@$02@n11@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?ask@?$Tu@$00@n12@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

$"?ask@?$Tu@$00@n12@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?ask@?$Tu@$0A@@n12@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

$"?ask@?$Tu@$0A@@n12@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?k@?$B@UD@n13@@$01@n13@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?self@?$B@UD@n13@@$01@n13@@QEBAAEBUD@2@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"?k@?$B@UD@n13@@$01@n13@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?k@?$B@UD@n13@@$00@n13@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?self@?$B@UD@n13@@$00@n13@@QEBAAEBUD@2@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"?k@?$B@UD@n13@@$00@n13@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$down@$01@?$Tu@$0A@@n15@@QEBAAEBU?$Tu@$01@1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 -0
  ret ptr %t1
}

$"??$down@$01@?$Tu@$0A@@n15@@QEBAAEBU?$Tu@$01@1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$down@$02@?$Tu@$00@n15@@QEBAAEBU?$Tu@$02@1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 -0
  ret ptr %t1
}

$"??$down@$02@?$Tu@$00@n15@@QEBAAEBU?$Tu@$02@1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?own@X@n16@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?by@X@n16@@QEBAHPEQ12@H@Z"(ptr %t0, i32 0)
  ret i32 %t1
}

$"?own@X@n16@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?own@X@n17@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"?own@X@n17@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?own@X@n18@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v317 = alloca i32, align 4
  %v318 = alloca i32, align 4
  %v319 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 4, ptr %v317, align 4
  store i32 4, ptr %v318, align 4
  store i32 0, ptr %v319, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v317, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %v318, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t5, %t11
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load i32, ptr %v319, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

$"?own@X@n18@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0X@n19@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t2, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0X@n19@@QEAA@XZ" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v329 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 4, ptr %v329, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v329, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?l@X@n19@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t1
}

$"?l@X@n19@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?own@X@n20@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v340 = alloca i32, align 4
  %v341 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v340, align 4
  store i32 0, ptr %v341, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v340, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %v341, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

$"?own@X@n20@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tu@HH@n0@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v348 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  store i32 %a1, ptr %v348, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v348, align 4
  %t2 = call ptr @"??0?$Tu@H@n0@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %v25, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Tu@HH@n0@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"?total@?$Tu@HH@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?total@?$Tu@H@n0@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 2, %t4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?total@?$Tu@HH@n0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?total@?$Tu@$01@n1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?total@?$Tu@$00@n1@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 2, %t4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?total@?$Tu@$01@n1@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?all@?$Tu@$01@n2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call i32 @"?all@?$Tu@$00@n2@@QEBAHXZ"(ptr %t5)
  %t7 = mul nsw i32 10, %t6
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

$"?all@?$Tu@$01@n2@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$Tu@$01@n4@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v80, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  br label %L3
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v80, align 4
  %t7 = sub nsw i32 %t6, 1
  %t8 = call i32 @"??R?$Tu@$00@n4@@QEBAHH@Z"(ptr %t5, i32 %t7)
  br label %L3
L3:
  %t9 = phi i32 [ %t4, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

$"??R?$Tu@$01@n4@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"?set@?$Tu@$01@n5@@QEAAXHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca i32, align 4
  %v97 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v96, align 4
  store i32 %a1, ptr %v97, align 4
  %t0 = load i32, ptr %v96, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v97, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 %t2, ptr %t4, align 4
  br label %L3
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v97, align 4
  %t7 = load i32, ptr %v96, align 4
  %t8 = sub nsw i32 %t7, 1
  call void @"?set@?$Tu@$00@n5@@QEAAXHH@Z"(ptr %t5, i32 %t8, i32 %t6)
  br label %L3
L3:
  ret void
}

$"?set@?$Tu@$01@n5@@QEAAXHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$Tu@$01@n5@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?sum@?$Tu@$00@n5@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 10, %t4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?sum@?$Tu@$01@n5@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$Tu@$00@n9@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v165, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v165, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %v165, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 %t5, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??4?$Tu@$00@n9@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tu@_JD@n10@@QEAA@_JD@Z"(ptr %this, i64 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v188 = alloca i64, align 8
  %v348 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v188, align 8
  store i8 %a1, ptr %v348, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %v348, align 1
  %t2 = call ptr @"??0?$Tu@D@n10@@QEAA@D@Z"(ptr %t0, i8 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i64, ptr %v188, align 8
  store i64 %t5, ptr %t4, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Tu@_JD@n10@@QEAA@_JD@Z" = comdat any

define linkonce_odr dso_local ptr @"?rest@?$Tu@H_JD@n10@@QEAAAEAU?$Tu@_JD@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?rest@?$Tu@H_JD@n10@@QEAAAEAU?$Tu@_JD@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@_JD@n10@@YAAEA_PAEAU?$Tu@_JD@0@@Z"(ptr %a0) comdat {
L0:
  %v196 = alloca ptr, align 8
  store ptr %a0, ptr %v196, align 8
  %t0 = load ptr, ptr %v196, align 8
  %t1 = call ptr @"?first@?$Tu@_JD@n10@@QEAAAEA_JXZ"(ptr %t0)
  ret ptr %t1
}

$"??$get@$0A@_JD@n10@@YAAEA_PAEAU?$Tu@_JD@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00_JD@n10@@YAAEA_PAEAU?$Tu@_JD@0@@Z"(ptr %a0) comdat {
L0:
  %v196 = alloca ptr, align 8
  store ptr %a0, ptr %v196, align 8
  %t0 = load ptr, ptr %v196, align 8
  %t1 = call ptr @"?rest@?$Tu@_JD@n10@@QEAAAEAU?$Tu@D@2@XZ"(ptr %t0)
  %t2 = call ptr @"??$get@$0A@D$$V@n10@@YAAEA_PAEAU?$Tu@D@0@@Z"(ptr %t1)
  ret ptr %t2
}

$"??$get@$00_JD@n10@@YAAEA_PAEAU?$Tu@_JD@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?first@?$Tu@H_JD@n10@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  ret ptr %t1
}

$"?first@?$Tu@H_JD@n10@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?by@?$Tu@$01@n11@@QEBAHPEQ12@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v208 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v208, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v208, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?by@?$Tu@$01@n11@@QEBAHPEQ12@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?by@?$Tu@$02@n11@@QEBAHPEQ12@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v208 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v208, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v208, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?by@?$Tu@$02@n11@@QEBAHPEQ12@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?self@?$B@UD@n13@@$01@n13@@QEBAAEBUD@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 -4
  ret ptr %t1
}

$"?self@?$B@UD@n13@@$01@n13@@QEBAAEBUD@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?self@?$B@UD@n13@@$00@n13@@QEBAAEBUD@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 -0
  ret ptr %t1
}

$"?self@?$B@UD@n13@@$00@n13@@QEBAAEBUD@2@XZ" = comdat any

define linkonce_odr dso_local i32 @"?by@X@n16@@QEBAHPEQ12@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v296 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v296, align 4
  ret i32 4
}

$"?by@X@n16@@QEBAHPEQ12@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tu@H@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Tu@H@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?total@?$Tu@H@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?total@?$Tu@$$V@n0@@QEBAHXZ"(ptr %t2)
  %t4 = mul nsw i32 2, %t3
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?total@?$Tu@H@n0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?total@?$Tu@$00@n1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?total@?$Tu@$0A@@n1@@QEBAHXZ"(ptr %t2)
  %t4 = mul nsw i32 2, %t3
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?total@?$Tu@$00@n1@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?all@?$Tu@$00@n2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call i32 @"?all@?$Tu@$0A@@n2@@QEBAHXZ"(ptr %t5)
  %t7 = mul nsw i32 10, %t6
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

$"?all@?$Tu@$00@n2@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$Tu@$00@n4@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v80, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  br label %L3
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v80, align 4
  %t7 = sub nsw i32 %t6, 1
  %t8 = call i32 @"??R?$Tu@$0A@@n4@@QEBAHH@Z"(ptr %t5, i32 %t7)
  br label %L3
L3:
  %t9 = phi i32 [ %t4, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

$"??R?$Tu@$00@n4@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"?set@?$Tu@$00@n5@@QEAAXHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca i32, align 4
  %v97 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v96, align 4
  store i32 %a1, ptr %v97, align 4
  %t0 = load i32, ptr %v96, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v97, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 %t2, ptr %t4, align 4
  br label %L3
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v97, align 4
  %t7 = load i32, ptr %v96, align 4
  %t8 = sub nsw i32 %t7, 1
  call void @"?set@?$Tu@$0A@@n5@@QEAAXHH@Z"(ptr %t5, i32 %t8, i32 %t6)
  br label %L3
L3:
  ret void
}

$"?set@?$Tu@$00@n5@@QEAAXHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$Tu@$00@n5@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?sum@?$Tu@$0A@@n5@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 10, %t4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?sum@?$Tu@$00@n5@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tu@D@n10@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v188 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v188, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v188, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Tu@D@n10@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"?first@?$Tu@_JD@n10@@QEAAAEA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"?first@?$Tu@_JD@n10@@QEAAAEA_JXZ" = comdat any

define linkonce_odr dso_local ptr @"?rest@?$Tu@_JD@n10@@QEAAAEAU?$Tu@D@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?rest@?$Tu@_JD@n10@@QEAAAEAU?$Tu@D@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@D$$V@n10@@YAAEA_PAEAU?$Tu@D@0@@Z"(ptr %a0) comdat {
L0:
  %v196 = alloca ptr, align 8
  store ptr %a0, ptr %v196, align 8
  %t0 = load ptr, ptr %v196, align 8
  %t1 = call ptr @"?first@?$Tu@D@n10@@QEAAAEADXZ"(ptr %t0)
  ret ptr %t1
}

$"??$get@$0A@D$$V@n10@@YAAEA_PAEAU?$Tu@D@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?total@?$Tu@$$V@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?total@?$Tu@$$V@n0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?total@?$Tu@$0A@@n1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"?total@?$Tu@$0A@@n1@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?all@?$Tu@$0A@@n2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

$"?all@?$Tu@$0A@@n2@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$Tu@$0A@@n4@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v85, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??R?$Tu@$0A@@n4@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"?set@?$Tu@$0A@@n5@@QEAAXHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca i32, align 4
  %v104 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v103, align 4
  store i32 %a1, ptr %v104, align 4
  %t0 = load i32, ptr %v104, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?set@?$Tu@$0A@@n5@@QEAAXHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$Tu@$0A@@n5@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?sum@?$Tu@$0A@@n5@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?first@?$Tu@D@n10@@QEAAAEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?first@?$Tu@D@n10@@QEAAAEADXZ" = comdat any

@"??_7?$Tu@$0A@@n2@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@?$Tu@$0A@@n2@@UEBAHXZ"], comdat, align 8

$"??_7?$Tu@$0A@@n2@@6B@" = comdat any

@"??_7?$Tu@$00@n2@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@?$Tu@$00@n2@@UEBAHXZ"], comdat, align 8

$"??_7?$Tu@$00@n2@@6B@" = comdat any

@"??_7?$Tu@$01@n2@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@?$Tu@$01@n2@@UEBAHXZ"], comdat, align 8

$"??_7?$Tu@$01@n2@@6B@" = comdat any

@"??_7?$Tu@$02@n2@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@?$Tu@$02@n2@@UEBAHXZ"], comdat, align 8

$"??_7?$Tu@$02@n2@@6B@" = comdat any

@"??_7?$Tu@$0A@@n12@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@?$Tu@$0A@@n12@@UEBAHXZ"], comdat, align 8

$"??_7?$Tu@$0A@@n12@@6B@" = comdat any

@"??_7?$Tu@$00@n12@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@?$Tu@$00@n12@@UEBAHXZ"], comdat, align 8

$"??_7?$Tu@$00@n12@@6B@" = comdat any

@"??_7?$Tu@$01@n12@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@?$Tu@$01@n12@@UEBAHXZ"], comdat, align 8

$"??_7?$Tu@$01@n12@@6B@" = comdat any

@"??_7?$Tu@$02@n12@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@?$Tu@$02@n12@@UEBAHXZ"], comdat, align 8

$"??_7?$Tu@$02@n12@@6B@" = comdat any

@"??_7D@n12@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@D@n12@@UEBAHXZ"], comdat, align 8

$"??_7D@n12@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Tu@$0A@@n2@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?id@?$Tu@$0A@@n2@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Tu@$00@n2@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?id@?$Tu@$00@n2@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Tu@$01@n2@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?id@?$Tu@$01@n2@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Tu@$02@n2@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?id@?$Tu@$02@n2@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Tu@$0A@@n12@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?id@?$Tu@$0A@@n12@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Tu@$00@n12@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?id@?$Tu@$00@n12@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Tu@$01@n12@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?id@?$Tu@$01@n12@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Tu@$02@n12@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?id@?$Tu@$02@n12@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@D@n12@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?id@D@n12@@UEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

