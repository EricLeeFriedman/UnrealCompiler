target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"??$v@H@v1@N@@3HA" = dso_local global [4 x i8] c"\02\00\00\00", align 4

$"?s@?$S@H@v1@N@@2HA" = comdat any

@"?s@?$S@H@v1@N@@2HA" = weak_odr dso_local global [4 x i8] c"\06\00\00\00", comdat, align 4

define dso_local i32 @"??$f@H@N@@YAHH@Z"(i32 %a0) {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  ret i32 2
}

define dso_local i32 @"??$f@F@N@@YAHF@Z"(i16 %a0) {
L0:
  %v46 = alloca i16, align 2
  store i16 %a0, ptr %v46, align 2
  ret i32 3
}

define dso_local i32 @"??$k@H@N@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?m@?$S@H@v1@N@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

define dso_local i32 @"??$t@H@?$S@D@v1@N@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  ret i32 4
}

define dso_local i32 @"??$q@H@N@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  ret i32 4
}

define dso_local i32 @"??$q@J@N@@YAHJ@Z"(i32 %a0) {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  ret i32 2
}

define dso_local i32 @"?inside@N@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@D@v1@N@@YAHD@Z"(i8 97)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$f@H@N@@YAHH@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = trunc i32 1 to i16
  %t6 = call i32 @"??$f@F@N@@YAHF@Z"(i16 %t5)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$k@H@N@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define dso_local i32 @"??$f@N@v1@N@@YAHN@Z"(double %a0) {
L0:
  %v65 = alloca double, align 8
  store double %a0, ptr %v65, align 8
  ret i32 7
}

define dso_local i32 @"??$k@J@v1@N@@YAHXZ"() {
L0:
  ret i32 8
}

define dso_local i32 @"?functions@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@D@v1@N@@YAHD@Z"(i8 97)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$f@H@N@@YAHH@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$f@N@v1@N@@YAHN@Z"(double 0x4000000000000000)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$k@J@v1@N@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?variables@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"??$v@D@v1@N@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr @"??$v@H@v1@N@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"??$v@PEAH@v1@N@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?deeper@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$q@H@deep@v1@N@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$q@J@N@@YAHJ@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$q@H@N@@YAHPEAH@Z"(ptr null)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$q@D@deep@v1@N@@YAHPEAD@Z"(ptr null)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?members@@YAHXZ"() {
L0:
  %v72 = alloca [1 x i8], align 1
  %v73 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@?$S@H@v1@N@@QEAAHXZ"(ptr %v72)
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"?m@?$S@D@v1@N@@QEAAHXZ"(ptr %v73)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?s@?$S@H@v1@N@@2HA", align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?s@?$S@D@v1@N@@2HA", align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$t@H@?$S@H@v1@N@@QEAAHH@Z"(ptr %v72, i32 1)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$t@H@?$S@D@v1@N@@QEAAHH@Z"(ptr %v73, i32 1)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"??$t@D@?$S@D@v1@N@@QEAAHD@Z"(ptr %v73, i8 97)
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?inside@N@@YAHXZ"()
  %t1 = call i32 @"?functions@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?variables@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?deeper@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?members@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$f@D@v1@N@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v14 = alloca i8, align 1
  store i8 %a0, ptr %v14, align 1
  ret i32 1
}

$"??$f@D@v1@N@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@H@deep@v1@N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  ret i32 1
}

$"??$q@H@deep@v1@N@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@D@deep@v1@N@@YAHPEAD@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret i32 3
}

$"??$q@D@deep@v1@N@@YAHPEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$S@D@v1@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?m@?$S@D@v1@N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@H@v1@N@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  ret i32 2
}

$"??$t@H@?$S@H@v1@N@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@D@?$S@D@v1@N@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v30, align 1
  ret i32 1
}

$"??$t@D@?$S@D@v1@N@@QEAAHD@Z" = comdat any

$"??$v@D@v1@N@@3HA" = comdat any

@"??$v@D@v1@N@@3HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

$"??$v@PEAH@v1@N@@3HA" = comdat any

@"??$v@PEAH@v1@N@@3HA" = linkonce_odr dso_local global [4 x i8] c"\03\00\00\00", comdat, align 4

$"?s@?$S@D@v1@N@@2HA" = comdat any

@"?s@?$S@D@v1@N@@2HA" = linkonce_odr dso_local global [4 x i8] c"\05\00\00\00", comdat, align 4

