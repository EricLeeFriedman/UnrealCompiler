target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$op1@UC@@UCD@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$op1@UG@@UGD@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$op1@UH@@UHD@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$op1@UI@@UID@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_a2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$op2@UC@@UCD@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_b2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$op2@UG@@UGD@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_c2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$op2@UH@@UHD@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_d2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$op2@UI@@UID@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$op1@UC@@U1@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v94 = alloca i32, align 4
  store i32 0, ptr %v94, align 4
  %t0 = load i32, ptr %v94, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v94, align 4
  %t4 = load i32, ptr %v94, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v94, align 4
  %t8 = load i32, ptr %v94, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v94, align 4
  %t12 = load i32, ptr %v94, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v94, align 4
  %t16 = load i32, ptr %v94, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_a2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v94, align 4
  %t20 = load i32, ptr %v94, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_b2@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v94, align 4
  %t24 = load i32, ptr %v94, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_c2@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v94, align 4
  %t28 = load i32, ptr %v94, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_d2@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v94, align 4
  %t32 = load i32, ptr %v94, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_e@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v94, align 4
  %t36 = load i32, ptr %v94, align 4
  %t37 = and i32 %t36, 2147483647
  ret i32 %t37
}

define linkonce_odr dso_local i32 @"??$op1@UC@@UCD@@@@YAHXZ"() comdat {
L0:
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca i32, align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v73, i32 5)
  %t1 = call ptr @"??0C@@QEAA@H@Z"(ptr %v74, i32 6)
  store i32 0, ptr %v75, align 4
  store i32 9, ptr %v75, align 4
  %t2 = load i32, ptr %v75, align 4
  ret i32 %t2
}

$"??$op1@UC@@UCD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$op1@UG@@UGD@@@@YAHXZ"() comdat {
L0:
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca i32, align 4
  %t0 = call ptr @"??0G@@QEAA@H@Z"(ptr %v73, i32 5)
  %t1 = call ptr @"??0G@@QEAA@H@Z"(ptr %v74, i32 6)
  store i32 0, ptr %v75, align 4
  store i32 9, ptr %v75, align 4
  %t2 = load i32, ptr %v75, align 4
  ret i32 %t2
}

$"??$op1@UG@@UGD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$op1@UH@@UHD@@@@YAHXZ"() comdat {
L0:
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca i32, align 4
  %t0 = call ptr @"??0H@@QEAA@H@Z"(ptr %v73, i32 5)
  %t1 = call ptr @"??0H@@QEAA@H@Z"(ptr %v74, i32 6)
  store i32 0, ptr %v75, align 4
  store i32 9, ptr %v75, align 4
  %t2 = load i32, ptr %v75, align 4
  ret i32 %t2
}

$"??$op1@UH@@UHD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$op1@UI@@UID@@@@YAHXZ"() comdat {
L0:
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca i32, align 4
  %t0 = call ptr @"??0I@@QEAA@H@Z"(ptr %v73, i32 5)
  %t1 = call ptr @"??0I@@QEAA@H@Z"(ptr %v74, i32 6)
  store i32 0, ptr %v75, align 4
  store i32 9, ptr %v75, align 4
  %t2 = load i32, ptr %v75, align 4
  ret i32 %t2
}

$"??$op1@UI@@UID@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$op2@UC@@UCD@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$op2@UC@@UCD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$op2@UG@@UGD@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$op2@UG@@UGD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$op2@UH@@UHD@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$op2@UH@@UHD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$op2@UI@@UID@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$op2@UI@@UID@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$op1@UC@@U1@@@YAHXZ"() comdat {
L0:
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca i32, align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v73, i32 5)
  %t1 = call ptr @"??0C@@QEAA@H@Z"(ptr %v74, i32 6)
  store i32 0, ptr %v75, align 4
  store i32 9, ptr %v75, align 4
  %t2 = load i32, ptr %v75, align 4
  ret i32 %t2
}

$"??$op1@UC@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0G@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v26, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0G@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0I@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v56, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0I@@QEAA@H@Z" = comdat any

