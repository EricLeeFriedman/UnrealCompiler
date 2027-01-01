target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?u_a@@YAHUS1@@@Z"(i32 %a0) {
L0:
  %v63 = alloca [4 x i8], align 4
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = call ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %v63)
  %t1 = call i32 @"??$?BH@S1@@QEHAAHXZ"(ptr %t0)
  store i32 %t1, ptr %v65, align 4
  %t2 = load i32, ptr %v65, align 4
  ret i32 %t2
}

define dso_local i32 @"?u_b@@YAHUS2@@@Z"(i32 %a0) {
L0:
  %v66 = alloca [4 x i8], align 4
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  %t0 = call ptr @"??$mv@US2@@@@YA$$QEAUS2@@AEAU0@@Z"(ptr %v66)
  %t1 = call i32 @"??$?BH@S2@@QEHAAHXZ"(ptr %t0)
  store i32 %t1, ptr %v68, align 4
  %t2 = load i32, ptr %v68, align 4
  ret i32 %t2
}

define dso_local i32 @"?u_c@@YAHUS3@@@Z"(i32 %a0) {
L0:
  %v69 = alloca [4 x i8], align 4
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  %t0 = call ptr @"??$mv@US3@@@@YA$$QEAUS3@@AEAU0@@Z"(ptr %v69)
  %t1 = call i32 @"??$?BH@S3@@QEAAHXZ"(ptr %t0)
  store i32 %t1, ptr %v71, align 4
  %t2 = load i32, ptr %v71, align 4
  ret i32 %t2
}

define dso_local i32 @"?u_d@@YAHUS4@@@Z"(i32 %a0) {
L0:
  %v72 = alloca [4 x i8], align 4
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  %t0 = call ptr @"??$mv@US4@@@@YA$$QEAUS4@@AEAU0@@Z"(ptr %v72)
  %t1 = call i32 @"??$?BH@S4@@QEGBAHXZ"(ptr %t0)
  store i32 %t1, ptr %v74, align 4
  %t2 = load i32, ptr %v74, align 4
  ret i32 %t2
}

define dso_local i32 @"?u_e@@YAHUS3@@@Z"(i32 %a0) {
L0:
  %v75 = alloca [4 x i8], align 4
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  %t0 = call i32 @"??$?BH@S3@@QEAAHXZ"(ptr %v75)
  store i32 %t0, ptr %v77, align 4
  %t1 = load i32, ptr %v77, align 4
  ret i32 %t1
}

define dso_local i32 @"?u_f@@YAHUS4@@@Z"(i32 %a0) {
L0:
  %v78 = alloca [4 x i8], align 4
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  %t0 = call i32 @"??$?BH@S4@@QEGBAHXZ"(ptr %v78)
  store i32 %t0, ptr %v80, align 4
  %t1 = load i32, ptr %v80, align 4
  ret i32 %t1
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  ret i32 %t0
}

define dso_local i32 @"?u_g@@YAHUS1@@@Z"(i32 %a0) {
L0:
  %v83 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v83, align 4
  %t0 = call ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %v83)
  %t1 = call i32 @"??$?BH@S1@@QEHAAHXZ"(ptr %t0)
  %t2 = call i32 @"?f@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?u_h@@YAHUS3@@@Z"(i32 %a0) {
L0:
  %v85 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v85, align 4
  %t0 = call i32 @"??$?BH@S3@@QEAAHXZ"(ptr %v85)
  %t1 = call i32 @"?f@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?u_i@@YAHUS1@@@Z"(i32 %a0) {
L0:
  %v87 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v87, align 4
  %t0 = call ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %v87)
  %t1 = call i32 @"??$?BH@S1@@QEHAAHXZ"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?u_j@@YAHUS1@@@Z"(i32 %a0) {
L0:
  %v89 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v89, align 4
  %t0 = call ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %v89)
  %t1 = call i32 @"??$?BH@S1@@QEHAAHXZ"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?u_k@@YAHUS3@@@Z"(i32 %a0) {
L0:
  %v91 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v91, align 4
  %t0 = call i32 @"??$?BH@S3@@QEAAHXZ"(ptr %v91)
  ret i32 %t0
}

define dso_local i32 @"?u_l@@YAHUS5@@@Z"(i32 %a0) {
L0:
  %v93 = alloca [4 x i8], align 4
  %v95 = alloca ptr, align 8
  store i32 %a0, ptr %v93, align 4
  %t0 = call ptr @"??$?BH@S5@@QEAAPEAHXZ"(ptr %v93)
  store ptr %t0, ptr %v95, align 8
  %t1 = load ptr, ptr %v95, align 8
  %t2 = icmp eq ptr %t1, null
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?u_m@@YAHUS1@@@Z"(i32 %a0) {
L0:
  %v96 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v96, align 4
  %t0 = call ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %v96)
  %t1 = call zeroext i1 @"??$?B_N@S1@@QEHAA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 0
}

define dso_local i32 @"?u_n@@YAHUS3@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v100 = alloca ptr, align 8
  store i32 %a0, ptr %v98, align 4
  %t0 = call i32 @"??$?BH@S3@@QEAAHXZ"(ptr %v98)
  store i32 %t0, ptr %m0, align 4
  store ptr %m0, ptr %v100, align 8
  %t1 = load ptr, ptr %v100, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_o@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v115 = alloca i32, align 4
  store i32 0, ptr %v115, align 4
  %t0 = load i32, ptr %v115, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_o@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v115, align 4
  %t4 = load i32, ptr %v115, align 4
  %t5 = and i32 %t4, 2147483647
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  ret ptr %t0
}

$"??$mv@US1@@@@YA$$QEAUS1@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@S1@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 11
}

$"??$?BH@S1@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@US2@@@@YA$$QEAUS2@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  ret ptr %t0
}

$"??$mv@US2@@@@YA$$QEAUS2@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@S2@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 11
}

$"??$?BH@S2@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@US3@@@@YA$$QEAUS3@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  ret ptr %t0
}

$"??$mv@US3@@@@YA$$QEAUS3@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@S3@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 11
}

$"??$?BH@S3@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@US4@@@@YA$$QEAUS4@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  ret ptr %t0
}

$"??$mv@US4@@@@YA$$QEAUS4@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@S4@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 11
}

$"??$?BH@S4@@QEGBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@S5@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?BH@S5@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?B_N@S1@@QEHAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = icmp ne i32 11, 0
  ret i1 %t0
}

$"??$?B_N@S1@@QEHAA_NXZ" = comdat any

