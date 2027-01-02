target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?table@@3QB_MB" = internal constant [3 x i128] [i128 5907251797063549010974636937052160, i128 18446744073709551615, i128 340282366920938463463374607431768211455], align 16

define dso_local i32 @"?sw@@YAH_M@Z"(ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i128, ptr %t0, align 16
  switch i128 %t1, label %L7 [
    i128 1, label %L2
    i128 18446744073709551616, label %L3
    i128 18446744073709551617, label %L4
    i128 18446744073709551615, label %L5
    i128 340282366920938463463374607431768211455, label %L6
  ]
L2:
  ret i32 1
L3:
  ret i32 2
L4:
  ret i32 3
L5:
  ret i32 4
L6:
  ret i32 5
L7:
  ret i32 9
L1:
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 16
  %m1 = alloca [16 x i8], align 16
  %m2 = alloca [16 x i8], align 16
  %m3 = alloca [16 x i8], align 16
  %m4 = alloca [16 x i8], align 16
  %m5 = alloca [16 x i8], align 16
  %m6 = alloca [16 x i8], align 16
  %m7 = alloca [16 x i8], align 16
  %m8 = alloca [16 x i8], align 16
  %m9 = alloca [16 x i8], align 16
  %m10 = alloca [16 x i8], align 16
  %m11 = alloca [16 x i8], align 16
  %t0 = call <2 x i64> @"?get@?$U@$0BAAAAAAAAAAAAAAAA@@@SA_MXZ"()
  store <2 x i64> %t0, ptr %m0, align 16
  %t1 = load i128, ptr %m0, align 16
  %t2 = sext i32 1 to i128
  %t3 = sext i32 64 to i128
  %t4 = shl i128 %t2, %t3
  %t5 = icmp ne i128 %t1, %t4
  br i1 %t5, label %L2, label %L1
L1:
  %t6 = call <2 x i64> @"?get@?$U@$0PPPPPPPPPPPPPPPP@@@SA_MXZ"()
  store <2 x i64> %t6, ptr %m1, align 16
  %t7 = load i128, ptr %m1, align 16
  %t8 = sub nsw i32 0, 1
  %t9 = sext i32 %t8 to i64
  %t10 = zext i64 %t9 to i128
  %t11 = icmp ne i128 %t7, %t10
  br label %L2
L2:
  %t12 = phi i1 [ true, %L0 ], [ %t11, %L1 ]
  br i1 %t12, label %L4, label %L3
L3:
  %t13 = call <2 x i64> @"?get@?$U@$0?0@@SA_MXZ"()
  store <2 x i64> %t13, ptr %m2, align 16
  %t14 = load i128, ptr %m2, align 16
  %t15 = sext i32 0 to i128
  %t16 = xor i128 %t15, -1
  %t17 = icmp ne i128 %t14, %t16
  br label %L4
L4:
  %t18 = phi i1 [ true, %L2 ], [ %t17, %L3 ]
  br i1 %t18, label %L5, label %L6
L5:
  ret i32 1
L6:
  %t19 = call <2 x i64> @"?get@?$I@$0?BAAAAAAAAAAAAAAAAAAAAAAAAA@@@SA_LXZ"()
  store <2 x i64> %t19, ptr %m3, align 16
  %t20 = load i128, ptr %m3, align 16
  %t21 = sext i32 1 to i128
  %t22 = sext i32 100 to i128
  %t23 = shl i128 %t21, %t22
  %t24 = sub nsw i128 0, %t23
  %t25 = icmp ne i128 %t20, %t24
  br i1 %t25, label %L8, label %L7
L7:
  %t26 = call <2 x i64> @"?get@?$I@$0PPPPPPPPPPPPPPPP@@@SA_LXZ"()
  store <2 x i64> %t26, ptr %m4, align 16
  %t27 = load i128, ptr %m4, align 16
  %t28 = sub nsw i32 0, 1
  %t29 = sext i32 %t28 to i64
  %t30 = zext i64 %t29 to i128
  %t31 = icmp ne i128 %t27, %t30
  br label %L8
L8:
  %t32 = phi i1 [ true, %L6 ], [ %t31, %L7 ]
  br i1 %t32, label %L10, label %L9
L9:
  %t33 = call <2 x i64> @"?get@?$I@$0?0@@SA_LXZ"()
  store <2 x i64> %t33, ptr %m5, align 16
  %t34 = load i128, ptr %m5, align 16
  %t35 = sub nsw i32 0, 1
  %t36 = sext i32 %t35 to i128
  %t37 = icmp ne i128 %t34, %t36
  br label %L10
L10:
  %t38 = phi i1 [ true, %L8 ], [ %t37, %L9 ]
  br i1 %t38, label %L11, label %L12
L11:
  ret i32 2
L12:
  %t39 = call i32 @"??$a@$M_M0?0@@YAHXZ"()
  %t40 = icmp ne i32 %t39, 1601
  br i1 %t40, label %L14, label %L13
L13:
  %t41 = call i32 @"??$a@$M_L0?4@@YAHXZ"()
  %t42 = icmp ne i32 %t41, 1600
  br label %L14
L14:
  %t43 = phi i1 [ true, %L12 ], [ %t42, %L13 ]
  br i1 %t43, label %L16, label %L15
L15:
  %t44 = call i32 @"??$a@$M_M0BAAAAAAAAAAAAAAAA@@@YAHXZ"()
  %t45 = icmp ne i32 %t44, 1601
  br label %L16
L16:
  %t46 = phi i1 [ true, %L14 ], [ %t45, %L15 ]
  br i1 %t46, label %L17, label %L18
L17:
  ret i32 3
L18:
  %t47 = call i32 @"??$top@$0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@@@YAHXZ"()
  %t48 = icmp ne i32 %t47, 4660
  br i1 %t48, label %L20, label %L19
L19:
  %t49 = call i32 @"??$top@$0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@@@YAHXZ"()
  %t50 = icmp ne i32 %t49, 1053236
  br label %L20
L20:
  %t51 = phi i1 [ true, %L18 ], [ %t50, %L19 ]
  br i1 %t51, label %L21, label %L22
L21:
  ret i32 4
L22:
  %t52 = sub nsw i32 0, 1
  %t53 = sext i32 %t52 to i64
  %t54 = zext i64 %t53 to i128
  %t55 = icmp ne i128 18446744073709551615, %t54
  br i1 %t55, label %L24, label %L23
L23:
  %t56 = sext i32 3 to i128
  %t57 = sext i32 90 to i128
  %t58 = shl i128 %t56, %t57
  %t59 = sub nsw i128 0, %t58
  %t60 = icmp ne i128 -3713820117856140824697372672, %t59
  br label %L24
L24:
  %t61 = phi i1 [ true, %L22 ], [ %t60, %L23 ]
  br i1 %t61, label %L25, label %L26
L25:
  ret i32 5
L26:
  %t62 = call i32 @"?p@?$C@$2US@@_M0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@@SAHXZ"()
  %t63 = mul nsw i32 4660, 100
  %t64 = add nsw i32 %t63, 1
  %t65 = icmp ne i32 %t62, %t64
  br i1 %t65, label %L28, label %L27
L27:
  %t66 = call i32 @"?p@?$C@$2US@@_M0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@@SAHXZ"()
  %t67 = mul nsw i32 1053236, 100
  %t68 = add nsw i32 %t67, 1
  %t69 = icmp ne i32 %t66, %t68
  br label %L28
L28:
  %t70 = phi i1 [ true, %L26 ], [ %t69, %L27 ]
  br i1 %t70, label %L29, label %L30
L29:
  ret i32 6
L30:
  %t71 = call i32 @"??$ee@$0PPPPPPPPPPPPPPPP@@@YAHXZ"()
  %t72 = sub nsw i32 0, 1
  %t73 = icmp ne i32 %t71, %t72
  br i1 %t73, label %L32, label %L31
L31:
  %t74 = call i32 @"??$ee@$0BAAAAAAAAAAAAAAAA@@@YAHXZ"()
  %t75 = icmp ne i32 %t74, 10
  br label %L32
L32:
  %t76 = phi i1 [ true, %L30 ], [ %t75, %L31 ]
  br i1 %t76, label %L34, label %L33
L33:
  %t77 = icmp slt i128 -2, -1
  %t78 = zext i1 %t77 to i32
  %t79 = icmp ne i32 %t78, 1
  br label %L34
L34:
  %t80 = phi i1 [ true, %L32 ], [ %t79, %L33 ]
  br i1 %t80, label %L36, label %L35
L35:
  %t81 = sext i32 0 to i128
  %t82 = icmp ne i128 0, %t81
  br label %L36
L36:
  %t83 = phi i1 [ true, %L34 ], [ %t82, %L35 ]
  br i1 %t83, label %L37, label %L38
L37:
  ret i32 7
L38:
  %t84 = sext i32 1 to i128
  store i128 %t84, ptr %m6, align 16
  %t85 = call i32 @"?sw@@YAH_M@Z"(ptr %m6)
  %t86 = icmp ne i32 %t85, 1
  br i1 %t86, label %L40, label %L39
L39:
  %t87 = sext i32 1 to i128
  %t88 = sext i32 64 to i128
  %t89 = shl i128 %t87, %t88
  store i128 %t89, ptr %m7, align 16
  %t90 = call i32 @"?sw@@YAH_M@Z"(ptr %m7)
  %t91 = icmp ne i32 %t90, 2
  br label %L40
L40:
  %t92 = phi i1 [ true, %L38 ], [ %t91, %L39 ]
  br i1 %t92, label %L42, label %L41
L41:
  %t93 = sext i32 1 to i128
  %t94 = sext i32 64 to i128
  %t95 = shl i128 %t93, %t94
  %t96 = sext i32 1 to i128
  %t97 = add i128 %t95, %t96
  store i128 %t97, ptr %m8, align 16
  %t98 = call i32 @"?sw@@YAH_M@Z"(ptr %m8)
  %t99 = icmp ne i32 %t98, 3
  br label %L42
L42:
  %t100 = phi i1 [ true, %L40 ], [ %t99, %L41 ]
  br i1 %t100, label %L44, label %L43
L43:
  %t101 = sub nsw i32 0, 1
  %t102 = sext i32 %t101 to i64
  %t103 = zext i64 %t102 to i128
  store i128 %t103, ptr %m9, align 16
  %t104 = call i32 @"?sw@@YAH_M@Z"(ptr %m9)
  %t105 = icmp ne i32 %t104, 4
  br label %L44
L44:
  %t106 = phi i1 [ true, %L42 ], [ %t105, %L43 ]
  br i1 %t106, label %L46, label %L45
L45:
  %t107 = sub nsw i32 0, 1
  %t108 = sext i32 %t107 to i128
  store i128 %t108, ptr %m10, align 16
  %t109 = call i32 @"?sw@@YAH_M@Z"(ptr %m10)
  %t110 = icmp ne i32 %t109, 5
  br label %L46
L46:
  %t111 = phi i1 [ true, %L44 ], [ %t110, %L45 ]
  br i1 %t111, label %L48, label %L47
L47:
  %t112 = sext i32 0 to i128
  store i128 %t112, ptr %m11, align 16
  %t113 = call i32 @"?sw@@YAH_M@Z"(ptr %m11)
  %t114 = icmp ne i32 %t113, 9
  br label %L48
L48:
  %t115 = phi i1 [ true, %L46 ], [ %t114, %L47 ]
  br i1 %t115, label %L49, label %L50
L49:
  ret i32 8
L50:
  %t116 = load i128, ptr @"static.62.0", align 16
  %t117 = icmp ne i128 %t116, 5907251797063549010974636937052160
  br i1 %t117, label %L52, label %L51
L51:
  %t118 = load i128, ptr @"static.63.1", align 16
  %t119 = sub nsw i32 0, 1
  %t120 = sext i32 %t119 to i64
  %t121 = zext i64 %t120 to i128
  %t122 = icmp ne i128 %t118, %t121
  br label %L52
L52:
  %t123 = phi i1 [ true, %L50 ], [ %t122, %L51 ]
  br i1 %t123, label %L54, label %L53
L53:
  %t124 = load i128, ptr @"static.64.2", align 16
  %t125 = sext i32 1 to i128
  %t126 = sext i32 100 to i128
  %t127 = shl i128 %t125, %t126
  %t128 = sub nsw i128 0, %t127
  %t129 = icmp ne i128 %t124, %t128
  br label %L54
L54:
  %t130 = phi i1 [ true, %L52 ], [ %t129, %L53 ]
  br i1 %t130, label %L55, label %L56
L55:
  ret i32 9
L56:
  %t131 = sext i32 0 to i64
  %t132 = mul i64 %t131, 16
  %t133 = getelementptr inbounds i8, ptr @"?table@@3QB_MB", i64 %t132
  %t134 = load i128, ptr %t133, align 16
  %t135 = icmp ne i128 %t134, 5907251797063549010974636937052160
  br i1 %t135, label %L58, label %L57
L57:
  %t136 = sext i32 1 to i64
  %t137 = mul i64 %t136, 16
  %t138 = getelementptr inbounds i8, ptr @"?table@@3QB_MB", i64 %t137
  %t139 = load i128, ptr %t138, align 16
  %t140 = sub nsw i32 0, 1
  %t141 = sext i32 %t140 to i64
  %t142 = zext i64 %t141 to i128
  %t143 = icmp ne i128 %t139, %t142
  br label %L58
L58:
  %t144 = phi i1 [ true, %L56 ], [ %t143, %L57 ]
  br i1 %t144, label %L60, label %L59
L59:
  %t145 = sext i32 2 to i64
  %t146 = mul i64 %t145, 16
  %t147 = getelementptr inbounds i8, ptr @"?table@@3QB_MB", i64 %t146
  %t148 = load i128, ptr %t147, align 16
  %t149 = sub nsw i32 0, 1
  %t150 = sext i32 %t149 to i128
  %t151 = icmp ne i128 %t148, %t150
  br label %L60
L60:
  %t152 = phi i1 [ true, %L58 ], [ %t151, %L59 ]
  br i1 %t152, label %L61, label %L62
L61:
  ret i32 10
L62:
  ret i32 0
}

define linkonce_odr dso_local <2 x i64> @"?get@?$U@$0BAAAAAAAAAAAAAAAA@@@SA_MXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  store i128 18446744073709551616, ptr %m0, align 16
  %t0 = load <2 x i64>, ptr %m0, align 16
  ret <2 x i64> %t0
}

$"?get@?$U@$0BAAAAAAAAAAAAAAAA@@@SA_MXZ" = comdat any

define linkonce_odr dso_local <2 x i64> @"?get@?$U@$0PPPPPPPPPPPPPPPP@@@SA_MXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  store i128 18446744073709551615, ptr %m0, align 16
  %t0 = load <2 x i64>, ptr %m0, align 16
  ret <2 x i64> %t0
}

$"?get@?$U@$0PPPPPPPPPPPPPPPP@@@SA_MXZ" = comdat any

define linkonce_odr dso_local <2 x i64> @"?get@?$U@$0?0@@SA_MXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  store i128 340282366920938463463374607431768211455, ptr %m0, align 16
  %t0 = load <2 x i64>, ptr %m0, align 16
  ret <2 x i64> %t0
}

$"?get@?$U@$0?0@@SA_MXZ" = comdat any

define linkonce_odr dso_local <2 x i64> @"?get@?$I@$0?BAAAAAAAAAAAAAAAAAAAAAAAAA@@@SA_LXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  store i128 -1267650600228229401496703205376, ptr %m0, align 16
  %t0 = load <2 x i64>, ptr %m0, align 16
  ret <2 x i64> %t0
}

$"?get@?$I@$0?BAAAAAAAAAAAAAAAAAAAAAAAAA@@@SA_LXZ" = comdat any

define linkonce_odr dso_local <2 x i64> @"?get@?$I@$0PPPPPPPPPPPPPPPP@@@SA_LXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  store i128 18446744073709551615, ptr %m0, align 16
  %t0 = load <2 x i64>, ptr %m0, align 16
  ret <2 x i64> %t0
}

$"?get@?$I@$0PPPPPPPPPPPPPPPP@@@SA_LXZ" = comdat any

define linkonce_odr dso_local <2 x i64> @"?get@?$I@$0?0@@SA_LXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  store i128 -1, ptr %m0, align 16
  %t0 = load <2 x i64>, ptr %m0, align 16
  ret <2 x i64> %t0
}

$"?get@?$I@$0?0@@SA_LXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@$M_M0?0@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 16 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = sext i32 0 to i128
  %t3 = icmp ugt i128 340282366920938463463374607431768211455, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$a@$M_M0?0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@$M_L0?4@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 16 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = sext i32 0 to i128
  %t3 = icmp sgt i128 -5, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$a@$M_L0?4@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@$M_M0BAAAAAAAAAAAAAAAA@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 16 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = sext i32 0 to i128
  %t3 = icmp ugt i128 18446744073709551616, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$a@$M_M0BAAAAAAAAAAAAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$top@$0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 100 to i128
  %t1 = lshr i128 5907251797063549010974636937052160, %t0
  %t2 = trunc i128 %t1 to i64
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$top@$0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$top@$0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 100 to i128
  %t1 = lshr i128 1335135247581979421914781697217396736, %t0
  %t2 = trunc i128 %t1 to i64
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$top@$0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?p@?$C@$2US@@_M0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@@SAHXZ"() comdat {
L0:
  %t0 = load i128, ptr @"??__N2US@@_M0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@", align 8
  %t1 = sext i32 100 to i128
  %t2 = lshr i128 %t0, %t1
  %t3 = trunc i128 %t2 to i64
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = getelementptr inbounds i8, ptr @"??__N2US@@_M0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@", i64 16
  %t7 = load i128, ptr %t6, align 8
  %t8 = trunc i128 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = getelementptr inbounds i8, ptr @"??__N2US@@_M0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@", i64 32
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"?p@?$C@$2US@@_M0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?p@?$C@$2US@@_M0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@@SAHXZ"() comdat {
L0:
  %t0 = load i128, ptr @"??__N2US@@_M0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@", align 8
  %t1 = sext i32 100 to i128
  %t2 = lshr i128 %t0, %t1
  %t3 = trunc i128 %t2 to i64
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = getelementptr inbounds i8, ptr @"??__N2US@@_M0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@", i64 16
  %t7 = load i128, ptr %t6, align 8
  %t8 = trunc i128 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = getelementptr inbounds i8, ptr @"??__N2US@@_M0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@", i64 32
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"?p@?$C@$2US@@_M0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ee@$0PPPPPPPPPPPPPPPP@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 64 to i128
  %t1 = lshr i128 18446744073709551615, %t0
  %t2 = trunc i128 %t1 to i64
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = trunc i128 18446744073709551615 to i64
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$ee@$0PPPPPPPPPPPPPPPP@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ee@$0BAAAAAAAAAAAAAAAA@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 64 to i128
  %t1 = lshr i128 18446744073709551616, %t0
  %t2 = trunc i128 %t1 to i64
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = trunc i128 18446744073709551616 to i64
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$ee@$0BAAAAAAAAAAAAAAAA@@@YAHXZ" = comdat any

@"static.62.0" = internal constant i128 5907251797063549010974636937052160, align 16

@"static.63.1" = internal global i128 18446744073709551615, align 16

@"static.64.2" = internal global i128 -1267650600228229401496703205376, align 16

$"??__N2US@@_M0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@" = comdat any

@"??__N2US@@_M0BCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@" = linkonce_odr dso_local constant [40 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00@#\01\00\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\02\00\00\00\00\00\00\00", comdat, align 8

$"??__N2US@@_M0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@" = comdat any

@"??__N2US@@_M0BABCDEAAAAAAAAAAAAAAAAAAAAAAAAA@_L0?0H01@@" = linkonce_odr dso_local constant [40 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00@#\01\01\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\02\00\00\00\00\00\00\00", comdat, align 8

