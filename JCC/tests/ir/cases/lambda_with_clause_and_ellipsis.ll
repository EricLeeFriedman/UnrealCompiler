target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, ptr %a0, ...) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  ret i32 2
}

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v18 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v18, ptr align 1 %m0, i64 1, i1 false)
  %t0 = sext i8 99 to i32
  store i32 1, ptr %m1, align 4
  %t1 = call i32 (ptr, ptr, ...) @"lambda.1"(ptr %v18, ptr %m1, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0, ...) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret i32 2
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v22, ptr align 1 %m0, i64 1, i1 false)
  %t0 = sext i8 99 to i32
  %t1 = call i32 (ptr, i32, ...) @"lambda.3"(ptr %v22, i32 1, i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca [1 x i8], align 1
  %t0 = sext i8 99 to i32
  store i32 1, ptr %m0, align 4
  %t1 = call i32 (ptr, ptr, ...) @"??$?RH@F@@QEBAH$$QEAHZZ"(ptr %v33, ptr %m0, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure, ...) {
L0:
  ret i32 3
}

define internal i32 @"lambda.6"(ptr %closure, ptr %a0, ...) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  ret i32 2
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v44 = alloca [1 x i8], align 1
  %t0 = sext i8 99 to i32
  store i32 1, ptr %m2, align 4
  %t1 = call i32 (ptr, ptr, ...) @"lambda.6"(ptr %v44, ptr %m2, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure, ...) {
L0:
  ret i32 3
}

define internal i32 @"lambda.9"(ptr %closure, ptr %a0, ...) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  ret i32 2
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v48 = alloca [1 x i8], align 1
  %t0 = sext i8 99 to i32
  store i32 1, ptr %m2, align 4
  %t1 = call i32 (ptr, ptr, ...) @"lambda.9"(ptr %v48, ptr %m2, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.11"(ptr %closure, ...) {
L0:
  ret i32 3
}

define internal i32 @"lambda.12"(ptr %closure, ptr %a0, ...) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  ret i32 2
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v52 = alloca [1 x i8], align 1
  %t0 = sext i8 99 to i32
  store i32 1, ptr %m2, align 4
  %t1 = call i32 (ptr, ptr, ...) @"lambda.12"(ptr %v52, ptr %m2, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.14"(ptr %closure, ...) {
L0:
  ret i32 3
}

define internal i32 @"lambda.15"(ptr %closure, ptr %a0, ...) {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  ret i32 2
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v55 = alloca [1 x i8], align 1
  %t0 = sext i8 99 to i32
  store i32 1, ptr %m2, align 4
  %t1 = call i32 (ptr, ptr, ...) @"lambda.15"(ptr %v55, ptr %m2, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.17"(ptr %closure, ...) {
L0:
  ret i32 3
}

define internal i32 @"lambda.18"(ptr %closure, ptr %a0, ...) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  ret i32 2
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v58 = alloca [1 x i8], align 1
  store i32 1, ptr %m2, align 4
  %t0 = call i32 (ptr, ptr, ...) @"lambda.18"(ptr %v58, ptr %m2)
  ret i32 %t0
}

define internal i32 @"lambda.20"(ptr %closure, ptr %a0, ...) {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  ret i32 1
}

define dso_local i32 @"?c_i@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v61 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v61, ptr align 1 %m0, i64 1, i1 false)
  %t0 = sext i8 99 to i32
  store i32 1, ptr %m1, align 4
  %t1 = call i32 (ptr, ptr, ...) @"lambda.20"(ptr %v61, ptr %m1, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.22"(ptr %closure, ptr %a0, ...) {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  ret i32 7
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v66 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v66, ptr align 1 %m0, i64 1, i1 false)
  %t0 = sext i8 99 to i32
  store i32 1, ptr %m1, align 4
  %t1 = call i32 (ptr, ptr, ...) @"lambda.22"(ptr %v66, ptr %m1, i32 %t0, i32 3)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca i32, align 4
  store i32 0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v71, align 4
  %t4 = load i32, ptr %v71, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v71, align 4
  %t8 = load i32, ptr %v71, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v71, align 4
  %t12 = load i32, ptr %v71, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v71, align 4
  %t16 = load i32, ptr %v71, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v71, align 4
  %t20 = load i32, ptr %v71, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v71, align 4
  %t24 = load i32, ptr %v71, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v71, align 4
  %t28 = load i32, ptr %v71, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_h@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v71, align 4
  %t32 = load i32, ptr %v71, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_i@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v71, align 4
  %t36 = load i32, ptr %v71, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_j@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v71, align 4
  %t40 = load i32, ptr %v71, align 4
  %t41 = and i32 %t40, 2147483647
  ret i32 %t41
}

define linkonce_odr dso_local i32 @"??$?RH@F@@QEBAH$$QEAHZZ"(ptr %this, ptr %a0, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 2
}

$"??$?RH@F@@QEBAH$$QEAHZZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

