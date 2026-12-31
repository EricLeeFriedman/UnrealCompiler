target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$Create@V<lambda_1>@GDel@?A0x74C3D617@@@Del2@@SA?AU0@V<lambda_1>@GDel@?A0x74C3D617@@@Z"(i8 %t0)
  store i32 %t1, ptr @"?GDel@@3UDel2@@A", align 4
  ret void
}

@"?GDel@@3UDel2@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = mul nsw i32 %t0, 4
  ret i32 %t1
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"??$Create@V<lambda_1>@GVar2@?A0x74C3D617@@@Del2@@SA?AU0@V<lambda_1>@GVar2@?A0x74C3D617@@@Z"(i8 %t0)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0CVar@@QEAA@HUDel2@@@Z"(ptr @"?GVar2@@3UCVar@@A", i32 1, i32 %t2)
  ret void
}

@"?GVar2@@3UCVar@@A" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?copy_entries@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v26 = alloca [108 x i8], align 4
  %v27 = alloca [108 x i8], align 4
  %v28 = alloca [108 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 4
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %m0, align 8
  %t2 = icmp ult i64 %t1, 20
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = getelementptr inbounds [4 x i8], ptr %t0, i64 %t1
  %t4 = call ptr @"??0Item@@QEAA@XZ"(ptr %t3)
  %t5 = add i64 %t1, 1
  store i64 %t5, ptr %m0, align 8
  br label %L1
L3:
  %t6 = getelementptr inbounds i8, ptr %v26, i64 84
  %t7 = call ptr @"??0Item@@QEAA@XZ"(ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %t6, i64 4
  %t9 = call ptr @"??0Item@@QEAA@XZ"(ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %t6, i64 8
  %t11 = call ptr @"??0Item@@QEAA@XZ"(ptr %t10)
  %t12 = getelementptr inbounds i8, ptr %t6, i64 12
  %t13 = call ptr @"??0Item@@QEAA@XZ"(ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %t6, i64 16
  %t15 = call ptr @"??0Item@@QEAA@XZ"(ptr %t14)
  %t16 = getelementptr inbounds i8, ptr %t6, i64 20
  %t17 = call ptr @"??0Item@@QEAA@XZ"(ptr %t16)
  store i32 3, ptr %v26, align 4
  %t18 = getelementptr inbounds i8, ptr %v26, i64 4
  %t19 = sext i32 19 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  store i32 5, ptr %t21, align 4
  %t22 = call ptr @"??0Entry@@QEAA@AEBU0@@Z"(ptr %v27, ptr %v26)
  %t23 = getelementptr inbounds i8, ptr %v28, i64 4
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t24 = load i64, ptr %m1, align 8
  %t25 = icmp ult i64 %t24, 20
  br i1 %t25, label %L5, label %L6
L5:
  %t26 = getelementptr inbounds [4 x i8], ptr %t23, i64 %t24
  %t27 = call ptr @"??0Item@@QEAA@XZ"(ptr %t26)
  %t28 = add i64 %t24, 1
  store i64 %t28, ptr %m1, align 8
  br label %L4
L6:
  %t29 = getelementptr inbounds i8, ptr %v28, i64 84
  %t30 = call ptr @"??0Item@@QEAA@XZ"(ptr %t29)
  %t31 = getelementptr inbounds i8, ptr %t29, i64 4
  %t32 = call ptr @"??0Item@@QEAA@XZ"(ptr %t31)
  %t33 = getelementptr inbounds i8, ptr %t29, i64 8
  %t34 = call ptr @"??0Item@@QEAA@XZ"(ptr %t33)
  %t35 = getelementptr inbounds i8, ptr %t29, i64 12
  %t36 = call ptr @"??0Item@@QEAA@XZ"(ptr %t35)
  %t37 = getelementptr inbounds i8, ptr %t29, i64 16
  %t38 = call ptr @"??0Item@@QEAA@XZ"(ptr %t37)
  %t39 = getelementptr inbounds i8, ptr %t29, i64 20
  %t40 = call ptr @"??0Item@@QEAA@XZ"(ptr %t39)
  %t41 = call ptr @"??4Entry@@QEAAAEAU0@AEBU0@@Z"(ptr %v28, ptr %v26)
  %t42 = getelementptr inbounds i8, ptr %v27, i64 4
  %t43 = sext i32 19 to i64
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = mul nsw i32 %t46, 1000
  %t48 = getelementptr inbounds i8, ptr %v28, i64 4
  %t49 = sext i32 19 to i64
  %t50 = mul i64 %t49, 4
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = load i32, ptr %t51, align 4
  %t53 = mul nsw i32 %t52, 10
  %t54 = add nsw i32 %t47, %t53
  %t55 = load i32, ptr @"?copies@@3HA", align 4
  %t56 = add nsw i32 %t54, %t55
  ret i32 %t56
}

define dso_local i32 @"?list_it@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v54 = alloca i32, align 4
  %v55 = alloca [16 x i8], align 8
  store i32 4, ptr %v54, align 4
  store ptr %v54, ptr %m0, align 8
  %t0 = call ptr @"??0?$List@PEAH@@QEAA@AEBQEAH@Z"(ptr %v55, ptr %m0)
  %t1 = getelementptr inbounds i8, ptr %v55, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v55, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?static_lambdas@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?GDel@@3UDel2@@A", align 4
  %t1 = load i32, ptr @"?GVar2@@3UCVar@@A", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?copy_entries@@YAHXZ"()
  %t1 = call i32 @"?list_it@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?static_lambdas@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 1000000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0Entry@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t3 = load i64, ptr %m0, align 8
  %t4 = icmp ult i64 %t3, 20
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = mul i64 %t3, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t8 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t6, ptr %t7)
  %t10 = load i64, ptr %m0, align 8
  %t9 = add i64 %t10, 1
  store i64 %t9, ptr %m0, align 8
  br label %L1
L3:
  %t11 = getelementptr inbounds i8, ptr %this, i64 84
  %t12 = getelementptr inbounds i8, ptr %other, i64 84
  %t13 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t11, ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %t11, i64 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 4
  %t16 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t14, ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t11, i64 8
  %t18 = getelementptr inbounds i8, ptr %t12, i64 8
  %t19 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t17, ptr %t18)
  %t20 = getelementptr inbounds i8, ptr %t11, i64 12
  %t21 = getelementptr inbounds i8, ptr %t12, i64 12
  %t22 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t20, ptr %t21)
  %t23 = getelementptr inbounds i8, ptr %t11, i64 16
  %t24 = getelementptr inbounds i8, ptr %t12, i64 16
  %t25 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t23, ptr %t24)
  %t26 = getelementptr inbounds i8, ptr %t11, i64 20
  %t27 = getelementptr inbounds i8, ptr %t12, i64 20
  %t28 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t26, ptr %t27)
  ret ptr %this
}

$"??0Entry@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Entry@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t3 = load i64, ptr %m0, align 8
  %t4 = icmp ult i64 %t3, 20
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = mul i64 %t3, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t8 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t6, ptr %t7)
  %t10 = load i64, ptr %m0, align 8
  %t9 = add i64 %t10, 1
  store i64 %t9, ptr %m0, align 8
  br label %L1
L3:
  %t11 = getelementptr inbounds i8, ptr %this, i64 84
  %t12 = getelementptr inbounds i8, ptr %other, i64 84
  %t13 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t11, ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %t11, i64 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 4
  %t16 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t14, ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t11, i64 8
  %t18 = getelementptr inbounds i8, ptr %t12, i64 8
  %t19 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t17, ptr %t18)
  %t20 = getelementptr inbounds i8, ptr %t11, i64 12
  %t21 = getelementptr inbounds i8, ptr %t12, i64 12
  %t22 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t20, ptr %t21)
  %t23 = getelementptr inbounds i8, ptr %t11, i64 16
  %t24 = getelementptr inbounds i8, ptr %t12, i64 16
  %t25 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t23, ptr %t24)
  %t26 = getelementptr inbounds i8, ptr %t11, i64 20
  %t27 = getelementptr inbounds i8, ptr %t12, i64 20
  %t28 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t26, ptr %t27)
  ret ptr %this
}

$"??4Entry@@QEAAAEAU0@AEBU0@@Z" = comdat any

define internal i32 @"??$Create@V<lambda_1>@GDel@?A0x74C3D617@@@Del2@@SA?AU0@V<lambda_1>@GDel@?A0x74C3D617@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v60, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v60, i32 2)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define internal i32 @"??$Create@V<lambda_1>@GVar2@?A0x74C3D617@@@Del2@@SA?AU0@V<lambda_1>@GVar2@?A0x74C3D617@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v60, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v60, i32 2)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0CVar@@QEAA@HUDel2@@@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v69 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  store i32 %a1, ptr %v69, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v68, align 4
  %t3 = load i32, ptr %v69, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0CVar@@QEAA@HUDel2@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Item@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Item@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$List@PEAH@@QEAA@AEBQEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$Base@U?$List@PEAH@@PEAHUIt@@@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %v51, align 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$List@PEAH@@QEAA@AEBQEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?copies@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?copies@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Item@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4Item@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Base@U?$List@PEAH@@PEAHUIt@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Base@U?$List@PEAH@@PEAHUIt@@@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

