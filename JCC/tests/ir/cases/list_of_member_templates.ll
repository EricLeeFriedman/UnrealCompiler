target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?by@@YAHUF1@@@Z"(i32 %a0) {
L0:
  %v17 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  ret i32 %t0
}

define dso_local i32 @"?b2@@YAHUF1@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v19 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  %t0 = load i32, ptr %v19, align 4
  ret i32 %t0
}

define dso_local i32 @"?ag@@YAHUA@@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(i32 1)
  ret i32 %t2
}

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$k@HH@C0@@SAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?by@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$k@HH@C1@@SAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?by@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$k@HH@C2@@SAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?by@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$k1@HH@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?by@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$k1@HH@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?by@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$k2@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?by@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$k2@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?by@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?k3@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?by@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_i@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?k3@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?by@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$k1@HH@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?b2@@YAHUF1@@H@Z"(i32 %t1, i32 1)
  ret i32 %t2
}

define dso_local i32 @"?c_k@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @"??$k@HH@C0@@SAHH@Z", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 1, ptr %t0, align 4
  %t1 = call i32 @"?ag@@YAHUA@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_l@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @"?k3@@YAHH@Z", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"?ag@@YAHUA@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_m@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @"??$k2@H@@YAHH@Z", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 1, ptr %t0, align 4
  %t1 = call i32 @"?ag@@YAHUA@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v87 = alloca i32, align 4
  store i32 0, ptr %v87, align 4
  %t0 = load i32, ptr %v87, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v87, align 4
  %t4 = load i32, ptr %v87, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v87, align 4
  %t8 = load i32, ptr %v87, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v87, align 4
  %t12 = load i32, ptr %v87, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v87, align 4
  %t16 = load i32, ptr %v87, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v87, align 4
  %t20 = load i32, ptr %v87, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v87, align 4
  %t24 = load i32, ptr %v87, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v87, align 4
  %t28 = load i32, ptr %v87, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_h@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v87, align 4
  %t32 = load i32, ptr %v87, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_i@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v87, align 4
  %t36 = load i32, ptr %v87, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_j@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v87, align 4
  %t40 = load i32, ptr %v87, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_k@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v87, align 4
  %t44 = load i32, ptr %v87, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_l@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v87, align 4
  %t48 = load i32, ptr %v87, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_m@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v87, align 4
  %t52 = load i32, ptr %v87, align 4
  %t53 = and i32 %t52, 2147483647
  ret i32 %t53
}

define linkonce_odr dso_local i32 @"??$k@HH@C0@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  ret i32 9
}

$"??$k@HH@C0@@SAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F1@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0F1@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@HH@C1@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  ret i32 9
}

$"??$k@HH@C1@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@HH@C2@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  ret i32 9
}

$"??$k@HH@C2@@SAHH@Z" = comdat any

define internal i32 @"??$k1@HH@@YAHH@Z"(i32 %a0) {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  ret i32 9
}

define internal i32 @"??$k2@H@@YAHH@Z"(i32 %a0) {
L0:
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  ret i32 7
}

define internal i32 @"?k3@@YAHH@Z"(i32 %a0) {
L0:
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  ret i32 1
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

