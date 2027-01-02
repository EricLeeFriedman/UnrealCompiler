target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@$$TUP@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@$$TUQ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@$$TUR@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@$$TUV@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d@$$TUP@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d@$$TUQ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d@$$TUR@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d@$$TUV@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@HUR@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@UP@@UQ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@PEBDUR@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@PEADUR@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@PEAXUR@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@UR@@$$T@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@$$TUPm@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@$$TUPv@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_17@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@UPv@@UP@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_18@@YAHUP@@@Z"(i8 %a0) {
L0:
  %v86 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v86, align 1
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define dso_local i32 @"?u_19@@YAHUP@@@Z"(i8 %a0) {
L0:
  %v88 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v88, align 1
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define dso_local i32 @"?u_20@@YAHUR@@@Z"(i8 %a0) {
L0:
  %v90 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v90, align 1
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define dso_local i32 @"?c_21@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$e@$$TUP@@@@YAHXZ"()
  %t1 = call i32 @"??$e@$$TUQ@@@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$e@$$TUR@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$e@$$TUV@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$e@HUR@@@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$e@UP@@UQ@@@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$e@$$TUPm@@@@YAHXZ"()
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$e@$$TUPv@@@@YAHXZ"()
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v94 = alloca i32, align 4
  store i32 0, ptr %v94, align 4
  %t0 = load i32, ptr %v94, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v94, align 4
  %t4 = load i32, ptr %v94, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v94, align 4
  %t8 = load i32, ptr %v94, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v94, align 4
  %t12 = load i32, ptr %v94, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v94, align 4
  %t16 = load i32, ptr %v94, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v94, align 4
  %t20 = load i32, ptr %v94, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v94, align 4
  %t24 = load i32, ptr %v94, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v94, align 4
  %t28 = load i32, ptr %v94, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v94, align 4
  %t32 = load i32, ptr %v94, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v94, align 4
  %t36 = load i32, ptr %v94, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v94, align 4
  %t40 = load i32, ptr %v94, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v94, align 4
  %t44 = load i32, ptr %v94, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_12@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v94, align 4
  %t48 = load i32, ptr %v94, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_13@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v94, align 4
  %t52 = load i32, ptr %v94, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_14@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v94, align 4
  %t56 = load i32, ptr %v94, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_15@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v94, align 4
  %t60 = load i32, ptr %v94, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_16@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v94, align 4
  %t64 = load i32, ptr %v94, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_17@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v94, align 4
  %t68 = load i32, ptr %v94, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?c_21@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v94, align 4
  %t72 = load i32, ptr %v94, align 4
  %t73 = and i32 %t72, 2147483647
  ret i32 %t73
}

define linkonce_odr dso_local i32 @"??$c@$$TUP@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@$$TUP@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@$$TUQ@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@$$TUQ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@$$TUR@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@$$TUR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@$$TUV@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$c@$$TUV@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d@$$TUP@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$d@$$TUP@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d@$$TUQ@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$d@$$TUQ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d@$$TUR@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$d@$$TUR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d@$$TUV@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$d@$$TUV@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@HUR@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 4
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@HUR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@UP@@UQ@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@UP@@UQ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@PEBDUR@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@PEBDUR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@PEADUR@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@PEADUR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@PEAXUR@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@PEAXUR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@UR@@$$T@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@UR@@$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@$$TUPm@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 4
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@$$TUPm@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@$$TUPv@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$c@$$TUPv@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@UPv@@UP@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$c@UPv@@UP@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@$$TUP@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e@$$TUP@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@$$TUQ@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e@$$TUQ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@$$TUR@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e@$$TUR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@$$TUV@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$e@$$TUV@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@HUR@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e@HUR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@UP@@UQ@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e@UP@@UQ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@$$TUPm@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e@$$TUPm@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@$$TUPv@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$e@$$TUPv@@@@YAHXZ" = comdat any

