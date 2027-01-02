target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"??$f@H@@YAHAEBH@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?b@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@UH@@@@YAHAEBUH@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c@@YAHXZ"() {
L0:
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 2
  %t2 = add i64 1, %t1
  %t3 = sext i32 9 to i64
  %t4 = mul i64 %t3, 1
  %t5 = add i64 %t2, %t4
  %t6 = sext i32 27 to i64
  %t7 = mul i64 %t6, 1
  %t8 = add i64 %t5, %t7
  %t9 = sext i32 81 to i64
  %t10 = mul i64 %t9, 2
  %t11 = add i64 %t8, %t10
  %t12 = trunc i64 %t11 to i32
  ret i32 %t12
}

define dso_local i32 @"?l@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@UX@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?n@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@UY@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?d@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@UP@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?e@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@UQ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@UR@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?h@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@US@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?i@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@UU@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?j@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@UW@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@@YAHXZ"()
  %t1 = call i32 @"?b@@YAHXZ"()
  %t2 = mul nsw i32 3, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?c@@YAHXZ"()
  %t5 = call i32 @"?d@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 9, %t6
  %t8 = add nsw i32 %t3, %t7
  %t9 = call i32 @"?e@@YAHXZ"()
  %t10 = mul nsw i32 5000, %t9
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?g@@YAHXZ"()
  %t13 = call i32 @"?h@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  %t15 = mul nsw i32 11, %t14
  %t16 = add nsw i32 %t11, %t15
  %t17 = call i32 @"?i@@YAHXZ"()
  %t18 = call i32 @"?j@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  %t20 = mul nsw i32 13, %t19
  %t21 = add nsw i32 %t16, %t20
  %t22 = call i32 @"?l@@YAHXZ"()
  %t23 = call i32 @"?n@@YAHXZ"()
  %t24 = mul nsw i32 5, %t23
  %t25 = add nsw i32 %t22, %t24
  %t26 = mul nsw i32 17, %t25
  %t27 = add nsw i32 %t21, %t26
  ret i32 %t27
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v167 = alloca ptr, align 8
  store ptr %a0, ptr %v167, align 8
  ret i32 2
}

$"??$f@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UH@@@@YAHAEBUH@@@Z"(ptr %a0) comdat {
L0:
  %v163 = alloca ptr, align 8
  store ptr %a0, ptr %v163, align 8
  ret i32 1
}

$"??$f@UH@@@@YAHAEBUH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@UX@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 9, 1
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 27, 1
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 81, 1
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 243, 2
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$m@UX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$m@UY@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 9, 1
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 27, 1
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 81, 1
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 243, 2
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$m@UY@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$m@UP@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 9, 1
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 27, 1
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 81, 1
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 243, 2
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$m@UP@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$m@UQ@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 9, 1
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 27, 1
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 81, 1
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 243, 2
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$m@UQ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$m@UR@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 9, 1
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 27, 1
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 81, 1
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 243, 2
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$m@UR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$m@US@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 9, 1
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 27, 1
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 81, 1
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 243, 2
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$m@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$m@UU@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 9, 1
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 27, 1
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 81, 1
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 243, 2
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$m@UU@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$m@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 9, 1
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 27, 1
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 81, 1
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 243, 2
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$m@UW@@@@YAHXZ" = comdat any

