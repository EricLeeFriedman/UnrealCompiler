target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %v58 = alloca ptr, align 8
  store ptr null, ptr %v58, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?c_i@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$qq@PEAXUC@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$qq@PEAUB0@@UP@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_2a@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2b@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2c@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2d@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2e@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2f@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2g@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2h@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2i@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2j@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2k@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2l@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2m@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2q@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2r@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2s@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2t@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2u@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2v@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2x@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_2n@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define dso_local i32 @"?c_2o@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v132 = alloca i32, align 4
  store i32 0, ptr %v132, align 4
  %t0 = load i32, ptr %v132, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v132, align 4
  %t4 = load i32, ptr %v132, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v132, align 4
  %t8 = load i32, ptr %v132, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v132, align 4
  %t12 = load i32, ptr %v132, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v132, align 4
  %t16 = load i32, ptr %v132, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v132, align 4
  %t20 = load i32, ptr %v132, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v132, align 4
  %t24 = load i32, ptr %v132, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v132, align 4
  %t28 = load i32, ptr %v132, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_h@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v132, align 4
  %t32 = load i32, ptr %v132, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_i@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v132, align 4
  %t36 = load i32, ptr %v132, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_2a@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v132, align 4
  %t40 = load i32, ptr %v132, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_2b@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v132, align 4
  %t44 = load i32, ptr %v132, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_2c@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v132, align 4
  %t48 = load i32, ptr %v132, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_2d@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v132, align 4
  %t52 = load i32, ptr %v132, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_2e@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v132, align 4
  %t56 = load i32, ptr %v132, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_2f@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v132, align 4
  %t60 = load i32, ptr %v132, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_2g@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v132, align 4
  %t64 = load i32, ptr %v132, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_2h@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v132, align 4
  %t68 = load i32, ptr %v132, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?c_2i@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v132, align 4
  %t72 = load i32, ptr %v132, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?c_2j@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v132, align 4
  %t76 = load i32, ptr %v132, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?c_2k@@YAHXZ"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v132, align 4
  %t80 = load i32, ptr %v132, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?c_2l@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v132, align 4
  %t84 = load i32, ptr %v132, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"?c_2m@@YAHXZ"()
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v132, align 4
  %t88 = load i32, ptr %v132, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?c_2q@@YAHXZ"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v132, align 4
  %t92 = load i32, ptr %v132, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"?c_2r@@YAHXZ"()
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v132, align 4
  %t96 = load i32, ptr %v132, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"?c_2s@@YAHXZ"()
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v132, align 4
  %t100 = load i32, ptr %v132, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"?c_2t@@YAHXZ"()
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v132, align 4
  %t104 = load i32, ptr %v132, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?c_2u@@YAHXZ"()
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v132, align 4
  %t108 = load i32, ptr %v132, align 4
  %t109 = mul i32 %t108, 31
  %t110 = call i32 @"?c_2v@@YAHXZ"()
  %t111 = add i32 %t109, %t110
  store i32 %t111, ptr %v132, align 4
  %t112 = load i32, ptr %v132, align 4
  %t113 = mul i32 %t112, 31
  %t114 = call i32 @"?c_2x@@YAHXZ"()
  %t115 = add i32 %t113, %t114
  store i32 %t115, ptr %v132, align 4
  %t116 = load i32, ptr %v132, align 4
  %t117 = mul i32 %t116, 31
  %t118 = call i32 @"?c_2n@@YAHXZ"()
  %t119 = add i32 %t117, %t118
  store i32 %t119, ptr %v132, align 4
  %t120 = load i32, ptr %v132, align 4
  %t121 = mul i32 %t120, 31
  %t122 = call i32 @"?c_2o@@YAHXZ"()
  %t123 = add i32 %t121, %t122
  store i32 %t123, ptr %v132, align 4
  %t124 = load i32, ptr %v132, align 4
  %t125 = and i32 %t124, 2147483647
  ret i32 %t125
}

define linkonce_odr dso_local i32 @"??$qq@PEAXUC@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$qq@PEAXUC@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$qq@PEAUB0@@UP@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$qq@PEAUB0@@UP@@@@YAHXZ" = comdat any

@"?v@@3PEBXEB" = external dso_local global ptr, align 8

@"?n@@3HA" = external dso_local global i32, align 4

@"?dd@@3NA" = external dso_local global double, align 8

@"?bb@@3_NA" = external dso_local global i8, align 1

