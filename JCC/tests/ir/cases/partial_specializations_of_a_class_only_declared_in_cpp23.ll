target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 4
  %t0 = call i32 @"?f@?$B@H@@SAHXZ"()
  %t1 = call i32 @"?f@?$B@M@@SAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$either@N@@YAHN@Z"(double 0x3FF0000000000000)
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$after@N@@YAHN@Z"(double 0x3FF0000000000000)
  %t8 = mul nsw i32 1000, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i8, ptr %m0, align 1
  %t11 = call i32 @"??$either@UHas@@@@YAHUHas@@@Z"(i8 %t10)
  %t12 = mul nsw i32 100, %t11
  %t13 = add nsw i32 %t9, %t12
  %t14 = load i8, ptr %m1, align 1
  %t15 = call i32 @"??$after@UHas@@@@YAHUHas@@@Z"(i8 %t14)
  %t16 = mul nsw i32 1000, %t15
  %t17 = add nsw i32 %t13, %t16
  %t18 = call i32 @"??$both@N@@YAHN@Z"(double 0x3FF0000000000000)
  %t19 = mul nsw i32 10000, %t18
  %t20 = add nsw i32 %t17, %t19
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 16, i1 false)
  %t21 = call i32 @"??$both@ULarge@@@@YAHULarge@@@Z"(ptr %m2)
  %t22 = mul nsw i32 100000, %t21
  %t23 = add nsw i32 %t20, %t22
  ret i32 %t23
}

define linkonce_odr dso_local i32 @"?f@?$B@H@@SAHXZ"() comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 1, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  ret i32 %t0
}

$"?f@?$B@H@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@M@@SAHXZ"() comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 2, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  ret i32 %t0
}

$"?f@?$B@M@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$either@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v34 = alloca double, align 8
  store double %a0, ptr %v34, align 8
  ret i32 1
}

$"??$either@N@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$after@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v38 = alloca double, align 8
  store double %a0, ptr %v38, align 8
  ret i32 2
}

$"??$after@N@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$either@UHas@@@@YAHUHas@@@Z"(i8 %a0) comdat {
L0:
  %v34 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v34, align 1
  ret i32 1
}

$"??$either@UHas@@@@YAHUHas@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$after@UHas@@@@YAHUHas@@@Z"(i8 %a0) comdat {
L0:
  %v38 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v38, align 1
  ret i32 2
}

$"??$after@UHas@@@@YAHUHas@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v46 = alloca double, align 8
  store double %a0, ptr %v46, align 8
  ret i32 4
}

$"??$both@N@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@ULarge@@@@YAHULarge@@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 3
}

$"??$both@ULarge@@@@YAHULarge@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

