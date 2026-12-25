target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@s@@YAHN@Z"(double %a0) {
L0:
  %v16 = alloca double, align 8
  store double %a0, ptr %v16, align 8
  ret i32 2
}

define dso_local i32 @"?f@s@@YAHUS@1@@Z"(i8 %a0) {
L0:
  %v20 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v20, align 1
  ret i32 3
}

define dso_local i32 @"?f@m@@YAHD@Z"(i8 %a0) {
L0:
  %v23 = alloca i8, align 1
  store i8 %a0, ptr %v23, align 1
  ret i32 4
}

define dso_local i32 @"?f@n@@YAHJJ@Z"(i32 %a0, i32 %a1) {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  ret i32 6
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  ret i32 7
}

define dso_local i32 @"?plain@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = call i32 @"??$f@H@s@@YAHPEAH@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"?f@m@@YAHD@Z"(i8 99)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v58, align 4
  %t5 = load i32, ptr %v58, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call i32 @"?f@n@@YAHJJ@Z"(i32 1, i32 1)
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v58, align 4
  %t9 = load i32, ptr %v58, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = call i32 @"?f@s@@YAHN@Z"(double 0x4000000000000000)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v61 = alloca i32, align 4
  store i32 0, ptr %v61, align 4
  %t0 = call i32 @"??$all@H@@YAHPEAHAEAH@Z"(ptr %v61, ptr %v61)
  %t1 = call i32 @"?plain@@YAHPEAH@Z"(ptr %v61)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$f@H@s@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  ret i32 1
}

$"??$f@H@s@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@H@@YAHPEAHAEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call i32 @"??$f@H@s@@YAHPEAH@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load ptr, ptr %v46, align 8
  %t4 = call i32 @"??$f@H@m@@YAHAEAHH@Z"(ptr %t3, i32 1)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"?f@m@@YAHD@Z"(i8 99)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?f@s@@YAHN@Z"(double 0x3FF8000000000000)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i8, ptr %m0, align 1
  %t14 = call i32 @"?f@s@@YAHUS@1@@Z"(i8 %t13)
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t12, %t15
  %t17 = call i32 @"?f@n@@YAHJJ@Z"(i32 1, i32 2)
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"??$g@$02@m@@YAHH@Z"(i32 1)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"??$g@$03@n@@YAHPEAD@Z"(ptr null)
  %t22 = add nsw i32 %t20, %t21
  ret i32 %t22
}

$"??$all@H@@YAHPEAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@m@@YAHAEAHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  ret i32 5
}

$"??$f@H@m@@YAHAEAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$02@m@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  ret i32 3
}

$"??$g@$02@m@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$03@n@@YAHPEAD@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = mul nsw i32 4, 10
  ret i32 %t0
}

$"??$g@$03@n@@YAHPEAD@Z" = comdat any

