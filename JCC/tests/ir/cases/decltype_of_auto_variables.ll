target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?count@@YA_KXZ"() {
L0:
  %t0 = sext i32 9 to i64
  ret i64 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$width@H@@YAHH@Z"(i32 3)
  %t1 = call i32 @"??$width@I@@YAHI@Z"(i32 4)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i64 @"?count@@YA_KXZ"()
  %t5 = call i32 @"??$width@_K@@YAH_K@Z"(i64 %t4)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t3, %t6
  %t8 = trunc i32 2 to i16
  %t9 = call i32 @"??$width@F@@YAHF@Z"(i16 %t8)
  %t10 = mul nsw i32 %t9, 100000
  %t11 = add nsw i32 %t7, %t10
  %t12 = call i32 @"??$k@$$BY03$$CBE@@YAHXZ"()
  %t13 = mul nsw i32 %t12, 1000000
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"??$k@$$BY03E@@YAHXZ"()
  %t16 = mul nsw i32 %t15, 2000000
  %t17 = add nsw i32 %t14, %t16
  %t18 = call i32 @"??$k@$$CBH@@YAHXZ"()
  %t19 = mul nsw i32 %t18, 4000000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??$width@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  store i32 %t0, ptr %v34, align 4
  store ptr %v31, ptr %v36, align 8
  %t1 = load i32, ptr %v34, align 4
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$width@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$width@I@@YAHI@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  store i32 %t0, ptr %v34, align 4
  store ptr %v31, ptr %v36, align 8
  %t1 = load i32, ptr %v34, align 4
  %t2 = add nsw i32 100, %t1
  %t3 = zext i1 true to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$width@I@@YAHI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$width@_K@@YAH_K@Z"(i64 %a0) comdat {
L0:
  %v31 = alloca i64, align 8
  %v34 = alloca i64, align 8
  %v36 = alloca ptr, align 8
  store i64 %a0, ptr %v31, align 8
  %t0 = load i64, ptr %v31, align 8
  store i64 %t0, ptr %v34, align 8
  store ptr %v31, ptr %v36, align 8
  %t1 = load i64, ptr %v34, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = add nsw i32 100, %t2
  %t4 = zext i1 true to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$width@_K@@YAH_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$width@F@@YAHF@Z"(i16 %a0) comdat {
L0:
  %v31 = alloca i16, align 2
  %v34 = alloca i16, align 2
  %v36 = alloca ptr, align 8
  store i16 %a0, ptr %v31, align 2
  %t0 = load i16, ptr %v31, align 2
  store i16 %t0, ptr %v34, align 2
  store ptr %v31, ptr %v36, align 8
  %t1 = load i16, ptr %v34, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = zext i1 true to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$width@F@@YAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@$$BY03$$CBE@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$k@$$BY03$$CBE@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$$BY03E@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$k@$$BY03E@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$$CBH@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$k@$$CBH@@YAHXZ" = comdat any

