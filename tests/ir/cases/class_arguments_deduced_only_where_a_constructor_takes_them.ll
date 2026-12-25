target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local void @"?part0@n0@@YAXXZ"() {
L0:
  call void @"??$f@H@n0@@YAXXZ"()
  ret void
}

define dso_local void @"?part1@n1@@YAXXZ"() {
L0:
  call void @"??$f@H@n1@@YAXXZ"()
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@n0@@YAXXZ"()
  call void @"?part1@n1@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$f@H@n0@@YAXXZ"() comdat {
L0:
  call void @"??$show@_N_N_N_N_N_N_N_N_N_N_N@@YAX_N0000000000@Z"(i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$f@H@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$f@H@n1@@YAXXZ"() comdat {
L0:
  call void @"??$show@_N_N_N_N_N_N_N_N_N_N_N_N_N_N_N_N@@YAX_N000000000000000@Z"(i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$f@H@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$show@_N_N_N_N_N_N_N_N_N_N_N@@YAX_N0000000000@Z"(i1 zeroext %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6, i1 zeroext %a7, i1 zeroext %a8, i1 zeroext %a9, i1 zeroext %a10) comdat {
L0:
  %v346 = alloca i8, align 1
  %v347 = alloca i8, align 1
  %v348 = alloca i8, align 1
  %v349 = alloca i8, align 1
  %v350 = alloca i8, align 1
  %v351 = alloca i8, align 1
  %v352 = alloca i8, align 1
  %v353 = alloca i8, align 1
  %v354 = alloca i8, align 1
  %v355 = alloca i8, align 1
  %v356 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v346, align 1
  %t1 = zext i1 %a1 to i8
  store i8 %t1, ptr %v347, align 1
  %t2 = zext i1 %a2 to i8
  store i8 %t2, ptr %v348, align 1
  %t3 = zext i1 %a3 to i8
  store i8 %t3, ptr %v349, align 1
  %t4 = zext i1 %a4 to i8
  store i8 %t4, ptr %v350, align 1
  %t5 = zext i1 %a5 to i8
  store i8 %t5, ptr %v351, align 1
  %t6 = zext i1 %a6 to i8
  store i8 %t6, ptr %v352, align 1
  %t7 = zext i1 %a7 to i8
  store i8 %t7, ptr %v353, align 1
  %t8 = zext i1 %a8 to i8
  store i8 %t8, ptr %v354, align 1
  %t9 = zext i1 %a9 to i8
  store i8 %t9, ptr %v355, align 1
  %t10 = zext i1 %a10 to i8
  store i8 %t10, ptr %v356, align 1
  %t11 = load i8, ptr %v346, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = zext i1 %t12 to i32
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = load i8, ptr %v347, align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = zext i1 %t15 to i32
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = load i8, ptr %v348, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = zext i1 %t18 to i32
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = load i8, ptr %v349, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = load i8, ptr %v350, align 1
  %t24 = trunc i8 %t23 to i1
  %t25 = zext i1 %t24 to i32
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = load i8, ptr %v351, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = zext i1 %t27 to i32
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = load i8, ptr %v352, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i32
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = load i8, ptr %v353, align 1
  %t33 = trunc i8 %t32 to i1
  %t34 = zext i1 %t33 to i32
  call void @"?told@@YAXH@Z"(i32 %t34)
  %t35 = load i8, ptr %v354, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  call void @"?told@@YAXH@Z"(i32 %t37)
  %t38 = load i8, ptr %v355, align 1
  %t39 = trunc i8 %t38 to i1
  %t40 = zext i1 %t39 to i32
  call void @"?told@@YAXH@Z"(i32 %t40)
  %t41 = load i8, ptr %v356, align 1
  %t42 = trunc i8 %t41 to i1
  %t43 = zext i1 %t42 to i32
  call void @"?told@@YAXH@Z"(i32 %t43)
  ret void
}

$"??$show@_N_N_N_N_N_N_N_N_N_N_N@@YAX_N0000000000@Z" = comdat any

define linkonce_odr dso_local void @"??$show@_N_N_N_N_N_N_N_N_N_N_N_N_N_N_N_N@@YAX_N000000000000000@Z"(i1 zeroext %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6, i1 zeroext %a7, i1 zeroext %a8, i1 zeroext %a9, i1 zeroext %a10, i1 zeroext %a11, i1 zeroext %a12, i1 zeroext %a13, i1 zeroext %a14, i1 zeroext %a15) comdat {
L0:
  %v346 = alloca i8, align 1
  %v347 = alloca i8, align 1
  %v348 = alloca i8, align 1
  %v349 = alloca i8, align 1
  %v350 = alloca i8, align 1
  %v351 = alloca i8, align 1
  %v352 = alloca i8, align 1
  %v353 = alloca i8, align 1
  %v354 = alloca i8, align 1
  %v355 = alloca i8, align 1
  %v356 = alloca i8, align 1
  %v357 = alloca i8, align 1
  %v358 = alloca i8, align 1
  %v359 = alloca i8, align 1
  %v360 = alloca i8, align 1
  %v361 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v346, align 1
  %t1 = zext i1 %a1 to i8
  store i8 %t1, ptr %v347, align 1
  %t2 = zext i1 %a2 to i8
  store i8 %t2, ptr %v348, align 1
  %t3 = zext i1 %a3 to i8
  store i8 %t3, ptr %v349, align 1
  %t4 = zext i1 %a4 to i8
  store i8 %t4, ptr %v350, align 1
  %t5 = zext i1 %a5 to i8
  store i8 %t5, ptr %v351, align 1
  %t6 = zext i1 %a6 to i8
  store i8 %t6, ptr %v352, align 1
  %t7 = zext i1 %a7 to i8
  store i8 %t7, ptr %v353, align 1
  %t8 = zext i1 %a8 to i8
  store i8 %t8, ptr %v354, align 1
  %t9 = zext i1 %a9 to i8
  store i8 %t9, ptr %v355, align 1
  %t10 = zext i1 %a10 to i8
  store i8 %t10, ptr %v356, align 1
  %t11 = zext i1 %a11 to i8
  store i8 %t11, ptr %v357, align 1
  %t12 = zext i1 %a12 to i8
  store i8 %t12, ptr %v358, align 1
  %t13 = zext i1 %a13 to i8
  store i8 %t13, ptr %v359, align 1
  %t14 = zext i1 %a14 to i8
  store i8 %t14, ptr %v360, align 1
  %t15 = zext i1 %a15 to i8
  store i8 %t15, ptr %v361, align 1
  %t16 = load i8, ptr %v346, align 1
  %t17 = trunc i8 %t16 to i1
  %t18 = zext i1 %t17 to i32
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = load i8, ptr %v347, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = load i8, ptr %v348, align 1
  %t23 = trunc i8 %t22 to i1
  %t24 = zext i1 %t23 to i32
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = load i8, ptr %v349, align 1
  %t26 = trunc i8 %t25 to i1
  %t27 = zext i1 %t26 to i32
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = load i8, ptr %v350, align 1
  %t29 = trunc i8 %t28 to i1
  %t30 = zext i1 %t29 to i32
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = load i8, ptr %v351, align 1
  %t32 = trunc i8 %t31 to i1
  %t33 = zext i1 %t32 to i32
  call void @"?told@@YAXH@Z"(i32 %t33)
  %t34 = load i8, ptr %v352, align 1
  %t35 = trunc i8 %t34 to i1
  %t36 = zext i1 %t35 to i32
  call void @"?told@@YAXH@Z"(i32 %t36)
  %t37 = load i8, ptr %v353, align 1
  %t38 = trunc i8 %t37 to i1
  %t39 = zext i1 %t38 to i32
  call void @"?told@@YAXH@Z"(i32 %t39)
  %t40 = load i8, ptr %v354, align 1
  %t41 = trunc i8 %t40 to i1
  %t42 = zext i1 %t41 to i32
  call void @"?told@@YAXH@Z"(i32 %t42)
  %t43 = load i8, ptr %v355, align 1
  %t44 = trunc i8 %t43 to i1
  %t45 = zext i1 %t44 to i32
  call void @"?told@@YAXH@Z"(i32 %t45)
  %t46 = load i8, ptr %v356, align 1
  %t47 = trunc i8 %t46 to i1
  %t48 = zext i1 %t47 to i32
  call void @"?told@@YAXH@Z"(i32 %t48)
  %t49 = load i8, ptr %v357, align 1
  %t50 = trunc i8 %t49 to i1
  %t51 = zext i1 %t50 to i32
  call void @"?told@@YAXH@Z"(i32 %t51)
  %t52 = load i8, ptr %v358, align 1
  %t53 = trunc i8 %t52 to i1
  %t54 = zext i1 %t53 to i32
  call void @"?told@@YAXH@Z"(i32 %t54)
  %t55 = load i8, ptr %v359, align 1
  %t56 = trunc i8 %t55 to i1
  %t57 = zext i1 %t56 to i32
  call void @"?told@@YAXH@Z"(i32 %t57)
  %t58 = load i8, ptr %v360, align 1
  %t59 = trunc i8 %t58 to i1
  %t60 = zext i1 %t59 to i32
  call void @"?told@@YAXH@Z"(i32 %t60)
  %t61 = load i8, ptr %v361, align 1
  %t62 = trunc i8 %t61 to i1
  %t63 = zext i1 %t62 to i32
  call void @"?told@@YAXH@Z"(i32 %t63)
  ret void
}

$"??$show@_N_N_N_N_N_N_N_N_N_N_N_N_N_N_N_N@@YAX_N000000000000000@Z" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

