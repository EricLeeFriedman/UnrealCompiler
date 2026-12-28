target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 2, ptr %v28, align 4
  %t0 = call i32 @"?Draw@H@C@@QEBAHH@Z"(ptr %v28, i32 5)
  %t1 = call i32 @"?Other@H@C@@QEBAHXZ"(ptr %v28)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?Draw@H@C@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v26 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v24, align 4
  store i32 %t0, ptr %v26, align 4
  %t1 = load i32, ptr %v26, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?shapes@Draw@C@@YAHH@Z"(i32 %t4)
  ret i32 %t5
}

$"?Draw@H@C@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Other@H@C@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?shapes@Draw@C@@YAHH@Z"(i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"?Other@H@C@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?shapes@Draw@C@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?shapes@Draw@C@@YAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

