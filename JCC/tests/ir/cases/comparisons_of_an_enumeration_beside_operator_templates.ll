target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??M@YAHW4Own@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  store i32 %a1, ptr %v47, align 4
  ret i32 6
}

define dso_local ptr @"?mode@@YAAEAW4Mode@@XZ"() {
L0:
  ret ptr @"static.55.0"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  store i32 0, ptr %v57, align 4
  store i32 0, ptr %v58, align 4
  store i32 1, ptr %v59, align 4
  %t0 = call ptr @"?mode@@YAAEAW4Mode@@XZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v57, align 4
  %t3 = icmp eq i32 %t1, %t2
  %t4 = zext i1 %t3 to i32
  store i32 %t4, ptr %v60, align 4
  %t5 = load i32, ptr %v60, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = icmp sle i32 0, 1
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v60, align 4
  %t10 = load i32, ptr %v60, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = call ptr @"?mode@@YAAEAW4Mode@@XZ"()
  %t13 = load i32, ptr %t12, align 4
  %t14 = load i32, ptr %v57, align 4
  %t15 = icmp sgt i32 %t13, %t14
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t11, %t16
  store i32 %t17, ptr %v60, align 4
  %t18 = load i32, ptr %v60, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = load i32, ptr %v59, align 4
  %t21 = load i32, ptr %v58, align 4
  %t22 = icmp sgt i32 %t20, %t21
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t19, %t23
  store i32 %t24, ptr %v60, align 4
  %t25 = load i32, ptr %v60, align 4
  %t26 = mul nsw i32 %t25, 10
  store i32 0, ptr %m0, align 4
  %t27 = call i32 @"??$?OW4Plain@@H@@YAHAEBW4Plain@@AEBH@Z"(ptr %v59, ptr %m0)
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v60, align 4
  %t29 = load i32, ptr %v60, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = load i32, ptr %v59, align 4
  %t32 = load i32, ptr %v58, align 4
  %t33 = call i32 @"??$?UW4Plain@@@@YAHW4Plain@@0@Z"(i32 %t32, i32 %t31)
  %t34 = add nsw i32 %t30, %t33
  store i32 %t34, ptr %v60, align 4
  %t35 = load i32, ptr %v60, align 4
  %t36 = mul nsw i32 %t35, 10
  %t37 = load i32, ptr %v59, align 4
  %t38 = load i32, ptr %v58, align 4
  %t39 = call i32 @"??$?HW4Plain@@@@YAHW4Plain@@0@Z"(i32 %t38, i32 %t37)
  %t40 = add nsw i32 %t36, %t39
  store i32 %t40, ptr %v60, align 4
  %t41 = load i32, ptr %v60, align 4
  %t42 = mul nsw i32 %t41, 10
  %t43 = call i32 @"??M@YAHW4Own@@0@Z"(i32 0, i32 1)
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v60, align 4
  %t45 = load i32, ptr %v60, align 4
  %t46 = mul nsw i32 %t45, 10
  %t47 = icmp slt i32 0, 1
  %t48 = zext i1 %t47 to i32
  %t49 = add nsw i32 %t46, %t48
  ret i32 %t49
}

define linkonce_odr dso_local i32 @"??$?OW4Plain@@H@@YAHAEBW4Plain@@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  ret i32 9
}

$"??$?OW4Plain@@H@@YAHAEBW4Plain@@AEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?UW4Plain@@@@YAHW4Plain@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  store i32 %a1, ptr %v35, align 4
  ret i32 4
}

$"??$?UW4Plain@@@@YAHW4Plain@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HW4Plain@@@@YAHW4Plain@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  ret i32 3
}

$"??$?HW4Plain@@@@YAHW4Plain@@0@Z" = comdat any

@"static.55.0" = internal global i32 0, align 4

