target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@n1@c0@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  ret i32 5
}

define dso_local i32 @"?run@c0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$nt@$1?f@n1@c0@@YAHH@Z@c0@@YAHXZ"()
  %t1 = call i32 @"??$nt@$1?f@n1@c0@@YAHH@Z@c0@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?f@n0@c1@@YAHH@Z"(i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  ret i32 3
}

define dso_local i32 @"?f@n1@c1@@YAHH@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  ret i32 4
}

define dso_local i32 @"?run@c1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@c1@@QEAA@P6AHPEAD@Z@Z"(ptr %m0, ptr @"??$f@PEAD@n1@c1@@YAHPEAD@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0Fn@c1@@QEAA@P6AHPEAD@Z@Z"(ptr %m1, ptr @"??$f@PEAD@n1@c1@@YAHPEAD@Z")
  %t3 = load i32, ptr %m1, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = call ptr @"??0Fn@c1@@QEAA@P6AHPEAD@Z@Z"(ptr %m2, ptr @"??$f@PEAD@n1@c1@@YAHPEAD@Z")
  %t7 = load i32, ptr %m2, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = call ptr @"??0Fn@c1@@QEAA@P6AHPEAD@Z@Z"(ptr %m3, ptr @"??$f@PEAD@n1@c1@@YAHPEAD@Z")
  %t11 = load i32, ptr %m3, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  %t14 = call ptr @"??0Fn@c1@@QEAA@P6AHPEAD@Z@Z"(ptr %m4, ptr @"??$f@PEAD@n1@c1@@YAHPEAD@Z")
  %t15 = load i32, ptr %m4, align 4
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define dso_local i32 @"?f@n0@c2@@YAHH@Z"(i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  ret i32 3
}

define dso_local i32 @"?f@n1@c2@@YAHH@Z"(i32 %a0) {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  ret i32 4
}

define dso_local i32 @"?t@c2@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  ret i32 1
}

define dso_local i32 @"?t@c2@@YAHP6AHPEAD@Z@Z"(ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  ret i32 2
}

define dso_local i32 @"?t@c2@@YAHZZ"(...) {
L0:
  ret i32 3
}

define dso_local i32 @"?u@c2@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  ret i32 1
}

define dso_local i32 @"?u@c2@@YAHZZ"(...) {
L0:
  ret i32 3
}

define dso_local i32 @"?run@c2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t@c2@@YAHP6AHPEAD@Z@Z"(ptr @"??$f@PEAD@n1@c2@@YAHPEAD@Z")
  %t1 = call i32 @"?t@c2@@YAHP6AHPEAD@Z@Z"(ptr @"??$f@PEAD@n1@c2@@YAHPEAD@Z")
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?t@c2@@YAHP6AHPEAD@Z@Z"(ptr @"??$f@PEAD@n1@c2@@YAHPEAD@Z")
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?t@c2@@YAHP6AHPEAD@Z@Z"(ptr @"??$f@PEAD@n1@c2@@YAHPEAD@Z")
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?g@c3@@YAHD@Z"(i8 %a0) {
L0:
  %v83 = alloca i8, align 1
  store i8 %a0, ptr %v83, align 1
  ret i32 3
}

define dso_local i32 @"?run@c3@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?g@c4@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v100 = alloca ptr, align 8
  store ptr %a0, ptr %v100, align 8
  ret i32 3
}

define dso_local i32 @"?run@c4@@YAHXZ"() {
L0:
  %v112 = alloca [4 x i8], align 4
  %v113 = alloca [4 x i8], align 4
  %v114 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@c4@@QEAA@P6AHPEAH@Z@Z"(ptr %v112, ptr @"??$g@H@c4@@YAHPEAH@Z")
  %t1 = call ptr @"??0Fn@c4@@QEAA@P6AHPEAH@Z@Z"(ptr %v113, ptr @"??$g@H@c4@@YAHPEAH@Z")
  %t2 = call ptr @"??0Fn@c4@@QEAA@P6AHPEAH@Z@Z"(ptr %v114, ptr @"??$g@H@c4@@YAHPEAH@Z")
  %t3 = load i32, ptr %v112, align 4
  %t4 = load i32, ptr %v113, align 4
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v114, align 4
  %t8 = mul nsw i32 10000, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@c5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$s@H@C@c5@@SAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 100
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v125 = alloca i32, align 4
  store i32 0, ptr %v125, align 4
  %t0 = load i32, ptr %v125, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"?run@c0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v125, align 4
  %t4 = load i32, ptr %v125, align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = call i32 @"?run@c1@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v125, align 4
  %t8 = load i32, ptr %v125, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = call i32 @"?run@c2@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v125, align 4
  %t12 = load i32, ptr %v125, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = call i32 @"?run@c3@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v125, align 4
  %t16 = load i32, ptr %v125, align 4
  %t17 = mul nsw i32 %t16, 31
  %t18 = call i32 @"?run@c4@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v125, align 4
  %t20 = load i32, ptr %v125, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"?run@c5@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v125, align 4
  %t24 = load i32, ptr %v125, align 4
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$nt@$1?f@n1@c0@@YAHH@Z@c0@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n1@c0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"??$nt@$1?f@n1@c0@@YAHH@Z@c0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@PEAD@n1@c1@@YAHPEAD@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 5
}

$"??$f@PEAD@n1@c1@@YAHPEAD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fn@c1@@QEAA@P6AHPEAD@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Fn@c1@@QEAA@P6AHPEAD@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@PEAD@n1@c2@@YAHPEAD@Z"(ptr %a0) comdat {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  ret i32 5
}

$"??$f@PEAD@n1@c2@@YAHPEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@c4@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v97, align 8
  ret i32 1
}

$"??$g@H@c4@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fn@c4@@QEAA@P6AHPEAH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v109, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v109, align 8
  %t3 = call i32 %t2(ptr null)
  %t4 = add nsw i32 %t3, 11
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Fn@c4@@QEAA@P6AHPEAH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@H@C@c5@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v119 = alloca i32, align 4
  store i32 %a0, ptr %v119, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$s@H@C@c5@@SAHH@Z" = comdat any

