target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca [8 x i8], align 8
  %v27 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 41, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 8, i1 false)
  store ptr %v25, ptr %v26, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 8, i1 false)
  store ptr %v25, ptr %v27, align 8
  %t0 = call ptr @"??BWrapper@@QEBAAEAUItem@@XZ"(ptr %v26)
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = call ptr @"??B?$Ref@UItem@@@@QEBAAEAUItem@@XZ"(ptr %v27)
  %t4 = load i32, ptr %t3, align 4
  %t5 = call ptr @"??BWrapper@@QEBAAEAUItem@@XZ"(ptr %v26)
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??BWrapper@@QEBAAEAUItem@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BWrapper@@QEBAAEAUItem@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Ref@UItem@@@@QEBAAEAUItem@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Ref@UItem@@@@QEBAAEAUItem@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

