target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v152 = alloca i32, align 4
  %v153 = alloca i32, align 4
  %t0 = call i32 @"??$f@H@by_directive@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$f@D@by_directive@@YAHD@Z"(i8 97)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v152, align 4
  %t4 = load i32, ptr %v152, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = call i32 @"??$same@HH@by_directive@@YAHHH@Z"(i32 1, i32 1)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$same@DD@by_directive@@YAHDD@Z"(i8 97, i8 97)
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v152, align 4
  %t11 = load i32, ptr %v152, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = call i32 @"??$g@H@by_directive@@YAHH@Z"(i32 1)
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$g@D@by_directive@@YAHD@Z"(i8 97)
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v152, align 4
  %t18 = load i32, ptr %v152, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = call i32 @"??$f@H@by_declaration@@YAHH@Z"(i32 1)
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??$f@D@by_declaration@@YAHD@Z"(i8 97)
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v152, align 4
  %t25 = call i32 @"??$nested@H@@YAHH@Z"(i32 1)
  %t26 = mul nsw i32 %t25, 10
  %t27 = call i32 @"??$nested@D@@YAHD@Z"(i8 97)
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v153, align 4
  %t29 = load i32, ptr %v153, align 4
  %t30 = mul nsw i32 %t29, 100
  %t31 = call i32 @"??$nested_head@DH@@YAHDH@Z"(i8 97, i32 1)
  %t32 = mul nsw i32 %t31, 10
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"??$nested_head@HD@@YAHHD@Z"(i32 1, i8 97)
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v153, align 4
  %t36 = load i32, ptr %v153, align 4
  %t37 = mul nsw i32 %t36, 100
  %t38 = call i32 @"??$defaulted@H@@YAHH@Z"(i32 1)
  %t39 = mul nsw i32 %t38, 10
  %t40 = add nsw i32 %t37, %t39
  %t41 = call i32 @"??$defaulted@D@@YAHD@Z"(i8 97)
  %t42 = add nsw i32 %t40, %t41
  store i32 %t42, ptr %v153, align 4
  %t43 = load i32, ptr %v153, align 4
  %t44 = mul nsw i32 %t43, 100
  %t45 = call i32 @"??$defaulted_head@H@@YAHH@Z"(i32 1)
  %t46 = mul nsw i32 %t45, 10
  %t47 = add nsw i32 %t44, %t46
  %t48 = call i32 @"??$defaulted_head@D@@YAHD@Z"(i8 97)
  %t49 = add nsw i32 %t47, %t48
  store i32 %t49, ptr %v153, align 4
  %t50 = load i32, ptr %v152, align 4
  %t51 = load i32, ptr %v153, align 4
  %t52 = sub nsw i32 %t50, %t51
  %t53 = add nsw i32 %t52, 7
  ret i32 %t53
}

define linkonce_odr dso_local i32 @"??$f@H@by_directive@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  ret i32 2
}

$"??$f@H@by_directive@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@by_directive@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v38 = alloca i8, align 1
  store i8 %a0, ptr %v38, align 1
  ret i32 1
}

$"??$f@D@by_directive@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@HH@by_directive@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  store i32 %a1, ptr %v54, align 4
  ret i32 2
}

$"??$same@HH@by_directive@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@DD@by_directive@@YAHDD@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v47 = alloca i8, align 1
  %v48 = alloca i8, align 1
  store i8 %a0, ptr %v47, align 1
  store i8 %a1, ptr %v48, align 1
  ret i32 1
}

$"??$same@DD@by_directive@@YAHDD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@by_directive@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  ret i32 2
}

$"??$g@H@by_directive@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@D@by_directive@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v58 = alloca i8, align 1
  store i8 %a0, ptr %v58, align 1
  ret i32 1
}

$"??$g@D@by_directive@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@by_declaration@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  ret i32 2
}

$"??$f@H@by_declaration@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@by_declaration@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v69 = alloca i8, align 1
  store i8 %a0, ptr %v69, align 1
  ret i32 1
}

$"??$f@D@by_declaration@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nested@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  ret i32 2
}

$"??$nested@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nested@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v78 = alloca i8, align 1
  store i8 %a0, ptr %v78, align 1
  ret i32 1
}

$"??$nested@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nested_head@DH@@YAHDH@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v93 = alloca i8, align 1
  %v94 = alloca i32, align 4
  store i8 %a0, ptr %v93, align 1
  store i32 %a1, ptr %v94, align 4
  ret i32 1
}

$"??$nested_head@DH@@YAHDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nested_head@HD@@YAHHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v99 = alloca i32, align 4
  %v100 = alloca i8, align 1
  store i32 %a0, ptr %v99, align 4
  store i8 %a1, ptr %v100, align 1
  ret i32 2
}

$"??$nested_head@HD@@YAHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$defaulted@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v108 = alloca i32, align 4
  store i32 %a0, ptr %v108, align 4
  ret i32 2
}

$"??$defaulted@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$defaulted@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v104 = alloca i8, align 1
  store i8 %a0, ptr %v104, align 1
  ret i32 1
}

$"??$defaulted@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$defaulted_head@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v116 = alloca i32, align 4
  store i32 %a0, ptr %v116, align 4
  ret i32 2
}

$"??$defaulted_head@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$defaulted_head@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v112 = alloca i8, align 1
  store i8 %a0, ptr %v112, align 1
  ret i32 1
}

$"??$defaulted_head@D@@YAHD@Z" = comdat any

