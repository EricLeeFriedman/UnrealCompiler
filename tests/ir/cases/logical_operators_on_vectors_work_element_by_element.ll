target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v14 = alloca <4 x i32>, align 16
  %v15 = alloca <4 x i32>, align 16
  %v16 = alloca <4 x i32>, align 16
  %v17 = alloca <4 x float>, align 16
  %v18 = alloca <4 x i32>, align 16
  store <4 x i32> zeroinitializer, ptr %v14, align 1
  store i32 1, ptr %v14, align 4
  %t0 = getelementptr inbounds i8, ptr %v14, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = sub nsw i32 0, 1
  %t2 = getelementptr inbounds i8, ptr %v14, i64 8
  store i32 %t1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v14, i64 12
  store i32 2, ptr %t3, align 4
  %t4 = load <4 x i32>, ptr %v14, align 1
  %t5 = icmp ne <4 x i32> %t4, zeroinitializer
  %t6 = insertelement <4 x i32> poison, i32 1, i64 0
  %t7 = shufflevector <4 x i32> %t6, <4 x i32> poison, <4 x i32> zeroinitializer
  %t8 = icmp ne <4 x i32> %t7, zeroinitializer
  %t9 = and <4 x i1> %t5, %t8
  %t10 = sext <4 x i1> %t9 to <4 x i32>
  store <4 x i32> %t10, ptr %v15, align 1
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v15, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = sub nsw i32 0, 1
  %t16 = icmp ne i32 %t14, %t15
  br i1 %t16, label %L2, label %L1
L1:
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %v15, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp ne i32 %t20, 0
  br label %L2
L2:
  %t22 = phi i1 [ true, %L0 ], [ %t21, %L1 ]
  br i1 %t22, label %L4, label %L3
L3:
  %t23 = sext i32 2 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v15, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = sub nsw i32 0, 1
  %t28 = icmp ne i32 %t26, %t27
  br label %L4
L4:
  %t29 = phi i1 [ true, %L2 ], [ %t28, %L3 ]
  br i1 %t29, label %L6, label %L5
L5:
  %t30 = sext i32 3 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %v15, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = sub nsw i32 0, 1
  %t35 = icmp ne i32 %t33, %t34
  br label %L6
L6:
  %t36 = phi i1 [ true, %L4 ], [ %t35, %L5 ]
  br i1 %t36, label %L7, label %L8
L7:
  ret i32 0
L8:
  %t37 = load <4 x i32>, ptr %v14, align 1
  %t38 = icmp ne <4 x i32> %t37, zeroinitializer
  %t39 = insertelement <4 x i32> poison, i32 0, i64 0
  %t40 = shufflevector <4 x i32> %t39, <4 x i32> poison, <4 x i32> zeroinitializer
  %t41 = icmp ne <4 x i32> %t40, zeroinitializer
  %t42 = and <4 x i1> %t38, %t41
  %t43 = sext <4 x i1> %t42 to <4 x i32>
  store <4 x i32> %t43, ptr %v15, align 1
  %t44 = sext i32 0 to i64
  %t45 = mul i64 %t44, 4
  %t46 = getelementptr inbounds i8, ptr %v15, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = icmp ne i32 %t47, 0
  br i1 %t48, label %L10, label %L9
L9:
  %t49 = sext i32 1 to i64
  %t50 = mul i64 %t49, 4
  %t51 = getelementptr inbounds i8, ptr %v15, i64 %t50
  %t52 = load i32, ptr %t51, align 4
  %t53 = icmp ne i32 %t52, 0
  br label %L10
L10:
  %t54 = phi i1 [ true, %L8 ], [ %t53, %L9 ]
  br i1 %t54, label %L12, label %L11
L11:
  %t55 = sext i32 2 to i64
  %t56 = mul i64 %t55, 4
  %t57 = getelementptr inbounds i8, ptr %v15, i64 %t56
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp ne i32 %t58, 0
  br label %L12
L12:
  %t60 = phi i1 [ true, %L10 ], [ %t59, %L11 ]
  br i1 %t60, label %L14, label %L13
L13:
  %t61 = sext i32 3 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr %v15, i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = icmp ne i32 %t64, 0
  br label %L14
L14:
  %t66 = phi i1 [ true, %L12 ], [ %t65, %L13 ]
  br i1 %t66, label %L15, label %L16
L15:
  ret i32 0
L16:
  %t67 = load <4 x i32>, ptr %v14, align 1
  %t68 = icmp ne <4 x i32> %t67, zeroinitializer
  %t69 = insertelement <4 x i32> poison, i32 0, i64 0
  %t70 = shufflevector <4 x i32> %t69, <4 x i32> poison, <4 x i32> zeroinitializer
  %t71 = icmp ne <4 x i32> %t70, zeroinitializer
  %t72 = or <4 x i1> %t68, %t71
  %t73 = sext <4 x i1> %t72 to <4 x i32>
  store <4 x i32> %t73, ptr %v15, align 1
  %t74 = sext i32 0 to i64
  %t75 = mul i64 %t74, 4
  %t76 = getelementptr inbounds i8, ptr %v15, i64 %t75
  %t77 = load i32, ptr %t76, align 4
  %t78 = sub nsw i32 0, 1
  %t79 = icmp ne i32 %t77, %t78
  br i1 %t79, label %L18, label %L17
L17:
  %t80 = sext i32 1 to i64
  %t81 = mul i64 %t80, 4
  %t82 = getelementptr inbounds i8, ptr %v15, i64 %t81
  %t83 = load i32, ptr %t82, align 4
  %t84 = icmp ne i32 %t83, 0
  br label %L18
L18:
  %t85 = phi i1 [ true, %L16 ], [ %t84, %L17 ]
  br i1 %t85, label %L20, label %L19
L19:
  %t86 = sext i32 2 to i64
  %t87 = mul i64 %t86, 4
  %t88 = getelementptr inbounds i8, ptr %v15, i64 %t87
  %t89 = load i32, ptr %t88, align 4
  %t90 = sub nsw i32 0, 1
  %t91 = icmp ne i32 %t89, %t90
  br label %L20
L20:
  %t92 = phi i1 [ true, %L18 ], [ %t91, %L19 ]
  br i1 %t92, label %L22, label %L21
L21:
  %t93 = sext i32 3 to i64
  %t94 = mul i64 %t93, 4
  %t95 = getelementptr inbounds i8, ptr %v15, i64 %t94
  %t96 = load i32, ptr %t95, align 4
  %t97 = sub nsw i32 0, 1
  %t98 = icmp ne i32 %t96, %t97
  br label %L22
L22:
  %t99 = phi i1 [ true, %L20 ], [ %t98, %L21 ]
  br i1 %t99, label %L23, label %L24
L23:
  ret i32 0
L24:
  store <4 x i32> zeroinitializer, ptr %v16, align 1
  store i32 0, ptr %v16, align 4
  %t100 = getelementptr inbounds i8, ptr %v16, i64 4
  store i32 0, ptr %t100, align 4
  %t101 = getelementptr inbounds i8, ptr %v16, i64 8
  store i32 3, ptr %t101, align 4
  %t102 = getelementptr inbounds i8, ptr %v16, i64 12
  store i32 0, ptr %t102, align 4
  %t103 = load <4 x i32>, ptr %v14, align 1
  %t104 = load <4 x i32>, ptr %v16, align 1
  %t105 = icmp ne <4 x i32> %t103, zeroinitializer
  %t106 = icmp ne <4 x i32> %t104, zeroinitializer
  %t107 = and <4 x i1> %t105, %t106
  %t108 = sext <4 x i1> %t107 to <4 x i32>
  store <4 x i32> %t108, ptr %v15, align 1
  %t109 = sext i32 0 to i64
  %t110 = mul i64 %t109, 4
  %t111 = getelementptr inbounds i8, ptr %v15, i64 %t110
  %t112 = load i32, ptr %t111, align 4
  %t113 = icmp ne i32 %t112, 0
  br i1 %t113, label %L26, label %L25
L25:
  %t114 = sext i32 2 to i64
  %t115 = mul i64 %t114, 4
  %t116 = getelementptr inbounds i8, ptr %v15, i64 %t115
  %t117 = load i32, ptr %t116, align 4
  %t118 = sub nsw i32 0, 1
  %t119 = icmp ne i32 %t117, %t118
  br label %L26
L26:
  %t120 = phi i1 [ true, %L24 ], [ %t119, %L25 ]
  br i1 %t120, label %L28, label %L27
L27:
  %t121 = sext i32 3 to i64
  %t122 = mul i64 %t121, 4
  %t123 = getelementptr inbounds i8, ptr %v15, i64 %t122
  %t124 = load i32, ptr %t123, align 4
  %t125 = icmp ne i32 %t124, 0
  br label %L28
L28:
  %t126 = phi i1 [ true, %L26 ], [ %t125, %L27 ]
  br i1 %t126, label %L29, label %L30
L29:
  ret i32 0
L30:
  %t127 = load <4 x i32>, ptr %v14, align 1
  %t128 = load <4 x i32>, ptr %v16, align 1
  %t129 = icmp ne <4 x i32> %t127, zeroinitializer
  %t130 = icmp ne <4 x i32> %t128, zeroinitializer
  %t131 = or <4 x i1> %t129, %t130
  %t132 = sext <4 x i1> %t131 to <4 x i32>
  store <4 x i32> %t132, ptr %v15, align 1
  %t133 = sext i32 1 to i64
  %t134 = mul i64 %t133, 4
  %t135 = getelementptr inbounds i8, ptr %v15, i64 %t134
  %t136 = load i32, ptr %t135, align 4
  %t137 = icmp ne i32 %t136, 0
  br i1 %t137, label %L32, label %L31
L31:
  %t138 = sext i32 2 to i64
  %t139 = mul i64 %t138, 4
  %t140 = getelementptr inbounds i8, ptr %v15, i64 %t139
  %t141 = load i32, ptr %t140, align 4
  %t142 = sub nsw i32 0, 1
  %t143 = icmp ne i32 %t141, %t142
  br label %L32
L32:
  %t144 = phi i1 [ true, %L30 ], [ %t143, %L31 ]
  br i1 %t144, label %L33, label %L34
L33:
  ret i32 0
L34:
  store <4 x float> zeroinitializer, ptr %v17, align 1
  store float 0x0000000000000000, ptr %v17, align 4
  %t145 = getelementptr inbounds i8, ptr %v17, i64 4
  store float 0x3FF8000000000000, ptr %t145, align 4
  %t146 = getelementptr inbounds i8, ptr %v17, i64 8
  store float 0x0000000000000000, ptr %t146, align 4
  %t147 = getelementptr inbounds i8, ptr %v17, i64 12
  store float 0x4000000000000000, ptr %t147, align 4
  %t148 = load <4 x float>, ptr %v17, align 1
  %t149 = load <4 x float>, ptr %v17, align 1
  %t150 = fcmp une <4 x float> %t148, zeroinitializer
  %t151 = fcmp une <4 x float> %t149, zeroinitializer
  %t152 = and <4 x i1> %t150, %t151
  %t153 = sext <4 x i1> %t152 to <4 x i32>
  store <4 x i32> %t153, ptr %v18, align 1
  %t154 = sext i32 0 to i64
  %t155 = mul i64 %t154, 4
  %t156 = getelementptr inbounds i8, ptr %v18, i64 %t155
  %t157 = load i32, ptr %t156, align 4
  %t158 = icmp ne i32 %t157, 0
  br i1 %t158, label %L36, label %L35
L35:
  %t159 = sext i32 1 to i64
  %t160 = mul i64 %t159, 4
  %t161 = getelementptr inbounds i8, ptr %v18, i64 %t160
  %t162 = load i32, ptr %t161, align 4
  %t163 = sub nsw i32 0, 1
  %t164 = icmp ne i32 %t162, %t163
  br label %L36
L36:
  %t165 = phi i1 [ true, %L34 ], [ %t164, %L35 ]
  br i1 %t165, label %L38, label %L37
L37:
  %t166 = sext i32 2 to i64
  %t167 = mul i64 %t166, 4
  %t168 = getelementptr inbounds i8, ptr %v18, i64 %t167
  %t169 = load i32, ptr %t168, align 4
  %t170 = icmp ne i32 %t169, 0
  br label %L38
L38:
  %t171 = phi i1 [ true, %L36 ], [ %t170, %L37 ]
  br i1 %t171, label %L40, label %L39
L39:
  %t172 = sext i32 3 to i64
  %t173 = mul i64 %t172, 4
  %t174 = getelementptr inbounds i8, ptr %v18, i64 %t173
  %t175 = load i32, ptr %t174, align 4
  %t176 = sub nsw i32 0, 1
  %t177 = icmp ne i32 %t175, %t176
  br label %L40
L40:
  %t178 = phi i1 [ true, %L38 ], [ %t177, %L39 ]
  br i1 %t178, label %L41, label %L42
L41:
  ret i32 0
L42:
  ret i32 7
}

