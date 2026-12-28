target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?v@a@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 1, i32 1], align 4

@"?v@a1@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 1, i32 1], align 4

@"?v@b@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 1, i32 1, i32 1], align 16

@"?v@c@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 1, i32 1, i32 1], align 16

@"?v@c2@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 1, i32 1, i32 1], align 16

@"?v@kb@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 1, i32 1, i32 1], align 16

@"?v@kb1@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 1, i32 1, i32 1], align 16

@"?v@ka@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 1, i32 0, i32 1], align 16

@"?v@k2@@3PAHA" = dso_local global [5 x i32] [i32 1, i32 1, i32 1, i32 1, i32 1], align 16

@"?s1@k9@@3HA" = dso_local global i32 1, align 4

@"?s2@k9@@3HA" = dso_local global i32 1, align 4

@"?s3@k9@@3HA" = dso_local global i32 1, align 4

@"?s4@k9@@3HA" = dso_local global i32 1, align 4

@"?s5@k9@@3HA" = dso_local global i32 1, align 4

@"?s6@k9@@3HA" = dso_local global i32 1, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?v@a@@3PAHA", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, 1
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?v@a@@3PAHA", i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t8, 1
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr @"?v@a@@3PAHA", i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp eq i32 %t14, 1
  br label %L4
L4:
  %t16 = phi i1 [ false, %L2 ], [ %t15, %L3 ]
  br i1 %t16, label %L5, label %L6
L5:
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr @"?v@a1@@3PAHA", i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp eq i32 %t20, 1
  br label %L6
L6:
  %t22 = phi i1 [ false, %L4 ], [ %t21, %L5 ]
  br i1 %t22, label %L7, label %L8
L7:
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr @"?v@a1@@3PAHA", i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = icmp eq i32 %t26, 1
  br label %L8
L8:
  %t28 = phi i1 [ false, %L6 ], [ %t27, %L7 ]
  br i1 %t28, label %L9, label %L10
L9:
  %t29 = sext i32 2 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr @"?v@a1@@3PAHA", i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = icmp eq i32 %t32, 1
  br label %L10
L10:
  %t34 = phi i1 [ false, %L8 ], [ %t33, %L9 ]
  br i1 %t34, label %L11, label %L12
L11:
  %t35 = sext i32 0 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr @"?v@b@@3PAHA", i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = icmp eq i32 %t38, 1
  br label %L12
L12:
  %t40 = phi i1 [ false, %L10 ], [ %t39, %L11 ]
  br i1 %t40, label %L13, label %L14
L13:
  %t41 = sext i32 1 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr @"?v@b@@3PAHA", i64 %t42
  %t44 = load i32, ptr %t43, align 4
  %t45 = icmp eq i32 %t44, 1
  br label %L14
L14:
  %t46 = phi i1 [ false, %L12 ], [ %t45, %L13 ]
  br i1 %t46, label %L15, label %L16
L15:
  %t47 = sext i32 2 to i64
  %t48 = mul i64 %t47, 4
  %t49 = getelementptr inbounds i8, ptr @"?v@b@@3PAHA", i64 %t48
  %t50 = load i32, ptr %t49, align 4
  %t51 = icmp eq i32 %t50, 1
  br label %L16
L16:
  %t52 = phi i1 [ false, %L14 ], [ %t51, %L15 ]
  br i1 %t52, label %L17, label %L18
L17:
  %t53 = sext i32 3 to i64
  %t54 = mul i64 %t53, 4
  %t55 = getelementptr inbounds i8, ptr @"?v@b@@3PAHA", i64 %t54
  %t56 = load i32, ptr %t55, align 4
  %t57 = icmp eq i32 %t56, 1
  br label %L18
L18:
  %t58 = phi i1 [ false, %L16 ], [ %t57, %L17 ]
  br i1 %t58, label %L19, label %L20
L19:
  %t59 = sext i32 0 to i64
  %t60 = mul i64 %t59, 4
  %t61 = getelementptr inbounds i8, ptr @"?v@c@@3PAHA", i64 %t60
  %t62 = load i32, ptr %t61, align 4
  %t63 = icmp eq i32 %t62, 1
  br label %L20
L20:
  %t64 = phi i1 [ false, %L18 ], [ %t63, %L19 ]
  br i1 %t64, label %L21, label %L22
L21:
  %t65 = sext i32 1 to i64
  %t66 = mul i64 %t65, 4
  %t67 = getelementptr inbounds i8, ptr @"?v@c@@3PAHA", i64 %t66
  %t68 = load i32, ptr %t67, align 4
  %t69 = icmp eq i32 %t68, 1
  br label %L22
L22:
  %t70 = phi i1 [ false, %L20 ], [ %t69, %L21 ]
  br i1 %t70, label %L23, label %L24
L23:
  %t71 = sext i32 2 to i64
  %t72 = mul i64 %t71, 4
  %t73 = getelementptr inbounds i8, ptr @"?v@c@@3PAHA", i64 %t72
  %t74 = load i32, ptr %t73, align 4
  %t75 = icmp eq i32 %t74, 1
  br label %L24
L24:
  %t76 = phi i1 [ false, %L22 ], [ %t75, %L23 ]
  br i1 %t76, label %L25, label %L26
L25:
  %t77 = sext i32 3 to i64
  %t78 = mul i64 %t77, 4
  %t79 = getelementptr inbounds i8, ptr @"?v@c@@3PAHA", i64 %t78
  %t80 = load i32, ptr %t79, align 4
  %t81 = icmp eq i32 %t80, 1
  br label %L26
L26:
  %t82 = phi i1 [ false, %L24 ], [ %t81, %L25 ]
  br i1 %t82, label %L27, label %L28
L27:
  %t83 = sext i32 0 to i64
  %t84 = mul i64 %t83, 4
  %t85 = getelementptr inbounds i8, ptr @"?v@c2@@3PAHA", i64 %t84
  %t86 = load i32, ptr %t85, align 4
  %t87 = icmp eq i32 %t86, 1
  br label %L28
L28:
  %t88 = phi i1 [ false, %L26 ], [ %t87, %L27 ]
  br i1 %t88, label %L29, label %L30
L29:
  %t89 = sext i32 1 to i64
  %t90 = mul i64 %t89, 4
  %t91 = getelementptr inbounds i8, ptr @"?v@c2@@3PAHA", i64 %t90
  %t92 = load i32, ptr %t91, align 4
  %t93 = icmp eq i32 %t92, 1
  br label %L30
L30:
  %t94 = phi i1 [ false, %L28 ], [ %t93, %L29 ]
  br i1 %t94, label %L31, label %L32
L31:
  %t95 = sext i32 2 to i64
  %t96 = mul i64 %t95, 4
  %t97 = getelementptr inbounds i8, ptr @"?v@c2@@3PAHA", i64 %t96
  %t98 = load i32, ptr %t97, align 4
  %t99 = icmp eq i32 %t98, 1
  br label %L32
L32:
  %t100 = phi i1 [ false, %L30 ], [ %t99, %L31 ]
  br i1 %t100, label %L33, label %L34
L33:
  %t101 = sext i32 3 to i64
  %t102 = mul i64 %t101, 4
  %t103 = getelementptr inbounds i8, ptr @"?v@c2@@3PAHA", i64 %t102
  %t104 = load i32, ptr %t103, align 4
  %t105 = icmp eq i32 %t104, 1
  br label %L34
L34:
  %t106 = phi i1 [ false, %L32 ], [ %t105, %L33 ]
  br i1 %t106, label %L35, label %L36
L35:
  %t107 = sext i32 0 to i64
  %t108 = mul i64 %t107, 4
  %t109 = getelementptr inbounds i8, ptr @"?v@kb@@3PAHA", i64 %t108
  %t110 = load i32, ptr %t109, align 4
  %t111 = icmp eq i32 %t110, 1
  br label %L36
L36:
  %t112 = phi i1 [ false, %L34 ], [ %t111, %L35 ]
  br i1 %t112, label %L37, label %L38
L37:
  %t113 = sext i32 1 to i64
  %t114 = mul i64 %t113, 4
  %t115 = getelementptr inbounds i8, ptr @"?v@kb@@3PAHA", i64 %t114
  %t116 = load i32, ptr %t115, align 4
  %t117 = icmp eq i32 %t116, 1
  br label %L38
L38:
  %t118 = phi i1 [ false, %L36 ], [ %t117, %L37 ]
  br i1 %t118, label %L39, label %L40
L39:
  %t119 = sext i32 2 to i64
  %t120 = mul i64 %t119, 4
  %t121 = getelementptr inbounds i8, ptr @"?v@kb@@3PAHA", i64 %t120
  %t122 = load i32, ptr %t121, align 4
  %t123 = icmp eq i32 %t122, 1
  br label %L40
L40:
  %t124 = phi i1 [ false, %L38 ], [ %t123, %L39 ]
  br i1 %t124, label %L41, label %L42
L41:
  %t125 = sext i32 3 to i64
  %t126 = mul i64 %t125, 4
  %t127 = getelementptr inbounds i8, ptr @"?v@kb@@3PAHA", i64 %t126
  %t128 = load i32, ptr %t127, align 4
  %t129 = icmp eq i32 %t128, 1
  br label %L42
L42:
  %t130 = phi i1 [ false, %L40 ], [ %t129, %L41 ]
  br i1 %t130, label %L43, label %L44
L43:
  %t131 = sext i32 0 to i64
  %t132 = mul i64 %t131, 4
  %t133 = getelementptr inbounds i8, ptr @"?v@kb1@@3PAHA", i64 %t132
  %t134 = load i32, ptr %t133, align 4
  %t135 = icmp eq i32 %t134, 1
  br label %L44
L44:
  %t136 = phi i1 [ false, %L42 ], [ %t135, %L43 ]
  br i1 %t136, label %L45, label %L46
L45:
  %t137 = sext i32 1 to i64
  %t138 = mul i64 %t137, 4
  %t139 = getelementptr inbounds i8, ptr @"?v@kb1@@3PAHA", i64 %t138
  %t140 = load i32, ptr %t139, align 4
  %t141 = icmp eq i32 %t140, 1
  br label %L46
L46:
  %t142 = phi i1 [ false, %L44 ], [ %t141, %L45 ]
  br i1 %t142, label %L47, label %L48
L47:
  %t143 = sext i32 2 to i64
  %t144 = mul i64 %t143, 4
  %t145 = getelementptr inbounds i8, ptr @"?v@kb1@@3PAHA", i64 %t144
  %t146 = load i32, ptr %t145, align 4
  %t147 = icmp eq i32 %t146, 1
  br label %L48
L48:
  %t148 = phi i1 [ false, %L46 ], [ %t147, %L47 ]
  br i1 %t148, label %L49, label %L50
L49:
  %t149 = sext i32 3 to i64
  %t150 = mul i64 %t149, 4
  %t151 = getelementptr inbounds i8, ptr @"?v@kb1@@3PAHA", i64 %t150
  %t152 = load i32, ptr %t151, align 4
  %t153 = icmp eq i32 %t152, 1
  br label %L50
L50:
  %t154 = phi i1 [ false, %L48 ], [ %t153, %L49 ]
  br i1 %t154, label %L51, label %L52
L51:
  %t155 = sext i32 0 to i64
  %t156 = mul i64 %t155, 4
  %t157 = getelementptr inbounds i8, ptr @"?v@ka@@3PAHA", i64 %t156
  %t158 = load i32, ptr %t157, align 4
  %t159 = icmp eq i32 %t158, 1
  br label %L52
L52:
  %t160 = phi i1 [ false, %L50 ], [ %t159, %L51 ]
  br i1 %t160, label %L53, label %L54
L53:
  %t161 = sext i32 1 to i64
  %t162 = mul i64 %t161, 4
  %t163 = getelementptr inbounds i8, ptr @"?v@ka@@3PAHA", i64 %t162
  %t164 = load i32, ptr %t163, align 4
  %t165 = icmp eq i32 %t164, 1
  br label %L54
L54:
  %t166 = phi i1 [ false, %L52 ], [ %t165, %L53 ]
  br i1 %t166, label %L55, label %L56
L55:
  %t167 = sext i32 2 to i64
  %t168 = mul i64 %t167, 4
  %t169 = getelementptr inbounds i8, ptr @"?v@ka@@3PAHA", i64 %t168
  %t170 = load i32, ptr %t169, align 4
  %t171 = icmp eq i32 %t170, 0
  br label %L56
L56:
  %t172 = phi i1 [ false, %L54 ], [ %t171, %L55 ]
  br i1 %t172, label %L57, label %L58
L57:
  %t173 = sext i32 3 to i64
  %t174 = mul i64 %t173, 4
  %t175 = getelementptr inbounds i8, ptr @"?v@ka@@3PAHA", i64 %t174
  %t176 = load i32, ptr %t175, align 4
  %t177 = icmp eq i32 %t176, 1
  br label %L58
L58:
  %t178 = phi i1 [ false, %L56 ], [ %t177, %L57 ]
  br i1 %t178, label %L59, label %L60
L59:
  %t179 = sext i32 0 to i64
  %t180 = mul i64 %t179, 4
  %t181 = getelementptr inbounds i8, ptr @"?v@k2@@3PAHA", i64 %t180
  %t182 = load i32, ptr %t181, align 4
  %t183 = icmp eq i32 %t182, 1
  br label %L60
L60:
  %t184 = phi i1 [ false, %L58 ], [ %t183, %L59 ]
  br i1 %t184, label %L61, label %L62
L61:
  %t185 = sext i32 1 to i64
  %t186 = mul i64 %t185, 4
  %t187 = getelementptr inbounds i8, ptr @"?v@k2@@3PAHA", i64 %t186
  %t188 = load i32, ptr %t187, align 4
  %t189 = icmp eq i32 %t188, 1
  br label %L62
L62:
  %t190 = phi i1 [ false, %L60 ], [ %t189, %L61 ]
  br i1 %t190, label %L63, label %L64
L63:
  %t191 = sext i32 2 to i64
  %t192 = mul i64 %t191, 4
  %t193 = getelementptr inbounds i8, ptr @"?v@k2@@3PAHA", i64 %t192
  %t194 = load i32, ptr %t193, align 4
  %t195 = icmp eq i32 %t194, 1
  br label %L64
L64:
  %t196 = phi i1 [ false, %L62 ], [ %t195, %L63 ]
  br i1 %t196, label %L65, label %L66
L65:
  %t197 = sext i32 3 to i64
  %t198 = mul i64 %t197, 4
  %t199 = getelementptr inbounds i8, ptr @"?v@k2@@3PAHA", i64 %t198
  %t200 = load i32, ptr %t199, align 4
  %t201 = icmp eq i32 %t200, 1
  br label %L66
L66:
  %t202 = phi i1 [ false, %L64 ], [ %t201, %L65 ]
  br i1 %t202, label %L67, label %L68
L67:
  %t203 = sext i32 4 to i64
  %t204 = mul i64 %t203, 4
  %t205 = getelementptr inbounds i8, ptr @"?v@k2@@3PAHA", i64 %t204
  %t206 = load i32, ptr %t205, align 4
  %t207 = icmp eq i32 %t206, 1
  br label %L68
L68:
  %t208 = phi i1 [ false, %L66 ], [ %t207, %L67 ]
  br i1 %t208, label %L69, label %L70
L69:
  %t209 = load i32, ptr @"?s1@k9@@3HA", align 4
  %t210 = icmp eq i32 %t209, 1
  br label %L70
L70:
  %t211 = phi i1 [ false, %L68 ], [ %t210, %L69 ]
  br i1 %t211, label %L71, label %L72
L71:
  %t212 = load i32, ptr @"?s2@k9@@3HA", align 4
  %t213 = icmp eq i32 %t212, 1
  br label %L72
L72:
  %t214 = phi i1 [ false, %L70 ], [ %t213, %L71 ]
  br i1 %t214, label %L73, label %L74
L73:
  %t215 = load i32, ptr @"?s3@k9@@3HA", align 4
  %t216 = icmp eq i32 %t215, 1
  br label %L74
L74:
  %t217 = phi i1 [ false, %L72 ], [ %t216, %L73 ]
  br i1 %t217, label %L75, label %L76
L75:
  %t218 = load i32, ptr @"?s4@k9@@3HA", align 4
  %t219 = icmp eq i32 %t218, 1
  br label %L76
L76:
  %t220 = phi i1 [ false, %L74 ], [ %t219, %L75 ]
  br i1 %t220, label %L77, label %L78
L77:
  %t221 = load i32, ptr @"?s5@k9@@3HA", align 4
  %t222 = icmp eq i32 %t221, 1
  br label %L78
L78:
  %t223 = phi i1 [ false, %L76 ], [ %t222, %L77 ]
  br i1 %t223, label %L79, label %L80
L79:
  %t224 = load i32, ptr @"?s6@k9@@3HA", align 4
  %t225 = icmp eq i32 %t224, 1
  br label %L80
L80:
  %t226 = phi i1 [ false, %L78 ], [ %t225, %L79 ]
  br i1 %t226, label %L81, label %L82
L81:
  br label %L83
L82:
  br label %L83
L83:
  %t227 = phi i32 [ 0, %L81 ], [ 1, %L82 ]
  ret i32 %t227
}

