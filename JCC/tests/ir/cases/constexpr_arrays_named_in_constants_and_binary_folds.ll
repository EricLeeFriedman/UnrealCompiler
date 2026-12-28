target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?G@@3QBHB" = internal constant [2 x i32] [i32 4, i32 5], align 4

@"?Padded@@3QBHB" = internal constant [4 x i32] [i32 1, i32 2, i32 0, i32 0], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [2 x i32], align 4
  %v51 = alloca i32, align 4
  %v52 = alloca i8, align 1
  %v53 = alloca double, align 8
  %v54 = alloca i32, align 4
  store i32 0, ptr %v51, align 4
  %t0 = trunc i32 0 to i8
  store i8 %t0, ptr %v52, align 1
  %t1 = sitofp i32 0 to double
  store double %t1, ptr %v53, align 8
  %t2 = call i32 @"??$pick@$04@@YAHXZ"()
  %t3 = call i32 @"??$pick@$03@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$pick@$04@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$pick@$05@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$pick@$0A@@@YAHXZ"()
  %t13 = mul nsw i32 %t12, 10000
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr %v54, align 4
  %t15 = call i32 @"??$product@AEAHAEADAEAN@@YAHAEAHAEADAEAN@Z"(ptr %v51, ptr %v52, ptr %v53)
  %t16 = mul nsw i32 %t15, 100000
  %t17 = load i32, ptr %v54, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v54, align 4
  %t19 = load i32, ptr %v54, align 4
  %t20 = call i32 @"??$minus_right@AEAHAEAD@@YAHAEAHAEAD@Z"(ptr %v51, ptr %v52)
  %t21 = mul nsw i32 %t20, 7
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??$minus_left@AEAHAEAD@@YAHAEAHAEAD@Z"(ptr %v51, ptr %v52)
  %t24 = mul nsw i32 %t23, 11
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"??$any_big@AEAHAEAD@@YAHAEAHAEAD@Z"(ptr %v51, ptr %v52)
  %t27 = mul nsw i32 %t26, 13
  %t28 = add nsw i32 %t25, %t27
  %t29 = call i32 @"??$any_big@AEAHAEAN@@YAHAEAHAEAN@Z"(ptr %v51, ptr %v53)
  %t30 = mul nsw i32 %t29, 17
  %t31 = add nsw i32 %t28, %t30
  %t32 = call i32 @"??$all_big@AEANAEAH@@YAHAEANAEAH@Z"(ptr %v53, ptr %v51)
  %t33 = mul nsw i32 %t32, 19
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"??$second@DF@@YAHXZ"()
  %t36 = mul nsw i32 %t35, 23
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

define linkonce_odr dso_local i32 @"??$pick@$04@@YAHXZ"() comdat {
L0:
  ret i32 5
}

$"??$pick@$04@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$03@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$pick@$03@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$05@@YAHXZ"() comdat {
L0:
  ret i32 6
}

$"??$pick@$05@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$pick@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$product@AEAHAEADAEAN@@YAHAEAHAEADAEAN@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v28 = alloca i64, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = call i32 @"??$pick@$0CA@@@YAHXZ"()
  ret i32 %t0
}

$"??$product@AEAHAEADAEAN@@YAHAEAHAEADAEAN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$minus_right@AEAHAEAD@@YAHAEAHAEAD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = call i32 @"??$pick@$0GH@@@YAHXZ"()
  ret i32 %t0
}

$"??$minus_right@AEAHAEAD@@YAHAEAHAEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$minus_left@AEAHAEAD@@YAHAEAHAEAD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = call i32 @"??$pick@$0FP@@@YAHXZ"()
  ret i32 %t0
}

$"??$minus_left@AEAHAEAD@@YAHAEAHAEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$any_big@AEAHAEAD@@YAHAEAHAEAD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  ret i32 0
}

$"??$any_big@AEAHAEAD@@YAHAEAHAEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$any_big@AEAHAEAN@@YAHAEAHAEAN@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  ret i32 1
}

$"??$any_big@AEAHAEAN@@YAHAEAHAEAN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all_big@AEANAEAH@@YAHAEANAEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  ret i32 0
}

$"??$all_big@AEANAEAH@@YAHAEANAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$second@DF@@YAHXZ"() comdat {
L0:
  %v48 = alloca [2 x i64], align 8
  %t0 = call i32 @"??$pick@$01@@YAHXZ"()
  ret i32 %t0
}

$"??$second@DF@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$0CA@@@YAHXZ"() comdat {
L0:
  ret i32 32
}

$"??$pick@$0CA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$0GH@@@YAHXZ"() comdat {
L0:
  ret i32 103
}

$"??$pick@$0GH@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$0FP@@@YAHXZ"() comdat {
L0:
  ret i32 95
}

$"??$pick@$0FP@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$01@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$pick@$01@@YAHXZ" = comdat any

