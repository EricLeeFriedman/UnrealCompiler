target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v66 = alloca i32, align 4
  %v67 = alloca [8 x i8], align 8
  %v68 = alloca [8 x i8], align 8
  store i32 5, ptr %v66, align 4
  store ptr %v66, ptr %m0, align 8
  %t0 = call ptr @"??$?0PEAH@?$NotNull@PEBH@@QEAA@$$QEAPEAH@Z"(ptr %v67, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %v68, i8 0, i64 8, i1 false)
  store ptr %v66, ptr %v68, align 8
  %t1 = call ptr @"??B?$NotNull@PEBH@@QEBAPEBHXZ"(ptr %v67)
  %t2 = call i32 @"??$Coerce@H@@YAHPEBH@Z"(ptr %t1)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = call i32 @"??$Coerce@HUWrapped@@$0A@@@YAHAEBUWrapped@@@Z"(ptr %v68)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??$?0PEAH@?$NotNull@PEBH@@QEAA@$$QEAPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v70, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0PEAH@?$NotNull@PEBH@@QEAA@$$QEAPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$NotNull@PEBH@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$NotNull@PEBH@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Coerce@H@@YAHPEBH@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

$"??$Coerce@H@@YAHPEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Coerce@HUWrapped@@$0A@@@YAHAEBUWrapped@@@Z"(ptr %a0) comdat {
L0:
  %v61 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = call ptr @"??BWrapped@@QEBAPEBHXZ"(ptr %t0)
  store ptr %t1, ptr %v64, align 8
  %t2 = load ptr, ptr %v64, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 200
  ret i32 %t4
}

$"??$Coerce@HUWrapped@@$0A@@@YAHAEBUWrapped@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BWrapped@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BWrapped@@QEBAPEBHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

