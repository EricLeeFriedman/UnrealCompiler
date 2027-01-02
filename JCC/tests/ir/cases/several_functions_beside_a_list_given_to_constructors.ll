target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fo@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  ret i32 0
}

define dso_local i32 @"?fo@@YAHN@Z"(double %a0) {
L0:
  %v13 = alloca double, align 8
  store double %a0, ptr %v13, align 8
  ret i32 0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@@QEAA@AEBUE@@P6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"?fo@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@@QEAA@AEBUE@@P6AHH@Z@Z"(ptr %v49, ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = load i32, ptr %v49, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0B@@QEAA@AEBUE@@P6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"?fo@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@@QEAA@AEBUE@@P6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"?fo@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@@QEAA@AEBUE@@P6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"??$ft@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0B@@QEAA@AEBUE@@P6AHH@Z@Z"(ptr %m0, ptr %m1, ptr @"??$ft@H@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  %t0 = call ptr @"??$?0H@A@@QEAA@HAEBH@Z"(ptr %m0, i32 0, ptr %m1)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v56 = alloca i32, align 4
  store i32 0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v56, align 4
  %t4 = load i32, ptr %v56, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v56, align 4
  %t8 = load i32, ptr %v56, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v56, align 4
  %t12 = load i32, ptr %v56, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v56, align 4
  %t16 = load i32, ptr %v56, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v56, align 4
  %t20 = load i32, ptr %v56, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v56, align 4
  %t24 = load i32, ptr %v56, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v56, align 4
  %t28 = load i32, ptr %v56, align 4
  %t29 = and i32 %t28, 2147483647
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBUE@@P6AHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@AEBUE@@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEBUE@@P6AHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@@QEAA@AEBUE@@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ft@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  ret i32 %t0
}

$"??$ft@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@A@@QEAA@HAEBH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@A@@QEAA@HAEBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

