target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k1@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k2@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k3@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k4@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k5@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k6@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k7@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 9, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 9, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 9, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 9, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 1, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

define dso_local i32 @"?c_17@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 9, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v121 = alloca i32, align 4
  store i32 0, ptr %v121, align 4
  %t0 = load i32, ptr %v121, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v121, align 4
  %t4 = load i32, ptr %v121, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v121, align 4
  %t8 = load i32, ptr %v121, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v121, align 4
  %t12 = load i32, ptr %v121, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v121, align 4
  %t16 = load i32, ptr %v121, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v121, align 4
  %t20 = load i32, ptr %v121, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v121, align 4
  %t24 = load i32, ptr %v121, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v121, align 4
  %t28 = load i32, ptr %v121, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_11@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v121, align 4
  %t32 = load i32, ptr %v121, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_12@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v121, align 4
  %t36 = load i32, ptr %v121, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_13@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v121, align 4
  %t40 = load i32, ptr %v121, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_14@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v121, align 4
  %t44 = load i32, ptr %v121, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_15@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v121, align 4
  %t48 = load i32, ptr %v121, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_16@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v121, align 4
  %t52 = load i32, ptr %v121, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_17@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v121, align 4
  %t56 = load i32, ptr %v121, align 4
  %t57 = and i32 %t56, 2147483647
  ret i32 %t57
}

define linkonce_odr dso_local i32 @"??$k1@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 9, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

$"??$k1@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k2@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 9, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

$"??$k2@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k3@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 9, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

$"??$k3@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k4@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 1, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

$"??$k4@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k5@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 9, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

$"??$k5@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k6@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 1, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 1, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

$"??$k6@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k7@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 9, 10000
  %t1 = mul nsw i32 9, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 9, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 9, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 9
  ret i32 %t7
}

$"??$k7@UZ@@@@YAHXZ" = comdat any

