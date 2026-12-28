target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v133 = alloca i32, align 4
  %v134 = alloca i32, align 4
  store i32 0, ptr %v133, align 4
  store i32 0, ptr %v134, align 4
  %t0 = load i32, ptr %v134, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v134, align 4
  %t2 = call i32 @"??$copied@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 22
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v133, align 4
  %t5 = icmp eq i32 %t4, 0
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load i32, ptr %v134, align 4
  store i32 %t7, ptr %v133, align 4
  br label %L4
L4:
  %t8 = load i32, ptr %v134, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v134, align 4
  %t10 = call i32 @"??$direct@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 1
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = load i32, ptr %v133, align 4
  %t13 = icmp eq i32 %t12, 0
  br label %L6
L6:
  %t14 = phi i1 [ false, %L4 ], [ %t13, %L5 ]
  br i1 %t14, label %L7, label %L8
L7:
  %t15 = load i32, ptr %v134, align 4
  store i32 %t15, ptr %v133, align 4
  br label %L8
L8:
  %t16 = load i32, ptr %v134, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v134, align 4
  %t18 = call i32 @"??$listed@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 1
  br i1 %t19, label %L9, label %L10
L9:
  %t20 = load i32, ptr %v133, align 4
  %t21 = icmp eq i32 %t20, 0
  br label %L10
L10:
  %t22 = phi i1 [ false, %L8 ], [ %t21, %L9 ]
  br i1 %t22, label %L11, label %L12
L11:
  %t23 = load i32, ptr %v134, align 4
  store i32 %t23, ptr %v133, align 4
  br label %L12
L12:
  %t24 = load i32, ptr %v134, align 4
  %t25 = add nsw i32 %t24, 1
  store i32 %t25, ptr %v134, align 4
  %t26 = call i32 @"??$passed@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"()
  %t27 = icmp ne i32 %t26, 160
  br i1 %t27, label %L13, label %L14
L13:
  %t28 = load i32, ptr %v133, align 4
  %t29 = icmp eq i32 %t28, 0
  br label %L14
L14:
  %t30 = phi i1 [ false, %L12 ], [ %t29, %L13 ]
  br i1 %t30, label %L15, label %L16
L15:
  %t31 = load i32, ptr %v134, align 4
  store i32 %t31, ptr %v133, align 4
  br label %L16
L16:
  %t32 = load i32, ptr %v134, align 4
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr %v134, align 4
  %t34 = call i32 @"??$returned@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"()
  %t35 = icmp ne i32 %t34, 22
  br i1 %t35, label %L17, label %L18
L17:
  %t36 = load i32, ptr %v133, align 4
  %t37 = icmp eq i32 %t36, 0
  br label %L18
L18:
  %t38 = phi i1 [ false, %L16 ], [ %t37, %L17 ]
  br i1 %t38, label %L19, label %L20
L19:
  %t39 = load i32, ptr %v134, align 4
  store i32 %t39, ptr %v133, align 4
  br label %L20
L20:
  %t40 = load i32, ptr %v134, align 4
  %t41 = add nsw i32 %t40, 1
  store i32 %t41, ptr %v134, align 4
  %t42 = call i32 @"??$bound@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"()
  %t43 = icmp ne i32 %t42, 27
  br i1 %t43, label %L21, label %L22
L21:
  %t44 = load i32, ptr %v133, align 4
  %t45 = icmp eq i32 %t44, 0
  br label %L22
L22:
  %t46 = phi i1 [ false, %L20 ], [ %t45, %L21 ]
  br i1 %t46, label %L23, label %L24
L23:
  %t47 = load i32, ptr %v134, align 4
  store i32 %t47, ptr %v133, align 4
  br label %L24
L24:
  %t48 = load i32, ptr %v134, align 4
  %t49 = add nsw i32 %t48, 1
  store i32 %t49, ptr %v134, align 4
  %t50 = call i32 @"??$copied@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"()
  %t51 = icmp ne i32 %t50, 211
  br i1 %t51, label %L25, label %L26
L25:
  %t52 = load i32, ptr %v133, align 4
  %t53 = icmp eq i32 %t52, 0
  br label %L26
L26:
  %t54 = phi i1 [ false, %L24 ], [ %t53, %L25 ]
  br i1 %t54, label %L27, label %L28
L27:
  %t55 = load i32, ptr %v134, align 4
  store i32 %t55, ptr %v133, align 4
  br label %L28
L28:
  %t56 = load i32, ptr %v134, align 4
  %t57 = add nsw i32 %t56, 1
  store i32 %t57, ptr %v134, align 4
  %t58 = call i32 @"??$direct@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"()
  %t59 = icmp ne i32 %t58, 1
  br i1 %t59, label %L29, label %L30
L29:
  %t60 = load i32, ptr %v133, align 4
  %t61 = icmp eq i32 %t60, 0
  br label %L30
L30:
  %t62 = phi i1 [ false, %L28 ], [ %t61, %L29 ]
  br i1 %t62, label %L31, label %L32
L31:
  %t63 = load i32, ptr %v134, align 4
  store i32 %t63, ptr %v133, align 4
  br label %L32
L32:
  %t64 = load i32, ptr %v134, align 4
  %t65 = add nsw i32 %t64, 1
  store i32 %t65, ptr %v134, align 4
  %t66 = call i32 @"??$listed@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"()
  %t67 = icmp ne i32 %t66, 1
  br i1 %t67, label %L33, label %L34
L33:
  %t68 = load i32, ptr %v133, align 4
  %t69 = icmp eq i32 %t68, 0
  br label %L34
L34:
  %t70 = phi i1 [ false, %L32 ], [ %t69, %L33 ]
  br i1 %t70, label %L35, label %L36
L35:
  %t71 = load i32, ptr %v134, align 4
  store i32 %t71, ptr %v133, align 4
  br label %L36
L36:
  %t72 = load i32, ptr %v134, align 4
  %t73 = add nsw i32 %t72, 1
  store i32 %t73, ptr %v134, align 4
  %t74 = call i32 @"??$passed@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"()
  %t75 = icmp ne i32 %t74, 1483
  br i1 %t75, label %L37, label %L38
L37:
  %t76 = load i32, ptr %v133, align 4
  %t77 = icmp eq i32 %t76, 0
  br label %L38
L38:
  %t78 = phi i1 [ false, %L36 ], [ %t77, %L37 ]
  br i1 %t78, label %L39, label %L40
L39:
  %t79 = load i32, ptr %v134, align 4
  store i32 %t79, ptr %v133, align 4
  br label %L40
L40:
  %t80 = load i32, ptr %v134, align 4
  %t81 = add nsw i32 %t80, 1
  store i32 %t81, ptr %v134, align 4
  %t82 = call i32 @"??$returned@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"()
  %t83 = icmp ne i32 %t82, 211
  br i1 %t83, label %L41, label %L42
L41:
  %t84 = load i32, ptr %v133, align 4
  %t85 = icmp eq i32 %t84, 0
  br label %L42
L42:
  %t86 = phi i1 [ false, %L40 ], [ %t85, %L41 ]
  br i1 %t86, label %L43, label %L44
L43:
  %t87 = load i32, ptr %v134, align 4
  store i32 %t87, ptr %v133, align 4
  br label %L44
L44:
  %t88 = load i32, ptr %v134, align 4
  %t89 = add nsw i32 %t88, 1
  store i32 %t89, ptr %v134, align 4
  %t90 = call i32 @"??$bound@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"()
  %t91 = icmp ne i32 %t90, 34
  br i1 %t91, label %L45, label %L46
L45:
  %t92 = load i32, ptr %v133, align 4
  %t93 = icmp eq i32 %t92, 0
  br label %L46
L46:
  %t94 = phi i1 [ false, %L44 ], [ %t93, %L45 ]
  br i1 %t94, label %L47, label %L48
L47:
  %t95 = load i32, ptr %v134, align 4
  store i32 %t95, ptr %v133, align 4
  br label %L48
L48:
  %t96 = load i32, ptr %v134, align 4
  %t97 = add nsw i32 %t96, 1
  store i32 %t97, ptr %v134, align 4
  %t98 = call i32 @"??$copied@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"()
  %t99 = icmp ne i32 %t98, 211
  br i1 %t99, label %L49, label %L50
L49:
  %t100 = load i32, ptr %v133, align 4
  %t101 = icmp eq i32 %t100, 0
  br label %L50
L50:
  %t102 = phi i1 [ false, %L48 ], [ %t101, %L49 ]
  br i1 %t102, label %L51, label %L52
L51:
  %t103 = load i32, ptr %v134, align 4
  store i32 %t103, ptr %v133, align 4
  br label %L52
L52:
  %t104 = load i32, ptr %v134, align 4
  %t105 = add nsw i32 %t104, 1
  store i32 %t105, ptr %v134, align 4
  %t106 = call i32 @"??$direct@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"()
  %t107 = icmp ne i32 %t106, 1
  br i1 %t107, label %L53, label %L54
L53:
  %t108 = load i32, ptr %v133, align 4
  %t109 = icmp eq i32 %t108, 0
  br label %L54
L54:
  %t110 = phi i1 [ false, %L52 ], [ %t109, %L53 ]
  br i1 %t110, label %L55, label %L56
L55:
  %t111 = load i32, ptr %v134, align 4
  store i32 %t111, ptr %v133, align 4
  br label %L56
L56:
  %t112 = load i32, ptr %v134, align 4
  %t113 = add nsw i32 %t112, 1
  store i32 %t113, ptr %v134, align 4
  %t114 = call i32 @"??$listed@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"()
  %t115 = icmp ne i32 %t114, 1
  br i1 %t115, label %L57, label %L58
L57:
  %t116 = load i32, ptr %v133, align 4
  %t117 = icmp eq i32 %t116, 0
  br label %L58
L58:
  %t118 = phi i1 [ false, %L56 ], [ %t117, %L57 ]
  br i1 %t118, label %L59, label %L60
L59:
  %t119 = load i32, ptr %v134, align 4
  store i32 %t119, ptr %v133, align 4
  br label %L60
L60:
  %t120 = load i32, ptr %v134, align 4
  %t121 = add nsw i32 %t120, 1
  store i32 %t121, ptr %v134, align 4
  %t122 = call i32 @"??$passed@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"()
  %t123 = icmp ne i32 %t122, 1483
  br i1 %t123, label %L61, label %L62
L61:
  %t124 = load i32, ptr %v133, align 4
  %t125 = icmp eq i32 %t124, 0
  br label %L62
L62:
  %t126 = phi i1 [ false, %L60 ], [ %t125, %L61 ]
  br i1 %t126, label %L63, label %L64
L63:
  %t127 = load i32, ptr %v134, align 4
  store i32 %t127, ptr %v133, align 4
  br label %L64
L64:
  %t128 = load i32, ptr %v134, align 4
  %t129 = add nsw i32 %t128, 1
  store i32 %t129, ptr %v134, align 4
  %t130 = call i32 @"??$returned@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"()
  %t131 = icmp ne i32 %t130, 211
  br i1 %t131, label %L65, label %L66
L65:
  %t132 = load i32, ptr %v133, align 4
  %t133 = icmp eq i32 %t132, 0
  br label %L66
L66:
  %t134 = phi i1 [ false, %L64 ], [ %t133, %L65 ]
  br i1 %t134, label %L67, label %L68
L67:
  %t135 = load i32, ptr %v134, align 4
  store i32 %t135, ptr %v133, align 4
  br label %L68
L68:
  %t136 = load i32, ptr %v134, align 4
  %t137 = add nsw i32 %t136, 1
  store i32 %t137, ptr %v134, align 4
  %t138 = call i32 @"??$bound@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"()
  %t139 = icmp ne i32 %t138, 34
  br i1 %t139, label %L69, label %L70
L69:
  %t140 = load i32, ptr %v133, align 4
  %t141 = icmp eq i32 %t140, 0
  br label %L70
L70:
  %t142 = phi i1 [ false, %L68 ], [ %t141, %L69 ]
  br i1 %t142, label %L71, label %L72
L71:
  %t143 = load i32, ptr %v134, align 4
  store i32 %t143, ptr %v133, align 4
  br label %L72
L72:
  %t144 = load i32, ptr %v134, align 4
  %t145 = add nsw i32 %t144, 1
  store i32 %t145, ptr %v134, align 4
  %t146 = call i32 @"??$copied@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"()
  %t147 = icmp ne i32 %t146, 44
  br i1 %t147, label %L73, label %L74
L73:
  %t148 = load i32, ptr %v133, align 4
  %t149 = icmp eq i32 %t148, 0
  br label %L74
L74:
  %t150 = phi i1 [ false, %L72 ], [ %t149, %L73 ]
  br i1 %t150, label %L75, label %L76
L75:
  %t151 = load i32, ptr %v134, align 4
  store i32 %t151, ptr %v133, align 4
  br label %L76
L76:
  %t152 = load i32, ptr %v134, align 4
  %t153 = add nsw i32 %t152, 1
  store i32 %t153, ptr %v134, align 4
  %t154 = call i32 @"??$direct@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"()
  %t155 = icmp ne i32 %t154, 1
  br i1 %t155, label %L77, label %L78
L77:
  %t156 = load i32, ptr %v133, align 4
  %t157 = icmp eq i32 %t156, 0
  br label %L78
L78:
  %t158 = phi i1 [ false, %L76 ], [ %t157, %L77 ]
  br i1 %t158, label %L79, label %L80
L79:
  %t159 = load i32, ptr %v134, align 4
  store i32 %t159, ptr %v133, align 4
  br label %L80
L80:
  %t160 = load i32, ptr %v134, align 4
  %t161 = add nsw i32 %t160, 1
  store i32 %t161, ptr %v134, align 4
  %t162 = call i32 @"??$listed@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"()
  %t163 = icmp ne i32 %t162, 1
  br i1 %t163, label %L81, label %L82
L81:
  %t164 = load i32, ptr %v133, align 4
  %t165 = icmp eq i32 %t164, 0
  br label %L82
L82:
  %t166 = phi i1 [ false, %L80 ], [ %t165, %L81 ]
  br i1 %t166, label %L83, label %L84
L83:
  %t167 = load i32, ptr %v134, align 4
  store i32 %t167, ptr %v133, align 4
  br label %L84
L84:
  %t168 = load i32, ptr %v134, align 4
  %t169 = add nsw i32 %t168, 1
  store i32 %t169, ptr %v134, align 4
  %t170 = call i32 @"??$passed@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"()
  %t171 = icmp ne i32 %t170, 314
  br i1 %t171, label %L85, label %L86
L85:
  %t172 = load i32, ptr %v133, align 4
  %t173 = icmp eq i32 %t172, 0
  br label %L86
L86:
  %t174 = phi i1 [ false, %L84 ], [ %t173, %L85 ]
  br i1 %t174, label %L87, label %L88
L87:
  %t175 = load i32, ptr %v134, align 4
  store i32 %t175, ptr %v133, align 4
  br label %L88
L88:
  %t176 = load i32, ptr %v134, align 4
  %t177 = add nsw i32 %t176, 1
  store i32 %t177, ptr %v134, align 4
  %t178 = call i32 @"??$returned@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"()
  %t179 = icmp ne i32 %t178, 44
  br i1 %t179, label %L89, label %L90
L89:
  %t180 = load i32, ptr %v133, align 4
  %t181 = icmp eq i32 %t180, 0
  br label %L90
L90:
  %t182 = phi i1 [ false, %L88 ], [ %t181, %L89 ]
  br i1 %t182, label %L91, label %L92
L91:
  %t183 = load i32, ptr %v134, align 4
  store i32 %t183, ptr %v133, align 4
  br label %L92
L92:
  %t184 = load i32, ptr %v134, align 4
  %t185 = add nsw i32 %t184, 1
  store i32 %t185, ptr %v134, align 4
  %t186 = call i32 @"??$bound@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"()
  %t187 = icmp ne i32 %t186, 48
  br i1 %t187, label %L93, label %L94
L93:
  %t188 = load i32, ptr %v133, align 4
  %t189 = icmp eq i32 %t188, 0
  br label %L94
L94:
  %t190 = phi i1 [ false, %L92 ], [ %t189, %L93 ]
  br i1 %t190, label %L95, label %L96
L95:
  %t191 = load i32, ptr %v134, align 4
  store i32 %t191, ptr %v133, align 4
  br label %L96
L96:
  %t192 = load i32, ptr %v134, align 4
  %t193 = add nsw i32 %t192, 1
  store i32 %t193, ptr %v134, align 4
  %t194 = call i32 @"??$copied@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"()
  %t195 = icmp ne i32 %t194, 1
  br i1 %t195, label %L97, label %L98
L97:
  %t196 = load i32, ptr %v133, align 4
  %t197 = icmp eq i32 %t196, 0
  br label %L98
L98:
  %t198 = phi i1 [ false, %L96 ], [ %t197, %L97 ]
  br i1 %t198, label %L99, label %L100
L99:
  %t199 = load i32, ptr %v134, align 4
  store i32 %t199, ptr %v133, align 4
  br label %L100
L100:
  %t200 = load i32, ptr %v134, align 4
  %t201 = add nsw i32 %t200, 1
  store i32 %t201, ptr %v134, align 4
  %t202 = call i32 @"??$direct@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"()
  %t203 = icmp ne i32 %t202, 1
  br i1 %t203, label %L101, label %L102
L101:
  %t204 = load i32, ptr %v133, align 4
  %t205 = icmp eq i32 %t204, 0
  br label %L102
L102:
  %t206 = phi i1 [ false, %L100 ], [ %t205, %L101 ]
  br i1 %t206, label %L103, label %L104
L103:
  %t207 = load i32, ptr %v134, align 4
  store i32 %t207, ptr %v133, align 4
  br label %L104
L104:
  %t208 = load i32, ptr %v134, align 4
  %t209 = add nsw i32 %t208, 1
  store i32 %t209, ptr %v134, align 4
  %t210 = call i32 @"??$listed@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"()
  %t211 = icmp ne i32 %t210, 1
  br i1 %t211, label %L105, label %L106
L105:
  %t212 = load i32, ptr %v133, align 4
  %t213 = icmp eq i32 %t212, 0
  br label %L106
L106:
  %t214 = phi i1 [ false, %L104 ], [ %t213, %L105 ]
  br i1 %t214, label %L107, label %L108
L107:
  %t215 = load i32, ptr %v134, align 4
  store i32 %t215, ptr %v133, align 4
  br label %L108
L108:
  %t216 = load i32, ptr %v134, align 4
  %t217 = add nsw i32 %t216, 1
  store i32 %t217, ptr %v134, align 4
  %t218 = call i32 @"??$passed@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"()
  %t219 = icmp ne i32 %t218, 48
  br i1 %t219, label %L109, label %L110
L109:
  %t220 = load i32, ptr %v133, align 4
  %t221 = icmp eq i32 %t220, 0
  br label %L110
L110:
  %t222 = phi i1 [ false, %L108 ], [ %t221, %L109 ]
  br i1 %t222, label %L111, label %L112
L111:
  %t223 = load i32, ptr %v134, align 4
  store i32 %t223, ptr %v133, align 4
  br label %L112
L112:
  %t224 = load i32, ptr %v134, align 4
  %t225 = add nsw i32 %t224, 1
  store i32 %t225, ptr %v134, align 4
  %t226 = call i32 @"??$returned@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"()
  %t227 = icmp ne i32 %t226, 1
  br i1 %t227, label %L113, label %L114
L113:
  %t228 = load i32, ptr %v133, align 4
  %t229 = icmp eq i32 %t228, 0
  br label %L114
L114:
  %t230 = phi i1 [ false, %L112 ], [ %t229, %L113 ]
  br i1 %t230, label %L115, label %L116
L115:
  %t231 = load i32, ptr %v134, align 4
  store i32 %t231, ptr %v133, align 4
  br label %L116
L116:
  %t232 = load i32, ptr %v134, align 4
  %t233 = add nsw i32 %t232, 1
  store i32 %t233, ptr %v134, align 4
  %t234 = call i32 @"??$bound@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"()
  %t235 = icmp ne i32 %t234, 13
  br i1 %t235, label %L117, label %L118
L117:
  %t236 = load i32, ptr %v133, align 4
  %t237 = icmp eq i32 %t236, 0
  br label %L118
L118:
  %t238 = phi i1 [ false, %L116 ], [ %t237, %L117 ]
  br i1 %t238, label %L119, label %L120
L119:
  %t239 = load i32, ptr %v134, align 4
  store i32 %t239, ptr %v133, align 4
  br label %L120
L120:
  %t240 = load i32, ptr %v134, align 4
  %t241 = add nsw i32 %t240, 1
  store i32 %t241, ptr %v134, align 4
  %t242 = call i32 @"??$copied@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"()
  %t243 = icmp ne i32 %t242, 22
  br i1 %t243, label %L121, label %L122
L121:
  %t244 = load i32, ptr %v133, align 4
  %t245 = icmp eq i32 %t244, 0
  br label %L122
L122:
  %t246 = phi i1 [ false, %L120 ], [ %t245, %L121 ]
  br i1 %t246, label %L123, label %L124
L123:
  %t247 = load i32, ptr %v134, align 4
  store i32 %t247, ptr %v133, align 4
  br label %L124
L124:
  %t248 = load i32, ptr %v134, align 4
  %t249 = add nsw i32 %t248, 1
  store i32 %t249, ptr %v134, align 4
  %t250 = call i32 @"??$direct@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"()
  %t251 = icmp ne i32 %t250, 23
  br i1 %t251, label %L125, label %L126
L125:
  %t252 = load i32, ptr %v133, align 4
  %t253 = icmp eq i32 %t252, 0
  br label %L126
L126:
  %t254 = phi i1 [ false, %L124 ], [ %t253, %L125 ]
  br i1 %t254, label %L127, label %L128
L127:
  %t255 = load i32, ptr %v134, align 4
  store i32 %t255, ptr %v133, align 4
  br label %L128
L128:
  %t256 = load i32, ptr %v134, align 4
  %t257 = add nsw i32 %t256, 1
  store i32 %t257, ptr %v134, align 4
  %t258 = call i32 @"??$listed@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"()
  %t259 = icmp ne i32 %t258, 23
  br i1 %t259, label %L129, label %L130
L129:
  %t260 = load i32, ptr %v133, align 4
  %t261 = icmp eq i32 %t260, 0
  br label %L130
L130:
  %t262 = phi i1 [ false, %L128 ], [ %t261, %L129 ]
  br i1 %t262, label %L131, label %L132
L131:
  %t263 = load i32, ptr %v134, align 4
  store i32 %t263, ptr %v133, align 4
  br label %L132
L132:
  %t264 = load i32, ptr %v134, align 4
  %t265 = add nsw i32 %t264, 1
  store i32 %t265, ptr %v134, align 4
  %t266 = call i32 @"??$passed@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"()
  %t267 = icmp ne i32 %t266, 160
  br i1 %t267, label %L133, label %L134
L133:
  %t268 = load i32, ptr %v133, align 4
  %t269 = icmp eq i32 %t268, 0
  br label %L134
L134:
  %t270 = phi i1 [ false, %L132 ], [ %t269, %L133 ]
  br i1 %t270, label %L135, label %L136
L135:
  %t271 = load i32, ptr %v134, align 4
  store i32 %t271, ptr %v133, align 4
  br label %L136
L136:
  %t272 = load i32, ptr %v134, align 4
  %t273 = add nsw i32 %t272, 1
  store i32 %t273, ptr %v134, align 4
  %t274 = call i32 @"??$returned@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"()
  %t275 = icmp ne i32 %t274, 22
  br i1 %t275, label %L137, label %L138
L137:
  %t276 = load i32, ptr %v133, align 4
  %t277 = icmp eq i32 %t276, 0
  br label %L138
L138:
  %t278 = phi i1 [ false, %L136 ], [ %t277, %L137 ]
  br i1 %t278, label %L139, label %L140
L139:
  %t279 = load i32, ptr %v134, align 4
  store i32 %t279, ptr %v133, align 4
  br label %L140
L140:
  %t280 = load i32, ptr %v134, align 4
  %t281 = add nsw i32 %t280, 1
  store i32 %t281, ptr %v134, align 4
  %t282 = call i32 @"??$bound@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"()
  %t283 = icmp ne i32 %t282, 27
  br i1 %t283, label %L141, label %L142
L141:
  %t284 = load i32, ptr %v133, align 4
  %t285 = icmp eq i32 %t284, 0
  br label %L142
L142:
  %t286 = phi i1 [ false, %L140 ], [ %t285, %L141 ]
  br i1 %t286, label %L143, label %L144
L143:
  %t287 = load i32, ptr %v134, align 4
  store i32 %t287, ptr %v133, align 4
  br label %L144
L144:
  %t288 = load i32, ptr %v134, align 4
  %t289 = add nsw i32 %t288, 1
  store i32 %t289, ptr %v134, align 4
  %t290 = call i32 @"??$copied@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"()
  %t291 = icmp ne i32 %t290, 30
  br i1 %t291, label %L145, label %L146
L145:
  %t292 = load i32, ptr %v133, align 4
  %t293 = icmp eq i32 %t292, 0
  br label %L146
L146:
  %t294 = phi i1 [ false, %L144 ], [ %t293, %L145 ]
  br i1 %t294, label %L147, label %L148
L147:
  %t295 = load i32, ptr %v134, align 4
  store i32 %t295, ptr %v133, align 4
  br label %L148
L148:
  %t296 = load i32, ptr %v134, align 4
  %t297 = add nsw i32 %t296, 1
  store i32 %t297, ptr %v134, align 4
  %t298 = call i32 @"??$direct@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"()
  %t299 = icmp ne i32 %t298, 30
  br i1 %t299, label %L149, label %L150
L149:
  %t300 = load i32, ptr %v133, align 4
  %t301 = icmp eq i32 %t300, 0
  br label %L150
L150:
  %t302 = phi i1 [ false, %L148 ], [ %t301, %L149 ]
  br i1 %t302, label %L151, label %L152
L151:
  %t303 = load i32, ptr %v134, align 4
  store i32 %t303, ptr %v133, align 4
  br label %L152
L152:
  %t304 = load i32, ptr %v134, align 4
  %t305 = add nsw i32 %t304, 1
  store i32 %t305, ptr %v134, align 4
  %t306 = call i32 @"??$listed@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"()
  %t307 = icmp ne i32 %t306, 30
  br i1 %t307, label %L153, label %L154
L153:
  %t308 = load i32, ptr %v133, align 4
  %t309 = icmp eq i32 %t308, 0
  br label %L154
L154:
  %t310 = phi i1 [ false, %L152 ], [ %t309, %L153 ]
  br i1 %t310, label %L155, label %L156
L155:
  %t311 = load i32, ptr %v134, align 4
  store i32 %t311, ptr %v133, align 4
  br label %L156
L156:
  %t312 = load i32, ptr %v134, align 4
  %t313 = add nsw i32 %t312, 1
  store i32 %t313, ptr %v134, align 4
  %t314 = call i32 @"??$passed@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"()
  %t315 = icmp ne i32 %t314, 216
  br i1 %t315, label %L157, label %L158
L157:
  %t316 = load i32, ptr %v133, align 4
  %t317 = icmp eq i32 %t316, 0
  br label %L158
L158:
  %t318 = phi i1 [ false, %L156 ], [ %t317, %L157 ]
  br i1 %t318, label %L159, label %L160
L159:
  %t319 = load i32, ptr %v134, align 4
  store i32 %t319, ptr %v133, align 4
  br label %L160
L160:
  %t320 = load i32, ptr %v134, align 4
  %t321 = add nsw i32 %t320, 1
  store i32 %t321, ptr %v134, align 4
  %t322 = call i32 @"??$returned@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"()
  %t323 = icmp ne i32 %t322, 30
  br i1 %t323, label %L161, label %L162
L161:
  %t324 = load i32, ptr %v133, align 4
  %t325 = icmp eq i32 %t324, 0
  br label %L162
L162:
  %t326 = phi i1 [ false, %L160 ], [ %t325, %L161 ]
  br i1 %t326, label %L163, label %L164
L163:
  %t327 = load i32, ptr %v134, align 4
  store i32 %t327, ptr %v133, align 4
  br label %L164
L164:
  %t328 = load i32, ptr %v134, align 4
  %t329 = add nsw i32 %t328, 1
  store i32 %t329, ptr %v134, align 4
  %t330 = call i32 @"??$bound@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"()
  %t331 = icmp ne i32 %t330, 34
  br i1 %t331, label %L165, label %L166
L165:
  %t332 = load i32, ptr %v133, align 4
  %t333 = icmp eq i32 %t332, 0
  br label %L166
L166:
  %t334 = phi i1 [ false, %L164 ], [ %t333, %L165 ]
  br i1 %t334, label %L167, label %L168
L167:
  %t335 = load i32, ptr %v134, align 4
  store i32 %t335, ptr %v133, align 4
  br label %L168
L168:
  %t336 = load i32, ptr %v134, align 4
  %t337 = add nsw i32 %t336, 1
  store i32 %t337, ptr %v134, align 4
  %t338 = call i32 @"??$copied@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"()
  %t339 = icmp ne i32 %t338, 30
  br i1 %t339, label %L169, label %L170
L169:
  %t340 = load i32, ptr %v133, align 4
  %t341 = icmp eq i32 %t340, 0
  br label %L170
L170:
  %t342 = phi i1 [ false, %L168 ], [ %t341, %L169 ]
  br i1 %t342, label %L171, label %L172
L171:
  %t343 = load i32, ptr %v134, align 4
  store i32 %t343, ptr %v133, align 4
  br label %L172
L172:
  %t344 = load i32, ptr %v134, align 4
  %t345 = add nsw i32 %t344, 1
  store i32 %t345, ptr %v134, align 4
  %t346 = call i32 @"??$direct@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"()
  %t347 = icmp ne i32 %t346, 5
  br i1 %t347, label %L173, label %L174
L173:
  %t348 = load i32, ptr %v133, align 4
  %t349 = icmp eq i32 %t348, 0
  br label %L174
L174:
  %t350 = phi i1 [ false, %L172 ], [ %t349, %L173 ]
  br i1 %t350, label %L175, label %L176
L175:
  %t351 = load i32, ptr %v134, align 4
  store i32 %t351, ptr %v133, align 4
  br label %L176
L176:
  %t352 = load i32, ptr %v134, align 4
  %t353 = add nsw i32 %t352, 1
  store i32 %t353, ptr %v134, align 4
  %t354 = call i32 @"??$listed@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"()
  %t355 = icmp ne i32 %t354, 5
  br i1 %t355, label %L177, label %L178
L177:
  %t356 = load i32, ptr %v133, align 4
  %t357 = icmp eq i32 %t356, 0
  br label %L178
L178:
  %t358 = phi i1 [ false, %L176 ], [ %t357, %L177 ]
  br i1 %t358, label %L179, label %L180
L179:
  %t359 = load i32, ptr %v134, align 4
  store i32 %t359, ptr %v133, align 4
  br label %L180
L180:
  %t360 = load i32, ptr %v134, align 4
  %t361 = add nsw i32 %t360, 1
  store i32 %t361, ptr %v134, align 4
  %t362 = call i32 @"??$passed@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"()
  %t363 = icmp ne i32 %t362, 216
  br i1 %t363, label %L181, label %L182
L181:
  %t364 = load i32, ptr %v133, align 4
  %t365 = icmp eq i32 %t364, 0
  br label %L182
L182:
  %t366 = phi i1 [ false, %L180 ], [ %t365, %L181 ]
  br i1 %t366, label %L183, label %L184
L183:
  %t367 = load i32, ptr %v134, align 4
  store i32 %t367, ptr %v133, align 4
  br label %L184
L184:
  %t368 = load i32, ptr %v134, align 4
  %t369 = add nsw i32 %t368, 1
  store i32 %t369, ptr %v134, align 4
  %t370 = call i32 @"??$returned@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"()
  %t371 = icmp ne i32 %t370, 30
  br i1 %t371, label %L185, label %L186
L185:
  %t372 = load i32, ptr %v133, align 4
  %t373 = icmp eq i32 %t372, 0
  br label %L186
L186:
  %t374 = phi i1 [ false, %L184 ], [ %t373, %L185 ]
  br i1 %t374, label %L187, label %L188
L187:
  %t375 = load i32, ptr %v134, align 4
  store i32 %t375, ptr %v133, align 4
  br label %L188
L188:
  %t376 = load i32, ptr %v134, align 4
  %t377 = add nsw i32 %t376, 1
  store i32 %t377, ptr %v134, align 4
  %t378 = call i32 @"??$bound@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"()
  %t379 = icmp ne i32 %t378, 34
  br i1 %t379, label %L189, label %L190
L189:
  %t380 = load i32, ptr %v133, align 4
  %t381 = icmp eq i32 %t380, 0
  br label %L190
L190:
  %t382 = phi i1 [ false, %L188 ], [ %t381, %L189 ]
  br i1 %t382, label %L191, label %L192
L191:
  %t383 = load i32, ptr %v134, align 4
  store i32 %t383, ptr %v133, align 4
  br label %L192
L192:
  %t384 = load i32, ptr %v134, align 4
  %t385 = add nsw i32 %t384, 1
  store i32 %t385, ptr %v134, align 4
  %t386 = call i32 @"??$copied@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"()
  %t387 = icmp ne i32 %t386, 43
  br i1 %t387, label %L193, label %L194
L193:
  %t388 = load i32, ptr %v133, align 4
  %t389 = icmp eq i32 %t388, 0
  br label %L194
L194:
  %t390 = phi i1 [ false, %L192 ], [ %t389, %L193 ]
  br i1 %t390, label %L195, label %L196
L195:
  %t391 = load i32, ptr %v134, align 4
  store i32 %t391, ptr %v133, align 4
  br label %L196
L196:
  %t392 = load i32, ptr %v134, align 4
  %t393 = add nsw i32 %t392, 1
  store i32 %t393, ptr %v134, align 4
  %t394 = call i32 @"??$direct@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"()
  %t395 = icmp ne i32 %t394, 44
  br i1 %t395, label %L197, label %L198
L197:
  %t396 = load i32, ptr %v133, align 4
  %t397 = icmp eq i32 %t396, 0
  br label %L198
L198:
  %t398 = phi i1 [ false, %L196 ], [ %t397, %L197 ]
  br i1 %t398, label %L199, label %L200
L199:
  %t399 = load i32, ptr %v134, align 4
  store i32 %t399, ptr %v133, align 4
  br label %L200
L200:
  %t400 = load i32, ptr %v134, align 4
  %t401 = add nsw i32 %t400, 1
  store i32 %t401, ptr %v134, align 4
  %t402 = call i32 @"??$listed@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"()
  %t403 = icmp ne i32 %t402, 44
  br i1 %t403, label %L201, label %L202
L201:
  %t404 = load i32, ptr %v133, align 4
  %t405 = icmp eq i32 %t404, 0
  br label %L202
L202:
  %t406 = phi i1 [ false, %L200 ], [ %t405, %L201 ]
  br i1 %t406, label %L203, label %L204
L203:
  %t407 = load i32, ptr %v134, align 4
  store i32 %t407, ptr %v133, align 4
  br label %L204
L204:
  %t408 = load i32, ptr %v134, align 4
  %t409 = add nsw i32 %t408, 1
  store i32 %t409, ptr %v134, align 4
  %t410 = call i32 @"??$passed@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"()
  %t411 = icmp ne i32 %t410, 307
  br i1 %t411, label %L205, label %L206
L205:
  %t412 = load i32, ptr %v133, align 4
  %t413 = icmp eq i32 %t412, 0
  br label %L206
L206:
  %t414 = phi i1 [ false, %L204 ], [ %t413, %L205 ]
  br i1 %t414, label %L207, label %L208
L207:
  %t415 = load i32, ptr %v134, align 4
  store i32 %t415, ptr %v133, align 4
  br label %L208
L208:
  %t416 = load i32, ptr %v134, align 4
  %t417 = add nsw i32 %t416, 1
  store i32 %t417, ptr %v134, align 4
  %t418 = call i32 @"??$returned@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"()
  %t419 = icmp ne i32 %t418, 43
  br i1 %t419, label %L209, label %L210
L209:
  %t420 = load i32, ptr %v133, align 4
  %t421 = icmp eq i32 %t420, 0
  br label %L210
L210:
  %t422 = phi i1 [ false, %L208 ], [ %t421, %L209 ]
  br i1 %t422, label %L211, label %L212
L211:
  %t423 = load i32, ptr %v134, align 4
  store i32 %t423, ptr %v133, align 4
  br label %L212
L212:
  %t424 = load i32, ptr %v134, align 4
  %t425 = add nsw i32 %t424, 1
  store i32 %t425, ptr %v134, align 4
  %t426 = call i32 @"??$bound@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"()
  %t427 = icmp ne i32 %t426, 48
  br i1 %t427, label %L213, label %L214
L213:
  %t428 = load i32, ptr %v133, align 4
  %t429 = icmp eq i32 %t428, 0
  br label %L214
L214:
  %t430 = phi i1 [ false, %L212 ], [ %t429, %L213 ]
  br i1 %t430, label %L215, label %L216
L215:
  %t431 = load i32, ptr %v134, align 4
  store i32 %t431, ptr %v133, align 4
  br label %L216
L216:
  %t432 = load i32, ptr %v134, align 4
  %t433 = add nsw i32 %t432, 1
  store i32 %t433, ptr %v134, align 4
  %t434 = call i32 @"??$passed@UByRvalue@@U?$OnlyRvalue@UByRvalue@@@@@@YAHXZ"()
  %t435 = icmp ne i32 %t434, 48
  br i1 %t435, label %L217, label %L218
L217:
  %t436 = load i32, ptr %v133, align 4
  %t437 = icmp eq i32 %t436, 0
  br label %L218
L218:
  %t438 = phi i1 [ false, %L216 ], [ %t437, %L217 ]
  br i1 %t438, label %L219, label %L220
L219:
  %t439 = load i32, ptr %v134, align 4
  store i32 %t439, ptr %v133, align 4
  br label %L220
L220:
  %t440 = load i32, ptr %v134, align 4
  %t441 = add nsw i32 %t440, 1
  store i32 %t441, ptr %v134, align 4
  %t442 = call i32 @"??$copied@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YAHXZ"()
  %t443 = icmp ne i32 %t442, 23
  br i1 %t443, label %L221, label %L222
L221:
  %t444 = load i32, ptr %v133, align 4
  %t445 = icmp eq i32 %t444, 0
  br label %L222
L222:
  %t446 = phi i1 [ false, %L220 ], [ %t445, %L221 ]
  br i1 %t446, label %L223, label %L224
L223:
  %t447 = load i32, ptr %v134, align 4
  store i32 %t447, ptr %v133, align 4
  br label %L224
L224:
  %t448 = load i32, ptr %v134, align 4
  %t449 = add nsw i32 %t448, 1
  store i32 %t449, ptr %v134, align 4
  %t450 = call i32 @"??$direct@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YAHXZ"()
  %t451 = icmp ne i32 %t450, 1
  br i1 %t451, label %L225, label %L226
L225:
  %t452 = load i32, ptr %v133, align 4
  %t453 = icmp eq i32 %t452, 0
  br label %L226
L226:
  %t454 = phi i1 [ false, %L224 ], [ %t453, %L225 ]
  br i1 %t454, label %L227, label %L228
L227:
  %t455 = load i32, ptr %v134, align 4
  store i32 %t455, ptr %v133, align 4
  br label %L228
L228:
  %t456 = load i32, ptr %v134, align 4
  %t457 = add nsw i32 %t456, 1
  store i32 %t457, ptr %v134, align 4
  %t458 = call i32 @"??$passed@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YAHXZ"()
  %t459 = icmp ne i32 %t458, 167
  br i1 %t459, label %L229, label %L230
L229:
  %t460 = load i32, ptr %v133, align 4
  %t461 = icmp eq i32 %t460, 0
  br label %L230
L230:
  %t462 = phi i1 [ false, %L228 ], [ %t461, %L229 ]
  br i1 %t462, label %L231, label %L232
L231:
  %t463 = load i32, ptr %v134, align 4
  store i32 %t463, ptr %v133, align 4
  br label %L232
L232:
  %t464 = load i32, ptr %v134, align 4
  %t465 = add nsw i32 %t464, 1
  store i32 %t465, ptr %v134, align 4
  %t466 = call i32 @"??$returned@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YAHXZ"()
  %t467 = icmp ne i32 %t466, 23
  br i1 %t467, label %L233, label %L234
L233:
  %t468 = load i32, ptr %v133, align 4
  %t469 = icmp eq i32 %t468, 0
  br label %L234
L234:
  %t470 = phi i1 [ false, %L232 ], [ %t469, %L233 ]
  br i1 %t470, label %L235, label %L236
L235:
  %t471 = load i32, ptr %v134, align 4
  store i32 %t471, ptr %v133, align 4
  br label %L236
L236:
  %t472 = load i32, ptr %v134, align 4
  %t473 = add nsw i32 %t472, 1
  store i32 %t473, ptr %v134, align 4
  %t474 = call i32 @"??$bound@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YAHXZ"()
  %t475 = icmp ne i32 %t474, 27
  br i1 %t475, label %L237, label %L238
L237:
  %t476 = load i32, ptr %v133, align 4
  %t477 = icmp eq i32 %t476, 0
  br label %L238
L238:
  %t478 = phi i1 [ false, %L236 ], [ %t477, %L237 ]
  br i1 %t478, label %L239, label %L240
L239:
  %t479 = load i32, ptr %v134, align 4
  store i32 %t479, ptr %v133, align 4
  br label %L240
L240:
  %t480 = load i32, ptr %v134, align 4
  %t481 = add nsw i32 %t480, 1
  store i32 %t481, ptr %v134, align 4
  %t482 = call i32 @"??$copied@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YAHXZ"()
  %t483 = icmp ne i32 %t482, 29
  br i1 %t483, label %L241, label %L242
L241:
  %t484 = load i32, ptr %v133, align 4
  %t485 = icmp eq i32 %t484, 0
  br label %L242
L242:
  %t486 = phi i1 [ false, %L240 ], [ %t485, %L241 ]
  br i1 %t486, label %L243, label %L244
L243:
  %t487 = load i32, ptr %v134, align 4
  store i32 %t487, ptr %v133, align 4
  br label %L244
L244:
  %t488 = load i32, ptr %v134, align 4
  %t489 = add nsw i32 %t488, 1
  store i32 %t489, ptr %v134, align 4
  %t490 = call i32 @"??$direct@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YAHXZ"()
  %t491 = icmp ne i32 %t490, 1
  br i1 %t491, label %L245, label %L246
L245:
  %t492 = load i32, ptr %v133, align 4
  %t493 = icmp eq i32 %t492, 0
  br label %L246
L246:
  %t494 = phi i1 [ false, %L244 ], [ %t493, %L245 ]
  br i1 %t494, label %L247, label %L248
L247:
  %t495 = load i32, ptr %v134, align 4
  store i32 %t495, ptr %v133, align 4
  br label %L248
L248:
  %t496 = load i32, ptr %v134, align 4
  %t497 = add nsw i32 %t496, 1
  store i32 %t497, ptr %v134, align 4
  %t498 = call i32 @"??$passed@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YAHXZ"()
  %t499 = icmp ne i32 %t498, 209
  br i1 %t499, label %L249, label %L250
L249:
  %t500 = load i32, ptr %v133, align 4
  %t501 = icmp eq i32 %t500, 0
  br label %L250
L250:
  %t502 = phi i1 [ false, %L248 ], [ %t501, %L249 ]
  br i1 %t502, label %L251, label %L252
L251:
  %t503 = load i32, ptr %v134, align 4
  store i32 %t503, ptr %v133, align 4
  br label %L252
L252:
  %t504 = load i32, ptr %v134, align 4
  %t505 = add nsw i32 %t504, 1
  store i32 %t505, ptr %v134, align 4
  %t506 = call i32 @"??$returned@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YAHXZ"()
  %t507 = icmp ne i32 %t506, 29
  br i1 %t507, label %L253, label %L254
L253:
  %t508 = load i32, ptr %v133, align 4
  %t509 = icmp eq i32 %t508, 0
  br label %L254
L254:
  %t510 = phi i1 [ false, %L252 ], [ %t509, %L253 ]
  br i1 %t510, label %L255, label %L256
L255:
  %t511 = load i32, ptr %v134, align 4
  store i32 %t511, ptr %v133, align 4
  br label %L256
L256:
  %t512 = load i32, ptr %v134, align 4
  %t513 = add nsw i32 %t512, 1
  store i32 %t513, ptr %v134, align 4
  %t514 = call i32 @"??$bound@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YAHXZ"()
  %t515 = icmp ne i32 %t514, 34
  br i1 %t515, label %L257, label %L258
L257:
  %t516 = load i32, ptr %v133, align 4
  %t517 = icmp eq i32 %t516, 0
  br label %L258
L258:
  %t518 = phi i1 [ false, %L256 ], [ %t517, %L257 ]
  br i1 %t518, label %L259, label %L260
L259:
  %t519 = load i32, ptr %v134, align 4
  store i32 %t519, ptr %v133, align 4
  br label %L260
L260:
  %t520 = load i32, ptr %v134, align 4
  %t521 = add nsw i32 %t520, 1
  store i32 %t521, ptr %v134, align 4
  %t522 = call i32 @"??$copied@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YAHXZ"()
  %t523 = icmp ne i32 %t522, 29
  br i1 %t523, label %L261, label %L262
L261:
  %t524 = load i32, ptr %v133, align 4
  %t525 = icmp eq i32 %t524, 0
  br label %L262
L262:
  %t526 = phi i1 [ false, %L260 ], [ %t525, %L261 ]
  br i1 %t526, label %L263, label %L264
L263:
  %t527 = load i32, ptr %v134, align 4
  store i32 %t527, ptr %v133, align 4
  br label %L264
L264:
  %t528 = load i32, ptr %v134, align 4
  %t529 = add nsw i32 %t528, 1
  store i32 %t529, ptr %v134, align 4
  %t530 = call i32 @"??$direct@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YAHXZ"()
  %t531 = icmp ne i32 %t530, 1
  br i1 %t531, label %L265, label %L266
L265:
  %t532 = load i32, ptr %v133, align 4
  %t533 = icmp eq i32 %t532, 0
  br label %L266
L266:
  %t534 = phi i1 [ false, %L264 ], [ %t533, %L265 ]
  br i1 %t534, label %L267, label %L268
L267:
  %t535 = load i32, ptr %v134, align 4
  store i32 %t535, ptr %v133, align 4
  br label %L268
L268:
  %t536 = load i32, ptr %v134, align 4
  %t537 = add nsw i32 %t536, 1
  store i32 %t537, ptr %v134, align 4
  %t538 = call i32 @"??$passed@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YAHXZ"()
  %t539 = icmp ne i32 %t538, 209
  br i1 %t539, label %L269, label %L270
L269:
  %t540 = load i32, ptr %v133, align 4
  %t541 = icmp eq i32 %t540, 0
  br label %L270
L270:
  %t542 = phi i1 [ false, %L268 ], [ %t541, %L269 ]
  br i1 %t542, label %L271, label %L272
L271:
  %t543 = load i32, ptr %v134, align 4
  store i32 %t543, ptr %v133, align 4
  br label %L272
L272:
  %t544 = load i32, ptr %v134, align 4
  %t545 = add nsw i32 %t544, 1
  store i32 %t545, ptr %v134, align 4
  %t546 = call i32 @"??$returned@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YAHXZ"()
  %t547 = icmp ne i32 %t546, 29
  br i1 %t547, label %L273, label %L274
L273:
  %t548 = load i32, ptr %v133, align 4
  %t549 = icmp eq i32 %t548, 0
  br label %L274
L274:
  %t550 = phi i1 [ false, %L272 ], [ %t549, %L273 ]
  br i1 %t550, label %L275, label %L276
L275:
  %t551 = load i32, ptr %v134, align 4
  store i32 %t551, ptr %v133, align 4
  br label %L276
L276:
  %t552 = load i32, ptr %v134, align 4
  %t553 = add nsw i32 %t552, 1
  store i32 %t553, ptr %v134, align 4
  %t554 = call i32 @"??$bound@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YAHXZ"()
  %t555 = icmp ne i32 %t554, 34
  br i1 %t555, label %L277, label %L278
L277:
  %t556 = load i32, ptr %v133, align 4
  %t557 = icmp eq i32 %t556, 0
  br label %L278
L278:
  %t558 = phi i1 [ false, %L276 ], [ %t557, %L277 ]
  br i1 %t558, label %L279, label %L280
L279:
  %t559 = load i32, ptr %v134, align 4
  store i32 %t559, ptr %v133, align 4
  br label %L280
L280:
  %t560 = load i32, ptr %v134, align 4
  %t561 = add nsw i32 %t560, 1
  store i32 %t561, ptr %v134, align 4
  %t562 = call i32 @"??$copied@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YAHXZ"()
  %t563 = icmp ne i32 %t562, 44
  br i1 %t563, label %L281, label %L282
L281:
  %t564 = load i32, ptr %v133, align 4
  %t565 = icmp eq i32 %t564, 0
  br label %L282
L282:
  %t566 = phi i1 [ false, %L280 ], [ %t565, %L281 ]
  br i1 %t566, label %L283, label %L284
L283:
  %t567 = load i32, ptr %v134, align 4
  store i32 %t567, ptr %v133, align 4
  br label %L284
L284:
  %t568 = load i32, ptr %v134, align 4
  %t569 = add nsw i32 %t568, 1
  store i32 %t569, ptr %v134, align 4
  %t570 = call i32 @"??$direct@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YAHXZ"()
  %t571 = icmp ne i32 %t570, 1
  br i1 %t571, label %L285, label %L286
L285:
  %t572 = load i32, ptr %v133, align 4
  %t573 = icmp eq i32 %t572, 0
  br label %L286
L286:
  %t574 = phi i1 [ false, %L284 ], [ %t573, %L285 ]
  br i1 %t574, label %L287, label %L288
L287:
  %t575 = load i32, ptr %v134, align 4
  store i32 %t575, ptr %v133, align 4
  br label %L288
L288:
  %t576 = load i32, ptr %v134, align 4
  %t577 = add nsw i32 %t576, 1
  store i32 %t577, ptr %v134, align 4
  %t578 = call i32 @"??$passed@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YAHXZ"()
  %t579 = icmp ne i32 %t578, 314
  br i1 %t579, label %L289, label %L290
L289:
  %t580 = load i32, ptr %v133, align 4
  %t581 = icmp eq i32 %t580, 0
  br label %L290
L290:
  %t582 = phi i1 [ false, %L288 ], [ %t581, %L289 ]
  br i1 %t582, label %L291, label %L292
L291:
  %t583 = load i32, ptr %v134, align 4
  store i32 %t583, ptr %v133, align 4
  br label %L292
L292:
  %t584 = load i32, ptr %v134, align 4
  %t585 = add nsw i32 %t584, 1
  store i32 %t585, ptr %v134, align 4
  %t586 = call i32 @"??$returned@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YAHXZ"()
  %t587 = icmp ne i32 %t586, 44
  br i1 %t587, label %L293, label %L294
L293:
  %t588 = load i32, ptr %v133, align 4
  %t589 = icmp eq i32 %t588, 0
  br label %L294
L294:
  %t590 = phi i1 [ false, %L292 ], [ %t589, %L293 ]
  br i1 %t590, label %L295, label %L296
L295:
  %t591 = load i32, ptr %v134, align 4
  store i32 %t591, ptr %v133, align 4
  br label %L296
L296:
  %t592 = load i32, ptr %v134, align 4
  %t593 = add nsw i32 %t592, 1
  store i32 %t593, ptr %v134, align 4
  %t594 = call i32 @"??$bound@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YAHXZ"()
  %t595 = icmp ne i32 %t594, 48
  br i1 %t595, label %L297, label %L298
L297:
  %t596 = load i32, ptr %v133, align 4
  %t597 = icmp eq i32 %t596, 0
  br label %L298
L298:
  %t598 = phi i1 [ false, %L296 ], [ %t597, %L297 ]
  br i1 %t598, label %L299, label %L300
L299:
  %t599 = load i32, ptr %v134, align 4
  store i32 %t599, ptr %v133, align 4
  br label %L300
L300:
  %t600 = load i32, ptr %v134, align 4
  %t601 = add nsw i32 %t600, 1
  store i32 %t601, ptr %v134, align 4
  %t602 = call i32 @"??$direct@UExplicit@@U?$OnlyRvalue@UExplicit@@@@@@YAHXZ"()
  %t603 = icmp ne i32 %t602, 1
  br i1 %t603, label %L301, label %L302
L301:
  %t604 = load i32, ptr %v133, align 4
  %t605 = icmp eq i32 %t604, 0
  br label %L302
L302:
  %t606 = phi i1 [ false, %L300 ], [ %t605, %L301 ]
  br i1 %t606, label %L303, label %L304
L303:
  %t607 = load i32, ptr %v134, align 4
  store i32 %t607, ptr %v133, align 4
  br label %L304
L304:
  %t608 = load i32, ptr %v134, align 4
  %t609 = add nsw i32 %t608, 1
  store i32 %t609, ptr %v134, align 4
  %t610 = call i32 @"??$passed@UExplicit@@U?$OnlyRvalue@UExplicit@@@@@@YAHXZ"()
  %t611 = icmp ne i32 %t610, 48
  br i1 %t611, label %L305, label %L306
L305:
  %t612 = load i32, ptr %v133, align 4
  %t613 = icmp eq i32 %t612, 0
  br label %L306
L306:
  %t614 = phi i1 [ false, %L304 ], [ %t613, %L305 ]
  br i1 %t614, label %L307, label %L308
L307:
  %t615 = load i32, ptr %v134, align 4
  store i32 %t615, ptr %v133, align 4
  br label %L308
L308:
  %t616 = load i32, ptr %v134, align 4
  %t617 = add nsw i32 %t616, 1
  store i32 %t617, ptr %v134, align 4
  %t618 = call i32 @"??$copied@UByValue@@UTwoParts@@@@YAHXZ"()
  %t619 = icmp ne i32 %t618, 22
  br i1 %t619, label %L309, label %L310
L309:
  %t620 = load i32, ptr %v133, align 4
  %t621 = icmp eq i32 %t620, 0
  br label %L310
L310:
  %t622 = phi i1 [ false, %L308 ], [ %t621, %L309 ]
  br i1 %t622, label %L311, label %L312
L311:
  %t623 = load i32, ptr %v134, align 4
  store i32 %t623, ptr %v133, align 4
  br label %L312
L312:
  %t624 = load i32, ptr %v134, align 4
  %t625 = add nsw i32 %t624, 1
  store i32 %t625, ptr %v134, align 4
  %t626 = call i32 @"??$direct@UByValue@@UTwoParts@@@@YAHXZ"()
  %t627 = icmp ne i32 %t626, 1
  br i1 %t627, label %L313, label %L314
L313:
  %t628 = load i32, ptr %v133, align 4
  %t629 = icmp eq i32 %t628, 0
  br label %L314
L314:
  %t630 = phi i1 [ false, %L312 ], [ %t629, %L313 ]
  br i1 %t630, label %L315, label %L316
L315:
  %t631 = load i32, ptr %v134, align 4
  store i32 %t631, ptr %v133, align 4
  br label %L316
L316:
  %t632 = load i32, ptr %v134, align 4
  %t633 = add nsw i32 %t632, 1
  store i32 %t633, ptr %v134, align 4
  %t634 = call i32 @"??$passed@UByValue@@UTwoParts@@@@YAHXZ"()
  %t635 = icmp ne i32 %t634, 160
  br i1 %t635, label %L317, label %L318
L317:
  %t636 = load i32, ptr %v133, align 4
  %t637 = icmp eq i32 %t636, 0
  br label %L318
L318:
  %t638 = phi i1 [ false, %L316 ], [ %t637, %L317 ]
  br i1 %t638, label %L319, label %L320
L319:
  %t639 = load i32, ptr %v134, align 4
  store i32 %t639, ptr %v133, align 4
  br label %L320
L320:
  %t640 = load i32, ptr %v134, align 4
  %t641 = add nsw i32 %t640, 1
  store i32 %t641, ptr %v134, align 4
  %t642 = call i32 @"??$bound@UByValue@@UTwoParts@@@@YAHXZ"()
  %t643 = icmp ne i32 %t642, 27
  br i1 %t643, label %L321, label %L322
L321:
  %t644 = load i32, ptr %v133, align 4
  %t645 = icmp eq i32 %t644, 0
  br label %L322
L322:
  %t646 = phi i1 [ false, %L320 ], [ %t645, %L321 ]
  br i1 %t646, label %L323, label %L324
L323:
  %t647 = load i32, ptr %v134, align 4
  store i32 %t647, ptr %v133, align 4
  br label %L324
L324:
  %t648 = load i32, ptr %v133, align 4
  ret i32 %t648
}

define internal i32 @"??$copied@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UByValuePart@@@@QEAA?AUByValuePart@@XZ"(ptr %v103, ptr sret([1 x i8]) align 1 %m0)
  %t0 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %v104, ptr %m0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$direct@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$GivesPart@UByValuePart@@@@@ByValue@@QEAA@U?$GivesPart@UByValuePart@@@@@Z"(ptr %v110, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$listed@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$GivesPart@UByValuePart@@@@@ByValue@@QEAA@U?$GivesPart@UByValuePart@@@@@Z"(ptr %v116, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$passed@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UByValuePart@@@@QEAA?AUByValuePart@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %m0, ptr %m2)
  call void @"??$take@UByValue@@@@YAXUByValue@@@Z"(ptr %m0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$returned@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UByValue@@U?$GivesPart@UByValuePart@@@@@@YA?AUByValue@@AEAU?$GivesPart@UByValuePart@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UByValue@@U?$GivesPart@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v131 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UByValuePart@@@@QEAA?AUByValuePart@@XZ"(ptr %v131, ptr sret([1 x i8]) align 1 %m0)
  call void @"??$refer@UByValue@@@@YAXAEBUByValue@@@Z"(ptr %m0)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$copied@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UByValuePart@@@@QEAAAEAUByValuePart@@XZ"(ptr %v103)
  %t1 = call ptr @"??0ByValue@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %v104, ptr %m0)
  %t3 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t3
}

define internal i32 @"??$direct@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$GivesPartReference@UByValuePart@@@@@ByValue@@QEAA@U?$GivesPartReference@UByValuePart@@@@@Z"(ptr %v110, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$listed@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$GivesPartReference@UByValuePart@@@@@ByValue@@QEAA@U?$GivesPartReference@UByValuePart@@@@@Z"(ptr %v116, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$passed@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UByValuePart@@@@QEAAAEAUByValuePart@@XZ"(ptr %m1)
  %t1 = call ptr @"??0ByValue@@QEAA@AEBU0@@Z"(ptr %m2, ptr %t0)
  %t2 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %m0, ptr %m2)
  call void @"??$take@UByValue@@@@YAXUByValue@@@Z"(ptr %m0)
  %t3 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t3
}

define internal i32 @"??$returned@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YA?AUByValue@@AEAU?$GivesPartReference@UByValuePart@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YAHXZ"() {
L0:
  %v131 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UByValuePart@@@@QEAAAEAUByValuePart@@XZ"(ptr %v131)
  call void @"??$refer@UByValue@@@@YAXAEBUByValue@@@Z"(ptr %t0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$copied@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesBoth@UByValue@@UByValuePart@@@@QEAAAEAUByValuePart@@XZ"(ptr %v103)
  %t1 = call ptr @"??0ByValue@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %v104, ptr %m0)
  %t3 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t3
}

define internal i32 @"??$direct@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$GivesBoth@UByValue@@UByValuePart@@@@@ByValue@@QEAA@U?$GivesBoth@UByValue@@UByValuePart@@@@@Z"(ptr %v110, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$listed@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$GivesBoth@UByValue@@UByValuePart@@@@@ByValue@@QEAA@U?$GivesBoth@UByValue@@UByValuePart@@@@@Z"(ptr %v116, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$passed@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesBoth@UByValue@@UByValuePart@@@@QEAAAEAUByValuePart@@XZ"(ptr %m1)
  %t1 = call ptr @"??0ByValue@@QEAA@AEBU0@@Z"(ptr %m2, ptr %t0)
  %t2 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %m0, ptr %m2)
  call void @"??$take@UByValue@@@@YAXUByValue@@@Z"(ptr %m0)
  %t3 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t3
}

define internal i32 @"??$returned@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YA?AUByValue@@AEAU?$GivesBoth@UByValue@@UByValuePart@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YAHXZ"() {
L0:
  %v131 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesBoth@UByValue@@UByValuePart@@@@QEAAAEAUByValuePart@@XZ"(ptr %v131)
  call void @"??$refer@UByValue@@@@YAXAEBUByValue@@@Z"(ptr %t0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$copied@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UByValue@@@@QEAA$$QEAUByValue@@XZ"(ptr %v103)
  %t1 = call ptr @"??0ByValue@@QEAA@AEBU0@@Z"(ptr %v104, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$direct@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$GivesRvalue@UByValue@@@@@ByValue@@QEAA@U?$GivesRvalue@UByValue@@@@@Z"(ptr %v110, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$listed@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$GivesRvalue@UByValue@@@@@ByValue@@QEAA@U?$GivesRvalue@UByValue@@@@@Z"(ptr %v116, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$passed@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UByValue@@@@QEAA$$QEAUByValue@@XZ"(ptr %m1)
  %t1 = call ptr @"??0ByValue@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @"??$take@UByValue@@@@YAXUByValue@@@Z"(ptr %m0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$returned@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UByValue@@U?$GivesRvalue@UByValue@@@@@@YA?AUByValue@@AEAU?$GivesRvalue@UByValue@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UByValue@@U?$GivesRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %v131 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UByValue@@@@QEAA$$QEAUByValue@@XZ"(ptr %v131)
  call void @"??$refer@UByValue@@@@YAXAEBUByValue@@@Z"(ptr %t0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$copied@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$OnlyRvalue@UByValue@@@@@ByValue@@QEAA@U?$OnlyRvalue@UByValue@@@@@Z"(ptr %v104, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$direct@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$OnlyRvalue@UByValue@@@@@ByValue@@QEAA@U?$OnlyRvalue@UByValue@@@@@Z"(ptr %v110, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$listed@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0U?$OnlyRvalue@UByValue@@@@@ByValue@@QEAA@U?$OnlyRvalue@UByValue@@@@@Z"(ptr %v116, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$passed@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @"??B?$OnlyRvalue@UByValue@@@@QEHAA?AUByValue@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"??$take@UByValue@@@@YAXUByValue@@@Z"(ptr %m0)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$returned@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YA?AUByValue@@AEAU?$OnlyRvalue@UByValue@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v131 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call ptr @"??$?0U?$OnlyRvalue@UByValue@@@@@ByValue@@QEAA@U?$OnlyRvalue@UByValue@@@@@Z"(ptr %m0, i8 %t0)
  call void @"??$refer@UByValue@@@@YAXAEBUByValue@@@Z"(ptr %m0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$copied@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UByRvaluePart@@@@QEAA?AUByRvaluePart@@XZ"(ptr %v103, ptr sret([1 x i8]) align 1 %m0)
  %t0 = call ptr @"??$?0UByRvaluePart@@@ByRvalue@@QEAA@$$QEBUByRvaluePart@@@Z"(ptr %v104, ptr %m0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$direct@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UByRvaluePart@@@@QEAA?AUByRvaluePart@@XZ"(ptr %v109, ptr sret([1 x i8]) align 1 %m0)
  %t0 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %v110, ptr %m0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$listed@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UByRvaluePart@@@@QEAA?AUByRvaluePart@@XZ"(ptr %v115, ptr sret([1 x i8]) align 1 %m0)
  %t0 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %v116, ptr %m0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$passed@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UByRvaluePart@@@@QEAA?AUByRvaluePart@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call ptr @"??$?0UByRvaluePart@@@ByRvalue@@QEAA@$$QEBUByRvaluePart@@@Z"(ptr %m0, ptr %m2)
  call void @"??$take@UByRvalue@@@@YAXUByRvalue@@@Z"(ptr %m0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$returned@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YA?AUByRvalue@@AEAU?$GivesPart@UByRvaluePart@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v131 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UByRvaluePart@@@@QEAA?AUByRvaluePart@@XZ"(ptr %v131, ptr sret([1 x i8]) align 1 %m0)
  call void @"??$refer@UByRvalue@@@@YAXAEBUByRvalue@@@Z"(ptr %m0)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$copied@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %v103)
  %t1 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %v104, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$direct@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %v109)
  %t1 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %v110, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$listed@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %v115)
  %t1 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %v116, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$passed@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %m1)
  %t1 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @"??$take@UByRvalue@@@@YAXUByRvalue@@@Z"(ptr %m0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$returned@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YA?AUByRvalue@@AEAU?$GivesPartReference@UByRvaluePart@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v131 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %v131)
  call void @"??$refer@UByRvalue@@@@YAXAEBUByRvalue@@@Z"(ptr %t0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$copied@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesBoth@UByRvalue@@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %v103)
  %t1 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %v104, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$direct@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  call void @"??B?$GivesBoth@UByRvalue@@UByRvaluePart@@@@QEBA?AUByRvalue@@XZ"(ptr %v109, ptr sret([1 x i8]) align 1 %v110)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$listed@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  call void @"??B?$GivesBoth@UByRvalue@@UByRvaluePart@@@@QEBA?AUByRvalue@@XZ"(ptr %v115, ptr sret([1 x i8]) align 1 %v116)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$passed@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesBoth@UByRvalue@@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %m1)
  %t1 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @"??$take@UByRvalue@@@@YAXUByRvalue@@@Z"(ptr %m0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$returned@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YA?AUByRvalue@@AEAU?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YAHXZ"() {
L0:
  %v131 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesBoth@UByRvalue@@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %v131)
  call void @"??$refer@UByRvalue@@@@YAXAEBUByRvalue@@@Z"(ptr %t0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$copied@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"() {
L0:
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UByRvalue@@@@QEAA$$QEAUByRvalue@@XZ"(ptr %v103)
  %t1 = call ptr @"??$?0UByRvalue@@@ByRvalue@@QEAA@$$QEBU0@@Z"(ptr %v104, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$direct@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"() {
L0:
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UByRvalue@@@@QEAA$$QEAUByRvalue@@XZ"(ptr %v109)
  %t1 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %v110, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$listed@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"() {
L0:
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UByRvalue@@@@QEAA$$QEAUByRvalue@@XZ"(ptr %v115)
  %t1 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %v116, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$passed@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UByRvalue@@@@QEAA$$QEAUByRvalue@@XZ"(ptr %m1)
  %t1 = call ptr @"??$?0UByRvalue@@@ByRvalue@@QEAA@$$QEBU0@@Z"(ptr %m0, ptr %t0)
  call void @"??$take@UByRvalue@@@@YAXUByRvalue@@@Z"(ptr %m0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$returned@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YA?AUByRvalue@@AEAU?$GivesRvalue@UByRvalue@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YAHXZ"() {
L0:
  %v131 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UByRvalue@@@@QEAA$$QEAUByRvalue@@XZ"(ptr %v131)
  call void @"??$refer@UByRvalue@@@@YAXAEBUByRvalue@@@Z"(ptr %t0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$passed@UByRvalue@@U?$OnlyRvalue@UByRvalue@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @"??B?$OnlyRvalue@UByRvalue@@@@QEHAA?AUByRvalue@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"??$take@UByRvalue@@@@YAXUByRvalue@@@Z"(ptr %m0)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$copied@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UExplicitPart@@@@QEAA?AUExplicitPart@@XZ"(ptr %v103, ptr sret([1 x i8]) align 1 %m0)
  %t0 = call ptr @"??0Explicit@@QEAA@AEBU0@@Z"(ptr %v104, ptr %m0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$direct@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0U?$GivesPart@UExplicitPart@@@@@Explicit@@QEAA@AEAU?$GivesPart@UExplicitPart@@@@@Z"(ptr %v110, ptr %v109)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$passed@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UExplicitPart@@@@QEAA?AUExplicitPart@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call ptr @"??0Explicit@@QEAA@AEBU0@@Z"(ptr %m0, ptr %m2)
  call void @"??$take@UExplicit@@@@YAXUExplicit@@@Z"(ptr %m0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$returned@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YA?AUExplicit@@AEAU?$GivesPart@UExplicitPart@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v131 = alloca [1 x i8], align 1
  call void @"??B?$GivesPart@UExplicitPart@@@@QEAA?AUExplicitPart@@XZ"(ptr %v131, ptr sret([1 x i8]) align 1 %m0)
  call void @"??$refer@UExplicit@@@@YAXAEBUExplicit@@@Z"(ptr %m0)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$copied@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ"(ptr %v103)
  %t1 = call ptr @"??$?0UExplicitPart@@@Explicit@@QEAA@AEAUExplicitPart@@@Z"(ptr %v104, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$direct@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0U?$GivesPartReference@UExplicitPart@@@@@Explicit@@QEAA@AEAU?$GivesPartReference@UExplicitPart@@@@@Z"(ptr %v110, ptr %v109)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$passed@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ"(ptr %m1)
  %t1 = call ptr @"??$?0UExplicitPart@@@Explicit@@QEAA@AEAUExplicitPart@@@Z"(ptr %m0, ptr %t0)
  call void @"??$take@UExplicit@@@@YAXUExplicit@@@Z"(ptr %m0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$returned@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YA?AUExplicit@@AEAU?$GivesPartReference@UExplicitPart@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %v131 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesPartReference@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ"(ptr %v131)
  call void @"??$refer@UExplicit@@@@YAXAEBUExplicit@@@Z"(ptr %t0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$copied@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesBoth@UExplicit@@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ"(ptr %v103)
  %t1 = call ptr @"??$?0UExplicitPart@@@Explicit@@QEAA@AEAUExplicitPart@@@Z"(ptr %v104, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$direct@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0U?$GivesBoth@UExplicit@@UExplicitPart@@@@@Explicit@@QEAA@AEAU?$GivesBoth@UExplicit@@UExplicitPart@@@@@Z"(ptr %v110, ptr %v109)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$passed@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesBoth@UExplicit@@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ"(ptr %m1)
  %t1 = call ptr @"??$?0UExplicitPart@@@Explicit@@QEAA@AEAUExplicitPart@@@Z"(ptr %m0, ptr %t0)
  call void @"??$take@UExplicit@@@@YAXUExplicit@@@Z"(ptr %m0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$returned@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YA?AUExplicit@@AEAU?$GivesBoth@UExplicit@@UExplicitPart@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YAHXZ"() {
L0:
  %v131 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesBoth@UExplicit@@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ"(ptr %v131)
  call void @"??$refer@UExplicit@@@@YAXAEBUExplicit@@@Z"(ptr %t0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$copied@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YAHXZ"() {
L0:
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UExplicit@@@@QEAA$$QEAUExplicit@@XZ"(ptr %v103)
  %t1 = call ptr @"??0Explicit@@QEAA@AEBU0@@Z"(ptr %v104, ptr %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$direct@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YAHXZ"() {
L0:
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0U?$GivesRvalue@UExplicit@@@@@Explicit@@QEAA@AEAU?$GivesRvalue@UExplicit@@@@@Z"(ptr %v110, ptr %v109)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$passed@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UExplicit@@@@QEAA$$QEAUExplicit@@XZ"(ptr %m1)
  %t1 = call ptr @"??0Explicit@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @"??$take@UExplicit@@@@YAXUExplicit@@@Z"(ptr %m0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$returned@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YAHXZ"() {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i8], align 1
  call void @"??$make@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YA?AUExplicit@@AEAU?$GivesRvalue@UExplicit@@@@@Z"(ptr sret([1 x i8]) align 1 %v126, ptr %v125)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$bound@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YAHXZ"() {
L0:
  %v131 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$GivesRvalue@UExplicit@@@@QEAA$$QEAUExplicit@@XZ"(ptr %v131)
  call void @"??$refer@UExplicit@@@@YAXAEBUExplicit@@@Z"(ptr %t0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$direct@UExplicit@@U?$OnlyRvalue@UExplicit@@@@@@YAHXZ"() {
L0:
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0U?$OnlyRvalue@UExplicit@@@@@Explicit@@QEAA@AEAU?$OnlyRvalue@UExplicit@@@@@Z"(ptr %v110, ptr %v109)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$passed@UExplicit@@U?$OnlyRvalue@UExplicit@@@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @"??B?$OnlyRvalue@UExplicit@@@@QEHAA?AUExplicit@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"??$take@UExplicit@@@@YAXUExplicit@@@Z"(ptr %m0)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"??$copied@UByValue@@UTwoParts@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  call void @"??BTwoParts@@QEAA?AUByValuePart@@XZ"(ptr %v103, ptr sret([1 x i8]) align 1 %m0)
  %t0 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %v104, ptr %m0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$direct@UByValue@@UTwoParts@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0UTwoParts@@@ByValue@@QEAA@UTwoParts@@@Z"(ptr %v110, i8 %t0)
  %t2 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t2
}

define internal i32 @"??$passed@UByValue@@UTwoParts@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @"??BTwoParts@@QEAA?AUByValuePart@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %m0, ptr %m2)
  call void @"??$take@UByValue@@@@YAXUByValue@@@Z"(ptr %m0)
  %t1 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t1
}

define internal i32 @"??$bound@UByValue@@UTwoParts@@@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v131 = alloca [1 x i8], align 1
  call void @"??BTwoParts@@QEAA?AUByValuePart@@XZ"(ptr %v131, ptr sret([1 x i8]) align 1 %m0)
  call void @"??$refer@UByValue@@@@YAXAEBUByValue@@@Z"(ptr %m0)
  %t0 = call i32 @"?seen@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local void @"??B?$GivesPart@UByValuePart@@@@QEAA?AUByValuePart@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 3)
  ret void
}

$"??B?$GivesPart@UByValuePart@@@@QEAA?AUByValuePart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z" = comdat any

define internal i32 @"?seen@@YAHXZ"() {
L0:
  %v15 = alloca i32, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  store i32 %t0, ptr %v15, align 4
  store i32 0, ptr @"?h@@3HA", align 4
  %t1 = load i32, ptr %v15, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??$?0U?$GivesPart@UByValuePart@@@@@ByValue@@QEAA@U?$GivesPart@UByValuePart@@@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$GivesPart@UByValuePart@@@@@ByValue@@QEAA@U?$GivesPart@UByValuePart@@@@@Z" = comdat any

define internal void @"??$take@UByValue@@@@YAXUByValue@@@Z"(ptr %a0) {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret void
}

define internal void @"??$make@UByValue@@U?$GivesPart@UByValuePart@@@@@@YA?AUByValue@@AEAU?$GivesPart@UByValuePart@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  call void @"??B?$GivesPart@UByValuePart@@@@QEAA?AUByValuePart@@XZ"(ptr %t0, ptr sret([1 x i8]) align 1 %m0)
  %t1 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %ret, ptr %m0)
  ret void
}

define internal void @"??$refer@UByValue@@@@YAXAEBUByValue@@@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret void
}

define linkonce_odr dso_local ptr @"??B?$GivesPartReference@UByValuePart@@@@QEAAAEAUByValuePart@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  %t0 = call ptr @"??$kept@UByValuePart@@@@YAAEAUByValuePart@@XZ"()
  ret ptr %t0
}

$"??B?$GivesPartReference@UByValuePart@@@@QEAAAEAUByValuePart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0ByValue@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 2)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0ByValue@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$GivesPartReference@UByValuePart@@@@@ByValue@@QEAA@U?$GivesPartReference@UByValuePart@@@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$GivesPartReference@UByValuePart@@@@@ByValue@@QEAA@U?$GivesPartReference@UByValuePart@@@@@Z" = comdat any

define internal void @"??$make@UByValue@@U?$GivesPartReference@UByValuePart@@@@@@YA?AUByValue@@AEAU?$GivesPartReference@UByValuePart@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = call ptr @"??B?$GivesPartReference@UByValuePart@@@@QEAAAEAUByValuePart@@XZ"(ptr %t0)
  %t2 = call ptr @"??0ByValue@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t1)
  %t3 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %ret, ptr %m0)
  ret void
}

define linkonce_odr dso_local ptr @"??B?$GivesBoth@UByValue@@UByValuePart@@@@QEAAAEAUByValuePart@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  %t0 = call ptr @"??$kept@UByValuePart@@@@YAAEAUByValuePart@@XZ"()
  ret ptr %t0
}

$"??B?$GivesBoth@UByValue@@UByValuePart@@@@QEAAAEAUByValuePart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$GivesBoth@UByValue@@UByValuePart@@@@@ByValue@@QEAA@U?$GivesBoth@UByValue@@UByValuePart@@@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$GivesBoth@UByValue@@UByValuePart@@@@@ByValue@@QEAA@U?$GivesBoth@UByValue@@UByValuePart@@@@@Z" = comdat any

define internal void @"??$make@UByValue@@U?$GivesBoth@UByValue@@UByValuePart@@@@@@YA?AUByValue@@AEAU?$GivesBoth@UByValue@@UByValuePart@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = call ptr @"??B?$GivesBoth@UByValue@@UByValuePart@@@@QEAAAEAUByValuePart@@XZ"(ptr %t0)
  %t2 = call ptr @"??0ByValue@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t1)
  %t3 = call ptr @"??$?0UByValuePart@@@ByValue@@QEAA@UByValuePart@@@Z"(ptr %ret, ptr %m0)
  ret void
}

define linkonce_odr dso_local ptr @"??B?$GivesRvalue@UByValue@@@@QEAA$$QEAUByValue@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  %t0 = call ptr @"??$kept@UByValue@@@@YAAEAUByValue@@XZ"()
  ret ptr %t0
}

$"??B?$GivesRvalue@UByValue@@@@QEAA$$QEAUByValue@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$GivesRvalue@UByValue@@@@@ByValue@@QEAA@U?$GivesRvalue@UByValue@@@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$GivesRvalue@UByValue@@@@@ByValue@@QEAA@U?$GivesRvalue@UByValue@@@@@Z" = comdat any

define internal void @"??$make@UByValue@@U?$GivesRvalue@UByValue@@@@@@YA?AUByValue@@AEAU?$GivesRvalue@UByValue@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = call ptr @"??B?$GivesRvalue@UByValue@@@@QEAA$$QEAUByValue@@XZ"(ptr %t0)
  %t2 = call ptr @"??0ByValue@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define linkonce_odr dso_local ptr @"??$?0U?$OnlyRvalue@UByValue@@@@@ByValue@@QEAA@U?$OnlyRvalue@UByValue@@@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$OnlyRvalue@UByValue@@@@@ByValue@@QEAA@U?$OnlyRvalue@UByValue@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??B?$OnlyRvalue@UByValue@@@@QEHAA?AUByValue@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret void
}

$"??B?$OnlyRvalue@UByValue@@@@QEHAA?AUByValue@@XZ" = comdat any

define internal void @"??$make@UByValue@@U?$OnlyRvalue@UByValue@@@@@@YA?AUByValue@@AEAU?$OnlyRvalue@UByValue@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"??$?0U?$OnlyRvalue@UByValue@@@@@ByValue@@QEAA@U?$OnlyRvalue@UByValue@@@@@Z"(ptr %ret, i8 %t1)
  ret void
}

define linkonce_odr dso_local void @"??B?$GivesPart@UByRvaluePart@@@@QEAA?AUByRvaluePart@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 3)
  ret void
}

$"??B?$GivesPart@UByRvaluePart@@@@QEAA?AUByRvaluePart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UByRvaluePart@@@ByRvalue@@QEAA@$$QEBUByRvaluePart@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UByRvaluePart@@@ByRvalue@@QEAA@$$QEBUByRvaluePart@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 2)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0ByRvalue@@QEAA@AEBU0@@Z" = comdat any

define internal void @"??$take@UByRvalue@@@@YAXUByRvalue@@@Z"(ptr %a0) {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret void
}

define internal void @"??$make@UByRvalue@@U?$GivesPart@UByRvaluePart@@@@@@YA?AUByRvalue@@AEAU?$GivesPart@UByRvaluePart@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  call void @"??B?$GivesPart@UByRvaluePart@@@@QEAA?AUByRvaluePart@@XZ"(ptr %t0, ptr sret([1 x i8]) align 1 %m0)
  %t1 = call ptr @"??$?0UByRvaluePart@@@ByRvalue@@QEAA@$$QEBUByRvaluePart@@@Z"(ptr %ret, ptr %m0)
  ret void
}

define internal void @"??$refer@UByRvalue@@@@YAXAEBUByRvalue@@@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret void
}

define linkonce_odr dso_local ptr @"??B?$GivesPartReference@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  %t0 = call ptr @"??$kept@UByRvaluePart@@@@YAAEAUByRvaluePart@@XZ"()
  ret ptr %t0
}

$"??B?$GivesPartReference@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ" = comdat any

define internal void @"??$make@UByRvalue@@U?$GivesPartReference@UByRvaluePart@@@@@@YA?AUByRvalue@@AEAU?$GivesPartReference@UByRvaluePart@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = call ptr @"??B?$GivesPartReference@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %t0)
  %t2 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define linkonce_odr dso_local ptr @"??B?$GivesBoth@UByRvalue@@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  %t0 = call ptr @"??$kept@UByRvaluePart@@@@YAAEAUByRvaluePart@@XZ"()
  ret ptr %t0
}

$"??B?$GivesBoth@UByRvalue@@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$GivesBoth@UByRvalue@@UByRvaluePart@@@@QEBA?AUByRvalue@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 5)
  ret void
}

$"??B?$GivesBoth@UByRvalue@@UByRvaluePart@@@@QEBA?AUByRvalue@@XZ" = comdat any

define internal void @"??$make@UByRvalue@@U?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@@YA?AUByRvalue@@AEAU?$GivesBoth@UByRvalue@@UByRvaluePart@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = call ptr @"??B?$GivesBoth@UByRvalue@@UByRvaluePart@@@@QEAAAEAUByRvaluePart@@XZ"(ptr %t0)
  %t2 = call ptr @"??0ByRvalue@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define linkonce_odr dso_local ptr @"??B?$GivesRvalue@UByRvalue@@@@QEAA$$QEAUByRvalue@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  %t0 = call ptr @"??$kept@UByRvalue@@@@YAAEAUByRvalue@@XZ"()
  ret ptr %t0
}

$"??B?$GivesRvalue@UByRvalue@@@@QEAA$$QEAUByRvalue@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UByRvalue@@@ByRvalue@@QEAA@$$QEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UByRvalue@@@ByRvalue@@QEAA@$$QEBU0@@Z" = comdat any

define internal void @"??$make@UByRvalue@@U?$GivesRvalue@UByRvalue@@@@@@YA?AUByRvalue@@AEAU?$GivesRvalue@UByRvalue@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = call ptr @"??B?$GivesRvalue@UByRvalue@@@@QEAA$$QEAUByRvalue@@XZ"(ptr %t0)
  %t2 = call ptr @"??$?0UByRvalue@@@ByRvalue@@QEAA@$$QEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define linkonce_odr dso_local void @"??B?$OnlyRvalue@UByRvalue@@@@QEHAA?AUByRvalue@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret void
}

$"??B?$OnlyRvalue@UByRvalue@@@@QEHAA?AUByRvalue@@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$GivesPart@UExplicitPart@@@@QEAA?AUExplicitPart@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 3)
  ret void
}

$"??B?$GivesPart@UExplicitPart@@@@QEAA?AUExplicitPart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Explicit@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 2)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Explicit@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$GivesPart@UExplicitPart@@@@@Explicit@@QEAA@AEAU?$GivesPart@UExplicitPart@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$GivesPart@UExplicitPart@@@@@Explicit@@QEAA@AEAU?$GivesPart@UExplicitPart@@@@@Z" = comdat any

define internal void @"??$take@UExplicit@@@@YAXUExplicit@@@Z"(ptr %a0) {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret void
}

define internal void @"??$make@UExplicit@@U?$GivesPart@UExplicitPart@@@@@@YA?AUExplicit@@AEAU?$GivesPart@UExplicitPart@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  call void @"??B?$GivesPart@UExplicitPart@@@@QEAA?AUExplicitPart@@XZ"(ptr %t0, ptr sret([1 x i8]) align 1 %m0)
  %t1 = call ptr @"??0Explicit@@QEAA@AEBU0@@Z"(ptr %ret, ptr %m0)
  ret void
}

define internal void @"??$refer@UExplicit@@@@YAXAEBUExplicit@@@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret void
}

define linkonce_odr dso_local ptr @"??B?$GivesPartReference@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  %t0 = call ptr @"??$kept@UExplicitPart@@@@YAAEAUExplicitPart@@XZ"()
  ret ptr %t0
}

$"??B?$GivesPartReference@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UExplicitPart@@@Explicit@@QEAA@AEAUExplicitPart@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UExplicitPart@@@Explicit@@QEAA@AEAUExplicitPart@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$GivesPartReference@UExplicitPart@@@@@Explicit@@QEAA@AEAU?$GivesPartReference@UExplicitPart@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$GivesPartReference@UExplicitPart@@@@@Explicit@@QEAA@AEAU?$GivesPartReference@UExplicitPart@@@@@Z" = comdat any

define internal void @"??$make@UExplicit@@U?$GivesPartReference@UExplicitPart@@@@@@YA?AUExplicit@@AEAU?$GivesPartReference@UExplicitPart@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = call ptr @"??B?$GivesPartReference@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ"(ptr %t0)
  %t2 = call ptr @"??$?0UExplicitPart@@@Explicit@@QEAA@AEAUExplicitPart@@@Z"(ptr %ret, ptr %t1)
  ret void
}

define linkonce_odr dso_local ptr @"??B?$GivesBoth@UExplicit@@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  %t0 = call ptr @"??$kept@UExplicitPart@@@@YAAEAUExplicitPart@@XZ"()
  ret ptr %t0
}

$"??B?$GivesBoth@UExplicit@@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$GivesBoth@UExplicit@@UExplicitPart@@@@@Explicit@@QEAA@AEAU?$GivesBoth@UExplicit@@UExplicitPart@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$GivesBoth@UExplicit@@UExplicitPart@@@@@Explicit@@QEAA@AEAU?$GivesBoth@UExplicit@@UExplicitPart@@@@@Z" = comdat any

define internal void @"??$make@UExplicit@@U?$GivesBoth@UExplicit@@UExplicitPart@@@@@@YA?AUExplicit@@AEAU?$GivesBoth@UExplicit@@UExplicitPart@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = call ptr @"??B?$GivesBoth@UExplicit@@UExplicitPart@@@@QEAAAEAUExplicitPart@@XZ"(ptr %t0)
  %t2 = call ptr @"??$?0UExplicitPart@@@Explicit@@QEAA@AEAUExplicitPart@@@Z"(ptr %ret, ptr %t1)
  ret void
}

define linkonce_odr dso_local ptr @"??B?$GivesRvalue@UExplicit@@@@QEAA$$QEAUExplicit@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  %t0 = call ptr @"??$kept@UExplicit@@@@YAAEAUExplicit@@XZ"()
  ret ptr %t0
}

$"??B?$GivesRvalue@UExplicit@@@@QEAA$$QEAUExplicit@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$GivesRvalue@UExplicit@@@@@Explicit@@QEAA@AEAU?$GivesRvalue@UExplicit@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$GivesRvalue@UExplicit@@@@@Explicit@@QEAA@AEAU?$GivesRvalue@UExplicit@@@@@Z" = comdat any

define internal void @"??$make@UExplicit@@U?$GivesRvalue@UExplicit@@@@@@YA?AUExplicit@@AEAU?$GivesRvalue@UExplicit@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = call ptr @"??B?$GivesRvalue@UExplicit@@@@QEAA$$QEAUExplicit@@XZ"(ptr %t0)
  %t2 = call ptr @"??0Explicit@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define linkonce_odr dso_local ptr @"??$?0U?$OnlyRvalue@UExplicit@@@@@Explicit@@QEAA@AEAU?$OnlyRvalue@UExplicit@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$OnlyRvalue@UExplicit@@@@@Explicit@@QEAA@AEAU?$OnlyRvalue@UExplicit@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??B?$OnlyRvalue@UExplicit@@@@QEHAA?AUExplicit@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret void
}

$"??B?$OnlyRvalue@UExplicit@@@@QEHAA?AUExplicit@@XZ" = comdat any

define linkonce_odr dso_local void @"??BTwoParts@@QEAA?AUByValuePart@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 3)
  ret void
}

$"??BTwoParts@@QEAA?AUByValuePart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UTwoParts@@@ByValue@@QEAA@UTwoParts@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UTwoParts@@@ByValue@@QEAA@UTwoParts@@@Z" = comdat any

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define linkonce_odr dso_local ptr @"??$kept@UByValuePart@@@@YAAEAUByValuePart@@XZ"() comdat {
L0:
  ret ptr @"?one@?1???$kept@UByValuePart@@@@YAAEAUByValuePart@@XZ@4U1@A"
}

$"??$kept@UByValuePart@@@@YAAEAUByValuePart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$kept@UByValue@@@@YAAEAUByValue@@XZ"() comdat {
L0:
  ret ptr @"?one@?1???$kept@UByValue@@@@YAAEAUByValue@@XZ@4U1@A"
}

$"??$kept@UByValue@@@@YAAEAUByValue@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$kept@UByRvaluePart@@@@YAAEAUByRvaluePart@@XZ"() comdat {
L0:
  ret ptr @"?one@?1???$kept@UByRvaluePart@@@@YAAEAUByRvaluePart@@XZ@4U1@A"
}

$"??$kept@UByRvaluePart@@@@YAAEAUByRvaluePart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$kept@UByRvalue@@@@YAAEAUByRvalue@@XZ"() comdat {
L0:
  ret ptr @"?one@?1???$kept@UByRvalue@@@@YAAEAUByRvalue@@XZ@4U1@A"
}

$"??$kept@UByRvalue@@@@YAAEAUByRvalue@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$kept@UExplicitPart@@@@YAAEAUExplicitPart@@XZ"() comdat {
L0:
  ret ptr @"?one@?1???$kept@UExplicitPart@@@@YAAEAUExplicitPart@@XZ@4U1@A"
}

$"??$kept@UExplicitPart@@@@YAAEAUExplicitPart@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$kept@UExplicit@@@@YAAEAUExplicit@@XZ"() comdat {
L0:
  ret ptr @"?one@?1???$kept@UExplicit@@@@YAAEAUExplicit@@XZ@4U1@A"
}

$"??$kept@UExplicit@@@@YAAEAUExplicit@@XZ" = comdat any

$"?one@?1???$kept@UByValuePart@@@@YAAEAUByValuePart@@XZ@4U1@A" = comdat any

@"?one@?1???$kept@UByValuePart@@@@YAAEAUByValuePart@@XZ@4U1@A" = linkonce_odr dso_local global [1 x i8] c"\00", comdat, align 1

$"?one@?1???$kept@UByValue@@@@YAAEAUByValue@@XZ@4U1@A" = comdat any

@"?one@?1???$kept@UByValue@@@@YAAEAUByValue@@XZ@4U1@A" = linkonce_odr dso_local global [1 x i8] c"\00", comdat, align 1

$"?one@?1???$kept@UByRvaluePart@@@@YAAEAUByRvaluePart@@XZ@4U1@A" = comdat any

@"?one@?1???$kept@UByRvaluePart@@@@YAAEAUByRvaluePart@@XZ@4U1@A" = linkonce_odr dso_local global [1 x i8] c"\00", comdat, align 1

$"?one@?1???$kept@UByRvalue@@@@YAAEAUByRvalue@@XZ@4U1@A" = comdat any

@"?one@?1???$kept@UByRvalue@@@@YAAEAUByRvalue@@XZ@4U1@A" = linkonce_odr dso_local global [1 x i8] c"\00", comdat, align 1

$"?one@?1???$kept@UExplicitPart@@@@YAAEAUExplicitPart@@XZ@4U1@A" = comdat any

@"?one@?1???$kept@UExplicitPart@@@@YAAEAUExplicitPart@@XZ@4U1@A" = linkonce_odr dso_local global [1 x i8] c"\00", comdat, align 1

$"?one@?1???$kept@UExplicit@@@@YAAEAUExplicit@@XZ@4U1@A" = comdat any

@"?one@?1???$kept@UExplicit@@@@YAAEAUExplicit@@XZ@4U1@A" = linkonce_odr dso_local global [1 x i8] c"\00", comdat, align 1

