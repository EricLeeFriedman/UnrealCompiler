target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?in_section@@3HA" = dso_local global i32 3, section "mysec", align 4

@"?weak_value@@3HA" = weak dso_local global i32 5, align 4

$"?any_one@@3HA" = comdat any

@"?any_one@@3HA" = weak_odr dso_local global i32 7, comdat, align 4

define dso_local i32 @"?code@@YAHXZ"() section "mycode" {
L0:
  ret i32 4
}

define weak dso_local i32 @"?weak_function@@YAHXZ"() {
L0:
  ret i32 6
}

define dso_local dllexport i32 @"?exported@@YAHXZ"() {
L0:
  ret i32 8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca i8, align 1
  %v22 = alloca i64, align 8
  %t0 = trunc i32 300 to i8
  store i8 %t0, ptr %v21, align 1
  %t1 = sext i32 1 to i64
  store i64 %t1, ptr %v22, align 8
  %t2 = load i64, ptr %v22, align 8
  %t3 = sext i32 40 to i64
  %t4 = shl i64 %t2, %t3
  store i64 %t4, ptr %v22, align 8
  %t5 = trunc i64 8 to i32
  %t6 = mul nsw i32 %t5, 1000000
  %t7 = trunc i64 1 to i32
  %t8 = mul nsw i32 %t7, 100000
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i8, ptr %v21, align 1
  %t11 = zext i8 %t10 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  %t14 = load i64, ptr %v22, align 8
  %t15 = sext i32 38 to i64
  %t16 = ashr i64 %t14, %t15
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t13, %t17
  %t19 = load i32, ptr @"?in_section@@3HA", align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"?code@@YAHXZ"()
  %t22 = add nsw i32 %t20, %t21
  %t23 = load i32, ptr @"?weak_value@@3HA", align 4
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"?weak_function@@YAHXZ"()
  %t26 = add nsw i32 %t24, %t25
  %t27 = load i32, ptr @"?any_one@@3HA", align 4
  %t28 = add nsw i32 %t26, %t27
  %t29 = call i32 @"?exported@@YAHXZ"()
  %t30 = add nsw i32 %t28, %t29
  %t31 = call i32 @"?own@@YAHXZ"()
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define internal i32 @"?own@@YAHXZ"() {
L0:
  ret i32 9
}

