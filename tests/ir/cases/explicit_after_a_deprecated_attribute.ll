target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 7, ptr %v43, align 4
  %t0 = call ptr @"??$?0UStr@@@View@@QEAA@AEBUStr@@@Z"(ptr %m0, ptr %v43)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0Scoped@@QEAA@UView@@H@Z"(ptr %v44, i32 %t1, i32 2)
  %t3 = load i32, ptr %v44, align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??$?0UStr@@@View@@QEAA@AEBUStr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0UStr@@@View@@QEAA@AEBUStr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Scoped@@QEAA@UView@@H@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  store i32 %a1, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v35, align 4
  %t3 = load i32, ptr %v36, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Scoped@@QEAA@UView@@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

