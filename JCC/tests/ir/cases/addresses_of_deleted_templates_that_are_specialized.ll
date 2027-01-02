target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?kept@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"??$gone@W4E@@@@YAPEAHXZ"() {
L0:
  ret ptr @"?kept@@3HA"
}

define dso_local ptr @"??$stat@W4E@@@@YAPEAHXZ"() {
L0:
  ret ptr @"?kept@@3HA"
}

define dso_local i32 @"?takes@@YAHZZ"(...) {
L0:
  ret i32 4
}

define dso_local i32 @"??$m@W4E@@@C@@SAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %t0 = mul nsw i32 2, 1000
  %t1 = mul nsw i32 1, 100
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 2, 10
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v86, align 4
  %t6 = mul nsw i32 1, 1000
  %t7 = mul nsw i32 2, 100
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$takes@W4E@@$1??$gone@W4E@@@@YAPEAHXZ@@YAHW4E@@@Z"(i32 0)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 (...) @"?takes@@YAHZZ"(i32 0)
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v87, align 4
  %t14 = load i32, ptr %v86, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = load i32, ptr %v87, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"??$member@UC@@W4E@@@@YAHH@Z"(i32 0)
  %t19 = mul nsw i32 %t18, 100000
  %t20 = add nsw i32 %t17, %t19
  %t21 = call i32 @"??$member@UC@@W4F@@@@YAHJ@Z"(i32 0)
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = add nsw i32 %t20, %t22
  %t24 = call ptr @"??$gone@W4E@@@@YAPEAHXZ"()
  %t25 = load i32, ptr %t24, align 4
  %t26 = icmp eq i32 %t25, 0
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t23, %t27
  ret i32 %t28
}

define linkonce_odr dso_local i32 @"??$takes@W4E@@$1??$gone@W4E@@@@YAPEAHXZ@@YAHW4E@@@Z"(i32 %a0) comdat {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  ret i32 3
}

$"??$takes@W4E@@$1??$gone@W4E@@@@YAPEAHXZ@@YAHW4E@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UC@@W4E@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  %t0 = call i32 @"??$m@W4E@@@C@@SAHXZ"()
  ret i32 %t0
}

$"??$member@UC@@W4E@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UC@@W4F@@@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  ret i32 7
}

$"??$member@UC@@W4F@@@@YAHJ@Z" = comdat any

