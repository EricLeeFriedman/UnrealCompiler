target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?mixed@@YAHXZ"() {
L0:
  %v51 = alloca [16 x i8], align 4
  %v52 = alloca [16 x i8], align 4
  %v53 = alloca [16 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v51, i64 4
  %t1 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t0)
  %t2 = trunc i32 9 to i8
  %t3 = load i8, ptr %v51, align 1
  %t4 = and i8 %t3, -16
  %t5 = and i8 %t2, 15
  %t6 = shl i8 %t5, 0
  %t7 = or i8 %t4, %t6
  store i8 %t7, ptr %v51, align 1
  %t8 = trunc i32 300 to i16
  %t9 = load i16, ptr %v51, align 1
  %t10 = and i16 %t9, -8177
  %t11 = and i16 %t8, 511
  %t12 = shl i16 %t11, 4
  %t13 = or i16 %t10, %t12
  store i16 %t13, ptr %v51, align 1
  %t14 = sub nsw i32 0, 7
  %t15 = getelementptr inbounds i8, ptr %v51, i64 8
  %t16 = trunc i32 %t14 to i8
  %t17 = load i8, ptr %t15, align 1
  %t18 = and i8 %t17, -64
  %t19 = and i8 %t16, 63
  %t20 = shl i8 %t19, 0
  %t21 = or i8 %t18, %t20
  store i8 %t21, ptr %t15, align 1
  %t22 = getelementptr inbounds i8, ptr %v51, i64 12
  %t23 = zext i1 true to i8
  %t24 = load i8, ptr %t22, align 1
  %t25 = and i8 %t24, -2
  %t26 = and i8 %t23, 1
  %t27 = shl i8 %t26, 0
  %t28 = or i8 %t25, %t27
  store i8 %t28, ptr %t22, align 1
  %t29 = load i8, ptr %v51, align 1
  %t30 = trunc i8 %t29 to i4
  %t31 = zext i4 %t30 to i32
  %t32 = trunc i32 %t31 to i8
  %t33 = load i8, ptr %v52, align 1
  %t34 = and i8 %t33, -16
  %t35 = and i8 %t32, 15
  %t36 = shl i8 %t35, 0
  %t37 = or i8 %t34, %t36
  store i8 %t37, ptr %v52, align 1
  %t38 = load i16, ptr %v51, align 1
  %t39 = lshr i16 %t38, 4
  %t40 = trunc i16 %t39 to i9
  %t41 = zext i9 %t40 to i32
  %t42 = trunc i32 %t41 to i16
  %t43 = load i16, ptr %v52, align 1
  %t44 = and i16 %t43, -8177
  %t45 = and i16 %t42, 511
  %t46 = shl i16 %t45, 4
  %t47 = or i16 %t44, %t46
  store i16 %t47, ptr %v52, align 1
  %t48 = getelementptr inbounds i8, ptr %v52, i64 4
  %t49 = getelementptr inbounds i8, ptr %v51, i64 4
  %t50 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %t48, ptr %t49)
  %t51 = getelementptr inbounds i8, ptr %v52, i64 8
  %t52 = getelementptr inbounds i8, ptr %v51, i64 8
  %t53 = load i8, ptr %t52, align 1
  %t54 = trunc i8 %t53 to i6
  %t55 = sext i6 %t54 to i32
  %t56 = trunc i32 %t55 to i8
  %t57 = load i8, ptr %t51, align 1
  %t58 = and i8 %t57, -64
  %t59 = and i8 %t56, 63
  %t60 = shl i8 %t59, 0
  %t61 = or i8 %t58, %t60
  store i8 %t61, ptr %t51, align 1
  %t62 = getelementptr inbounds i8, ptr %v52, i64 12
  %t63 = getelementptr inbounds i8, ptr %v51, i64 12
  %t64 = load i8, ptr %t63, align 1
  %t65 = trunc i8 %t64 to i1
  %t66 = zext i1 %t65 to i8
  %t67 = load i8, ptr %t62, align 1
  %t68 = and i8 %t67, -2
  %t69 = and i8 %t66, 1
  %t70 = shl i8 %t69, 0
  %t71 = or i8 %t68, %t70
  store i8 %t71, ptr %t62, align 1
  %t72 = getelementptr inbounds i8, ptr %v53, i64 4
  %t73 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t72)
  %t74 = trunc i32 1 to i8
  %t75 = load i8, ptr %v53, align 1
  %t76 = and i8 %t75, -16
  %t77 = and i8 %t74, 15
  %t78 = shl i8 %t77, 0
  %t79 = or i8 %t76, %t78
  store i8 %t79, ptr %v53, align 1
  %t80 = trunc i32 2 to i16
  %t81 = load i16, ptr %v53, align 1
  %t82 = and i16 %t81, -8177
  %t83 = and i16 %t80, 511
  %t84 = shl i16 %t83, 4
  %t85 = or i16 %t82, %t84
  store i16 %t85, ptr %v53, align 1
  %t86 = getelementptr inbounds i8, ptr %v53, i64 8
  %t87 = trunc i32 3 to i8
  %t88 = load i8, ptr %t86, align 1
  %t89 = and i8 %t88, -64
  %t90 = and i8 %t87, 63
  %t91 = shl i8 %t90, 0
  %t92 = or i8 %t89, %t91
  store i8 %t92, ptr %t86, align 1
  %t93 = getelementptr inbounds i8, ptr %v53, i64 12
  %t94 = zext i1 false to i8
  %t95 = load i8, ptr %t93, align 1
  %t96 = and i8 %t95, -2
  %t97 = and i8 %t94, 1
  %t98 = shl i8 %t97, 0
  %t99 = or i8 %t96, %t98
  store i8 %t99, ptr %t93, align 1
  %t100 = load i8, ptr %v52, align 1
  %t101 = trunc i8 %t100 to i4
  %t102 = zext i4 %t101 to i32
  %t103 = trunc i32 %t102 to i8
  %t104 = load i8, ptr %v53, align 1
  %t105 = and i8 %t104, -16
  %t106 = and i8 %t103, 15
  %t107 = shl i8 %t106, 0
  %t108 = or i8 %t105, %t107
  store i8 %t108, ptr %v53, align 1
  %t109 = load i16, ptr %v52, align 1
  %t110 = lshr i16 %t109, 4
  %t111 = trunc i16 %t110 to i9
  %t112 = zext i9 %t111 to i32
  %t113 = trunc i32 %t112 to i16
  %t114 = load i16, ptr %v53, align 1
  %t115 = and i16 %t114, -8177
  %t116 = and i16 %t113, 511
  %t117 = shl i16 %t116, 4
  %t118 = or i16 %t115, %t117
  store i16 %t118, ptr %v53, align 1
  %t119 = getelementptr inbounds i8, ptr %v53, i64 4
  %t120 = getelementptr inbounds i8, ptr %v52, i64 4
  %t121 = load i32, ptr %t120, align 4
  store i32 %t121, ptr %t119, align 4
  %t122 = getelementptr inbounds i8, ptr %v53, i64 8
  %t123 = getelementptr inbounds i8, ptr %v52, i64 8
  %t124 = load i8, ptr %t123, align 1
  %t125 = trunc i8 %t124 to i6
  %t126 = sext i6 %t125 to i32
  %t127 = trunc i32 %t126 to i8
  %t128 = load i8, ptr %t122, align 1
  %t129 = and i8 %t128, -64
  %t130 = and i8 %t127, 63
  %t131 = shl i8 %t130, 0
  %t132 = or i8 %t129, %t131
  store i8 %t132, ptr %t122, align 1
  %t133 = getelementptr inbounds i8, ptr %v53, i64 12
  %t134 = getelementptr inbounds i8, ptr %v52, i64 12
  %t135 = load i8, ptr %t134, align 1
  %t136 = trunc i8 %t135 to i1
  %t137 = zext i1 %t136 to i8
  %t138 = load i8, ptr %t133, align 1
  %t139 = and i8 %t138, -2
  %t140 = and i8 %t137, 1
  %t141 = shl i8 %t140, 0
  %t142 = or i8 %t139, %t141
  store i8 %t142, ptr %t133, align 1
  %t143 = load i8, ptr %v52, align 1
  %t144 = trunc i8 %t143 to i4
  %t145 = zext i4 %t144 to i32
  %t146 = load i16, ptr %v52, align 1
  %t147 = lshr i16 %t146, 4
  %t148 = trunc i16 %t147 to i9
  %t149 = zext i9 %t148 to i32
  %t150 = add nsw i32 %t145, %t149
  %t151 = getelementptr inbounds i8, ptr %v52, i64 4
  %t152 = load i32, ptr %t151, align 4
  %t153 = mul nsw i32 %t152, 1000
  %t154 = add nsw i32 %t150, %t153
  %t155 = getelementptr inbounds i8, ptr %v52, i64 8
  %t156 = load i8, ptr %t155, align 1
  %t157 = trunc i8 %t156 to i6
  %t158 = sext i6 %t157 to i32
  %t159 = add nsw i32 %t154, %t158
  %t160 = getelementptr inbounds i8, ptr %v52, i64 12
  %t161 = load i8, ptr %t160, align 1
  %t162 = trunc i8 %t161 to i1
  br i1 %t162, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t163 = phi i32 [ 50, %L1 ], [ 0, %L2 ]
  %t164 = add nsw i32 %t159, %t163
  %t165 = load i16, ptr %v53, align 1
  %t166 = lshr i16 %t165, 4
  %t167 = trunc i16 %t166 to i9
  %t168 = zext i9 %t167 to i32
  %t169 = add nsw i32 %t164, %t168
  %t170 = getelementptr inbounds i8, ptr %v53, i64 8
  %t171 = load i8, ptr %t170, align 1
  %t172 = trunc i8 %t171 to i6
  %t173 = sext i6 %t172 to i32
  %t174 = add nsw i32 %t169, %t173
  ret i32 %t174
}

define dso_local i32 @"?take@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?read@@YAHAEBUState@@@Z"(ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = load ptr, ptr %v56, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = lshr i8 %t5, 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = add nsw i32 %t3, %t9
  %t11 = load ptr, ptr %v56, align 8
  %t12 = load i8, ptr %t11, align 1
  %t13 = lshr i8 %t12, 2
  %t14 = trunc i8 %t13 to i3
  %t15 = zext i3 %t14 to i32
  %t16 = mul nsw i32 %t15, 4
  %t17 = add nsw i32 %t10, %t16
  %t18 = load ptr, ptr %v56, align 8
  %t19 = load i8, ptr %t18, align 1
  %t20 = lshr i8 %t19, 5
  %t21 = trunc i8 %t20 to i3
  %t22 = zext i3 %t21 to i32
  %t23 = mul nsw i32 %t22, 32
  %t24 = add nsw i32 %t17, %t23
  %t25 = load ptr, ptr %v56, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  %t27 = load i24, ptr %t26, align 1
  %t28 = trunc i24 %t27 to i20
  %t29 = zext i20 %t28 to i32
  %t30 = srem i32 %t29, 1000
  %t31 = add nsw i32 %t24, %t30
  %t32 = load ptr, ptr %v56, align 8
  %t33 = getelementptr inbounds i8, ptr %t32, i64 10
  %t34 = load i16, ptr %t33, align 1
  %t35 = lshr i16 %t34, 4
  %t36 = trunc i16 %t35 to i12
  %t37 = zext i12 %t36 to i32
  %t38 = add nsw i32 %t31, %t37
  %t39 = load ptr, ptr %v56, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 12
  %t41 = load i8, ptr %t40, align 1
  %t42 = trunc i8 %t41 to i5
  %t43 = sext i5 %t42 to i32
  %t44 = mul nsw i32 %t43, 3
  %t45 = add nsw i32 %t38, %t44
  %t46 = load ptr, ptr %v56, align 8
  %t47 = getelementptr inbounds i8, ptr %t46, i64 12
  %t48 = load i16, ptr %t47, align 1
  %t49 = lshr i16 %t48, 5
  %t50 = trunc i16 %t49 to i11
  %t51 = sext i11 %t50 to i32
  %t52 = add nsw i32 %t45, %t51
  %t53 = load ptr, ptr %v56, align 8
  %t54 = getelementptr inbounds i8, ptr %t53, i64 16
  %t55 = load i8, ptr %t54, align 1
  %t56 = trunc i8 %t55 to i1
  br i1 %t56, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t57 = phi i32 [ 7, %L1 ], [ 0, %L2 ]
  %t58 = add nsw i32 %t52, %t57
  %t59 = load ptr, ptr %v56, align 8
  %t60 = getelementptr inbounds i8, ptr %t59, i64 16
  %t61 = load i8, ptr %t60, align 1
  %t62 = lshr i8 %t61, 1
  %t63 = trunc i8 %t62 to i2
  %t64 = zext i2 %t63 to i8
  %t65 = zext i8 %t64 to i32
  %t66 = mul nsw i32 %t65, 11
  %t67 = add nsw i32 %t58, %t66
  ret i32 %t67
}

define dso_local i64 @"?read_big@@YA_JPEBUState@@@Z"(ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i40, ptr %t1, align 1
  %t3 = zext i40 %t2 to i64
  %t4 = sext i32 100000 to i64
  %t5 = urem i64 %t3, %t4
  %t6 = load ptr, ptr %v58, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 29
  %t8 = load i8, ptr %t7, align 1
  %t9 = trunc i8 %t8 to i3
  %t10 = zext i3 %t9 to i32
  %t11 = mul nsw i32 %t10, 1000000
  %t12 = sext i32 %t11 to i64
  %t13 = add nsw i64 %t5, %t12
  %t14 = load ptr, ptr %v58, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 29
  %t16 = load i24, ptr %t15, align 1
  %t17 = lshr i24 %t16, 3
  %t18 = trunc i24 %t17 to i21
  %t19 = sext i21 %t18 to i32
  %t20 = sext i32 %t19 to i64
  %t21 = add nsw i64 %t13, %t20
  ret i64 %t21
}

define dso_local void @"?write@@YAXAEAUState@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %a0, ptr %v60, align 8
  store i32 %a1, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = and i32 %t0, 1
  %t2 = load ptr, ptr %v60, align 8
  %t3 = trunc i32 %t1 to i8
  %t4 = load i8, ptr %t2, align 1
  %t5 = and i8 %t4, -2
  %t6 = and i8 %t3, 1
  %t7 = shl i8 %t6, 0
  %t8 = or i8 %t5, %t7
  store i8 %t8, ptr %t2, align 1
  %t9 = load ptr, ptr %v60, align 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  %t13 = icmp ne i32 %t12, 0
  %t14 = xor i1 %t13, true
  %t15 = load ptr, ptr %v60, align 8
  %t16 = zext i1 %t14 to i8
  %t17 = load i8, ptr %t15, align 1
  %t18 = and i8 %t17, -3
  %t19 = and i8 %t16, 1
  %t20 = shl i8 %t19, 1
  %t21 = or i8 %t18, %t20
  store i8 %t21, ptr %t15, align 1
  %t22 = load i32, ptr %v61, align 4
  %t23 = load ptr, ptr %v60, align 8
  %t24 = trunc i32 %t22 to i8
  %t25 = load i8, ptr %t23, align 1
  %t26 = and i8 %t25, -29
  %t27 = and i8 %t24, 7
  %t28 = shl i8 %t27, 2
  %t29 = or i8 %t26, %t28
  store i8 %t29, ptr %t23, align 1
  %t30 = load ptr, ptr %v60, align 8
  %t31 = trunc i32 5 to i8
  %t32 = load i8, ptr %t30, align 1
  %t33 = and i8 %t32, -225
  %t34 = and i8 %t31, 7
  %t35 = shl i8 %t34, 5
  %t36 = or i8 %t33, %t35
  store i8 %t36, ptr %t30, align 1
  %t37 = load i32, ptr %v61, align 4
  %t38 = add nsw i32 703710, %t37
  %t39 = load ptr, ptr %v60, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 8
  %t41 = trunc i32 %t38 to i24
  %t42 = load i24, ptr %t40, align 1
  %t43 = and i24 %t42, -1048576
  %t44 = and i24 %t41, 1048575
  %t45 = shl i24 %t44, 0
  %t46 = or i24 %t43, %t45
  store i24 %t46, ptr %t40, align 1
  %t47 = load ptr, ptr %v60, align 8
  %t48 = getelementptr inbounds i8, ptr %t47, i64 10
  %t49 = trunc i32 4095 to i16
  %t50 = load i16, ptr %t48, align 1
  %t51 = and i16 %t50, -65521
  %t52 = and i16 %t49, 4095
  %t53 = shl i16 %t52, 4
  %t54 = or i16 %t51, %t53
  store i16 %t54, ptr %t48, align 1
  %t55 = load i32, ptr %v61, align 4
  %t56 = sub nsw i32 0, %t55
  %t57 = load ptr, ptr %v60, align 8
  %t58 = getelementptr inbounds i8, ptr %t57, i64 12
  %t59 = trunc i32 %t56 to i8
  %t60 = load i8, ptr %t58, align 1
  %t61 = and i8 %t60, -32
  %t62 = and i8 %t59, 31
  %t63 = shl i8 %t62, 0
  %t64 = or i8 %t61, %t63
  store i8 %t64, ptr %t58, align 1
  %t65 = sub nsw i32 0, 1000
  %t66 = load ptr, ptr %v60, align 8
  %t67 = getelementptr inbounds i8, ptr %t66, i64 12
  %t68 = trunc i32 %t65 to i16
  %t69 = load i16, ptr %t67, align 1
  %t70 = and i16 %t69, -65505
  %t71 = and i16 %t68, 2047
  %t72 = shl i16 %t71, 5
  %t73 = or i16 %t70, %t72
  store i16 %t73, ptr %t67, align 1
  %t74 = load i32, ptr %v61, align 4
  %t75 = icmp sgt i32 %t74, 2
  %t76 = load ptr, ptr %v60, align 8
  %t77 = getelementptr inbounds i8, ptr %t76, i64 16
  %t78 = zext i1 %t75 to i8
  %t79 = load i8, ptr %t77, align 1
  %t80 = and i8 %t79, -2
  %t81 = and i8 %t78, 1
  %t82 = shl i8 %t81, 0
  %t83 = or i8 %t80, %t82
  store i8 %t83, ptr %t77, align 1
  %t84 = load ptr, ptr %v60, align 8
  %t85 = getelementptr inbounds i8, ptr %t84, i64 16
  %t86 = load i8, ptr %t85, align 1
  %t87 = and i8 %t86, -7
  %t88 = and i8 2, 3
  %t89 = shl i8 %t88, 1
  %t90 = or i8 %t87, %t89
  store i8 %t90, ptr %t85, align 1
  %t91 = load i32, ptr %v61, align 4
  %t92 = sext i32 %t91 to i64
  %t93 = sub i64 1099511627775, %t92
  %t94 = load ptr, ptr %v60, align 8
  %t95 = getelementptr inbounds i8, ptr %t94, i64 24
  %t96 = trunc i64 %t93 to i40
  %t97 = load i40, ptr %t95, align 1
  %t98 = and i40 %t97, -1099511627776
  %t99 = and i40 %t96, 1099511627775
  %t100 = shl i40 %t99, 0
  %t101 = or i40 %t98, %t100
  store i40 %t101, ptr %t95, align 1
  %t102 = load ptr, ptr %v60, align 8
  %t103 = getelementptr inbounds i8, ptr %t102, i64 29
  %t104 = sext i32 9 to i64
  %t105 = trunc i64 %t104 to i8
  %t106 = load i8, ptr %t103, align 1
  %t107 = and i8 %t106, -8
  %t108 = and i8 %t105, 7
  %t109 = shl i8 %t108, 0
  %t110 = or i8 %t107, %t109
  store i8 %t110, ptr %t103, align 1
  %t111 = sub nsw i32 0, 123456
  %t112 = load ptr, ptr %v60, align 8
  %t113 = getelementptr inbounds i8, ptr %t112, i64 29
  %t114 = sext i32 %t111 to i64
  %t115 = trunc i64 %t114 to i24
  %t116 = load i24, ptr %t113, align 1
  %t117 = and i24 %t116, -16777209
  %t118 = and i24 %t115, 2097151
  %t119 = shl i24 %t118, 3
  %t120 = or i24 %t117, %t119
  store i24 %t120, ptr %t113, align 1
  ret void
}

define dso_local i32 @"?change@@YAHAEAUState@@@Z"(ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = lshr i8 %t1, 2
  %t3 = trunc i8 %t2 to i3
  %t4 = zext i3 %t3 to i32
  %t5 = add nsw i32 %t4, 3
  %t6 = trunc i32 %t5 to i8
  %t7 = load i8, ptr %t0, align 1
  %t8 = and i8 %t7, -29
  %t9 = and i8 %t6, 7
  %t10 = shl i8 %t9, 2
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %t0, align 1
  %t12 = load ptr, ptr %v63, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i24, ptr %t13, align 1
  %t15 = trunc i24 %t14 to i20
  %t16 = zext i20 %t15 to i32
  %t17 = sub nsw i32 %t16, 5
  %t18 = trunc i32 %t17 to i24
  %t19 = load i24, ptr %t13, align 1
  %t20 = and i24 %t19, -1048576
  %t21 = and i24 %t18, 1048575
  %t22 = shl i24 %t21, 0
  %t23 = or i24 %t20, %t22
  store i24 %t23, ptr %t13, align 1
  %t24 = load ptr, ptr %v63, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 12
  %t26 = load i8, ptr %t25, align 1
  %t27 = trunc i8 %t26 to i5
  %t28 = sext i5 %t27 to i32
  %t29 = add nsw i32 %t28, 1
  %t30 = trunc i32 %t29 to i8
  %t31 = load i8, ptr %t25, align 1
  %t32 = and i8 %t31, -32
  %t33 = and i8 %t30, 31
  %t34 = shl i8 %t33, 0
  %t35 = or i8 %t32, %t34
  store i8 %t35, ptr %t25, align 1
  %t36 = load ptr, ptr %v63, align 8
  %t37 = getelementptr inbounds i8, ptr %t36, i64 12
  %t38 = load i16, ptr %t37, align 1
  %t39 = lshr i16 %t38, 5
  %t40 = trunc i16 %t39 to i11
  %t41 = sext i11 %t40 to i32
  %t42 = add nsw i32 %t41, 1
  %t43 = trunc i32 %t42 to i16
  %t44 = load i16, ptr %t37, align 1
  %t45 = and i16 %t44, -65505
  %t46 = and i16 %t43, 2047
  %t47 = shl i16 %t46, 5
  %t48 = or i16 %t45, %t47
  store i16 %t48, ptr %t37, align 1
  %t49 = load ptr, ptr %v63, align 8
  %t50 = getelementptr inbounds i8, ptr %t49, i64 10
  %t51 = load i16, ptr %t50, align 1
  %t52 = lshr i16 %t51, 4
  %t53 = trunc i16 %t52 to i12
  %t54 = zext i12 %t53 to i32
  %t55 = ashr i32 %t54, 2
  %t56 = trunc i32 %t55 to i16
  %t57 = load i16, ptr %t50, align 1
  %t58 = and i16 %t57, -65521
  %t59 = and i16 %t56, 4095
  %t60 = shl i16 %t59, 4
  %t61 = or i16 %t58, %t60
  store i16 %t61, ptr %t50, align 1
  %t62 = load ptr, ptr %v63, align 8
  %t63 = getelementptr inbounds i8, ptr %t62, i64 24
  %t64 = load i40, ptr %t63, align 1
  %t65 = zext i40 %t64 to i64
  %t66 = sext i32 1 to i64
  %t67 = or i64 %t65, %t66
  %t68 = trunc i64 %t67 to i40
  %t69 = load i40, ptr %t63, align 1
  %t70 = and i40 %t69, -1099511627776
  %t71 = and i40 %t68, 1099511627775
  %t72 = shl i40 %t71, 0
  %t73 = or i40 %t70, %t72
  store i40 %t73, ptr %t63, align 1
  %t74 = load ptr, ptr %v63, align 8
  %t75 = getelementptr inbounds i8, ptr %t74, i64 29
  %t76 = load i24, ptr %t75, align 1
  %t77 = lshr i24 %t76, 3
  %t78 = trunc i24 %t77 to i21
  %t79 = sext i21 %t78 to i32
  %t80 = mul nsw i32 %t79, 2
  %t81 = sext i32 %t80 to i64
  %t82 = trunc i64 %t81 to i24
  %t83 = load i24, ptr %t75, align 1
  %t84 = and i24 %t83, -16777209
  %t85 = and i24 %t82, 2097151
  %t86 = shl i24 %t85, 3
  %t87 = or i24 %t84, %t86
  store i24 %t87, ptr %t75, align 1
  %t88 = load ptr, ptr %v63, align 8
  %t89 = trunc i32 2 to i8
  %t90 = load i8, ptr %t88, align 1
  %t91 = and i8 %t90, -225
  %t92 = and i8 %t89, 7
  %t93 = shl i8 %t92, 5
  %t94 = or i8 %t91, %t93
  store i8 %t94, ptr %t88, align 1
  %t95 = load i8, ptr %t88, align 1
  %t96 = lshr i8 %t95, 5
  %t97 = trunc i8 %t96 to i3
  %t98 = zext i3 %t97 to i32
  %t99 = load ptr, ptr %v63, align 8
  %t100 = load i8, ptr %t99, align 1
  %t101 = lshr i8 %t100, 5
  %t102 = trunc i8 %t101 to i3
  %t103 = zext i3 %t102 to i32
  %t104 = add nsw i32 %t98, %t103
  ret i32 %t104
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v66 = alloca [32 x i8], align 8
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v69 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v66, i8 0, i64 32, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 1000, ptr %t0, align 4
  call void @"?write@@YAXAEAUState@@H@Z"(ptr %v66, i32 3)
  %t1 = call i32 @"?read@@YAHAEBUState@@@Z"(ptr %v66)
  %t2 = call i64 @"?read_big@@YA_JPEBUState@@@Z"(ptr %v66)
  %t3 = sext i32 100000 to i64
  %t4 = srem i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  store i32 %t6, ptr %v67, align 4
  %t7 = call i32 @"?change@@YAHAEAUState@@@Z"(ptr %v66)
  store i32 %t7, ptr %v68, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v69, ptr align 8 %v66, i64 32, i1 false)
  call void @"?set_mode@State@@QEAAXH@Z"(ptr %v69, i32 6)
  %t8 = load i32, ptr %v67, align 4
  %t9 = load i32, ptr %v68, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"?read@@YAHAEBUState@@@Z"(ptr %v66)
  %t12 = srem i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i64 @"?read_big@@YA_JPEBUState@@@Z"(ptr %v66)
  %t15 = sext i32 9973 to i64
  %t16 = srem i64 %t14, %t15
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t13, %t17
  %t19 = getelementptr inbounds i8, ptr %v66, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"?get_mode@State@@QEBAHXZ"(ptr %v69)
  %t23 = add nsw i32 %t21, %t22
  %t24 = call zeroext i1 @"?is_loading@State@@QEBA_NXZ"(ptr %v69)
  br i1 %t24, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t25 = phi i32 [ 3, %L1 ], [ 0, %L2 ]
  %t26 = add nsw i32 %t23, %t25
  %t27 = call zeroext i1 @"?is_saving@State@@QEBA_NXZ"(ptr %v69)
  br i1 %t27, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t28 = phi i32 [ 5, %L4 ], [ 0, %L5 ]
  %t29 = add nsw i32 %t26, %t28
  %t30 = getelementptr inbounds i8, ptr %v66, i64 12
  %t31 = load i8, ptr %t30, align 1
  %t32 = trunc i8 %t31 to i5
  %t33 = sext i5 %t32 to i32
  store i32 %t33, ptr %m0, align 4
  %t34 = call i32 @"?take@@YAHAEBH@Z"(ptr %m0)
  %t35 = add nsw i32 %t29, %t34
  %t36 = getelementptr inbounds i8, ptr %v66, i64 8
  %t37 = load i24, ptr %t36, align 1
  %t38 = trunc i24 %t37 to i20
  %t39 = zext i20 %t38 to i32
  store i32 %t39, ptr %m1, align 4
  %t40 = call i32 @"?take@@YAHAEBH@Z"(ptr %m1)
  %t41 = add nsw i32 %t35, %t40
  %t42 = call i32 @"?mixed@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"?set_mode@State@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i32 %t0 to i8
  %t3 = load i8, ptr %t1, align 1
  %t4 = and i8 %t3, -29
  %t5 = and i8 %t2, 7
  %t6 = shl i8 %t5, 2
  %t7 = or i8 %t4, %t6
  store i8 %t7, ptr %t1, align 1
  ret void
}

$"?set_mode@State@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get_mode@State@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = lshr i8 %t1, 2
  %t3 = trunc i8 %t2 to i3
  %t4 = zext i3 %t3 to i32
  ret i32 %t4
}

$"?get_mode@State@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?is_loading@State@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  ret i1 %t4
}

$"?is_loading@State@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?is_saving@State@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = lshr i8 %t1, 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  ret i1 %t5
}

$"?is_saving@State@@QEBA_NXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

