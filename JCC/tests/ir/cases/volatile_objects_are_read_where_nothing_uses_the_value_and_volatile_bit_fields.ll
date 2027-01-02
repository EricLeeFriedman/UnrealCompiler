target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?shared@Object@@2HC" = dso_local global i32 4, align 4

@"?whole@@3HC" = dso_local global i32 7, align 4

@"?several@@3RCHC" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?fixed@@3HD" = dso_local constant i32 3, align 4

define dso_local i32 @"?ignored@@YAHPEAURegister@@PECHAECH_NPESObject@@HPEAU2@@Z"(ptr %a0, ptr %a1, ptr %a2, i1 zeroext %a3, i32 %a4, ptr %a5) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca i8, align 1
  %v46 = alloca i32, align 4
  %v47 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  store ptr %a2, ptr %v44, align 8
  %t0 = zext i1 %a3 to i8
  store i8 %t0, ptr %v45, align 1
  store i32 %a4, ptr %v46, align 4
  store ptr %a5, ptr %v47, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = load atomic volatile i32, ptr %t1 acquire, align 4
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load atomic volatile i32, ptr %t3 acquire, align 4
  %t5 = load ptr, ptr %v43, align 8
  %t6 = load atomic volatile i32, ptr %t5 acquire, align 4
  %t7 = load ptr, ptr %v43, align 8
  %t8 = load atomic volatile i32, ptr %t7 acquire, align 4
  %t9 = load ptr, ptr %v43, align 8
  %t10 = load atomic volatile i32, ptr %t9 acquire, align 4
  %t11 = load atomic volatile i32, ptr @"?whole@@3HC" acquire, align 4
  %t12 = load atomic volatile i32, ptr @"?whole@@3HC" acquire, align 4
  %t13 = load atomic volatile i32, ptr @"?fixed@@3HD" acquire, align 4
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr @"?several@@3RCHC", i64 %t15
  %t17 = load atomic volatile i32, ptr %t16 acquire, align 4
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr @"?several@@3RCHC", i64 %t19
  %t21 = load atomic volatile i32, ptr %t20 acquire, align 4
  %t22 = load ptr, ptr %v44, align 8
  %t23 = load atomic volatile i32, ptr %t22 acquire, align 4
  %t24 = load ptr, ptr %v47, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  %t26 = load atomic volatile i32, ptr %t25 acquire, align 4
  %t27 = load ptr, ptr %v47, align 8
  %t28 = load atomic volatile i32, ptr @"?shared@Object@@2HC" acquire, align 4
  %t29 = load ptr, ptr %v47, align 8
  %t30 = load i32, ptr %v46, align 4
  %t31 = sext i32 %t30 to i64
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load atomic volatile i32, ptr %t32 acquire, align 4
  %t34 = load ptr, ptr %v42, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 4
  %t36 = load atomic volatile i32, ptr %t35 acquire, align 4
  %t37 = load ptr, ptr %v42, align 8
  %t38 = load volatile i32, ptr %t37, align 1
  %t39 = trunc i32 %t38 to i3
  %t40 = zext i3 %t39 to i32
  %t41 = load ptr, ptr %v42, align 8
  %t42 = getelementptr inbounds i8, ptr %t41, i64 11
  %t43 = getelementptr inbounds i8, ptr %t42, i64 -1
  %t44 = load volatile i16, ptr %t43, align 1
  %t45 = lshr i16 %t44, 9
  %t46 = trunc i16 %t45 to i3
  %t47 = zext i3 %t46 to i32
  %t48 = load ptr, ptr %v42, align 8
  %t49 = getelementptr inbounds i8, ptr %t48, i64 24
  %t50 = load volatile i8, ptr %t49, align 1
  %t51 = trunc i8 %t50 to i1
  %t52 = load i8, ptr %v45, align 1
  %t53 = trunc i8 %t52 to i1
  br i1 %t53, label %L1, label %L2
L1:
  %t54 = load ptr, ptr %v43, align 8
  br label %L3
L2:
  %t55 = load ptr, ptr %v44, align 8
  br label %L3
L3:
  %t56 = phi ptr [ %t54, %L1 ], [ %t55, %L2 ]
  %t57 = load atomic volatile i32, ptr %t56 acquire, align 4
  %t58 = load i8, ptr %v45, align 1
  %t59 = trunc i8 %t58 to i1
  br i1 %t59, label %L4, label %L5
L4:
  %t60 = load ptr, ptr %v43, align 8
  br label %L6
L5:
  %t61 = load ptr, ptr %v44, align 8
  store atomic volatile i32 3, ptr %t61 release, align 4
  br label %L6
L6:
  %t62 = phi ptr [ %t60, %L4 ], [ %t61, %L5 ]
  %t63 = load i8, ptr %v45, align 1
  %t64 = trunc i8 %t63 to i1
  br i1 %t64, label %L7, label %L8
L7:
  %t65 = load ptr, ptr %v43, align 8
  %t66 = load atomic volatile i32, ptr %t65 acquire, align 4
  br label %L9
L8:
  %t67 = load ptr, ptr %v44, align 8
  %t68 = load atomic volatile i32, ptr %t67 acquire, align 4
  br label %L9
L9:
  %t69 = load ptr, ptr %v43, align 8
  %t70 = load atomic volatile i32, ptr %t69 acquire, align 4
  %t71 = load ptr, ptr %v43, align 8
  %t72 = load atomic volatile i32, ptr %t71 acquire, align 4
  %t73 = add nsw i32 1, %t72
  %t74 = load ptr, ptr %v43, align 8
  %t75 = load atomic volatile i32, ptr %t74 acquire, align 4
  %t76 = add nsw i32 %t73, 3
  store i32 %t76, ptr %v49, align 4
  %t77 = load ptr, ptr %v43, align 8
  %t78 = load atomic volatile i32, ptr %t77 acquire, align 4
  %t79 = load ptr, ptr %v44, align 8
  %t80 = load atomic volatile i32, ptr %t79 acquire, align 4
  %t81 = load ptr, ptr %v43, align 8
  %t82 = load atomic volatile i32, ptr %t81 acquire, align 4
  br label %L10
L10:
  %t83 = load i32, ptr %v49, align 4
  %t84 = icmp sgt i32 %t83, 100
  br i1 %t84, label %L11, label %L13
L11:
  %t85 = load i32, ptr %v49, align 4
  %t86 = add nsw i32 %t85, -1
  store i32 %t86, ptr %v49, align 4
  br label %L12
L12:
  %t87 = load ptr, ptr %v43, align 8
  %t88 = load atomic volatile i32, ptr %t87 acquire, align 4
  br label %L10
L13:
  %t89 = load ptr, ptr %v43, align 8
  store atomic volatile i32 4, ptr %t89 release, align 4
  %t90 = load ptr, ptr %v43, align 8
  %t91 = load atomic volatile i32, ptr %t90 acquire, align 4
  %t92 = add nsw i32 %t91, 1
  store atomic volatile i32 %t92, ptr %t90 release, align 4
  %t93 = load ptr, ptr %v43, align 8
  %t94 = load atomic volatile i32, ptr %t93 acquire, align 4
  %t95 = add nsw i32 %t94, 2
  store atomic volatile i32 %t95, ptr %t93 release, align 4
  %t96 = load i32, ptr %v49, align 4
  ret i32 %t96
}

define dso_local i32 @"?overloaded@@YAHUStar@@@Z"(i64 %a0) {
L0:
  %v54 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v54, align 4
  %t0 = call ptr @"??DStar@@QEAAAECHXZ"(ptr %v54)
  %t1 = call ptr @"??AStar@@QEAAAECHH@Z"(ptr %v54, i32 1)
  %t2 = call ptr @"??DStar@@QEAAAECHXZ"(ptr %v54)
  %t3 = load i32, ptr %v54, align 4
  ret i32 %t3
}

define dso_local i32 @"?fields@@YAHPEAURegister@@PECUPlain@@H@Z"(ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca i32, align 4
  %v60 = alloca i32, align 4
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  store i32 %a2, ptr %v58, align 4
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load volatile i32, ptr %t0, align 1
  %t2 = and i32 %t1, -8
  %t3 = and i32 1, 7
  %t4 = shl i32 %t3, 0
  %t5 = or i32 %t2, %t4
  store volatile i32 %t5, ptr %t0, align 1
  %t6 = load ptr, ptr %v56, align 8
  %t7 = load volatile i32, ptr %t6, align 1
  %t8 = and i32 %t7, -8
  %t9 = and i32 2, 7
  %t10 = shl i32 %t9, 0
  %t11 = or i32 %t8, %t10
  store volatile i32 %t11, ptr %t6, align 1
  %t12 = load i32, ptr %v58, align 4
  %t13 = load ptr, ptr %v56, align 8
  %t14 = load volatile i32, ptr %t13, align 1
  %t15 = and i32 %t14, -4089
  %t16 = and i32 %t12, 511
  %t17 = shl i32 %t16, 3
  %t18 = or i32 %t15, %t17
  store volatile i32 %t18, ptr %t13, align 1
  %t19 = load ptr, ptr %v56, align 8
  %t20 = load volatile i32, ptr %t19, align 1
  %t21 = lshr i32 %t20, 3
  %t22 = trunc i32 %t21 to i9
  %t23 = zext i9 %t22 to i32
  %t24 = add nsw i32 %t23, 5
  %t25 = load volatile i32, ptr %t19, align 1
  %t26 = and i32 %t25, -4089
  %t27 = and i32 %t24, 511
  %t28 = shl i32 %t27, 3
  %t29 = or i32 %t26, %t28
  store volatile i32 %t29, ptr %t19, align 1
  %t30 = load ptr, ptr %v56, align 8
  %t31 = load volatile i32, ptr %t30, align 1
  %t32 = trunc i32 %t31 to i3
  %t33 = zext i3 %t32 to i32
  %t34 = add nsw i32 %t33, 1
  %t35 = load volatile i32, ptr %t30, align 1
  %t36 = and i32 %t35, -8
  %t37 = and i32 %t34, 7
  %t38 = shl i32 %t37, 0
  %t39 = or i32 %t36, %t38
  store volatile i32 %t39, ptr %t30, align 1
  %t40 = load ptr, ptr %v56, align 8
  %t41 = getelementptr inbounds i8, ptr %t40, i64 10
  %t42 = trunc i32 300 to i16
  %t43 = load volatile i16, ptr %t41, align 1
  %t44 = and i16 %t43, -512
  %t45 = and i16 %t42, 511
  %t46 = shl i16 %t45, 0
  %t47 = or i16 %t44, %t46
  store volatile i16 %t47, ptr %t41, align 1
  %t48 = load volatile i16, ptr %t41, align 1
  %t49 = trunc i16 %t48 to i9
  %t50 = zext i9 %t49 to i32
  store i32 %t50, ptr %v60, align 4
  %t51 = load i32, ptr %v58, align 4
  %t52 = load ptr, ptr %v56, align 8
  %t53 = getelementptr inbounds i8, ptr %t52, i64 11
  %t54 = trunc i32 %t51 to i16
  %t55 = getelementptr inbounds i8, ptr %t53, i64 -1
  %t56 = load volatile i16, ptr %t55, align 1
  %t57 = and i16 %t56, -3585
  %t58 = and i16 %t54, 7
  %t59 = shl i16 %t58, 9
  %t60 = or i16 %t57, %t59
  store volatile i16 %t60, ptr %t55, align 1
  %t61 = sext i32 39 to i64
  %t62 = shl i64 1, %t61
  %t63 = load i32, ptr %v58, align 4
  %t64 = sext i32 %t63 to i64
  %t65 = or i64 %t62, %t64
  %t66 = load ptr, ptr %v56, align 8
  %t67 = getelementptr inbounds i8, ptr %t66, i64 16
  %t68 = load volatile i64, ptr %t67, align 1
  %t69 = and i64 %t68, -1099511627776
  %t70 = and i64 %t65, 1099511627775
  %t71 = shl i64 %t70, 0
  %t72 = or i64 %t69, %t71
  store volatile i64 %t72, ptr %t67, align 1
  %t73 = load i32, ptr %v58, align 4
  %t74 = add nsw i32 %t73, 9
  %t75 = load ptr, ptr %v56, align 8
  %t76 = getelementptr inbounds i8, ptr %t75, i64 21
  %t77 = sext i32 %t74 to i64
  %t78 = getelementptr inbounds i8, ptr %t76, i64 -5
  %t79 = load volatile i64, ptr %t78, align 1
  %t80 = and i64 %t79, -1152920405095219201
  %t81 = and i64 %t77, 1048575
  %t82 = shl i64 %t81, 40
  %t83 = or i64 %t80, %t82
  store volatile i64 %t83, ptr %t78, align 1
  %t84 = load i32, ptr %v58, align 4
  %t85 = icmp sgt i32 %t84, 2
  %t86 = load ptr, ptr %v56, align 8
  %t87 = getelementptr inbounds i8, ptr %t86, i64 24
  %t88 = zext i1 %t85 to i8
  %t89 = load volatile i8, ptr %t87, align 1
  %t90 = and i8 %t89, -2
  %t91 = and i8 %t88, 1
  %t92 = shl i8 %t91, 0
  %t93 = or i8 %t90, %t92
  store volatile i8 %t93, ptr %t87, align 1
  %t94 = load ptr, ptr %v57, align 8
  %t95 = load volatile i32, ptr %t94, align 1
  %t96 = and i32 %t95, -8
  %t97 = and i32 5, 7
  %t98 = shl i32 %t97, 0
  %t99 = or i32 %t96, %t98
  store volatile i32 %t99, ptr %t94, align 1
  %t100 = load i32, ptr %v58, align 4
  %t101 = sub nsw i32 0, %t100
  %t102 = load ptr, ptr %v57, align 8
  %t103 = load volatile i32, ptr %t102, align 1
  %t104 = and i32 %t103, -1017
  %t105 = and i32 %t101, 127
  %t106 = shl i32 %t105, 3
  %t107 = or i32 %t104, %t106
  store volatile i32 %t107, ptr %t102, align 1
  %t108 = load ptr, ptr %v57, align 8
  %t109 = load volatile i32, ptr %t108, align 1
  %t110 = lshr i32 %t109, 3
  %t111 = trunc i32 %t110 to i7
  %t112 = sext i7 %t111 to i32
  %t113 = add nsw i32 %t112, -1
  %t114 = load volatile i32, ptr %t108, align 1
  %t115 = and i32 %t114, -1017
  %t116 = and i32 %t113, 127
  %t117 = shl i32 %t116, 3
  %t118 = or i32 %t115, %t117
  store volatile i32 %t118, ptr %t108, align 1
  br label %L1
L1:
  %t119 = load ptr, ptr %v57, align 8
  %t120 = load volatile i32, ptr %t119, align 1
  %t121 = trunc i32 %t120 to i3
  %t122 = zext i3 %t121 to i32
  %t123 = icmp ne i32 %t122, 0
  %t124 = xor i1 %t123, true
  br i1 %t124, label %L2, label %L3
L2:
  br label %L1
L3:
  %t125 = load i32, ptr %v60, align 4
  %t126 = load ptr, ptr %v56, align 8
  %t127 = load volatile i32, ptr %t126, align 1
  %t128 = trunc i32 %t127 to i3
  %t129 = zext i3 %t128 to i32
  %t130 = add nsw i32 %t125, %t129
  %t131 = load ptr, ptr %v56, align 8
  %t132 = load volatile i32, ptr %t131, align 1
  %t133 = lshr i32 %t132, 3
  %t134 = trunc i32 %t133 to i9
  %t135 = zext i9 %t134 to i32
  %t136 = mul nsw i32 %t135, 3
  %t137 = add nsw i32 %t130, %t136
  %t138 = load ptr, ptr %v56, align 8
  %t139 = getelementptr inbounds i8, ptr %t138, i64 10
  %t140 = load volatile i16, ptr %t139, align 1
  %t141 = trunc i16 %t140 to i9
  %t142 = zext i9 %t141 to i32
  %t143 = mul nsw i32 %t142, 5
  %t144 = add nsw i32 %t137, %t143
  %t145 = load ptr, ptr %v56, align 8
  %t146 = getelementptr inbounds i8, ptr %t145, i64 11
  %t147 = getelementptr inbounds i8, ptr %t146, i64 -1
  %t148 = load volatile i16, ptr %t147, align 1
  %t149 = lshr i16 %t148, 9
  %t150 = trunc i16 %t149 to i3
  %t151 = zext i3 %t150 to i32
  %t152 = mul nsw i32 %t151, 7
  %t153 = add nsw i32 %t144, %t152
  %t154 = load ptr, ptr %v56, align 8
  %t155 = getelementptr inbounds i8, ptr %t154, i64 16
  %t156 = load volatile i64, ptr %t155, align 1
  %t157 = trunc i64 %t156 to i40
  %t158 = zext i40 %t157 to i64
  %t159 = sext i32 20 to i64
  %t160 = lshr i64 %t158, %t159
  %t161 = trunc i64 %t160 to i32
  %t162 = add nsw i32 %t153, %t161
  %t163 = load ptr, ptr %v56, align 8
  %t164 = getelementptr inbounds i8, ptr %t163, i64 21
  %t165 = getelementptr inbounds i8, ptr %t164, i64 -5
  %t166 = load volatile i64, ptr %t165, align 1
  %t167 = lshr i64 %t166, 40
  %t168 = trunc i64 %t167 to i20
  %t169 = zext i20 %t168 to i32
  %t170 = add nsw i32 %t162, %t169
  %t171 = load ptr, ptr %v56, align 8
  %t172 = getelementptr inbounds i8, ptr %t171, i64 24
  %t173 = load volatile i8, ptr %t172, align 1
  %t174 = trunc i8 %t173 to i1
  %t175 = zext i1 %t174 to i32
  %t176 = add nsw i32 %t170, %t175
  %t177 = load ptr, ptr %v57, align 8
  %t178 = load volatile i32, ptr %t177, align 1
  %t179 = trunc i32 %t178 to i3
  %t180 = zext i3 %t179 to i32
  %t181 = add nsw i32 %t176, %t180
  %t182 = load ptr, ptr %v57, align 8
  %t183 = load volatile i32, ptr %t182, align 1
  %t184 = lshr i32 %t183, 3
  %t185 = trunc i32 %t184 to i7
  %t186 = sext i7 %t185 to i32
  %t187 = add nsw i32 %t181, %t186
  ret i32 %t187
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v62 = alloca [32 x i8], align 8
  %v63 = alloca [8 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v62, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 8, i1 false)
  store i32 5, ptr %v63, align 4
  %t0 = getelementptr inbounds i8, ptr %v63, i64 4
  store i32 6, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  store i32 8, ptr %v65, align 4
  store i32 9, ptr %v66, align 4
  %t1 = call i32 @"?ignored@@YAHPEAURegister@@PECHAECH_NPESObject@@HPEAU2@@Z"(ptr %v62, ptr %v65, ptr %v66, i1 zeroext true, i32 4, ptr %v63)
  %t2 = call i32 @"?ignored@@YAHPEAURegister@@PECHAECH_NPESObject@@HPEAU2@@Z"(ptr %v62, ptr %v66, ptr %v65, i1 zeroext false, i32 4, ptr %v63)
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v67, align 4
  %t5 = load i32, ptr %v67, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = call i32 @"??$folded@$$CCH$$CCH@@YAHAECH0@Z"(ptr %v65, ptr %v66)
  %t8 = add nsw i32 %t6, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t9 = load i64, ptr %m0, align 4
  %t10 = call i32 @"?overloaded@@YAHUStar@@@Z"(i64 %t9)
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t8, %t11
  %t13 = call i32 @"?fields@@YAHPEAURegister@@PECUPlain@@H@Z"(ptr %v62, ptr %v64, i32 3)
  %t14 = add nsw i32 %t12, %t13
  %t15 = load atomic volatile i32, ptr %v65 acquire, align 4
  %t16 = mul nsw i32 %t15, 5
  %t17 = add nsw i32 %t14, %t16
  %t18 = load atomic volatile i32, ptr %v66 acquire, align 4
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??DStar@@QEAAAECHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  ret ptr %t4
}

$"??DStar@@QEAAAECHXZ" = comdat any

define linkonce_odr dso_local ptr @"??AStar@@QEAAAECHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  ret ptr %t4
}

$"??AStar@@QEAAAECHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$folded@$$CCH$$CCH@@YAHAECH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v69 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  store ptr %a1, ptr %v70, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load atomic volatile i32, ptr %t0 acquire, align 4
  %t2 = load ptr, ptr %v70, align 8
  %t3 = load atomic volatile i32, ptr %t2 acquire, align 4
  %t4 = load ptr, ptr %v69, align 8
  %t5 = load atomic volatile i32, ptr %t4 acquire, align 4
  %t6 = load ptr, ptr %v70, align 8
  %t7 = load atomic volatile i32, ptr %t6 acquire, align 4
  %t8 = load ptr, ptr %v69, align 8
  %t9 = load atomic volatile i32, ptr %t8 acquire, align 4
  %t10 = load ptr, ptr %v70, align 8
  %t11 = load atomic volatile i32, ptr %t10 acquire, align 4
  %t12 = load ptr, ptr %v69, align 8
  %t13 = load atomic volatile i32, ptr %t12 acquire, align 4
  %t14 = load ptr, ptr %v70, align 8
  %t15 = load atomic volatile i32, ptr %t14 acquire, align 4
  %t16 = trunc i64 2 to i32
  ret i32 %t16
}

$"??$folded@$$CCH$$CCH@@YAHAECH0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

