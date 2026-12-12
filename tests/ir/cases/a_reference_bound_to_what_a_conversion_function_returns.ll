target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Read@@YAHAEBUValue@@@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = call i32 @"?Get@Value@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0Value@@QEAA@H@Z"(ptr %v26, i32 7)
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 8, i1 false)
  store ptr %v26, ptr %v27, align 8
  %t1 = call ptr @"??BConstObject@@QEBAAEBUValue@@XZ"(ptr %v27)
  %t2 = call i32 @"?Read@@YAHAEBUValue@@@Z"(ptr %t1)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?Get@Value@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Get@Value@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Value@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Value@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BConstObject@@QEBAAEBUValue@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BConstObject@@QEBAAEBUValue@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

