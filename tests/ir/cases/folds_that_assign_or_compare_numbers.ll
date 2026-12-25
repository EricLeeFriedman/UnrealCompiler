target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %t0 = call i32 @"??$c_add@HHHH@@YAHHHHH@Z"(i32 1, i32 2, i32 3, i32 4)
  %t1 = call i32 @"??$c_add_to@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$c_into@HHH@@YAHHHH@Z"(i32 5, i32 6, i32 7)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v53, align 4
  %t7 = call i32 @"??$c_set@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t8 = call i32 @"??$c_from@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v54, align 4
  %t11 = call i32 @"??$c_less@HHH@@YAHHHH@Z"(i32 3, i32 2, i32 1)
  %t12 = call i32 @"??$c_same@HIJ@@YAHHIJ@Z"(i32 2, i32 2, i32 1)
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t11, %t13
  %t15 = fneg double 0x3FF8000000000000
  %t16 = call i32 @"??$c_more@HHN@@YAHHHN@Z"(i32 5, i32 0, double %t15)
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t14, %t17
  %t19 = call i32 @"??$c_same@H@@YAHH@Z"(i32 4)
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t18, %t20
  store i32 %t21, ptr %v55, align 4
  %t22 = load i32, ptr %v53, align 4
  %t23 = load i32, ptr %v54, align 4
  %t24 = mul nsw i32 %t23, 7
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr %v55, align 4
  %t27 = mul nsw i32 %t26, 1000000
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

define linkonce_odr dso_local i32 @"??$c_add@HHHH@@YAHHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  store i32 %a1, ptr %v58, align 4
  store i32 %a2, ptr %v59, align 4
  store i32 %a3, ptr %v60, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = load i32, ptr %v57, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v57, align 4
  %t3 = load i32, ptr %v59, align 4
  %t4 = load i32, ptr %v57, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v57, align 4
  %t6 = load i32, ptr %v60, align 4
  %t7 = load i32, ptr %v57, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v57, align 4
  %t9 = load i32, ptr %v57, align 4
  ret i32 %t9
}

$"??$c_add@HHHH@@YAHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_add_to@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  store i32 %a1, ptr %v58, align 4
  store i32 %a2, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = load i32, ptr %v58, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v58, align 4
  %t3 = load i32, ptr %v58, align 4
  %t4 = load i32, ptr %v57, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v57, align 4
  %t6 = load i32, ptr %v57, align 4
  ret i32 %t6
}

$"??$c_add_to@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_into@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v21 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v57, align 4
  store i32 %a2, ptr %v58, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = load i32, ptr %v21, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v21, align 4
  %t3 = load i32, ptr %v58, align 4
  %t4 = load i32, ptr %v21, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v21, align 4
  %t6 = load i32, ptr %v21, align 4
  ret i32 %t6
}

$"??$c_into@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_set@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v27 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  store i32 %a1, ptr %v57, align 4
  store i32 %a2, ptr %v58, align 4
  %t0 = load i32, ptr %v57, align 4
  store i32 %t0, ptr %v27, align 4
  %t1 = load i32, ptr %v58, align 4
  store i32 %t1, ptr %v27, align 4
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %v31, align 4
  %t3 = load i32, ptr %v31, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v27, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$c_set@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_from@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v34 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  store i32 %a1, ptr %v57, align 4
  store i32 %a2, ptr %v58, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = load i32, ptr %v58, align 4
  %t2 = shl i32 %t1, %t0
  store i32 %t2, ptr %v58, align 4
  %t3 = load i32, ptr %v58, align 4
  %t4 = load i32, ptr %v57, align 4
  %t5 = shl i32 %t4, %t3
  store i32 %t5, ptr %v57, align 4
  %t6 = load i32, ptr %v57, align 4
  ret i32 %t6
}

$"??$c_from@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_less@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  store i32 %a1, ptr %v58, align 4
  store i32 %a2, ptr %v59, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = load i32, ptr %v58, align 4
  %t2 = icmp slt i32 %t0, %t1
  %t3 = load i32, ptr %v59, align 4
  %t4 = zext i1 %t2 to i32
  %t5 = icmp slt i32 %t4, %t3
  %t6 = zext i1 %t5 to i32
  ret i32 %t6
}

$"??$c_less@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_same@HIJ@@YAHHIJ@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  store i32 %a1, ptr %v58, align 4
  store i32 %a2, ptr %v59, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = load i32, ptr %v59, align 4
  %t2 = icmp eq i32 %t0, %t1
  %t3 = load i32, ptr %v57, align 4
  %t4 = zext i1 %t2 to i32
  %t5 = icmp eq i32 %t3, %t4
  %t6 = zext i1 %t5 to i32
  ret i32 %t6
}

$"??$c_same@HIJ@@YAHHIJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_more@HHN@@YAHHHN@Z"(i32 %a0, i32 %a1, double %a2) comdat {
L0:
  %v48 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca double, align 8
  store i32 %a0, ptr %v48, align 4
  store i32 %a1, ptr %v57, align 4
  store double %a2, ptr %v58, align 8
  %t0 = load i32, ptr %v48, align 4
  %t1 = load i32, ptr %v57, align 4
  %t2 = icmp sgt i32 %t0, %t1
  %t3 = load double, ptr %v58, align 8
  %t4 = uitofp i1 %t2 to double
  %t5 = fcmp ogt double %t4, %t3
  %t6 = zext i1 %t5 to i32
  ret i32 %t6
}

$"??$c_more@HHN@@YAHHHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_same@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  ret i32 %t0
}

$"??$c_same@H@@YAHH@Z" = comdat any

