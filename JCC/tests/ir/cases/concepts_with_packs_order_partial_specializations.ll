target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_40@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 1000
  %t1 = mul nsw i32 2, 100
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 2, 10
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

define dso_local i32 @"?u_0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k0@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k1@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k2@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k3@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k4@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k5@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k6@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k7@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k8@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k9@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_10@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k10@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_11@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k11@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_12@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k12@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_13@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k13@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_14@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k14@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_15@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k15@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_16@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k16@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_17@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k17@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_18@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k18@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_19@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k19@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_20@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k20@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_21@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k21@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_22@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k22@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_23@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k23@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_24@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k24@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_25@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k25@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v414 = alloca i32, align 4
  store i32 0, ptr %v414, align 4
  %t0 = load i32, ptr %v414, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?u_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v414, align 4
  %t4 = load i32, ptr %v414, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?u_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v414, align 4
  %t8 = load i32, ptr %v414, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?u_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v414, align 4
  %t12 = load i32, ptr %v414, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?u_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v414, align 4
  %t16 = load i32, ptr %v414, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?u_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v414, align 4
  %t20 = load i32, ptr %v414, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?u_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v414, align 4
  %t24 = load i32, ptr %v414, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?u_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v414, align 4
  %t28 = load i32, ptr %v414, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?u_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v414, align 4
  %t32 = load i32, ptr %v414, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?u_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v414, align 4
  %t36 = load i32, ptr %v414, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?u_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v414, align 4
  %t40 = load i32, ptr %v414, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?u_10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v414, align 4
  %t44 = load i32, ptr %v414, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?u_11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v414, align 4
  %t48 = load i32, ptr %v414, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?u_12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v414, align 4
  %t52 = load i32, ptr %v414, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?u_13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v414, align 4
  %t56 = load i32, ptr %v414, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?u_14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v414, align 4
  %t60 = load i32, ptr %v414, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?u_15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v414, align 4
  %t64 = load i32, ptr %v414, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?u_16@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v414, align 4
  %t68 = load i32, ptr %v414, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?u_17@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v414, align 4
  %t72 = load i32, ptr %v414, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?u_18@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v414, align 4
  %t76 = load i32, ptr %v414, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?u_19@@YAHXZ"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v414, align 4
  %t80 = load i32, ptr %v414, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?u_20@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v414, align 4
  %t84 = load i32, ptr %v414, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"?u_21@@YAHXZ"()
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v414, align 4
  %t88 = load i32, ptr %v414, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?u_22@@YAHXZ"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v414, align 4
  %t92 = load i32, ptr %v414, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"?u_23@@YAHXZ"()
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v414, align 4
  %t96 = load i32, ptr %v414, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"?u_24@@YAHXZ"()
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v414, align 4
  %t100 = load i32, ptr %v414, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"?u_25@@YAHXZ"()
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v414, align 4
  %t104 = load i32, ptr %v414, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?c_40@@YAHXZ"()
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v414, align 4
  %t108 = load i32, ptr %v414, align 4
  %t109 = and i32 %t108, 2147483647
  ret i32 %t109
}

define linkonce_odr dso_local i32 @"??$k0@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k0@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k1@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k2@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k3@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k3@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k4@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k4@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k5@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k5@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k6@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k6@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k7@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"??$k7@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k8@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k8@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k9@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k9@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k10@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k10@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k11@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k11@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k12@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k12@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k13@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k13@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k14@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k14@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k15@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k15@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k16@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k16@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k17@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k17@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k18@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k18@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k19@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k19@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k20@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k20@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k21@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k21@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k22@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k22@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k23@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k23@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k24@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k24@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k25@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k25@H@@YAHXZ" = comdat any

