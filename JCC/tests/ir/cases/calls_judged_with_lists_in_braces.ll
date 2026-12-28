target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v279 = alloca i32, align 4
  %v280 = alloca i32, align 4
  store i32 0, ptr %v279, align 4
  %t0 = call i32 @"??$kS0_0@H@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v279, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v279, align 4
  br label %L2
L2:
  %t4 = call i32 @"??$kS0_0@UOne@@@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 1
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v279, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v279, align 4
  br label %L4
L4:
  %t8 = call i32 @"??$kS0_0@PEBD@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 1
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v279, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v279, align 4
  br label %L6
L6:
  %t12 = call i32 @"??$kS0_1@H@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 0
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr %v279, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v279, align 4
  br label %L8
L8:
  %t16 = call i32 @"??$kS0_1@UOne@@@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 0
  br i1 %t17, label %L9, label %L10
L9:
  %t18 = load i32, ptr %v279, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v279, align 4
  br label %L10
L10:
  %t20 = call i32 @"??$kS0_1@PEBD@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 0
  br i1 %t21, label %L11, label %L12
L11:
  %t22 = load i32, ptr %v279, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v279, align 4
  br label %L12
L12:
  %t24 = call i32 @"??$kS0_2@H@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 1
  br i1 %t25, label %L13, label %L14
L13:
  %t26 = load i32, ptr %v279, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v279, align 4
  br label %L14
L14:
  %t28 = call i32 @"??$kS0_2@UOne@@@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 1
  br i1 %t29, label %L15, label %L16
L15:
  %t30 = load i32, ptr %v279, align 4
  %t31 = add nsw i32 %t30, 1
  store i32 %t31, ptr %v279, align 4
  br label %L16
L16:
  %t32 = call i32 @"??$kS0_2@PEBD@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 1
  br i1 %t33, label %L17, label %L18
L17:
  %t34 = load i32, ptr %v279, align 4
  %t35 = add nsw i32 %t34, 1
  store i32 %t35, ptr %v279, align 4
  br label %L18
L18:
  %t36 = call i32 @"??$kS1_0@W4Color@@@@YAHXZ"()
  %t37 = icmp ne i32 %t36, 1
  br i1 %t37, label %L19, label %L20
L19:
  %t38 = load i32, ptr %v279, align 4
  %t39 = add nsw i32 %t38, 1
  store i32 %t39, ptr %v279, align 4
  br label %L20
L20:
  %t40 = call i32 @"??$kS1_0@AEBH@@YAHXZ"()
  %t41 = icmp ne i32 %t40, 2
  br i1 %t41, label %L21, label %L22
L21:
  %t42 = load i32, ptr %v279, align 4
  %t43 = add nsw i32 %t42, 1
  store i32 %t43, ptr %v279, align 4
  br label %L22
L22:
  %t44 = call i32 @"??$kS1_0@D@@YAHXZ"()
  %t45 = icmp ne i32 %t44, 2
  br i1 %t45, label %L23, label %L24
L23:
  %t46 = load i32, ptr %v279, align 4
  %t47 = add nsw i32 %t46, 1
  store i32 %t47, ptr %v279, align 4
  br label %L24
L24:
  %t48 = call i32 @"??$kS1_0@I@@YAHXZ"()
  %t49 = icmp ne i32 %t48, 0
  br i1 %t49, label %L25, label %L26
L25:
  %t50 = load i32, ptr %v279, align 4
  %t51 = add nsw i32 %t50, 1
  store i32 %t51, ptr %v279, align 4
  br label %L26
L26:
  %t52 = call i32 @"??$kS1_0@UOne@@@@YAHXZ"()
  %t53 = icmp ne i32 %t52, 0
  br i1 %t53, label %L27, label %L28
L27:
  %t54 = load i32, ptr %v279, align 4
  %t55 = add nsw i32 %t54, 1
  store i32 %t55, ptr %v279, align 4
  br label %L28
L28:
  %t56 = call i32 @"??$kS1_1@W4Color@@@@YAHXZ"()
  %t57 = icmp ne i32 %t56, 2
  br i1 %t57, label %L29, label %L30
L29:
  %t58 = load i32, ptr %v279, align 4
  %t59 = add nsw i32 %t58, 1
  store i32 %t59, ptr %v279, align 4
  br label %L30
L30:
  %t60 = call i32 @"??$kS1_1@AEBH@@YAHXZ"()
  %t61 = icmp ne i32 %t60, 2
  br i1 %t61, label %L31, label %L32
L31:
  %t62 = load i32, ptr %v279, align 4
  %t63 = add nsw i32 %t62, 1
  store i32 %t63, ptr %v279, align 4
  br label %L32
L32:
  %t64 = call i32 @"??$kS1_1@D@@YAHXZ"()
  %t65 = icmp ne i32 %t64, 2
  br i1 %t65, label %L33, label %L34
L33:
  %t66 = load i32, ptr %v279, align 4
  %t67 = add nsw i32 %t66, 1
  store i32 %t67, ptr %v279, align 4
  br label %L34
L34:
  %t68 = call i32 @"??$kS1_1@I@@YAHXZ"()
  %t69 = icmp ne i32 %t68, 0
  br i1 %t69, label %L35, label %L36
L35:
  %t70 = load i32, ptr %v279, align 4
  %t71 = add nsw i32 %t70, 1
  store i32 %t71, ptr %v279, align 4
  br label %L36
L36:
  %t72 = call i32 @"??$kS1_1@UOne@@@@YAHXZ"()
  %t73 = icmp ne i32 %t72, 0
  br i1 %t73, label %L37, label %L38
L37:
  %t74 = load i32, ptr %v279, align 4
  %t75 = add nsw i32 %t74, 1
  store i32 %t75, ptr %v279, align 4
  br label %L38
L38:
  %t76 = call i32 @"??$kS2_0@W4Color@@@@YAHXZ"()
  %t77 = icmp ne i32 %t76, 2
  br i1 %t77, label %L39, label %L40
L39:
  %t78 = load i32, ptr %v279, align 4
  %t79 = add nsw i32 %t78, 1
  store i32 %t79, ptr %v279, align 4
  br label %L40
L40:
  %t80 = call i32 @"??$kS2_0@H@@YAHXZ"()
  %t81 = icmp ne i32 %t80, 2
  br i1 %t81, label %L41, label %L42
L41:
  %t82 = load i32, ptr %v279, align 4
  %t83 = add nsw i32 %t82, 1
  store i32 %t83, ptr %v279, align 4
  br label %L42
L42:
  %t84 = call i32 @"??$kS2_0@D@@YAHXZ"()
  %t85 = icmp ne i32 %t84, 2
  br i1 %t85, label %L43, label %L44
L43:
  %t86 = load i32, ptr %v279, align 4
  %t87 = add nsw i32 %t86, 1
  store i32 %t87, ptr %v279, align 4
  br label %L44
L44:
  %t88 = call i32 @"??$kS2_0@N@@YAHXZ"()
  %t89 = icmp ne i32 %t88, 0
  br i1 %t89, label %L45, label %L46
L45:
  %t90 = load i32, ptr %v279, align 4
  %t91 = add nsw i32 %t90, 1
  store i32 %t91, ptr %v279, align 4
  br label %L46
L46:
  %t92 = call i32 @"??$kS2_1@W4Color@@@@YAHXZ"()
  %t93 = icmp ne i32 %t92, 1
  br i1 %t93, label %L47, label %L48
L47:
  %t94 = load i32, ptr %v279, align 4
  %t95 = add nsw i32 %t94, 1
  store i32 %t95, ptr %v279, align 4
  br label %L48
L48:
  %t96 = call i32 @"??$kS2_1@H@@YAHXZ"()
  %t97 = icmp ne i32 %t96, 1
  br i1 %t97, label %L49, label %L50
L49:
  %t98 = load i32, ptr %v279, align 4
  %t99 = add nsw i32 %t98, 1
  store i32 %t99, ptr %v279, align 4
  br label %L50
L50:
  %t100 = call i32 @"??$kS2_1@D@@YAHXZ"()
  %t101 = icmp ne i32 %t100, 1
  br i1 %t101, label %L51, label %L52
L51:
  %t102 = load i32, ptr %v279, align 4
  %t103 = add nsw i32 %t102, 1
  store i32 %t103, ptr %v279, align 4
  br label %L52
L52:
  %t104 = call i32 @"??$kS2_1@N@@YAHXZ"()
  %t105 = icmp ne i32 %t104, 0
  br i1 %t105, label %L53, label %L54
L53:
  %t106 = load i32, ptr %v279, align 4
  %t107 = add nsw i32 %t106, 1
  store i32 %t107, ptr %v279, align 4
  br label %L54
L54:
  %t108 = call i32 @"??$kS2_2@W4Color@@@@YAHXZ"()
  %t109 = icmp ne i32 %t108, 2
  br i1 %t109, label %L55, label %L56
L55:
  %t110 = load i32, ptr %v279, align 4
  %t111 = add nsw i32 %t110, 1
  store i32 %t111, ptr %v279, align 4
  br label %L56
L56:
  %t112 = call i32 @"??$kS2_2@H@@YAHXZ"()
  %t113 = icmp ne i32 %t112, 2
  br i1 %t113, label %L57, label %L58
L57:
  %t114 = load i32, ptr %v279, align 4
  %t115 = add nsw i32 %t114, 1
  store i32 %t115, ptr %v279, align 4
  br label %L58
L58:
  %t116 = call i32 @"??$kS2_2@D@@YAHXZ"()
  %t117 = icmp ne i32 %t116, 2
  br i1 %t117, label %L59, label %L60
L59:
  %t118 = load i32, ptr %v279, align 4
  %t119 = add nsw i32 %t118, 1
  store i32 %t119, ptr %v279, align 4
  br label %L60
L60:
  %t120 = call i32 @"??$kS2_2@N@@YAHXZ"()
  %t121 = icmp ne i32 %t120, 0
  br i1 %t121, label %L61, label %L62
L61:
  %t122 = load i32, ptr %v279, align 4
  %t123 = add nsw i32 %t122, 1
  store i32 %t123, ptr %v279, align 4
  br label %L62
L62:
  %t124 = call i32 @"??$kS2_3@W4Color@@@@YAHXZ"()
  %t125 = icmp ne i32 %t124, 2
  br i1 %t125, label %L63, label %L64
L63:
  %t126 = load i32, ptr %v279, align 4
  %t127 = add nsw i32 %t126, 1
  store i32 %t127, ptr %v279, align 4
  br label %L64
L64:
  %t128 = call i32 @"??$kS2_3@H@@YAHXZ"()
  %t129 = icmp ne i32 %t128, 2
  br i1 %t129, label %L65, label %L66
L65:
  %t130 = load i32, ptr %v279, align 4
  %t131 = add nsw i32 %t130, 1
  store i32 %t131, ptr %v279, align 4
  br label %L66
L66:
  %t132 = call i32 @"??$kS2_3@D@@YAHXZ"()
  %t133 = icmp ne i32 %t132, 2
  br i1 %t133, label %L67, label %L68
L67:
  %t134 = load i32, ptr %v279, align 4
  %t135 = add nsw i32 %t134, 1
  store i32 %t135, ptr %v279, align 4
  br label %L68
L68:
  %t136 = call i32 @"??$kS2_3@N@@YAHXZ"()
  %t137 = icmp ne i32 %t136, 0
  br i1 %t137, label %L69, label %L70
L69:
  %t138 = load i32, ptr %v279, align 4
  %t139 = add nsw i32 %t138, 1
  store i32 %t139, ptr %v279, align 4
  br label %L70
L70:
  %t140 = call i32 @"??$kS3_0@PEBD@@YAHXZ"()
  %t141 = icmp ne i32 %t140, 2
  br i1 %t141, label %L71, label %L72
L71:
  %t142 = load i32, ptr %v279, align 4
  %t143 = add nsw i32 %t142, 1
  store i32 %t143, ptr %v279, align 4
  br label %L72
L72:
  %t144 = call i32 @"??$kS3_0@H@@YAHXZ"()
  %t145 = icmp ne i32 %t144, 2
  br i1 %t145, label %L73, label %L74
L73:
  %t146 = load i32, ptr %v279, align 4
  %t147 = add nsw i32 %t146, 1
  store i32 %t147, ptr %v279, align 4
  br label %L74
L74:
  %t148 = call i32 @"??$kS3_0@N@@YAHXZ"()
  %t149 = icmp ne i32 %t148, 2
  br i1 %t149, label %L75, label %L76
L75:
  %t150 = load i32, ptr %v279, align 4
  %t151 = add nsw i32 %t150, 1
  store i32 %t151, ptr %v279, align 4
  br label %L76
L76:
  %t152 = call i32 @"??$kS3_1@PEBD@@YAHXZ"()
  %t153 = icmp ne i32 %t152, 2
  br i1 %t153, label %L77, label %L78
L77:
  %t154 = load i32, ptr %v279, align 4
  %t155 = add nsw i32 %t154, 1
  store i32 %t155, ptr %v279, align 4
  br label %L78
L78:
  %t156 = call i32 @"??$kS3_1@H@@YAHXZ"()
  %t157 = icmp ne i32 %t156, 2
  br i1 %t157, label %L79, label %L80
L79:
  %t158 = load i32, ptr %v279, align 4
  %t159 = add nsw i32 %t158, 1
  store i32 %t159, ptr %v279, align 4
  br label %L80
L80:
  %t160 = call i32 @"??$kS3_1@N@@YAHXZ"()
  %t161 = icmp ne i32 %t160, 2
  br i1 %t161, label %L81, label %L82
L81:
  %t162 = load i32, ptr %v279, align 4
  %t163 = add nsw i32 %t162, 1
  store i32 %t163, ptr %v279, align 4
  br label %L82
L82:
  %t164 = call i32 @"??$kS4_0@H@@YAHXZ"()
  %t165 = icmp ne i32 %t164, 0
  br i1 %t165, label %L83, label %L84
L83:
  %t166 = load i32, ptr %v279, align 4
  %t167 = add nsw i32 %t166, 1
  store i32 %t167, ptr %v279, align 4
  br label %L84
L84:
  %t168 = call i32 @"??$kS4_0@N@@YAHXZ"()
  %t169 = icmp ne i32 %t168, 0
  br i1 %t169, label %L85, label %L86
L85:
  %t170 = load i32, ptr %v279, align 4
  %t171 = add nsw i32 %t170, 1
  store i32 %t171, ptr %v279, align 4
  br label %L86
L86:
  %t172 = call i32 @"??$kS4_0@_N@@YAHXZ"()
  %t173 = icmp ne i32 %t172, 2
  br i1 %t173, label %L87, label %L88
L87:
  %t174 = load i32, ptr %v279, align 4
  %t175 = add nsw i32 %t174, 1
  store i32 %t175, ptr %v279, align 4
  br label %L88
L88:
  %t176 = call i32 @"??$kS4_0@PEBD@@YAHXZ"()
  %t177 = icmp ne i32 %t176, 0
  br i1 %t177, label %L89, label %L90
L89:
  %t178 = load i32, ptr %v279, align 4
  %t179 = add nsw i32 %t178, 1
  store i32 %t179, ptr %v279, align 4
  br label %L90
L90:
  %t180 = call i32 @"??$kS4_1@H@@YAHXZ"()
  %t181 = icmp ne i32 %t180, 0
  br i1 %t181, label %L91, label %L92
L91:
  %t182 = load i32, ptr %v279, align 4
  %t183 = add nsw i32 %t182, 1
  store i32 %t183, ptr %v279, align 4
  br label %L92
L92:
  %t184 = call i32 @"??$kS4_1@N@@YAHXZ"()
  %t185 = icmp ne i32 %t184, 0
  br i1 %t185, label %L93, label %L94
L93:
  %t186 = load i32, ptr %v279, align 4
  %t187 = add nsw i32 %t186, 1
  store i32 %t187, ptr %v279, align 4
  br label %L94
L94:
  %t188 = call i32 @"??$kS4_1@_N@@YAHXZ"()
  %t189 = icmp ne i32 %t188, 0
  br i1 %t189, label %L95, label %L96
L95:
  %t190 = load i32, ptr %v279, align 4
  %t191 = add nsw i32 %t190, 1
  store i32 %t191, ptr %v279, align 4
  br label %L96
L96:
  %t192 = call i32 @"??$kS4_1@PEBD@@YAHXZ"()
  %t193 = icmp ne i32 %t192, 0
  br i1 %t193, label %L97, label %L98
L97:
  %t194 = load i32, ptr %v279, align 4
  %t195 = add nsw i32 %t194, 1
  store i32 %t195, ptr %v279, align 4
  br label %L98
L98:
  %t196 = call i32 @"??$kS4_2@H@@YAHXZ"()
  %t197 = icmp ne i32 %t196, 0
  br i1 %t197, label %L99, label %L100
L99:
  %t198 = load i32, ptr %v279, align 4
  %t199 = add nsw i32 %t198, 1
  store i32 %t199, ptr %v279, align 4
  br label %L100
L100:
  %t200 = call i32 @"??$kS4_2@N@@YAHXZ"()
  %t201 = icmp ne i32 %t200, 0
  br i1 %t201, label %L101, label %L102
L101:
  %t202 = load i32, ptr %v279, align 4
  %t203 = add nsw i32 %t202, 1
  store i32 %t203, ptr %v279, align 4
  br label %L102
L102:
  %t204 = call i32 @"??$kS4_2@_N@@YAHXZ"()
  %t205 = icmp ne i32 %t204, 0
  br i1 %t205, label %L103, label %L104
L103:
  %t206 = load i32, ptr %v279, align 4
  %t207 = add nsw i32 %t206, 1
  store i32 %t207, ptr %v279, align 4
  br label %L104
L104:
  %t208 = call i32 @"??$kS4_2@PEBD@@YAHXZ"()
  %t209 = icmp ne i32 %t208, 0
  br i1 %t209, label %L105, label %L106
L105:
  %t210 = load i32, ptr %v279, align 4
  %t211 = add nsw i32 %t210, 1
  store i32 %t211, ptr %v279, align 4
  br label %L106
L106:
  %t212 = call i32 @"??$kS4_3@H@@YAHXZ"()
  %t213 = icmp ne i32 %t212, 0
  br i1 %t213, label %L107, label %L108
L107:
  %t214 = load i32, ptr %v279, align 4
  %t215 = add nsw i32 %t214, 1
  store i32 %t215, ptr %v279, align 4
  br label %L108
L108:
  %t216 = call i32 @"??$kS4_3@N@@YAHXZ"()
  %t217 = icmp ne i32 %t216, 0
  br i1 %t217, label %L109, label %L110
L109:
  %t218 = load i32, ptr %v279, align 4
  %t219 = add nsw i32 %t218, 1
  store i32 %t219, ptr %v279, align 4
  br label %L110
L110:
  %t220 = call i32 @"??$kS4_3@_N@@YAHXZ"()
  %t221 = icmp ne i32 %t220, 0
  br i1 %t221, label %L111, label %L112
L111:
  %t222 = load i32, ptr %v279, align 4
  %t223 = add nsw i32 %t222, 1
  store i32 %t223, ptr %v279, align 4
  br label %L112
L112:
  %t224 = call i32 @"??$kS4_3@PEBD@@YAHXZ"()
  %t225 = icmp ne i32 %t224, 0
  br i1 %t225, label %L113, label %L114
L113:
  %t226 = load i32, ptr %v279, align 4
  %t227 = add nsw i32 %t226, 1
  store i32 %t227, ptr %v279, align 4
  br label %L114
L114:
  %t228 = call i32 @"??$kS5_0@H@@YAHXZ"()
  %t229 = icmp ne i32 %t228, 2
  br i1 %t229, label %L115, label %L116
L115:
  %t230 = load i32, ptr %v279, align 4
  %t231 = add nsw i32 %t230, 1
  store i32 %t231, ptr %v279, align 4
  br label %L116
L116:
  %t232 = call i32 @"??$kS5_0@UOne@@@@YAHXZ"()
  %t233 = icmp ne i32 %t232, 0
  br i1 %t233, label %L117, label %L118
L117:
  %t234 = load i32, ptr %v279, align 4
  %t235 = add nsw i32 %t234, 1
  store i32 %t235, ptr %v279, align 4
  br label %L118
L118:
  %t236 = call i32 @"??$kS5_0@N@@YAHXZ"()
  %t237 = icmp ne i32 %t236, 0
  br i1 %t237, label %L119, label %L120
L119:
  %t238 = load i32, ptr %v279, align 4
  %t239 = add nsw i32 %t238, 1
  store i32 %t239, ptr %v279, align 4
  br label %L120
L120:
  %t240 = call i32 @"??$kS5_1@H@@YAHXZ"()
  %t241 = icmp ne i32 %t240, 0
  br i1 %t241, label %L121, label %L122
L121:
  %t242 = load i32, ptr %v279, align 4
  %t243 = add nsw i32 %t242, 1
  store i32 %t243, ptr %v279, align 4
  br label %L122
L122:
  %t244 = call i32 @"??$kS5_1@UOne@@@@YAHXZ"()
  %t245 = icmp ne i32 %t244, 1
  br i1 %t245, label %L123, label %L124
L123:
  %t246 = load i32, ptr %v279, align 4
  %t247 = add nsw i32 %t246, 1
  store i32 %t247, ptr %v279, align 4
  br label %L124
L124:
  %t248 = call i32 @"??$kS5_1@N@@YAHXZ"()
  %t249 = icmp ne i32 %t248, 4
  br i1 %t249, label %L125, label %L126
L125:
  %t250 = load i32, ptr %v279, align 4
  %t251 = add nsw i32 %t250, 1
  store i32 %t251, ptr %v279, align 4
  br label %L126
L126:
  %t252 = call i32 @"??$kS5_2@H@@YAHXZ"()
  %t253 = icmp ne i32 %t252, 0
  br i1 %t253, label %L127, label %L128
L127:
  %t254 = load i32, ptr %v279, align 4
  %t255 = add nsw i32 %t254, 1
  store i32 %t255, ptr %v279, align 4
  br label %L128
L128:
  %t256 = call i32 @"??$kS5_2@UOne@@@@YAHXZ"()
  %t257 = icmp ne i32 %t256, 0
  br i1 %t257, label %L129, label %L130
L129:
  %t258 = load i32, ptr %v279, align 4
  %t259 = add nsw i32 %t258, 1
  store i32 %t259, ptr %v279, align 4
  br label %L130
L130:
  %t260 = call i32 @"??$kS5_2@N@@YAHXZ"()
  %t261 = icmp ne i32 %t260, 4
  br i1 %t261, label %L131, label %L132
L131:
  %t262 = load i32, ptr %v279, align 4
  %t263 = add nsw i32 %t262, 1
  store i32 %t263, ptr %v279, align 4
  br label %L132
L132:
  %t264 = call i32 @"??$kS5_3@H@@YAHXZ"()
  %t265 = icmp ne i32 %t264, 0
  br i1 %t265, label %L133, label %L134
L133:
  %t266 = load i32, ptr %v279, align 4
  %t267 = add nsw i32 %t266, 1
  store i32 %t267, ptr %v279, align 4
  br label %L134
L134:
  %t268 = call i32 @"??$kS5_3@UOne@@@@YAHXZ"()
  %t269 = icmp ne i32 %t268, 0
  br i1 %t269, label %L135, label %L136
L135:
  %t270 = load i32, ptr %v279, align 4
  %t271 = add nsw i32 %t270, 1
  store i32 %t271, ptr %v279, align 4
  br label %L136
L136:
  %t272 = call i32 @"??$kS5_3@N@@YAHXZ"()
  %t273 = icmp ne i32 %t272, 4
  br i1 %t273, label %L137, label %L138
L137:
  %t274 = load i32, ptr %v279, align 4
  %t275 = add nsw i32 %t274, 1
  store i32 %t275, ptr %v279, align 4
  br label %L138
L138:
  %t276 = call i32 @"??$kS6_0@H@@YAHXZ"()
  %t277 = icmp ne i32 %t276, 1
  br i1 %t277, label %L139, label %L140
L139:
  %t278 = load i32, ptr %v279, align 4
  %t279 = add nsw i32 %t278, 1
  store i32 %t279, ptr %v279, align 4
  br label %L140
L140:
  %t280 = call i32 @"??$kS6_0@PEBD@@YAHXZ"()
  %t281 = icmp ne i32 %t280, 0
  br i1 %t281, label %L141, label %L142
L141:
  %t282 = load i32, ptr %v279, align 4
  %t283 = add nsw i32 %t282, 1
  store i32 %t283, ptr %v279, align 4
  br label %L142
L142:
  %t284 = call i32 @"??$kS6_1@H@@YAHXZ"()
  %t285 = icmp ne i32 %t284, 0
  br i1 %t285, label %L143, label %L144
L143:
  %t286 = load i32, ptr %v279, align 4
  %t287 = add nsw i32 %t286, 1
  store i32 %t287, ptr %v279, align 4
  br label %L144
L144:
  %t288 = call i32 @"??$kS6_1@PEBD@@YAHXZ"()
  %t289 = icmp ne i32 %t288, 1
  br i1 %t289, label %L145, label %L146
L145:
  %t290 = load i32, ptr %v279, align 4
  %t291 = add nsw i32 %t290, 1
  store i32 %t291, ptr %v279, align 4
  br label %L146
L146:
  %t292 = call i32 @"??$kS6_2@H@@YAHXZ"()
  %t293 = icmp ne i32 %t292, 1
  br i1 %t293, label %L147, label %L148
L147:
  %t294 = load i32, ptr %v279, align 4
  %t295 = add nsw i32 %t294, 1
  store i32 %t295, ptr %v279, align 4
  br label %L148
L148:
  %t296 = call i32 @"??$kS6_2@PEBD@@YAHXZ"()
  %t297 = icmp ne i32 %t296, 0
  br i1 %t297, label %L149, label %L150
L149:
  %t298 = load i32, ptr %v279, align 4
  %t299 = add nsw i32 %t298, 1
  store i32 %t299, ptr %v279, align 4
  br label %L150
L150:
  %t300 = call i32 @"??$kS7_0@H@@YAHXZ"()
  %t301 = icmp ne i32 %t300, 2
  br i1 %t301, label %L151, label %L152
L151:
  %t302 = load i32, ptr %v279, align 4
  %t303 = add nsw i32 %t302, 1
  store i32 %t303, ptr %v279, align 4
  br label %L152
L152:
  %t304 = call i32 @"??$kS7_1@H@@YAHXZ"()
  %t305 = icmp ne i32 %t304, 0
  br i1 %t305, label %L153, label %L154
L153:
  %t306 = load i32, ptr %v279, align 4
  %t307 = add nsw i32 %t306, 1
  store i32 %t307, ptr %v279, align 4
  br label %L154
L154:
  %t308 = call i32 @"??$kS7_1@UOne@@@@YAHXZ"()
  %t309 = icmp ne i32 %t308, 0
  br i1 %t309, label %L155, label %L156
L155:
  %t310 = load i32, ptr %v279, align 4
  %t311 = add nsw i32 %t310, 1
  store i32 %t311, ptr %v279, align 4
  br label %L156
L156:
  %t312 = call i32 @"??$kS7_1@PEAH@@YAHXZ"()
  %t313 = icmp ne i32 %t312, 0
  br i1 %t313, label %L157, label %L158
L157:
  %t314 = load i32, ptr %v279, align 4
  %t315 = add nsw i32 %t314, 1
  store i32 %t315, ptr %v279, align 4
  br label %L158
L158:
  %t316 = call i32 @"??$kS7_2@H@@YAHXZ"()
  %t317 = icmp ne i32 %t316, 0
  br i1 %t317, label %L159, label %L160
L159:
  %t318 = load i32, ptr %v279, align 4
  %t319 = add nsw i32 %t318, 1
  store i32 %t319, ptr %v279, align 4
  br label %L160
L160:
  %t320 = call i32 @"??$kS7_2@UOne@@@@YAHXZ"()
  %t321 = icmp ne i32 %t320, 1
  br i1 %t321, label %L161, label %L162
L161:
  %t322 = load i32, ptr %v279, align 4
  %t323 = add nsw i32 %t322, 1
  store i32 %t323, ptr %v279, align 4
  br label %L162
L162:
  %t324 = call i32 @"??$kS7_2@PEAH@@YAHXZ"()
  %t325 = icmp ne i32 %t324, 0
  br i1 %t325, label %L163, label %L164
L163:
  %t326 = load i32, ptr %v279, align 4
  %t327 = add nsw i32 %t326, 1
  store i32 %t327, ptr %v279, align 4
  br label %L164
L164:
  %t328 = call i32 @"??$kS7_3@H@@YAHXZ"()
  %t329 = icmp ne i32 %t328, 0
  br i1 %t329, label %L165, label %L166
L165:
  %t330 = load i32, ptr %v279, align 4
  %t331 = add nsw i32 %t330, 1
  store i32 %t331, ptr %v279, align 4
  br label %L166
L166:
  %t332 = call i32 @"??$kS7_3@UOne@@@@YAHXZ"()
  %t333 = icmp ne i32 %t332, 0
  br i1 %t333, label %L167, label %L168
L167:
  %t334 = load i32, ptr %v279, align 4
  %t335 = add nsw i32 %t334, 1
  store i32 %t335, ptr %v279, align 4
  br label %L168
L168:
  %t336 = call i32 @"??$kS7_3@PEAH@@YAHXZ"()
  %t337 = icmp ne i32 %t336, 0
  br i1 %t337, label %L169, label %L170
L169:
  %t338 = load i32, ptr %v279, align 4
  %t339 = add nsw i32 %t338, 1
  store i32 %t339, ptr %v279, align 4
  br label %L170
L170:
  %t340 = call i32 @"??$kS8_0@H@@YAHXZ"()
  %t341 = icmp ne i32 %t340, 0
  br i1 %t341, label %L171, label %L172
L171:
  %t342 = load i32, ptr %v279, align 4
  %t343 = add nsw i32 %t342, 1
  store i32 %t343, ptr %v279, align 4
  br label %L172
L172:
  %t344 = call i32 @"??$kS8_0@I@@YAHXZ"()
  %t345 = icmp ne i32 %t344, 0
  br i1 %t345, label %L173, label %L174
L173:
  %t346 = load i32, ptr %v279, align 4
  %t347 = add nsw i32 %t346, 1
  store i32 %t347, ptr %v279, align 4
  br label %L174
L174:
  %t348 = call i32 @"??$kS8_0@UOne@@@@YAHXZ"()
  %t349 = icmp ne i32 %t348, 0
  br i1 %t349, label %L175, label %L176
L175:
  %t350 = load i32, ptr %v279, align 4
  %t351 = add nsw i32 %t350, 1
  store i32 %t351, ptr %v279, align 4
  br label %L176
L176:
  %t352 = call i32 @"??$kS8_1@H@@YAHXZ"()
  %t353 = icmp ne i32 %t352, 1
  br i1 %t353, label %L177, label %L178
L177:
  %t354 = load i32, ptr %v279, align 4
  %t355 = add nsw i32 %t354, 1
  store i32 %t355, ptr %v279, align 4
  br label %L178
L178:
  %t356 = call i32 @"??$kS8_1@I@@YAHXZ"()
  %t357 = icmp ne i32 %t356, 0
  br i1 %t357, label %L179, label %L180
L179:
  %t358 = load i32, ptr %v279, align 4
  %t359 = add nsw i32 %t358, 1
  store i32 %t359, ptr %v279, align 4
  br label %L180
L180:
  %t360 = call i32 @"??$kS8_1@UOne@@@@YAHXZ"()
  %t361 = icmp ne i32 %t360, 0
  br i1 %t361, label %L181, label %L182
L181:
  %t362 = load i32, ptr %v279, align 4
  %t363 = add nsw i32 %t362, 1
  store i32 %t363, ptr %v279, align 4
  br label %L182
L182:
  %t364 = call i32 @"??$kS8_2@H@@YAHXZ"()
  %t365 = icmp ne i32 %t364, 0
  br i1 %t365, label %L183, label %L184
L183:
  %t366 = load i32, ptr %v279, align 4
  %t367 = add nsw i32 %t366, 1
  store i32 %t367, ptr %v279, align 4
  br label %L184
L184:
  %t368 = call i32 @"??$kS8_2@I@@YAHXZ"()
  %t369 = icmp ne i32 %t368, 0
  br i1 %t369, label %L185, label %L186
L185:
  %t370 = load i32, ptr %v279, align 4
  %t371 = add nsw i32 %t370, 1
  store i32 %t371, ptr %v279, align 4
  br label %L186
L186:
  %t372 = call i32 @"??$kS8_2@UOne@@@@YAHXZ"()
  %t373 = icmp ne i32 %t372, 0
  br i1 %t373, label %L187, label %L188
L187:
  %t374 = load i32, ptr %v279, align 4
  %t375 = add nsw i32 %t374, 1
  store i32 %t375, ptr %v279, align 4
  br label %L188
L188:
  %t376 = call i32 @"??$kS9_0@H@@YAHXZ"()
  %t377 = icmp ne i32 %t376, 4
  br i1 %t377, label %L189, label %L190
L189:
  %t378 = load i32, ptr %v279, align 4
  %t379 = add nsw i32 %t378, 1
  store i32 %t379, ptr %v279, align 4
  br label %L190
L190:
  %t380 = call i32 @"??$kS9_0@AEAU?$Vec@H@@@@YAHXZ"()
  %t381 = icmp ne i32 %t380, 1
  br i1 %t381, label %L191, label %L192
L191:
  %t382 = load i32, ptr %v279, align 4
  %t383 = add nsw i32 %t382, 1
  store i32 %t383, ptr %v279, align 4
  br label %L192
L192:
  %t384 = call i32 @"??$kS9_0@PEBD@@YAHXZ"()
  %t385 = icmp ne i32 %t384, 2
  br i1 %t385, label %L193, label %L194
L193:
  %t386 = load i32, ptr %v279, align 4
  %t387 = add nsw i32 %t386, 1
  store i32 %t387, ptr %v279, align 4
  br label %L194
L194:
  %t388 = call i32 @"??$kS9_1@H@@YAHXZ"()
  %t389 = icmp ne i32 %t388, 4
  br i1 %t389, label %L195, label %L196
L195:
  %t390 = load i32, ptr %v279, align 4
  %t391 = add nsw i32 %t390, 1
  store i32 %t391, ptr %v279, align 4
  br label %L196
L196:
  %t392 = call i32 @"??$kS9_1@AEAU?$Vec@H@@@@YAHXZ"()
  %t393 = icmp ne i32 %t392, 1
  br i1 %t393, label %L197, label %L198
L197:
  %t394 = load i32, ptr %v279, align 4
  %t395 = add nsw i32 %t394, 1
  store i32 %t395, ptr %v279, align 4
  br label %L198
L198:
  %t396 = call i32 @"??$kS9_1@PEBD@@YAHXZ"()
  %t397 = icmp ne i32 %t396, 2
  br i1 %t397, label %L199, label %L200
L199:
  %t398 = load i32, ptr %v279, align 4
  %t399 = add nsw i32 %t398, 1
  store i32 %t399, ptr %v279, align 4
  br label %L200
L200:
  %t400 = call i32 @"??$kS9_2@H@@YAHXZ"()
  %t401 = icmp ne i32 %t400, 0
  br i1 %t401, label %L201, label %L202
L201:
  %t402 = load i32, ptr %v279, align 4
  %t403 = add nsw i32 %t402, 1
  store i32 %t403, ptr %v279, align 4
  br label %L202
L202:
  %t404 = call i32 @"??$kS9_2@AEAU?$Vec@H@@@@YAHXZ"()
  %t405 = icmp ne i32 %t404, 1
  br i1 %t405, label %L203, label %L204
L203:
  %t406 = load i32, ptr %v279, align 4
  %t407 = add nsw i32 %t406, 1
  store i32 %t407, ptr %v279, align 4
  br label %L204
L204:
  %t408 = call i32 @"??$kS9_2@PEBD@@YAHXZ"()
  %t409 = icmp ne i32 %t408, 2
  br i1 %t409, label %L205, label %L206
L205:
  %t410 = load i32, ptr %v279, align 4
  %t411 = add nsw i32 %t410, 1
  store i32 %t411, ptr %v279, align 4
  br label %L206
L206:
  store i32 1, ptr %v280, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t412 = load i32, ptr %v280, align 4
  store i32 %t412, ptr %m0, align 4
  %t413 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t413, align 4
  %t414 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t414, i8 0, i64 8, i1 false)
  store i32 3, ptr %t414, align 4
  %t415 = getelementptr inbounds i8, ptr %t414, i64 4
  store i32 4, ptr %t415, align 4
  %t416 = call i32 @"?sum@@YAHAEAY111$$CBH@Z"(ptr %m0)
  %t417 = icmp ne i32 %t416, 4321
  br i1 %t417, label %L207, label %L208
L207:
  %t418 = load i32, ptr %v279, align 4
  %t419 = add nsw i32 %t418, 1
  store i32 %t419, ptr %v279, align 4
  br label %L208
L208:
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t420 = load i32, ptr %v280, align 4
  store i32 %t420, ptr %m1, align 4
  %t421 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t421, align 4
  %t422 = load i64, ptr %m1, align 4
  %t423 = call i32 @"?pick@@YAHUTwo@@@Z"(i64 %t422)
  %t424 = icmp ne i32 %t423, 12
  br i1 %t424, label %L209, label %L210
L209:
  %t425 = load i32, ptr %v279, align 4
  %t426 = add nsw i32 %t425, 1
  store i32 %t426, ptr %v279, align 4
  br label %L210
L210:
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t427 = load i32, ptr %v280, align 4
  store i32 %t427, ptr %m2, align 4
  %t428 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t428, align 4
  %t429 = load i64, ptr %m2, align 4
  %t430 = call i32 @"?nested@@YAHUNested@@@Z"(i64 %t429)
  %t431 = icmp ne i32 %t430, 12
  br i1 %t431, label %L211, label %L212
L211:
  %t432 = load i32, ptr %v279, align 4
  %t433 = add nsw i32 %t432, 1
  store i32 %t433, ptr %v279, align 4
  br label %L212
L212:
  %t434 = load i32, ptr %v279, align 4
  ret i32 %t434
}

define linkonce_odr dso_local i32 @"??$kS0_0@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS0_0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS0_0@UOne@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS0_0@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS0_0@PEBD@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS0_0@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS0_1@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS0_1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS0_1@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS0_1@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS0_1@PEBD@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS0_1@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS0_2@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS0_2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS0_2@UOne@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS0_2@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS0_2@PEBD@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS0_2@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS1_0@W4Color@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS1_0@W4Color@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS1_0@AEBH@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS1_0@AEBH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS1_0@D@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS1_0@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS1_0@I@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS1_0@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS1_0@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS1_0@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS1_1@W4Color@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS1_1@W4Color@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS1_1@AEBH@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS1_1@AEBH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS1_1@D@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS1_1@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS1_1@I@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS1_1@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS1_1@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS1_1@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_0@W4Color@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS2_0@W4Color@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_0@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS2_0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_0@D@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS2_0@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_0@N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS2_0@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_1@W4Color@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS2_1@W4Color@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_1@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS2_1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_1@D@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS2_1@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_1@N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS2_1@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_2@W4Color@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS2_2@W4Color@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_2@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS2_2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_2@D@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS2_2@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_2@N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS2_2@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_3@W4Color@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS2_3@W4Color@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_3@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS2_3@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_3@D@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS2_3@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS2_3@N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS2_3@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS3_0@PEBD@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS3_0@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS3_0@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS3_0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS3_0@N@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS3_0@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS3_1@PEBD@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS3_1@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS3_1@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS3_1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS3_1@N@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS3_1@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_0@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_0@N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_0@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_0@_N@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS4_0@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_0@PEBD@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_0@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_1@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_1@N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_1@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_1@_N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_1@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_1@PEBD@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_1@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_2@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_2@N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_2@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_2@_N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_2@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_2@PEBD@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_2@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_3@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_3@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_3@N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_3@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_3@_N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_3@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS4_3@PEBD@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS4_3@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_0@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS5_0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_0@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS5_0@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_0@N@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS5_0@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_1@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS5_1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_1@UOne@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS5_1@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_1@N@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$kS5_1@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_2@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS5_2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_2@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS5_2@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_2@N@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$kS5_2@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_3@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS5_3@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_3@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS5_3@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS5_3@N@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$kS5_3@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS6_0@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS6_0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS6_0@PEBD@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS6_0@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS6_1@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS6_1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS6_1@PEBD@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS6_1@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS6_2@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS6_2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS6_2@PEBD@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS6_2@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS7_0@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS7_0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS7_1@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS7_1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS7_1@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS7_1@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS7_1@PEAH@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS7_1@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS7_2@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS7_2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS7_2@UOne@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS7_2@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS7_2@PEAH@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS7_2@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS7_3@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS7_3@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS7_3@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS7_3@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS7_3@PEAH@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS7_3@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS8_0@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS8_0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS8_0@I@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS8_0@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS8_0@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS8_0@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS8_1@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS8_1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS8_1@I@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS8_1@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS8_1@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS8_1@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS8_2@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS8_2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS8_2@I@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS8_2@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS8_2@UOne@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS8_2@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS9_0@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$kS9_0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS9_0@AEAU?$Vec@H@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS9_0@AEAU?$Vec@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS9_0@PEBD@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS9_0@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS9_1@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$kS9_1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS9_1@AEAU?$Vec@H@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS9_1@AEAU?$Vec@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS9_1@PEBD@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS9_1@PEBD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS9_2@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$kS9_2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS9_2@AEAU?$Vec@H@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$kS9_2@AEAU?$Vec@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kS9_2@PEBD@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$kS9_2@PEBD@@YAHXZ" = comdat any

define internal i32 @"?sum@@YAHAEAY111$$CBH@Z"(ptr %a0) {
L0:
  %v266 = alloca ptr, align 8
  store ptr %a0, ptr %v266, align 8
  %t0 = load ptr, ptr %v266, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v266, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t7, %t16
  %t18 = load ptr, ptr %v266, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t17, %t26
  %t28 = load ptr, ptr %v266, align 8
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 8
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 1000
  %t37 = add nsw i32 %t27, %t36
  ret i32 %t37
}

define internal i32 @"?pick@@YAHUTwo@@@Z"(i64 %a0) {
L0:
  %v270 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v270, align 4
  %t0 = load i32, ptr %v270, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr %v270, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"?nested@@YAHUNested@@@Z"(i64 %a0) {
L0:
  %v274 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v274, align 4
  %t0 = load i32, ptr %v274, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr %v274, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

