target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [8 x i8], align 8
  %v40 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$D@$$A6AHH@Z@@QEAA@P6AHH@Z@Z"(ptr %v39, ptr @"?twice@@YAHH@Z")
  %t1 = call ptr @"??0?$D@$$A6AHH@Z@@QEAA@P6AHH@Z@Z"(ptr %v40, ptr @"?twice@@YAHH@Z")
  %t2 = call i32 @"??R?$D@$$A6AHH@Z@@QEBAHH@Z"(ptr %v39, i32 3)
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"??R?$D@$$A6AHH@Z@@QEBAHH@Z"(ptr %v40, i32 4)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0?$D@$$A6AHH@Z@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$D@$$A6AHH@Z@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$D@$$A6AHH@Z@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v27, align 4
  %t3 = call i32 %t1(i32 %t2)
  ret i32 %t3
}

$"??R?$D@$$A6AHH@Z@@QEBAHH@Z" = comdat any

