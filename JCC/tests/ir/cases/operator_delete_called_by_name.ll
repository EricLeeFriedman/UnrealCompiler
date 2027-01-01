target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_a1@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?c_a4@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_h1@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?c_ka@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@UG@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_ka1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k1@UG@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_kh@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@UH@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_o3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$o@UO3@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_o4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$o@UO4@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca i32, align 4
  store i32 0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v78, align 4
  %t4 = load i32, ptr %v78, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_a1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v78, align 4
  %t8 = load i32, ptr %v78, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_a4@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v78, align 4
  %t12 = load i32, ptr %v78, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_h@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v78, align 4
  %t16 = load i32, ptr %v78, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_h1@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v78, align 4
  %t20 = load i32, ptr %v78, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_ka@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v78, align 4
  %t24 = load i32, ptr %v78, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_ka1@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v78, align 4
  %t28 = load i32, ptr %v78, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_kh@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v78, align 4
  %t32 = load i32, ptr %v78, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_o3@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v78, align 4
  %t36 = load i32, ptr %v78, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_o4@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v78, align 4
  %t40 = load i32, ptr %v78, align 4
  %t41 = and i32 %t40, 2147483647
  ret i32 %t41
}

define linkonce_odr dso_local i32 @"??$k@UG@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$k@UG@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k1@UG@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$k1@UG@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@UH@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$k@UH@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@UO3@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$o@UO3@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@UO4@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$o@UO4@@@@YAHXZ" = comdat any

