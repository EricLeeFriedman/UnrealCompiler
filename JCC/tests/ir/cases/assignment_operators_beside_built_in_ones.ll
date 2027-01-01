target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@AEAPEADUS@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@AEAHUS@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@AEANUS@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@AEAW4D@@US@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@AEAW4B@@US@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@AEAUS@@U1@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@AEBHUS@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@AEAUS4@@US@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@AEAUS@@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@AEA_NAEBUS@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@HUS@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v136 = alloca i32, align 4
  store i32 0, ptr %v136, align 4
  %t0 = load i32, ptr %v136, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v136, align 4
  %t4 = load i32, ptr %v136, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v136, align 4
  %t8 = load i32, ptr %v136, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v136, align 4
  %t12 = load i32, ptr %v136, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v136, align 4
  %t16 = load i32, ptr %v136, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v136, align 4
  %t20 = load i32, ptr %v136, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v136, align 4
  %t24 = load i32, ptr %v136, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v136, align 4
  %t28 = load i32, ptr %v136, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v136, align 4
  %t32 = load i32, ptr %v136, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v136, align 4
  %t36 = load i32, ptr %v136, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v136, align 4
  %t40 = load i32, ptr %v136, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v136, align 4
  %t44 = load i32, ptr %v136, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

define linkonce_odr dso_local i32 @"??$all@AEAPEADUS@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@AEAPEADUS@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@AEAPEADUS@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@AEAPEADUS@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@AEAPEADUS@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@AEAPEADUS@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@AEAPEADUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@AEAHUS@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@AEAHUS@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@AEAHUS@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@AEAHUS@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@AEAHUS@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@AEAHUS@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@AEAHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@AEANUS@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@AEANUS@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@AEANUS@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@AEANUS@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@AEANUS@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@AEANUS@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@AEANUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@AEAW4D@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@AEAW4D@@US@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@AEAW4D@@US@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@AEAW4D@@US@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@AEAW4D@@US@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@AEAW4D@@US@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@AEAW4D@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@AEAW4B@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@AEAW4B@@US@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@AEAW4B@@US@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@AEAW4B@@US@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@AEAW4B@@US@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@AEAW4B@@US@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@AEAW4B@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@AEAUS@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@AEAUS@@U1@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@AEAUS@@U1@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@AEAUS@@U1@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@AEAUS@@U1@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@AEAUS@@U1@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@AEAUS@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@AEBHUS@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@AEBHUS@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@AEBHUS@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@AEBHUS@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@AEBHUS@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@AEBHUS@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@AEBHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@AEAUS4@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@AEAUS4@@US@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@AEAUS4@@US@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@AEAUS4@@US@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@AEAUS4@@US@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@AEAUS4@@US@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@AEAUS4@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@AEAUS@@H@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@AEAUS@@H@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@AEAUS@@H@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@AEAUS@@H@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@AEAUS@@H@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@AEAUS@@H@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@AEAUS@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@AEA_NAEBUS@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@AEA_NAEBUS@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@AEA_NAEBUS@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@AEA_NAEBUS@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@AEA_NAEBUS@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@AEA_NAEBUS@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@AEA_NAEBUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@HUS@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f1@HUS@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 37
  %t2 = call i32 @"??$f2@HUS@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 37
  %t5 = call i32 @"??$f3@HUS@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 37
  %t8 = call i32 @"??$f5@HUS@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 37
  %t11 = call i32 @"??$f6@HUS@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$all@HUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@AEAPEADUS@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f1@AEAPEADUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@AEAPEADUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 27, 1
  ret i32 %t0
}

$"??$f2@AEAPEADUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEAPEADUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 28, 1
  ret i32 %t0
}

$"??$f3@AEAPEADUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@AEAPEADUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@AEAPEADUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@AEAPEADUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 31, 1
  ret i32 %t0
}

$"??$f6@AEAPEADUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@AEAHUS@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f1@AEAHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@AEAHUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 27, 1
  ret i32 %t0
}

$"??$f2@AEAHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEAHUS@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f3@AEAHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@AEAHUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@AEAHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@AEAHUS@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f6@AEAHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@AEANUS@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f1@AEANUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@AEANUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 27, 1
  ret i32 %t0
}

$"??$f2@AEANUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEANUS@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f3@AEANUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@AEANUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@AEANUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@AEANUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 31, 1
  ret i32 %t0
}

$"??$f6@AEANUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@AEAW4D@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 26, 1
  ret i32 %t0
}

$"??$f1@AEAW4D@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@AEAW4D@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 27, 1
  ret i32 %t0
}

$"??$f2@AEAW4D@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEAW4D@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 28, 1
  ret i32 %t0
}

$"??$f3@AEAW4D@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@AEAW4D@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@AEAW4D@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@AEAW4D@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 31, 1
  ret i32 %t0
}

$"??$f6@AEAW4D@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@AEAW4B@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 26, 1
  ret i32 %t0
}

$"??$f1@AEAW4B@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@AEAW4B@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 27, 1
  ret i32 %t0
}

$"??$f2@AEAW4B@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEAW4B@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 28, 1
  ret i32 %t0
}

$"??$f3@AEAW4B@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@AEAW4B@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@AEAW4B@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@AEAW4B@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 31, 1
  ret i32 %t0
}

$"??$f6@AEAW4B@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@AEAUS@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 26, 1
  ret i32 %t0
}

$"??$f1@AEAUS@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@AEAUS@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 27, 1
  ret i32 %t0
}

$"??$f2@AEAUS@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEAUS@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 28, 1
  ret i32 %t0
}

$"??$f3@AEAUS@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@AEAUS@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@AEAUS@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@AEAUS@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 31, 1
  ret i32 %t0
}

$"??$f6@AEAUS@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@AEBHUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 26, 1
  ret i32 %t0
}

$"??$f1@AEBHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@AEBHUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 27, 1
  ret i32 %t0
}

$"??$f2@AEBHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEBHUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 28, 1
  ret i32 %t0
}

$"??$f3@AEBHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@AEBHUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@AEBHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@AEBHUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 31, 1
  ret i32 %t0
}

$"??$f6@AEBHUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@AEAUS4@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 26, 1
  ret i32 %t0
}

$"??$f1@AEAUS4@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@AEAUS4@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 27, 1
  ret i32 %t0
}

$"??$f2@AEAUS4@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEAUS4@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 28, 1
  ret i32 %t0
}

$"??$f3@AEAUS4@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@AEAUS4@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@AEAUS4@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@AEAUS4@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 31, 1
  ret i32 %t0
}

$"??$f6@AEAUS4@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@AEAUS@@H@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 26, 1
  ret i32 %t0
}

$"??$f1@AEAUS@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@AEAUS@@H@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 27, 1
  ret i32 %t0
}

$"??$f2@AEAUS@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEAUS@@H@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 28, 1
  ret i32 %t0
}

$"??$f3@AEAUS@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@AEAUS@@H@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@AEAUS@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@AEAUS@@H@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 31, 1
  ret i32 %t0
}

$"??$f6@AEAUS@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@AEA_NAEBUS@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f1@AEA_NAEBUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@AEA_NAEBUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 27, 1
  ret i32 %t0
}

$"??$f2@AEA_NAEBUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEA_NAEBUS@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f3@AEA_NAEBUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@AEA_NAEBUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@AEA_NAEBUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@AEA_NAEBUS@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f6@AEA_NAEBUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@HUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 26, 1
  ret i32 %t0
}

$"??$f1@HUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@HUS@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f2@HUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@HUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 28, 1
  ret i32 %t0
}

$"??$f3@HUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f5@HUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 30, 1
  ret i32 %t0
}

$"??$f5@HUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f6@HUS@@@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 31, 1
  ret i32 %t0
}

$"??$f6@HUS@@@@YAHXZ" = comdat any

