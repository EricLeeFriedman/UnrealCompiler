target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$a@H$$V@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$b@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$c@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$d@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$e@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$a@H$$V@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$b@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$c@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$d@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$e@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v84 = alloca i32, align 4
  store i32 0, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v84, align 4
  %t4 = load i32, ptr %v84, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v84, align 4
  %t8 = load i32, ptr %v84, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v84, align 4
  %t12 = load i32, ptr %v84, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v84, align 4
  %t16 = load i32, ptr %v84, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v84, align 4
  %t20 = load i32, ptr %v84, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_10@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v84, align 4
  %t24 = load i32, ptr %v84, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_11@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v84, align 4
  %t28 = load i32, ptr %v84, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_12@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v84, align 4
  %t32 = load i32, ptr %v84, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_13@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v84, align 4
  %t36 = load i32, ptr %v84, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_14@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v84, align 4
  %t40 = load i32, ptr %v84, align 4
  %t41 = and i32 %t40, 2147483647
  ret i32 %t41
}

define internal i32 @"??$a@H$$V@@YAHH@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  ret i32 6
}

define linkonce_odr dso_local ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Fn@@QEAA@P6AHH@Z@Z" = comdat any

define internal i32 @"??$b@H@@YAHH@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  ret i32 6
}

define internal i32 @"??$c@H@@YAHH@Z"(i32 %a0) {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  ret i32 6
}

define internal i32 @"??$d@H@@YAHH@Z"(i32 %a0) {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  ret i32 6
}

define internal i32 @"??$e@H@@YAHH@Z"(i32 %a0) {
L0:
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  ret i32 6
}

