target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v39, i8 0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v40, i8 0, i64 1, i1 false)
  %t0 = call i32 @"?call@FromPlain@@QEAAHH@Z"(ptr %v39, i32 3)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$call@H@?$FromBase@UTwice@@@@QEAAHH@Z"(ptr %v40, i32 4)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?call@FromPlain@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v21, align 4
  %t2 = call i32 @"??RTwice@@QEBAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?call@FromPlain@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@H@?$FromBase@UTwice@@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v35, align 4
  %t2 = call i32 @"??RTwice@@QEBAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$call@H@?$FromBase@UTwice@@@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RTwice@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

$"??RTwice@@QEBAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

