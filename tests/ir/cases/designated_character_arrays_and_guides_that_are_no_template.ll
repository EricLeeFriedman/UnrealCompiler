target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [16 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v44, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v44, ptr align 1 @.str.0, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v44, i64 8
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @.str.1, i64 2, i1 false)
  %t1 = sext i8 120 to i32
  %t2 = call ptr @"??0?$G@H@@QEAA@HH@Z"(ptr %v45, i32 %t1, i32 1)
  %t3 = call ptr @"??0?$G@N@@QEAA@NH@Z"(ptr %v46, double 0x3FF0000000000000, i32 2)
  %t4 = sext i8 121 to i32
  %t5 = call ptr @"??0?$H@H@@QEAA@HH@Z"(ptr %v47, i32 %t4, i32 3)
  %t6 = sext i32 2 to i64
  %t7 = getelementptr inbounds i8, ptr %v44, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v44, i64 8
  %t10 = sext i32 0 to i64
  %t11 = getelementptr inbounds i8, ptr %t9, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t12 to i32
  %t14 = mul nsw i32 %t13, 1000
  %t15 = sext i8 %t8 to i32
  %t16 = add nsw i32 %t15, %t14
  %t17 = sext i32 7 to i64
  %t18 = getelementptr inbounds i8, ptr %v44, i64 %t17
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t19 to i32
  %t21 = add nsw i32 %t16, %t20
  %t22 = load i32, ptr %v45, align 4
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add nsw i32 %t21, %t23
  %t25 = load i32, ptr %v46, align 4
  %t26 = mul nsw i32 %t25, 1000000
  %t27 = add nsw i32 %t24, %t26
  %t28 = load i32, ptr %v47, align 4
  %t29 = mul nsw i32 %t28, 10000000
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

define linkonce_odr dso_local ptr @"??0?$G@H@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$G@H@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$G@N@@QEAA@NH@Z"(ptr %this, double %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca double, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$G@N@@QEAA@NH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@H@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$H@H@@QEAA@HH@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

