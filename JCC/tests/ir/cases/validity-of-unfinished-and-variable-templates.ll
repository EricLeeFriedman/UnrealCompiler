target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v76 = alloca i32, align 4
  %t0 = call i32 @"??$t1@UC@@H@@YAHJ@Z"(i32 0)
  %t1 = call i32 @"??$t2@UC4@@@@YAHJ@Z"(i32 0)
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$t2@UC3@@@@YAHJ@Z"(i32 0)
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v76, align 4
  %t7 = load i32, ptr %v76, align 4
  %t8 = mul nsw i32 %t7, 31
  %t9 = add nsw i32 %t8, 1
  %t10 = mul nsw i32 1, 2
  %t11 = add nsw i32 %t9, %t10
  %t12 = mul nsw i32 1, 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v76, align 4
  %t14 = load i32, ptr %v76, align 4
  %t15 = mul nsw i32 %t14, 31
  %t16 = call i32 @"??$t3@UE@@H@@YAHH@Z"(i32 0)
  %t17 = add nsw i32 %t15, %t16
  %t18 = trunc i64 8 to i32
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define linkonce_odr dso_local i32 @"??$t1@UC@@H@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  ret i32 0
}

$"??$t1@UC@@H@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t2@UC4@@@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  ret i32 0
}

$"??$t2@UC4@@@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t2@UC3@@@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  ret i32 0
}

$"??$t2@UC3@@@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t3@UE@@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  ret i32 7
}

$"??$t3@UE@@H@@YAHH@Z" = comdat any

