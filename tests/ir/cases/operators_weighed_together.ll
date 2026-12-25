target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local zeroext i1 @"??8@YA_N$$QEAUA40@@AEBJ@Z"(ptr %a0, ptr %a1) {
L0:
  %v709 = alloca ptr, align 8
  %v710 = alloca ptr, align 8
  store ptr %a0, ptr %v709, align 8
  store ptr %a1, ptr %v710, align 8
  store i32 1, ptr @"?g@@3HA", align 4
  ret i1 true
}

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %v713 = alloca [1 x i8], align 1
  %v714 = alloca i8, align 1
  store i32 0, ptr @"?g@@3HA", align 4
  %t0 = call zeroext i1 @"??BC40@@QEAA_NXZ"(ptr %v713)
  %t1 = uitofp i1 %t0 to double
  %t2 = fcmp une double %t1, 0x3FF8000000000000
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v714, align 1
  %t4 = load i32, ptr @"?g@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i8, ptr %v714, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local zeroext i1 @"??9@YA_NUB41@@_N@Z"(i8 %a0, i1 zeroext %a1) {
L0:
  %v723 = alloca [1 x i8], align 1
  %v724 = alloca i8, align 1
  store i8 %a0, ptr %v723, align 1
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v724, align 1
  store i32 2, ptr @"?g@@3HA", align 4
  ret i1 true
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v727 = alloca [1 x i8], align 1
  %v728 = alloca [1 x i8], align 1
  %v729 = alloca i8, align 1
  store i32 0, ptr @"?g@@3HA", align 4
  %t0 = call i32 @"??BA41@@QEBA?AW4E@@XZ"(ptr %v728)
  store i32 %t0, ptr %m0, align 4
  %t1 = call zeroext i1 @"??8@YA_NAEBUB41@@AEBH@Z"(ptr %v727, ptr %m0)
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v729, align 1
  %t4 = load i32, ptr @"?g@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i8, ptr %v729, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %v738 = alloca [1 x i8], align 1
  %v739 = alloca [1 x i8], align 1
  %v740 = alloca i8, align 1
  store i32 0, ptr @"?g@@3HA", align 4
  %t0 = call double @"??BC42@@QEBANXZ"(ptr %v738)
  %t1 = call double @"??BC42@@QEBANXZ"(ptr %v739)
  %t2 = fcmp oeq double %t0, %t1
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v740, align 1
  %t4 = load i32, ptr @"?g@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i8, ptr %v740, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %v742 = alloca [1 x i8], align 1
  %v743 = alloca [1 x i8], align 1
  %v744 = alloca i8, align 1
  store i32 0, ptr @"?g@@3HA", align 4
  %t0 = call zeroext i1 @"??8C42@@QEAA_NAEBU0@@Z"(ptr %v742, ptr %v743)
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v744, align 1
  %t2 = load i32, ptr @"?g@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i8, ptr %v744, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local zeroext i1 @"??8@YA_NW4YesNo@@0@Z"(i1 zeroext %a0, i1 zeroext %a1) {
L0:
  %v747 = alloca i8, align 1
  %v748 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v747, align 1
  %t1 = zext i1 %a1 to i8
  store i8 %t1, ptr %v748, align 1
  store i32 1, ptr @"?g@@3HA", align 4
  ret i1 true
}

define dso_local zeroext i1 @"??8@YA_N_NW4YesNo@@@Z"(i1 zeroext %a0, i1 zeroext %a1) {
L0:
  %v750 = alloca i8, align 1
  %v751 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v750, align 1
  %t1 = zext i1 %a1 to i8
  store i8 %t1, ptr %v751, align 1
  store i32 2, ptr @"?g@@3HA", align 4
  ret i1 true
}

define dso_local zeroext i1 @"??8@YA_NW4YesNo@@_N@Z"(i1 zeroext %a0, i1 zeroext %a1) {
L0:
  %v753 = alloca i8, align 1
  %v754 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v753, align 1
  %t1 = zext i1 %a1 to i8
  store i8 %t1, ptr %v754, align 1
  store i32 3, ptr @"?g@@3HA", align 4
  ret i1 true
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  store i32 0, ptr @"?g@@3HA", align 4
  %t0 = call zeroext i1 @"??8@YA_N_NW4YesNo@@@Z"(i1 zeroext false, i1 zeroext false)
  %t1 = zext i1 %t0 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr @"?g@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?pick@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v766 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v766, align 1
  ret i32 1
}

define dso_local i32 @"?pick@@YAHH@Z"(i32 %a0) {
L0:
  %v768 = alloca i32, align 4
  store i32 %a0, ptr %v768, align 4
  ret i32 2
}

define dso_local i32 @"?among@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v770 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v770, align 1
  ret i32 1
}

define dso_local i32 @"?among@@YAHJ@Z"(i32 %a0) {
L0:
  %v772 = alloca i32, align 4
  store i32 %a0, ptr %v772, align 4
  ret i32 2
}

define dso_local i32 @"?t6@@YAHXZ"() {
L0:
  %t0 = call i32 @"?pick@@YAH_N@Z"(i1 zeroext false)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?among@@YAH_N@Z"(i1 zeroext false)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t5@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 12
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 @"?t6@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 11
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = icmp ne i32 1, 1
  br label %L4
L4:
  %t6 = phi i1 [ true, %L2 ], [ %t5, %L3 ]
  br i1 %t6, label %L5, label %L6
L5:
  ret i32 5
L6:
  %t7 = call i32 @"?t1@@YAHXZ"()
  %t8 = icmp ne i32 %t7, 1
  br i1 %t8, label %L7, label %L8
L7:
  ret i32 1
L8:
  %t9 = call i32 @"?t2@@YAHXZ"()
  %t10 = icmp ne i32 %t9, 10
  br i1 %t10, label %L9, label %L10
L9:
  ret i32 2
L10:
  %t11 = call i32 @"?t3@@YAHXZ"()
  %t12 = icmp ne i32 %t11, 1
  br i1 %t12, label %L11, label %L12
L11:
  ret i32 3
L12:
  %t13 = call i32 @"?t4@@YAHXZ"()
  %t14 = icmp ne i32 %t13, 10
  br i1 %t14, label %L13, label %L14
L13:
  ret i32 4
L14:
  %t15 = icmp ne i32 0, 0
  br i1 %t15, label %L16, label %L15
L15:
  %t16 = icmp ne i32 0, 0
  br label %L16
L16:
  %t17 = phi i1 [ true, %L14 ], [ %t16, %L15 ]
  br i1 %t17, label %L18, label %L17
L17:
  %t18 = icmp ne i32 0, 0
  br label %L18
L18:
  %t19 = phi i1 [ true, %L16 ], [ %t18, %L17 ]
  br i1 %t19, label %L20, label %L19
L19:
  %t20 = icmp ne i32 0, 0
  br label %L20
L20:
  %t21 = phi i1 [ true, %L18 ], [ %t20, %L19 ]
  br i1 %t21, label %L22, label %L21
L21:
  %t22 = icmp ne i32 0, 0
  br label %L22
L22:
  %t23 = phi i1 [ true, %L20 ], [ %t22, %L21 ]
  br i1 %t23, label %L24, label %L23
L23:
  %t24 = icmp ne i32 0, 0
  br label %L24
L24:
  %t25 = phi i1 [ true, %L22 ], [ %t24, %L23 ]
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 10
L26:
  %t26 = icmp ne i32 0, 0
  br i1 %t26, label %L28, label %L27
L27:
  %t27 = icmp ne i32 0, 0
  br label %L28
L28:
  %t28 = phi i1 [ true, %L26 ], [ %t27, %L27 ]
  br i1 %t28, label %L30, label %L29
L29:
  %t29 = icmp ne i32 0, 0
  br label %L30
L30:
  %t30 = phi i1 [ true, %L28 ], [ %t29, %L29 ]
  br i1 %t30, label %L32, label %L31
L31:
  %t31 = icmp ne i32 0, 0
  br label %L32
L32:
  %t32 = phi i1 [ true, %L30 ], [ %t31, %L31 ]
  br i1 %t32, label %L34, label %L33
L33:
  %t33 = icmp ne i32 0, 0
  br label %L34
L34:
  %t34 = phi i1 [ true, %L32 ], [ %t33, %L33 ]
  br i1 %t34, label %L36, label %L35
L35:
  %t35 = icmp ne i32 0, 0
  br label %L36
L36:
  %t36 = phi i1 [ true, %L34 ], [ %t35, %L35 ]
  br i1 %t36, label %L37, label %L38
L37:
  ret i32 11
L38:
  %t37 = icmp ne i32 0, 0
  br i1 %t37, label %L40, label %L39
L39:
  %t38 = icmp ne i32 0, 0
  br label %L40
L40:
  %t39 = phi i1 [ true, %L38 ], [ %t38, %L39 ]
  br i1 %t39, label %L42, label %L41
L41:
  %t40 = icmp ne i32 0, 0
  br label %L42
L42:
  %t41 = phi i1 [ true, %L40 ], [ %t40, %L41 ]
  br i1 %t41, label %L44, label %L43
L43:
  %t42 = icmp ne i32 0, 0
  br label %L44
L44:
  %t43 = phi i1 [ true, %L42 ], [ %t42, %L43 ]
  br i1 %t43, label %L46, label %L45
L45:
  %t44 = icmp ne i32 0, 0
  br label %L46
L46:
  %t45 = phi i1 [ true, %L44 ], [ %t44, %L45 ]
  br i1 %t45, label %L48, label %L47
L47:
  %t46 = icmp ne i32 1, 1
  br label %L48
L48:
  %t47 = phi i1 [ true, %L46 ], [ %t46, %L47 ]
  br i1 %t47, label %L49, label %L50
L49:
  ret i32 12
L50:
  %t48 = icmp ne i32 0, 0
  br i1 %t48, label %L52, label %L51
L51:
  %t49 = icmp ne i32 0, 0
  br label %L52
L52:
  %t50 = phi i1 [ true, %L50 ], [ %t49, %L51 ]
  br i1 %t50, label %L54, label %L53
L53:
  %t51 = icmp ne i32 0, 0
  br label %L54
L54:
  %t52 = phi i1 [ true, %L52 ], [ %t51, %L53 ]
  br i1 %t52, label %L56, label %L55
L55:
  %t53 = icmp ne i32 1, 1
  br label %L56
L56:
  %t54 = phi i1 [ true, %L54 ], [ %t53, %L55 ]
  br i1 %t54, label %L58, label %L57
L57:
  %t55 = icmp ne i32 0, 0
  br label %L58
L58:
  %t56 = phi i1 [ true, %L56 ], [ %t55, %L57 ]
  br i1 %t56, label %L60, label %L59
L59:
  %t57 = icmp ne i32 1, 1
  br label %L60
L60:
  %t58 = phi i1 [ true, %L58 ], [ %t57, %L59 ]
  br i1 %t58, label %L61, label %L62
L61:
  ret i32 13
L62:
  %t59 = icmp ne i32 0, 0
  br i1 %t59, label %L64, label %L63
L63:
  %t60 = icmp ne i32 1, 1
  br label %L64
L64:
  %t61 = phi i1 [ true, %L62 ], [ %t60, %L63 ]
  br i1 %t61, label %L66, label %L65
L65:
  %t62 = icmp ne i32 1, 1
  br label %L66
L66:
  %t63 = phi i1 [ true, %L64 ], [ %t62, %L65 ]
  br i1 %t63, label %L68, label %L67
L67:
  %t64 = icmp ne i32 1, 1
  br label %L68
L68:
  %t65 = phi i1 [ true, %L66 ], [ %t64, %L67 ]
  br i1 %t65, label %L70, label %L69
L69:
  %t66 = icmp ne i32 1, 1
  br label %L70
L70:
  %t67 = phi i1 [ true, %L68 ], [ %t66, %L69 ]
  br i1 %t67, label %L72, label %L71
L71:
  %t68 = icmp ne i32 0, 0
  br label %L72
L72:
  %t69 = phi i1 [ true, %L70 ], [ %t68, %L71 ]
  br i1 %t69, label %L73, label %L74
L73:
  ret i32 14
L74:
  %t70 = icmp ne i32 0, 0
  br i1 %t70, label %L76, label %L75
L75:
  %t71 = icmp ne i32 0, 0
  br label %L76
L76:
  %t72 = phi i1 [ true, %L74 ], [ %t71, %L75 ]
  br i1 %t72, label %L78, label %L77
L77:
  %t73 = icmp ne i32 0, 0
  br label %L78
L78:
  %t74 = phi i1 [ true, %L76 ], [ %t73, %L77 ]
  br i1 %t74, label %L80, label %L79
L79:
  %t75 = icmp ne i32 0, 0
  br label %L80
L80:
  %t76 = phi i1 [ true, %L78 ], [ %t75, %L79 ]
  br i1 %t76, label %L82, label %L81
L81:
  %t77 = icmp ne i32 0, 0
  br label %L82
L82:
  %t78 = phi i1 [ true, %L80 ], [ %t77, %L81 ]
  br i1 %t78, label %L84, label %L83
L83:
  %t79 = icmp ne i32 1, 1
  br label %L84
L84:
  %t80 = phi i1 [ true, %L82 ], [ %t79, %L83 ]
  br i1 %t80, label %L85, label %L86
L85:
  ret i32 15
L86:
  %t81 = icmp ne i32 1, 1
  br i1 %t81, label %L88, label %L87
L87:
  %t82 = icmp ne i32 1, 1
  br label %L88
L88:
  %t83 = phi i1 [ true, %L86 ], [ %t82, %L87 ]
  br i1 %t83, label %L90, label %L89
L89:
  %t84 = icmp ne i32 0, 0
  br label %L90
L90:
  %t85 = phi i1 [ true, %L88 ], [ %t84, %L89 ]
  br i1 %t85, label %L92, label %L91
L91:
  %t86 = icmp ne i32 1, 1
  br label %L92
L92:
  %t87 = phi i1 [ true, %L90 ], [ %t86, %L91 ]
  br i1 %t87, label %L94, label %L93
L93:
  %t88 = icmp ne i32 1, 1
  br label %L94
L94:
  %t89 = phi i1 [ true, %L92 ], [ %t88, %L93 ]
  br i1 %t89, label %L96, label %L95
L95:
  %t90 = icmp ne i32 1, 1
  br label %L96
L96:
  %t91 = phi i1 [ true, %L94 ], [ %t90, %L95 ]
  br i1 %t91, label %L97, label %L98
L97:
  ret i32 16
L98:
  %t92 = icmp ne i32 0, 0
  br i1 %t92, label %L100, label %L99
L99:
  %t93 = icmp ne i32 1, 1
  br label %L100
L100:
  %t94 = phi i1 [ true, %L98 ], [ %t93, %L99 ]
  br i1 %t94, label %L102, label %L101
L101:
  %t95 = icmp ne i32 1, 1
  br label %L102
L102:
  %t96 = phi i1 [ true, %L100 ], [ %t95, %L101 ]
  br i1 %t96, label %L104, label %L103
L103:
  %t97 = icmp ne i32 0, 0
  br label %L104
L104:
  %t98 = phi i1 [ true, %L102 ], [ %t97, %L103 ]
  br i1 %t98, label %L106, label %L105
L105:
  %t99 = icmp ne i32 1, 1
  br label %L106
L106:
  %t100 = phi i1 [ true, %L104 ], [ %t99, %L105 ]
  br i1 %t100, label %L108, label %L107
L107:
  %t101 = icmp ne i32 1, 1
  br label %L108
L108:
  %t102 = phi i1 [ true, %L106 ], [ %t101, %L107 ]
  br i1 %t102, label %L109, label %L110
L109:
  ret i32 17
L110:
  ret i32 0
}

define linkonce_odr dso_local zeroext i1 @"??BC40@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BC40@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??BA41@@QEBA?AW4E@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BA41@@QEBA?AW4E@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUB41@@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v720 = alloca ptr, align 8
  %v721 = alloca ptr, align 8
  store ptr %a0, ptr %v720, align 8
  store ptr %a1, ptr %v721, align 8
  store i32 1, ptr @"?g@@3HA", align 4
  ret i1 true
}

$"??8@YA_NAEBUB41@@AEBH@Z" = comdat any

define linkonce_odr dso_local double @"??BC42@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sitofp i32 2 to double
  ret double %t0
}

$"??BC42@@QEBANXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8C42@@QEAA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v733 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v733, align 8
  store i32 1, ptr @"?g@@3HA", align 4
  ret i1 false
}

$"??8C42@@QEAA_NAEBU0@@Z" = comdat any

