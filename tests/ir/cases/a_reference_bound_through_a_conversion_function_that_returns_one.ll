target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHAEBUName@@@Z"(ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v23 = alloca [4 x i8], align 4
  %v24 = alloca [8 x i8], align 8
  %v25 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 4, i1 false)
  store i32 7, ptr %v23, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 8, i1 false)
  store ptr %v23, ptr %v24, align 8
  %t0 = call ptr @"??B?$Ref@$$CBUName@@@@QEBAAEBUName@@XZ"(ptr %v24)
  store ptr %t0, ptr %v25, align 8
  %t1 = call ptr @"??B?$Ref@$$CBUName@@@@QEBAAEBUName@@XZ"(ptr %v24)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = call i32 @"?take@@YAHAEBUName@@@Z"(ptr %m0)
  %t3 = load ptr, ptr %v25, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??B?$Ref@$$CBUName@@@@QEBAAEBUName@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Ref@$$CBUName@@@@QEBAAEBUName@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

