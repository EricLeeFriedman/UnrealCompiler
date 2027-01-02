target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fo@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  ret i32 %t0
}

define dso_local double @"?fo@@YANN@Z"(double %a0) {
L0:
  %v13 = alloca double, align 8
  store double %a0, ptr %v13, align 8
  %t0 = load double, ptr %v13, align 8
  ret double %t0
}

define dso_local i32 @"?fn@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %t0 = uitofp i1 true to double
  store double %t0, ptr %m1, align 8
  %t1 = call ptr @"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"?fo@@YAHH@Z")
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %t0 = uitofp i1 true to double
  store double %t0, ptr %m1, align 8
  %t1 = call ptr @"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"?fo@@YAHH@Z")
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %m1, align 1
  %t1 = call ptr @"??$?0_NA6AHH@Z@F1@@QEAA@$$QEA_NA6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"?fn@@YAHH@Z")
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %m1, align 8
  %t1 = call ptr @"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"?fo@@YAHH@Z")
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  store double 0x3FF8000000000000, ptr %m1, align 8
  %t0 = call ptr @"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"?fo@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v57 = alloca [4 x i8], align 4
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %m0, align 8
  %t1 = call ptr @"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z"(ptr %v57, ptr %m0, ptr @"?fo@@YAHH@Z")
  %t2 = load i32, ptr %v57, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %t0 = uitofp i1 true to double
  store double %t0, ptr %m1, align 8
  %t1 = call ptr @"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"?fo@@YAHH@Z")
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %m1, align 1
  %t1 = call ptr @"??$?0_NA6AHH@Z@F1@@QEAA@$$QEA_NA6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"??$ft@H@@YAHH@Z")
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %t0 = uitofp i1 true to double
  store double %t0, ptr %m1, align 8
  %t1 = call ptr @"??0F2@@QEAA@AEBNP6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"?fo@@YAHH@Z")
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v62 = alloca [4 x i8], align 4
  %t0 = uitofp i1 true to double
  store double %t0, ptr %m0, align 8
  %t1 = call ptr @"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z"(ptr %v62, ptr %m0, ptr @"?fo@@YAHH@Z")
  %t2 = load i32, ptr %v62, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v64 = alloca [4 x i8], align 4
  %t0 = uitofp i1 true to double
  store double %t0, ptr %m0, align 8
  %t1 = call ptr @"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z"(ptr %v64, ptr %m0, ptr @"?fo@@YAHH@Z")
  %t2 = load i32, ptr %v64, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = uitofp i1 true to double
  store double %t1, ptr %m0, align 8
  %t2 = call ptr @"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z"(ptr %t0, ptr %m0, ptr @"?fo@@YAHH@Z")
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v67 = alloca i32, align 4
  store i32 0, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v67, align 4
  %t4 = load i32, ptr %v67, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v67, align 4
  %t8 = load i32, ptr %v67, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v67, align 4
  %t12 = load i32, ptr %v67, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v67, align 4
  %t16 = load i32, ptr %v67, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v67, align 4
  %t20 = load i32, ptr %v67, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v67, align 4
  %t24 = load i32, ptr %v67, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v67, align 4
  %t28 = load i32, ptr %v67, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v67, align 4
  %t32 = load i32, ptr %v67, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v67, align 4
  %t36 = load i32, ptr %v67, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v67, align 4
  %t40 = load i32, ptr %v67, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v67, align 4
  %t44 = load i32, ptr %v67, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v67, align 4
  %t48 = load i32, ptr %v67, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

define linkonce_odr dso_local ptr @"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@F1@@QEAA@AEBNP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0_NA6AHH@Z@F1@@QEAA@$$QEA_NA6AHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v69, align 8
  store ptr %a1, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0_NA6AHH@Z@F1@@QEAA@$$QEA_NA6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ft@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  ret i32 %t0
}

$"??$ft@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F2@@QEAA@AEBNP6AHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F2@@QEAA@AEBNP6AHH@Z@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

