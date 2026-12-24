target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?f@n0@@YAHXZ"()
  store i32 %t0, ptr @"?v@n0@@3HA", align 4
  ret void
}

@"?v@n0@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?f@n1@@YAHXZ"()
  store i32 %t0, ptr @"?v@n1@@3HA", align 4
  ret void
}

@"?v@n1@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?v@n2@@3HA" = dso_local global i32 44, align 4

@"?v@n3@@3HA" = dso_local global i32 44, align 4

@"?v@n4@@3HA" = dso_local global i32 44, align 4

@"?v@n5@@3HA" = dso_local global i32 27, align 4

@"?v@n6@@3HA" = dso_local global i32 44, align 4

@"?v@n7@@3HA" = dso_local global i32 45, align 4

@"?v@n8@@3HA" = dso_local global i32 55, align 4

@"?v@n9@@3HA" = dso_local global i32 35, align 4

@"?v@n10@@3HA" = dso_local global i32 2143, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @"?f@n11@@YAHXZ"()
  store i32 %t0, ptr @"?v@n11@@3HA", align 4
  ret void
}

@"?v@n11@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?v@n12@@3HA" = dso_local global i32 45, align 4

@"?v@n13@@3HA" = dso_local global i32 1010, align 4

@"?v@n14@@3HA" = dso_local global i32 4808, align 4

@"?v@n15@@3HA" = dso_local global i32 57077, align 4

@"?v@n16@@3HA" = dso_local global i32 222, align 4

@"?v@n17@@3HA" = dso_local global i32 4968, align 4

@"?v@n18@@3HA" = dso_local global i32 169, align 4

@"?v@n19@@3HA" = dso_local global i32 222, align 4

@"?v@n20@@3HA" = dso_local global i32 38, align 4

@"?v1@n21@@3HA" = dso_local global i32 16, align 4

@"?v2@n21@@3HA" = dso_local global i32 55, align 4

@"?v3@n21@@3HA" = dso_local global i32 223, align 4

define internal void @"global.init.3"() {
L0:
  %t0 = call i32 @"?f4@n21@@YAHXZ"()
  store i32 %t0, ptr @"?v4@n21@@3HA", align 4
  ret void
}

@"?v4@n21@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?v5@n21@@3HA" = dso_local global i32 55, align 4

@"?v6@n21@@3HA" = dso_local global i32 55, align 4

@"?v7@n21@@3HA" = dso_local global i32 55, align 4

@"?v8@n21@@3HA" = dso_local global i32 3323, align 4

@"?v9@n21@@3HA" = dso_local global i32 55, align 4

@"?v10@n21@@3HA" = dso_local global i32 71, align 4

@"?v@n22@@3HA" = dso_local global i32 55, align 4

@"?v@n23@@3HA" = dso_local global i32 25, align 4

@"?v@n24@@3HA" = dso_local global i32 25, align 4

@"?v@n25@@3HA" = dso_local global i32 4231, align 4

@"?v@n26@@3IA" = dso_local global i32 61844360, align 4

@"?v@n27@@3HA" = dso_local global i32 122343, align 4

@"?v@n28@@3HA" = dso_local global i32 1239, align 4

@"?v@n29@@3HA" = dso_local global i32 77491, align 4

@"?v@n30@@3HA" = dso_local global i32 122323, align 4

define internal void @"global.init.4"() {
L0:
  %t0 = call i32 @"?f@n31@@YAHXZ"()
  store i32 %t0, ptr @"?v@n31@@3HA", align 4
  ret void
}

@"?v@n31@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?v@n32@@3HA" = dso_local global i32 172233, align 4

@"?v@n33@@3HA" = dso_local global i32 112203, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v491 = alloca i32, align 4
  store i32 0, ptr %v491, align 4
  %t0 = load i32, ptr %v491, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr @"?v@n0@@3HA", align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v491, align 4
  %t4 = load i32, ptr %v491, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?v@n1@@3HA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v491, align 4
  %t8 = load i32, ptr %v491, align 4
  %t9 = mul i32 %t8, 31
  %t10 = load i32, ptr @"?v@n2@@3HA", align 4
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v491, align 4
  %t12 = load i32, ptr %v491, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?v@n3@@3HA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v491, align 4
  %t16 = load i32, ptr %v491, align 4
  %t17 = mul i32 %t16, 31
  %t18 = load i32, ptr @"?v@n4@@3HA", align 4
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v491, align 4
  %t20 = load i32, ptr %v491, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?v@n5@@3HA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v491, align 4
  %t24 = load i32, ptr %v491, align 4
  %t25 = mul i32 %t24, 31
  %t26 = load i32, ptr @"?v@n6@@3HA", align 4
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v491, align 4
  %t28 = load i32, ptr %v491, align 4
  %t29 = mul i32 %t28, 31
  %t30 = load i32, ptr @"?v@n7@@3HA", align 4
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v491, align 4
  %t32 = load i32, ptr %v491, align 4
  %t33 = mul i32 %t32, 31
  %t34 = load i32, ptr @"?v@n8@@3HA", align 4
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v491, align 4
  %t36 = load i32, ptr %v491, align 4
  %t37 = mul i32 %t36, 31
  %t38 = load i32, ptr @"?v@n9@@3HA", align 4
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v491, align 4
  %t40 = load i32, ptr %v491, align 4
  %t41 = mul i32 %t40, 31
  %t42 = load i32, ptr @"?v@n10@@3HA", align 4
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v491, align 4
  %t44 = load i32, ptr %v491, align 4
  %t45 = mul i32 %t44, 31
  %t46 = load i32, ptr @"?v@n11@@3HA", align 4
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v491, align 4
  %t48 = load i32, ptr %v491, align 4
  %t49 = mul i32 %t48, 31
  %t50 = load i32, ptr @"?v@n12@@3HA", align 4
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v491, align 4
  %t52 = load i32, ptr %v491, align 4
  %t53 = mul i32 %t52, 31
  %t54 = load i32, ptr @"?v@n13@@3HA", align 4
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v491, align 4
  %t56 = load i32, ptr %v491, align 4
  %t57 = mul i32 %t56, 31
  %t58 = load i32, ptr @"?v@n14@@3HA", align 4
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v491, align 4
  %t60 = load i32, ptr %v491, align 4
  %t61 = mul i32 %t60, 31
  %t62 = load i32, ptr @"?v@n15@@3HA", align 4
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v491, align 4
  %t64 = load i32, ptr %v491, align 4
  %t65 = mul i32 %t64, 31
  %t66 = load i32, ptr @"?v@n16@@3HA", align 4
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v491, align 4
  %t68 = load i32, ptr %v491, align 4
  %t69 = mul i32 %t68, 31
  %t70 = load i32, ptr @"?v@n17@@3HA", align 4
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v491, align 4
  %t72 = load i32, ptr %v491, align 4
  %t73 = mul i32 %t72, 31
  %t74 = load i32, ptr @"?v@n18@@3HA", align 4
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v491, align 4
  %t76 = load i32, ptr %v491, align 4
  %t77 = mul i32 %t76, 31
  %t78 = load i32, ptr @"?v@n19@@3HA", align 4
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v491, align 4
  %t80 = load i32, ptr %v491, align 4
  %t81 = mul i32 %t80, 31
  %t82 = load i32, ptr @"?v@n20@@3HA", align 4
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v491, align 4
  %t84 = load i32, ptr %v491, align 4
  %t85 = mul i32 %t84, 31
  %t86 = load i32, ptr @"?v1@n21@@3HA", align 4
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v491, align 4
  %t88 = load i32, ptr %v491, align 4
  %t89 = mul i32 %t88, 31
  %t90 = load i32, ptr @"?v2@n21@@3HA", align 4
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v491, align 4
  %t92 = load i32, ptr %v491, align 4
  %t93 = mul i32 %t92, 31
  %t94 = load i32, ptr @"?v3@n21@@3HA", align 4
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v491, align 4
  %t96 = load i32, ptr %v491, align 4
  %t97 = mul i32 %t96, 31
  %t98 = load i32, ptr @"?v4@n21@@3HA", align 4
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v491, align 4
  %t100 = load i32, ptr %v491, align 4
  %t101 = mul i32 %t100, 31
  %t102 = load i32, ptr @"?v5@n21@@3HA", align 4
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v491, align 4
  %t104 = load i32, ptr %v491, align 4
  %t105 = mul i32 %t104, 31
  %t106 = load i32, ptr @"?v6@n21@@3HA", align 4
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v491, align 4
  %t108 = load i32, ptr %v491, align 4
  %t109 = mul i32 %t108, 31
  %t110 = load i32, ptr @"?v7@n21@@3HA", align 4
  %t111 = add i32 %t109, %t110
  store i32 %t111, ptr %v491, align 4
  %t112 = load i32, ptr %v491, align 4
  %t113 = mul i32 %t112, 31
  %t114 = load i32, ptr @"?v8@n21@@3HA", align 4
  %t115 = add i32 %t113, %t114
  store i32 %t115, ptr %v491, align 4
  %t116 = load i32, ptr %v491, align 4
  %t117 = mul i32 %t116, 31
  %t118 = load i32, ptr @"?v9@n21@@3HA", align 4
  %t119 = add i32 %t117, %t118
  store i32 %t119, ptr %v491, align 4
  %t120 = load i32, ptr %v491, align 4
  %t121 = mul i32 %t120, 31
  %t122 = load i32, ptr @"?v10@n21@@3HA", align 4
  %t123 = add i32 %t121, %t122
  store i32 %t123, ptr %v491, align 4
  %t124 = load i32, ptr %v491, align 4
  %t125 = mul i32 %t124, 31
  %t126 = load i32, ptr @"?v@n22@@3HA", align 4
  %t127 = add i32 %t125, %t126
  store i32 %t127, ptr %v491, align 4
  %t128 = load i32, ptr %v491, align 4
  %t129 = mul i32 %t128, 31
  %t130 = load i32, ptr @"?v@n23@@3HA", align 4
  %t131 = add i32 %t129, %t130
  store i32 %t131, ptr %v491, align 4
  %t132 = load i32, ptr %v491, align 4
  %t133 = mul i32 %t132, 31
  %t134 = load i32, ptr @"?v@n24@@3HA", align 4
  %t135 = add i32 %t133, %t134
  store i32 %t135, ptr %v491, align 4
  %t136 = load i32, ptr %v491, align 4
  %t137 = mul i32 %t136, 31
  %t138 = load i32, ptr @"?v@n25@@3HA", align 4
  %t139 = add i32 %t137, %t138
  store i32 %t139, ptr %v491, align 4
  %t140 = load i32, ptr %v491, align 4
  %t141 = mul i32 %t140, 31
  %t142 = load i32, ptr @"?v@n26@@3IA", align 4
  %t143 = add i32 %t141, %t142
  store i32 %t143, ptr %v491, align 4
  %t144 = load i32, ptr %v491, align 4
  %t145 = mul i32 %t144, 31
  %t146 = load i32, ptr @"?v@n27@@3HA", align 4
  %t147 = add i32 %t145, %t146
  store i32 %t147, ptr %v491, align 4
  %t148 = load i32, ptr %v491, align 4
  %t149 = mul i32 %t148, 31
  %t150 = load i32, ptr @"?v@n28@@3HA", align 4
  %t151 = add i32 %t149, %t150
  store i32 %t151, ptr %v491, align 4
  %t152 = load i32, ptr %v491, align 4
  %t153 = mul i32 %t152, 31
  %t154 = load i32, ptr @"?v@n29@@3HA", align 4
  %t155 = add i32 %t153, %t154
  store i32 %t155, ptr %v491, align 4
  %t156 = load i32, ptr %v491, align 4
  %t157 = mul i32 %t156, 31
  %t158 = load i32, ptr @"?v@n30@@3HA", align 4
  %t159 = add i32 %t157, %t158
  store i32 %t159, ptr %v491, align 4
  %t160 = load i32, ptr %v491, align 4
  %t161 = mul i32 %t160, 31
  %t162 = load i32, ptr @"?v@n31@@3HA", align 4
  %t163 = add i32 %t161, %t162
  store i32 %t163, ptr %v491, align 4
  %t164 = load i32, ptr %v491, align 4
  %t165 = mul i32 %t164, 31
  %t166 = load i32, ptr @"?v@n32@@3HA", align 4
  %t167 = add i32 %t165, %t166
  store i32 %t167, ptr %v491, align 4
  %t168 = load i32, ptr %v491, align 4
  %t169 = mul i32 %t168, 31
  %t170 = load i32, ptr @"?v@n33@@3HA", align 4
  %t171 = add i32 %t169, %t170
  store i32 %t171, ptr %v491, align 4
  %t172 = load i32, ptr %v491, align 4
  %t173 = urem i32 %t172, 1000003
  ret i32 %t173
}

define linkonce_odr dso_local i32 @"?f@n0@@YAHXZ"() comdat {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca [4 x i8], align 4
  store i32 1, ptr %v18, align 4
  %t0 = call ptr @"??0W@n0@@QEAA@AEAH@Z"(ptr %v19, ptr %v18)
  %t1 = load i32, ptr %v18, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v19, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?f@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@n1@@YAHXZ"() comdat {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca [4 x i8], align 4
  store i32 1, ptr %v32, align 4
  %t0 = call ptr @"??0D@n1@@QEAA@AEAH@Z"(ptr %v33, ptr %v32)
  %t1 = load i32, ptr %v32, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v33, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?f@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@n11@@YAHXZ"() comdat {
L0:
  %v147 = alloca [4 x i8], align 4
  %v148 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v147, i8 0, i64 4, i1 false)
  store i32 1, ptr %v147, align 4
  store i32 2, ptr %v148, align 4
  %t0 = load i32, ptr %v148, align 4
  %t1 = add nsw i32 %t0, 3
  store i32 %t1, ptr %v148, align 4
  %t2 = load i32, ptr %v148, align 4
  call void @"?add@S@n11@@QEAAXAEAHH@Z"(ptr %v147, ptr %v148, i32 %t2)
  %t3 = load i32, ptr %v147, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v147, align 4
  %t5 = load i32, ptr %v147, align 4
  call void @"?add@S@n11@@QEAAXAEAHH@Z"(ptr %v147, ptr %v147, i32 %t5)
  %t6 = load i32, ptr %v147, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load i32, ptr %v148, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"?f@n11@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f4@n21@@YAHXZ"() comdat {
L0:
  %v260 = alloca i32, align 4
  %v261 = alloca [4 x i8], align 4
  store i32 4, ptr %v260, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v261, i8 0, i64 4, i1 false)
  store i32 1, ptr %v261, align 4
  %t0 = load i32, ptr %v260, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v260, align 4
  %t2 = load i32, ptr %v260, align 4
  %t3 = call i32 @"?g@S@n21@@QEBAHAEBHH@Z"(ptr %v261, ptr %v260, i32 %t2)
  ret i32 %t3
}

$"?f4@n21@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@n31@@YAHXZ"() comdat {
L0:
  %v458 = alloca i32, align 4
  %v459 = alloca [12 x i8], align 4
  %v460 = alloca [12 x i8], align 4
  store i32 1, ptr %v458, align 4
  %t0 = load i32, ptr %v458, align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr %v458, align 4
  %t2 = load i32, ptr %v458, align 4
  %t3 = call ptr @"??0M@n31@@QEAA@AEAHHAEBH@Z"(ptr %v459, ptr %v458, i32 %t2, ptr %v458)
  %t4 = load i32, ptr %v458, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v458, align 4
  %t6 = load i32, ptr %v458, align 4
  %t7 = call ptr @"??0M@n31@@QEAA@AEAHHAEBH@Z"(ptr %v460, ptr %v458, i32 %t6, ptr %v458)
  %t8 = load i32, ptr %v459, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = getelementptr inbounds i8, ptr %v459, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t9, %t12
  %t14 = getelementptr inbounds i8, ptr %v459, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = mul nsw i32 %t16, 1000
  %t18 = load i32, ptr %v460, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t17, %t19
  %t21 = getelementptr inbounds i8, ptr %v460, i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t20, %t23
  %t25 = getelementptr inbounds i8, ptr %v460, i64 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

$"?f@n31@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0W@n0@@QEAA@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %v15, align 8
  store i32 5, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0W@n0@@QEAA@AEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@n1@@QEAA@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call ptr @"??0B@n1@@QEAA@AEAH@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v29, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0D@n1@@QEAA@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"?add@S@n11@@QEAAXAEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %v144 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v143, align 8
  store i32 %a1, ptr %v144, align 4
  %t0 = load i32, ptr %v144, align 4
  %t1 = load ptr, ptr %v143, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v143, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  ret void
}

$"?add@S@n11@@QEAAXAEAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@S@n21@@QEBAHAEBHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v253 = alloca ptr, align 8
  %v254 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v253, align 8
  store i32 %a1, ptr %v254, align 4
  %t0 = load ptr, ptr %v253, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v254, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?g@S@n21@@QEBAHAEBHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@n31@@QEAA@AEAHHAEBH@Z"(ptr %this, ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v453 = alloca ptr, align 8
  %v454 = alloca i32, align 4
  %v455 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v453, align 8
  store i32 %a1, ptr %v454, align 4
  store ptr %a2, ptr %v455, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v453, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = load i32, ptr %v454, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 8
  %t8 = load ptr, ptr %v455, align 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0M@n31@@QEAA@AEAHHAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@n1@@QEAA@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 5
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@n1@@QEAA@AEAH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

