target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  ret i32 1
}

define dso_local i32 @"?either@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 10
}

define dso_local i32 @"?either@@YAH$$QEBH@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  ret i32 20
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v28 = alloca i32, align 4
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca [4 x i8], align 4
  store i32 4, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 8, i1 false)
  store ptr %v28, ptr %v29, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 7, ptr %v30, align 4
  %t0 = call ptr @"??BHolder@@QEBAAEAHXZ"(ptr %v29)
  %t1 = call i32 @"?pick@@YAHAEBH@Z"(ptr %t0)
  %t2 = call ptr @"??BHolder@@QEBAAEAHXZ"(ptr %v29)
  %t3 = call i32 @"?either@@YAHAEBH@Z"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??BMaker@@QEBAHXZ"(ptr %v30)
  store i32 %t5, ptr %m0, align 4
  %t6 = call i32 @"?either@@YAH$$QEBH@Z"(ptr %m0)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??BHolder@@QEBAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BHolder@@QEBAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BMaker@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BMaker@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

