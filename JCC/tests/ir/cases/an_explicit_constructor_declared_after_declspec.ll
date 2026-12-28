target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = call ptr @"??0View@@QEAA@AEBUS@@@Z"(ptr %m0, ptr %m1)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"?M@@YAHUView@@H@Z"(i64 %t1, i32 3)
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0View@@QEAA@AEBUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @.str.0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0View@@QEAA@AEBUS@@@Z" = comdat any

define internal i32 @"?M@@YAHUView@@H@Z"(i64 %a0, i32 %a1) {
L0:
  %v37 = alloca [8 x i8], align 8
  %v38 = alloca i32, align 4
  store i64 %a0, ptr %v37, align 8
  store i32 %a1, ptr %v38, align 4
  ret i32 1
}

@.str.0 = private unnamed_addr constant [1 x i8] c"\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

