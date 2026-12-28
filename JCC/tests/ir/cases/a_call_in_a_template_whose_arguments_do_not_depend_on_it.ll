target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@N@@YAHZZ"(...) {
L0:
  ret i32 1
}

define dso_local i32 @"?g@N@@YAHAEBUA@@@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 2
}

define dso_local i32 @"?f@M@@YAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  ret i32 7
}

define dso_local i32 @"?g@@YAHAEBUB@@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 8
}

define dso_local i32 @"?late@@YAHAEBUA@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  ret i32 9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$settled@H@N@@YAHH@Z"(i32 0)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$depends@UB@@@N@@YAHUB@@@Z"(i8 %t1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i32 @"??$left@H@N@@YAHH@Z"(i32 0)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$settled@H@N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = call i32 (...) @"?f@N@@YAHZZ"(i32 1)
  %t1 = call i32 @"?g@N@@YAHAEBUA@@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$settled@H@N@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$depends@UB@@@N@@YAHUB@@@Z"(i8 %a0) comdat {
L0:
  %v24 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v24, align 1
  %t0 = call i32 @"?g@@YAHAEBUB@@@Z"(ptr %v24)
  ret i32 %t0
}

$"??$depends@UB@@@N@@YAHUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$left@H@N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = call i32 @"?late@@YAHAEBUA@@@Z"(ptr %m0)
  ret i32 %t0
}

$"??$left@H@N@@YAHH@Z" = comdat any

