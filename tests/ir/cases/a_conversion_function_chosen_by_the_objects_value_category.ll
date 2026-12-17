target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?returned@@YAHXZ"() {
L0:
  %v28 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BIndex@@QEGAAHXZ"(ptr %v28)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %t0 = call i32 @"??BIndex@@QEGAAHXZ"(ptr %v30)
  store i32 %t0, ptr %v32, align 4
  %t1 = call ptr @"??$move_it@UIndex@@@@YA$$QEAUIndex@@AEAU0@@Z"(ptr %v30)
  %t2 = call i32 @"??BIndex@@QEHAAHXZ"(ptr %t1)
  store i32 %t2, ptr %v33, align 4
  %t3 = call i32 @"??BReversed@@QEGBAJXZ"(ptr %v31)
  store i32 %t3, ptr %v34, align 4
  %t4 = call ptr @"??$move_it@UReversed@@@@YA$$QEAUReversed@@AEAU0@@Z"(ptr %v31)
  %t5 = call i32 @"??BReversed@@QEHAAJXZ"(ptr %t4)
  store i32 %t5, ptr %v35, align 4
  %t6 = call i32 @"??BReversed@@QEHAAJXZ"(ptr %m0)
  store i32 %t6, ptr %v36, align 4
  %t7 = load i32, ptr %v32, align 4
  %t8 = load i32, ptr %v33, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v34, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr %v35, align 4
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr %v36, align 4
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t16, %t18
  %t20 = load i8, ptr %m1, align 1
  %t21 = call i32 @"??$cast_moved@UIndex@@@@YAHUIndex@@@Z"(i8 %t20)
  %t22 = mul nsw i32 %t21, 100000
  %t23 = add nsw i32 %t19, %t22
  %t24 = call i32 @"??BIndex@@QEGAAHXZ"(ptr %v30)
  %t25 = mul nsw i32 %t24, 1000000
  %t26 = add nsw i32 %t23, %t25
  %t27 = call i32 @"?returned@@YAHXZ"()
  %t28 = mul nsw i32 %t27, 10000000
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"??BIndex@@QEGAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BIndex@@QEGAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$move_it@UIndex@@@@YA$$QEAUIndex@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$move_it@UIndex@@@@YA$$QEAUIndex@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BIndex@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??BIndex@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BReversed@@QEGBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"??BReversed@@QEGBAJXZ" = comdat any

define linkonce_odr dso_local ptr @"??$move_it@UReversed@@@@YA$$QEAUReversed@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$move_it@UReversed@@@@YA$$QEAUReversed@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BReversed@@QEHAAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BReversed@@QEHAAJXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cast_moved@UIndex@@@@YAHUIndex@@@Z"(i8 %a0) comdat {
L0:
  %v24 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v24, align 1
  %t0 = call ptr @"??$move_it@UIndex@@@@YA$$QEAUIndex@@AEAU0@@Z"(ptr %v24)
  %t1 = call i32 @"??BIndex@@QEHAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$cast_moved@UIndex@@@@YAHUIndex@@@Z" = comdat any

