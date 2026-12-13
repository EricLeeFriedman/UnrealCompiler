target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"??__ETable@@3UBroad@@B@@YAXXZ"() {
L0:
  %t0 = call ptr @"??0Broad@@QEAA@XZ"(ptr @"?Table@@3UBroad@@B")
  ret void
}

@"?Table@@3UBroad@@B" = internal global [88 x i8] zeroinitializer, align 8

define internal void @"??__EOneFn@@3UScalar@@B@@YAXXZ"() {
L0:
  %t0 = call ptr @"??0Scalar@@QEAA@XZ"(ptr @"?OneFn@@3UScalar@@B")
  ret void
}

@"?OneFn@@3UScalar@@B" = internal global [16 x i8] zeroinitializer, align 8

define internal void @"??__EManyFns@@3UGrid@@B@@YAXXZ"() {
L0:
  %t0 = call ptr @"??0Grid@@QEAA@XZ"(ptr @"?ManyFns@@3UGrid@@B")
  ret void
}

@"?ManyFns@@3UGrid@@B" = internal global [80 x i8] zeroinitializer, align 8

define dso_local zeroext i1 @"?Plain@@YA_NH@Z"(i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  ret i1 true
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@_NH@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$f@H_N@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$f@MM@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$f@HM@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"??$others@H@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0Broad@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 9, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 3, i1 false)
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 72, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 24, i1 false)
  store ptr null, ptr %t3, align 8
  %t4 = trunc i32 0 to i8
  store i8 %t4, ptr %v44, align 1
  br label %L1
L1:
  %t5 = load i8, ptr %v44, align 1
  %t6 = zext i8 %t5 to i32
  %t7 = zext i8 3 to i32
  %t8 = icmp slt i32 %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i8, ptr %v44, align 1
  %t11 = zext i8 %t10 to i64
  %t12 = mul i64 %t11, 3
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = load i8, ptr %v44, align 1
  %t15 = zext i8 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = zext i1 true to i8
  store i8 %t17, ptr %t16, align 1
  br label %L3
L3:
  %t18 = load i8, ptr %v44, align 1
  %t19 = add i8 %t18, 1
  store i8 %t19, ptr %v44, align 1
  br label %L1
L4:
  %t20 = load ptr, ptr %this.addr, align 8
  %t21 = zext i8 0 to i64
  %t22 = mul i64 %t21, 3
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = zext i8 1 to i64
  %t25 = getelementptr inbounds i8, ptr %t23, i64 %t24
  %t26 = zext i1 true to i8
  store i8 %t26, ptr %t25, align 1
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 16
  %t29 = zext i8 0 to i64
  %t30 = mul i64 %t29, 24
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = zext i8 1 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  store ptr @"??$Convert@_NH@@YA_NPEBXPEAX@Z", ptr %t34, align 8
  %t35 = load ptr, ptr %this.addr, align 8
  %t36 = zext i8 1 to i64
  %t37 = mul i64 %t36, 3
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = zext i8 2 to i64
  %t40 = getelementptr inbounds i8, ptr %t38, i64 %t39
  %t41 = zext i1 true to i8
  store i8 %t41, ptr %t40, align 1
  %t42 = load ptr, ptr %this.addr, align 8
  %t43 = getelementptr inbounds i8, ptr %t42, i64 16
  %t44 = zext i8 1 to i64
  %t45 = mul i64 %t44, 24
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t45
  %t47 = zext i8 2 to i64
  %t48 = mul i64 %t47, 8
  %t49 = getelementptr inbounds i8, ptr %t46, i64 %t48
  store ptr @"??$Convert@HM@@YA_NPEBXPEAX@Z", ptr %t49, align 8
  %t50 = load ptr, ptr %this.addr, align 8
  ret ptr %t50
}

$"??0Broad@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Scalar@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memset.p0.i64(ptr align 1 %t2, i8 0, i64 3, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  store ptr @"?Plain@@YA_NH@Z", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = sext i32 1 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Scalar@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Grid@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 72, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 72
  call void @llvm.memset.p0.i64(ptr align 1 %t2, i8 0, i64 3, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 24
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store ptr @"?Plain@@YA_NH@Z", ptr %t9, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 72
  %t12 = sext i32 2 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = zext i1 true to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0Grid@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@_NH@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$f@_NH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$f@H_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@MM@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$f@MM@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@HM@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$f@HM@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$others@H@@YAHXZ"() comdat {
L0:
  %v76 = alloca i32, align 4
  store i32 0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v76, align 4
  %t2 = load i32, ptr %v76, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v76, align 4
  %t4 = load i32, ptr %v76, align 4
  ret i32 %t4
}

$"??$others@H@@YAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Convert@_NH@@YA_NPEBXPEAX@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = load ptr, ptr %v34, align 8
  store i32 %t3, ptr %t4, align 4
  ret i1 true
}

$"??$Convert@_NH@@YA_NPEBXPEAX@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Convert@HM@@YA_NPEBXPEAX@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sitofp i32 %t1 to float
  %t3 = load ptr, ptr %v34, align 8
  store float %t2, ptr %t3, align 4
  ret i1 true
}

$"??$Convert@HM@@YA_NPEBXPEAX@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"??__ETable@@3UBroad@@B@@YAXXZ"()
  call void @"??__EOneFn@@3UScalar@@B@@YAXXZ"()
  call void @"??__EManyFns@@3UGrid@@B@@YAXXZ"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

