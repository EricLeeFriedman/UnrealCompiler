target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?from_rvalue@@YAAEBH$$QEAUProxy@@@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = call ptr @"??BProxy@@QEBAAEBHXZ"(ptr %t0)
  ret ptr %t1
}

define dso_local ptr @"?from_lvalue@@YAAEBHAEBUProxy@@@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = call ptr @"??BProxy@@QEBAAEBHXZ"(ptr %t0)
  ret ptr %t1
}

define dso_local i32 @"?twice@@YAJAEBUNumber@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 @"??BNumber@@QEBAJXZ"(ptr %t0)
  store i32 %t1, ptr %m0, align 4
  store ptr %m0, ptr %v29, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define internal ptr @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call ptr @"??BProxy@@QEBAAEBHXZ"(ptr %t0)
  ret ptr %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca [1 x i8], align 1
  %v34 = alloca [8 x i8], align 8
  store i32 5, ptr %v31, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 8, i1 false)
  store ptr %v31, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  store ptr %v31, ptr %m1, align 8
  %t0 = call ptr @"?from_rvalue@@YAAEBH$$QEAUProxy@@@Z"(ptr %m1)
  %t1 = icmp eq ptr %t0, %v31
  %t2 = call ptr @"?from_lvalue@@YAAEBHAEBUProxy@@@Z"(ptr %v34)
  %t3 = icmp eq ptr %t2, %v31
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call ptr @"??$from_forwarded@AEAUProxy@@@@YAAEBHAEAUProxy@@@Z"(ptr %v34)
  %t9 = icmp eq ptr %t8, %v31
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 8, i1 false)
  store ptr %v31, ptr %m2, align 8
  %t13 = call ptr @"lambda.1"(ptr %v32, ptr %m2)
  %t14 = icmp eq ptr %t13, %v31
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  %t18 = call ptr @"?from_lvalue@@YAAEBHAEBUProxy@@@Z"(ptr %v34)
  %t19 = load i32, ptr %t18, align 4
  %t20 = icmp eq i32 %t19, 5
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 16, %t21
  %t23 = add nsw i32 %t17, %t22
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 3, ptr %m3, align 4
  %t24 = call i32 @"?twice@@YAJAEBUNumber@@@Z"(ptr %m3)
  %t25 = mul nsw i32 100, %t24
  %t26 = add nsw i32 %t23, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??BProxy@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BProxy@@QEBAAEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BNumber@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??BNumber@@QEBAJXZ" = comdat any

define linkonce_odr dso_local ptr @"??$from_forwarded@AEAUProxy@@@@YAAEBHAEAUProxy@@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call ptr @"??BProxy@@QEBAAEBHXZ"(ptr %t0)
  ret ptr %t1
}

$"??$from_forwarded@AEAUProxy@@@@YAAEBHAEAUProxy@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

