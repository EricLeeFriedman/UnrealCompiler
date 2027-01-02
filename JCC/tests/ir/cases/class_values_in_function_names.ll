target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gi@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$Val@$2ULit@@H00D01@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_01@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$Val@$2ULit@@H00D01@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_02@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$Val@$2ULit@@H00D01@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$Box@U?$Val@$2ULit@@H00D01@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$Box@U?$Val@$2ULit@@H00D01@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$Box@U?$Val@$2ULit@@H00D01@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$Box@PEAU?$Val@$2ULit@@H0A@D0A@@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_21@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$Box@PEAU?$Val@$2ULit@@H0A@D0A@@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_22@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$Box@PEAU?$Val@$2ULit@@H0A@D0A@@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$Box@U?$Ve@$00@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_31@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$Box@U?$Ve@$00@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_32@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$Box@U?$Ve@$00@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$Box@U?$Vp@$1?gi@@3HA@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_41@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$Box@U?$Vp@$1?gi@@3HA@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_42@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$Box@U?$Vp@$1?gi@@3HA@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$Box@U?$Vm@$0A@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_51@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$Box@U?$Vm@$0A@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_52@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$Box@U?$Vm@$0A@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$Box@U?$Vt@UBox@@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_61@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$Box@U?$Vt@UBox@@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_62@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$Box@U?$Vt@UBox@@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$Box@ULit@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_71@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$Box@ULit@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_72@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$Box@ULit@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$Box@U?$Box@U?$Val@$2ULit@@H02D0A@@@@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_81@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$Box@U?$Box@U?$Val@$2ULit@@H02D0A@@@@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_82@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$Box@U?$Box@U?$Val@$2ULit@@H02D0A@@@@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$VT@$2U?$LT@UQ@@@@H03@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_91@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$VT@$2U?$LT@UQ@@@@H03@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_92@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$VT@$2U?$LT@UQ@@@@H03@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@?$Box@U?$VT@$2U?$LT@UQ@@@@H04@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_101@@YAHXZ"() {
L0:
  %t0 = call ptr @"?g@?$Box@U?$VT@$2U?$LT@UQ@@@@H04@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_102@@YAHXZ"() {
L0:
  %t0 = call ptr @"?h@?$Box@U?$VT@$2U?$LT@UQ@@@@H04@@@@@SAPEBDXZ"()
  %t1 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v104 = alloca i32, align 4
  store i32 0, ptr %v104, align 4
  %t0 = load i32, ptr %v104, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v104, align 4
  %t4 = load i32, ptr %v104, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_01@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v104, align 4
  %t8 = load i32, ptr %v104, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_02@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v104, align 4
  %t12 = load i32, ptr %v104, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_1@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v104, align 4
  %t16 = load i32, ptr %v104, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_11@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v104, align 4
  %t20 = load i32, ptr %v104, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_12@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v104, align 4
  %t24 = load i32, ptr %v104, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_2@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v104, align 4
  %t28 = load i32, ptr %v104, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_21@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v104, align 4
  %t32 = load i32, ptr %v104, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_22@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v104, align 4
  %t36 = load i32, ptr %v104, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_3@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v104, align 4
  %t40 = load i32, ptr %v104, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_31@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v104, align 4
  %t44 = load i32, ptr %v104, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_32@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v104, align 4
  %t48 = load i32, ptr %v104, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_4@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v104, align 4
  %t52 = load i32, ptr %v104, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_41@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v104, align 4
  %t56 = load i32, ptr %v104, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_42@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v104, align 4
  %t60 = load i32, ptr %v104, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_5@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v104, align 4
  %t64 = load i32, ptr %v104, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_51@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v104, align 4
  %t68 = load i32, ptr %v104, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?c_52@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v104, align 4
  %t72 = load i32, ptr %v104, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?c_6@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v104, align 4
  %t76 = load i32, ptr %v104, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?c_61@@YAHXZ"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v104, align 4
  %t80 = load i32, ptr %v104, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?c_62@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v104, align 4
  %t84 = load i32, ptr %v104, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"?c_7@@YAHXZ"()
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v104, align 4
  %t88 = load i32, ptr %v104, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?c_71@@YAHXZ"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v104, align 4
  %t92 = load i32, ptr %v104, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"?c_72@@YAHXZ"()
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v104, align 4
  %t96 = load i32, ptr %v104, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"?c_8@@YAHXZ"()
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v104, align 4
  %t100 = load i32, ptr %v104, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"?c_81@@YAHXZ"()
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v104, align 4
  %t104 = load i32, ptr %v104, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?c_82@@YAHXZ"()
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v104, align 4
  %t108 = load i32, ptr %v104, align 4
  %t109 = mul i32 %t108, 31
  %t110 = call i32 @"?c_9@@YAHXZ"()
  %t111 = add i32 %t109, %t110
  store i32 %t111, ptr %v104, align 4
  %t112 = load i32, ptr %v104, align 4
  %t113 = mul i32 %t112, 31
  %t114 = call i32 @"?c_91@@YAHXZ"()
  %t115 = add i32 %t113, %t114
  store i32 %t115, ptr %v104, align 4
  %t116 = load i32, ptr %v104, align 4
  %t117 = mul i32 %t116, 31
  %t118 = call i32 @"?c_92@@YAHXZ"()
  %t119 = add i32 %t117, %t118
  store i32 %t119, ptr %v104, align 4
  %t120 = load i32, ptr %v104, align 4
  %t121 = mul i32 %t120, 31
  %t122 = call i32 @"?c_10@@YAHXZ"()
  %t123 = add i32 %t121, %t122
  store i32 %t123, ptr %v104, align 4
  %t124 = load i32, ptr %v104, align 4
  %t125 = mul i32 %t124, 31
  %t126 = call i32 @"?c_101@@YAHXZ"()
  %t127 = add i32 %t125, %t126
  store i32 %t127, ptr %v104, align 4
  %t128 = load i32, ptr %v104, align 4
  %t129 = mul i32 %t128, 31
  %t130 = call i32 @"?c_102@@YAHXZ"()
  %t131 = add i32 %t129, %t130
  store i32 %t131, ptr %v104, align 4
  %t132 = load i32, ptr %v104, align 4
  %t133 = and i32 %t132, 2147483647
  ret i32 %t133
}

define linkonce_odr dso_local ptr @"?f@?$Val@$2ULit@@H00D01@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.0
}

$"?f@?$Val@$2ULit@@H00D01@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v53 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %a0, ptr %v53, align 8
  store i32 0, ptr %v55, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v55, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v53, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v53, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  %t10 = srem i32 %t9, 1000003
  store i32 %t10, ptr %v55, align 4
  br label %L1
L3:
  %t11 = load i32, ptr %v55, align 4
  ret i32 %t11
}

$"?sum@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Val@$2ULit@@H00D01@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.1
}

$"?g@?$Val@$2ULit@@H00D01@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$Val@$2ULit@@H00D01@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.2
}

$"?h@?$Val@$2ULit@@H00D01@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@?$Box@U?$Val@$2ULit@@H00D01@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.3
}

$"?f@?$Box@U?$Val@$2ULit@@H00D01@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Box@U?$Val@$2ULit@@H00D01@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.4
}

$"?g@?$Box@U?$Val@$2ULit@@H00D01@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$Box@U?$Val@$2ULit@@H00D01@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.5
}

$"?h@?$Box@U?$Val@$2ULit@@H00D01@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@?$Box@PEAU?$Val@$2ULit@@H0A@D0A@@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.6
}

$"?f@?$Box@PEAU?$Val@$2ULit@@H0A@D0A@@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Box@PEAU?$Val@$2ULit@@H0A@D0A@@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.7
}

$"?g@?$Box@PEAU?$Val@$2ULit@@H0A@D0A@@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$Box@PEAU?$Val@$2ULit@@H0A@D0A@@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.8
}

$"?h@?$Box@PEAU?$Val@$2ULit@@H0A@D0A@@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@?$Box@U?$Ve@$00@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.9
}

$"?f@?$Box@U?$Ve@$00@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Box@U?$Ve@$00@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.10
}

$"?g@?$Box@U?$Ve@$00@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$Box@U?$Ve@$00@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.11
}

$"?h@?$Box@U?$Ve@$00@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@?$Box@U?$Vp@$1?gi@@3HA@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.12
}

$"?f@?$Box@U?$Vp@$1?gi@@3HA@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Box@U?$Vp@$1?gi@@3HA@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.13
}

$"?g@?$Box@U?$Vp@$1?gi@@3HA@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$Box@U?$Vp@$1?gi@@3HA@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.14
}

$"?h@?$Box@U?$Vp@$1?gi@@3HA@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@?$Box@U?$Vm@$0A@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.15
}

$"?f@?$Box@U?$Vm@$0A@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Box@U?$Vm@$0A@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.16
}

$"?g@?$Box@U?$Vm@$0A@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$Box@U?$Vm@$0A@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.17
}

$"?h@?$Box@U?$Vm@$0A@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@?$Box@U?$Vt@UBox@@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.18
}

$"?f@?$Box@U?$Vt@UBox@@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Box@U?$Vt@UBox@@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.19
}

$"?g@?$Box@U?$Vt@UBox@@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$Box@U?$Vt@UBox@@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.20
}

$"?h@?$Box@U?$Vt@UBox@@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@?$Box@ULit@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.21
}

$"?f@?$Box@ULit@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Box@ULit@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.22
}

$"?g@?$Box@ULit@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$Box@ULit@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.23
}

$"?h@?$Box@ULit@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@?$Box@U?$Box@U?$Val@$2ULit@@H02D0A@@@@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.24
}

$"?f@?$Box@U?$Box@U?$Val@$2ULit@@H02D0A@@@@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Box@U?$Box@U?$Val@$2ULit@@H02D0A@@@@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.25
}

$"?g@?$Box@U?$Box@U?$Val@$2ULit@@H02D0A@@@@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$Box@U?$Box@U?$Val@$2ULit@@H02D0A@@@@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.26
}

$"?h@?$Box@U?$Box@U?$Val@$2ULit@@H02D0A@@@@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@?$VT@$2U?$LT@UQ@@@@H03@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.27
}

$"?f@?$VT@$2U?$LT@UQ@@@@H03@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$VT@$2U?$LT@UQ@@@@H03@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.28
}

$"?g@?$VT@$2U?$LT@UQ@@@@H03@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$VT@$2U?$LT@UQ@@@@H03@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.29
}

$"?h@?$VT@$2U?$LT@UQ@@@@H03@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@?$Box@U?$VT@$2U?$LT@UQ@@@@H04@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.30
}

$"?f@?$Box@U?$VT@$2U?$LT@UQ@@@@H04@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Box@U?$VT@$2U?$LT@UQ@@@@H04@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.31
}

$"?g@?$Box@U?$VT@$2U?$LT@UQ@@@@H04@@@@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?h@?$Box@U?$VT@$2U?$LT@UQ@@@@H04@@@@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.32
}

$"?h@?$Box@U?$VT@$2U?$LT@UQ@@@@H04@@@@@SAPEBDXZ" = comdat any

@.str.0 = private unnamed_addr constant [67 x i8] c"static const char *__cdecl Val<Lit{1, 2}>::f(void) [L = Lit{1, 2}]\00", align 1

@.str.1 = private unnamed_addr constant [55 x i8] c"static const char *Val<Lit{1, 2}>::g() [L = Lit{1, 2}]\00", align 1

@.str.2 = private unnamed_addr constant [25 x i8] c"static Val<Lit{1, 2}>::h\00", align 1

@.str.3 = private unnamed_addr constant [77 x i8] c"static const char *__cdecl Box<Val<Lit{1, 2}>>::f(void) [T = Val<Lit{1, 2}>]\00", align 1

@.str.4 = private unnamed_addr constant [65 x i8] c"static const char *Box<Val<Lit{1, 2}>>::g() [T = Val<Lit{1, 2}>]\00", align 1

@.str.5 = private unnamed_addr constant [37 x i8] c"static Box<struct Val<Lit{1, 2}>>::h\00", align 1

@.str.6 = private unnamed_addr constant [81 x i8] c"static const char *__cdecl Box<Val<Lit{0, 0}> *>::f(void) [T = Val<Lit{0, 0}> *]\00", align 1

@.str.7 = private unnamed_addr constant [69 x i8] c"static const char *Box<Val<Lit{0, 0}> *>::g() [T = Val<Lit{0, 0}> *]\00", align 1

@.str.8 = private unnamed_addr constant [39 x i8] c"static Box<struct Val<Lit{0, 0}> *>::h\00", align 1

@.str.9 = private unnamed_addr constant [65 x i8] c"static const char *__cdecl Box<Ve<E::b>>::f(void) [T = Ve<E::b>]\00", align 1

@.str.10 = private unnamed_addr constant [53 x i8] c"static const char *Box<Ve<E::b>>::g() [T = Ve<E::b>]\00", align 1

@.str.11 = private unnamed_addr constant [31 x i8] c"static Box<struct Ve<E::b>>::h\00", align 1

@.str.12 = private unnamed_addr constant [63 x i8] c"static const char *__cdecl Box<Vp<&gi>>::f(void) [T = Vp<&gi>]\00", align 1

@.str.13 = private unnamed_addr constant [51 x i8] c"static const char *Box<Vp<&gi>>::g() [T = Vp<&gi>]\00", align 1

@.str.14 = private unnamed_addr constant [30 x i8] c"static Box<struct Vp<&gi>>::h\00", align 1

@.str.15 = private unnamed_addr constant [67 x i8] c"static const char *__cdecl Box<Vm<&M::m>>::f(void) [T = Vm<&M::m>]\00", align 1

@.str.16 = private unnamed_addr constant [55 x i8] c"static const char *Box<Vm<&M::m>>::g() [T = Vm<&M::m>]\00", align 1

@.str.17 = private unnamed_addr constant [32 x i8] c"static Box<struct Vm<&M::m>>::h\00", align 1

@.str.18 = private unnamed_addr constant [63 x i8] c"static const char *__cdecl Box<Vt<Box>>::f(void) [T = Vt<Box>]\00", align 1

@.str.19 = private unnamed_addr constant [51 x i8] c"static const char *Box<Vt<Box>>::g() [T = Vt<Box>]\00", align 1

@.str.20 = private unnamed_addr constant [30 x i8] c"static Box<struct Vt<Box>>::h\00", align 1

@.str.21 = private unnamed_addr constant [55 x i8] c"static const char *__cdecl Box<Lit>::f(void) [T = Lit]\00", align 1

@.str.22 = private unnamed_addr constant [43 x i8] c"static const char *Box<Lit>::g() [T = Lit]\00", align 1

@.str.23 = private unnamed_addr constant [26 x i8] c"static Box<struct Lit>::h\00", align 1

@.str.24 = private unnamed_addr constant [87 x i8] c"static const char *__cdecl Box<Box<Val<Lit{3, 0}>>>::f(void) [T = Box<Val<Lit{3, 0}>>]\00", align 1

@.str.25 = private unnamed_addr constant [75 x i8] c"static const char *Box<Box<Val<Lit{3, 0}>>>::g() [T = Box<Val<Lit{3, 0}>>]\00", align 1

@.str.26 = private unnamed_addr constant [49 x i8] c"static Box<struct Box<struct Val<Lit{3, 0}>>>::h\00", align 1

@.str.27 = private unnamed_addr constant [64 x i8] c"static const char *__cdecl VT<LT<Q>{4}>::f(void) [L = LT<Q>{4}]\00", align 1

@.str.28 = private unnamed_addr constant [52 x i8] c"static const char *VT<LT<Q>{4}>::g() [L = LT<Q>{4}]\00", align 1

@.str.29 = private unnamed_addr constant [23 x i8] c"static VT<LT<Q>{4}>::h\00", align 1

@.str.30 = private unnamed_addr constant [73 x i8] c"static const char *__cdecl Box<VT<LT<Q>{5}>>::f(void) [T = VT<LT<Q>{5}>]\00", align 1

@.str.31 = private unnamed_addr constant [61 x i8] c"static const char *Box<VT<LT<Q>{5}>>::g() [T = VT<LT<Q>{5}>]\00", align 1

@.str.32 = private unnamed_addr constant [35 x i8] c"static Box<struct VT<LT<Q>{5}>>::h\00", align 1

