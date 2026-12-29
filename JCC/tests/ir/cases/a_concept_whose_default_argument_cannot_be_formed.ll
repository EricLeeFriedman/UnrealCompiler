target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v79 = alloca i32, align 4
  %t0 = call i32 @"??$not_able@UBare@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$not_able@UWith@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v79, align 4
  %t4 = load i32, ptr %v79, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = call i32 @"??$not_with@UBare@@H@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$not_with@UWith@@H@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v79, align 4
  %t11 = load i32, ptr %v79, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = call i32 @"??$or_true@UBare@@@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$or_true@UWith@@@@YAHXZ"()
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v79, align 4
  %t18 = load i32, ptr %v79, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = call i32 @"??$other_argument@UBare@@@@YAHXZ"()
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v79, align 4
  %t22 = load i32, ptr %v79, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = call i32 @"??$nested@UBare@@@@YAHXZ"()
  %t25 = add nsw i32 %t23, %t24
  store i32 %t25, ptr %v79, align 4
  %t26 = load i32, ptr %v79, align 4
  %t27 = mul nsw i32 %t26, 100
  %t28 = call i32 @"??$as_argument@UBare@@@@YAHJ@Z"(i32 0)
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t27, %t29
  %t31 = call i32 @"??$as_argument@UWith@@@@YAHH@Z"(i32 0)
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v79, align 4
  %t33 = load i32, ptr %v79, align 4
  %t34 = srem i32 %t33, 1000003
  %t35 = call i32 @"??$result@UBare@@@@YAHJ@Z"(i32 0)
  %t36 = mul nsw i32 %t35, 10
  %t37 = add nsw i32 %t34, %t36
  %t38 = call i32 @"??$result@UWith@@@@YAHH@Z"(i32 0)
  %t39 = add nsw i32 %t37, %t38
  ret i32 %t39
}

define linkonce_odr dso_local i32 @"??$not_able@UBare@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$not_able@UBare@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$not_able@UWith@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$not_able@UWith@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$not_with@UBare@@H@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$not_with@UBare@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$not_with@UWith@@H@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$not_with@UWith@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$or_true@UBare@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$or_true@UBare@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$or_true@UWith@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$or_true@UWith@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$other_argument@UBare@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$other_argument@UBare@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$nested@UBare@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$nested@UBare@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$as_argument@UBare@@@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  ret i32 2
}

$"??$as_argument@UBare@@@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as_argument@UWith@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  ret i32 1
}

$"??$as_argument@UWith@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$result@UBare@@@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  ret i32 2
}

$"??$result@UBare@@@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$result@UWith@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  ret i32 1
}

$"??$result@UWith@@@@YAHH@Z" = comdat any

