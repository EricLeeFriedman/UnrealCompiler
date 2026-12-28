target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?other@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [8 x i8], align 8
  %v29 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 8, i1 false)
  %t0 = call ptr @"?Static@W@@QEAAAEAU1@P6AHXZ@Z"(ptr %v27, ptr @"?other@@YAHXZ")
  store ptr @"?twice@@YAHH@Z", ptr %v29, align 8
  %t1 = call i32 @"??$call@P6AHXZ@@YAHP6AHXZ@Z"(ptr @"?other@@YAHXZ")
  %t2 = load ptr, ptr %v27, align 8
  %t3 = call i32 %t2()
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v29, align 8
  %t7 = call i32 %t6(i32 4)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"?Static@W@@QEAAAEAU1@P6AHXZ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"?Static@W@@QEAAAEAU1@P6AHXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@P6AHXZ@@YAHP6AHXZ@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = call i32 %t0()
  ret i32 %t1
}

$"??$call@P6AHXZ@@YAHP6AHXZ@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

