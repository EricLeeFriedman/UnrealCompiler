target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3PAHA" = dso_local global [3 x i32] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v93 = alloca i32, align 4
  store i32 0, ptr %v93, align 4
  %t0 = call i32 @"??$f1@H@@YAHH@Z"(i32 0)
  %t1 = load i32, ptr %v93, align 4
  %t2 = call i32 @"??$f1@H@@YAHH@Z"(i32 %t1)
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t0, %t3
  %t5 = load i32, ptr %v93, align 4
  %t6 = call i32 @"??$f2@H$$V@@YAHH@Z"(i32 %t5)
  %t7 = mul nsw i32 %t6, 9
  %t8 = add nsw i32 %t4, %t7
  %t9 = load i32, ptr %v93, align 4
  %t10 = call i32 @"??$f3@H$$V@@YAHH@Z"(i32 %t9)
  %t11 = mul nsw i32 %t10, 27
  %t12 = add nsw i32 %t8, %t11
  %t13 = call i32 @"??$f3@H$$V@@YAHH@Z"(i32 0)
  %t14 = mul nsw i32 %t13, 81
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v93, align 4
  %t17 = call i32 @"??$f4@H@@YAHH@Z"(i32 %t16)
  %t18 = mul nsw i32 %t17, 243
  %t19 = add nsw i32 %t15, %t18
  %t20 = load i32, ptr %v93, align 4
  %t21 = call i32 @"??$f5@H@@YAHHPEAH@Z"(i32 %t20, ptr %v93)
  %t22 = mul nsw i32 %t21, 729
  %t23 = add nsw i32 %t19, %t22
  %t24 = load i32, ptr %v93, align 4
  %t25 = call i32 @"??$f6@H@@YAHHPEQS@@H@Z"(i32 %t24, i32 0)
  %t26 = mul nsw i32 %t25, 2187
  %t27 = add nsw i32 %t23, %t26
  %t28 = load i32, ptr %v93, align 4
  %t29 = call i32 @"??$f6@HH@@YAHHPEAH@Z"(i32 %t28, ptr @"?a@@3PAHA")
  %t30 = mul nsw i32 %t29, 6561
  %t31 = add nsw i32 %t27, %t30
  %t32 = call i32 @"??$f7@X@@YAHPEAH@Z"(ptr %v93)
  %t33 = mul nsw i32 %t32, 19683
  %t34 = add nsw i32 %t31, %t33
  ret i32 %t34
}

define linkonce_odr dso_local i32 @"??$f1@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  ret i32 2
}

$"??$f1@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f2@H$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  ret i32 1
}

$"??$f2@H$$V@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@H$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  ret i32 1
}

$"??$f3@H$$V@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f4@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  ret i32 2
}

$"??$f4@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f5@H@@YAHHPEAH@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v69 = alloca i32, align 4
  %v70 = alloca ptr, align 8
  store i32 %a0, ptr %v69, align 4
  store ptr %a1, ptr %v70, align 8
  ret i32 2
}

$"??$f5@H@@YAHHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f6@H@@YAHHPEQS@@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v80 = alloca i32, align 4
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  store i32 %a1, ptr %v81, align 4
  ret i32 2
}

$"??$f6@H@@YAHHPEQS@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f6@HH@@YAHHPEAH@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v75 = alloca i32, align 4
  %v95 = alloca ptr, align 8
  store i32 %a0, ptr %v75, align 4
  store ptr %a1, ptr %v95, align 8
  ret i32 1
}

$"??$f6@HH@@YAHHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f7@X@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  ret i32 1
}

$"??$f7@X@@YAHPEAH@Z" = comdat any

