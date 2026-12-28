target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Y@C@n0@@3HA" = dso_local global i32 9, align 4

@"?x@H@n0@@3UX@G@2@A" = dso_local global [4 x i8] c"\07\00\00\00", align 4

define dso_local i32 @"?X@C@n0@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?X@D@n0@@YAHH@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?X@H@n0@@YAHH@Z"(i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  ret i32 1
}

define dso_local i32 @"?X@I@n0@@YAHN@Z"(double %a0) {
L0:
  %v52 = alloca double, align 8
  store double %a0, ptr %v52, align 8
  ret i32 21
}

define dso_local i32 @"?X@I@n0@@YAHH@Z"(i32 %a0) {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  ret i32 22
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca i32, align 4
  store i32 7, ptr %v68, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v68, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v68, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v68, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v68, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v68, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v68, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v68, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v68, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v68, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v68, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v68, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v68, align 4
  %t18 = call i32 @"?t7@n0@@YAHXZ"()
  %t19 = load i32, ptr %v68, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v68, align 4
  %t21 = call i32 @"?t8@n0@@YAHXZ"()
  %t22 = load i32, ptr %v68, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v68, align 4
  %t24 = call i32 @"?t9@n0@@YAHXZ"()
  %t25 = load i32, ptr %v68, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v68, align 4
  %t27 = load i32, ptr %v68, align 4
  %t28 = and i32 %t27, 2147483647
  ret i32 %t28
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?X@C@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  store i32 %a1, ptr %v65, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v65, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?X@D@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  store i32 5, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  ret i32 %t0
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Y@C@n0@@3HA", align 4
  ret i32 %t0
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?X@C@n0@@YAHH@Z"(i32 3)
  ret i32 %t0
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$X@H@F@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?X@H@n0@@YAHH@Z"(i32 1)
  %t1 = load i32, ptr @"?x@H@n0@@3UX@G@2@A", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?X@I@n0@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?X@I@n0@@YAHN@Z"(double 0x3FF0000000000000)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %v63 = alloca ptr, align 8
  store ptr @"?X@I@n0@@YAHN@Z", ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = sitofp i32 1 to double
  %t2 = call i32 %t0(double %t1)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$X@H@F@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  ret i32 11
}

$"??$X@H@F@n0@@YAHH@Z" = comdat any

