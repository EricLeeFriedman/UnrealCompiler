target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?get@S@@QEBA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  ret i32 %t0
}

define dso_local ptr @"?h@@YA@AEAH@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 4, i1 false)
  store i32 1, ptr %v24, align 4
  store i32 2, ptr %v25, align 4
  %t0 = call i32 @"?get@S@@QEBA@XZ"(ptr %v24)
  %t1 = call i32 @"?in@S@@QEBA@XZ"(ptr %v24)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  store i32 3, ptr %m0, align 4
  %t4 = call i32 @"?f2@@YA@AEBH@Z"(ptr %m0)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?g@@YAHH@Z"(i32 4)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call ptr @"?h@@YA@AEAH@Z"(ptr %v25)
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?in@S@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?in@S@@QEBA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f2@@YA@AEBH@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?f2@@YA@AEBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

