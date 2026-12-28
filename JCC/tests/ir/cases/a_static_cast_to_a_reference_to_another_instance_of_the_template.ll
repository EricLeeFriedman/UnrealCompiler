target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHAEBU?$WP@$$CBUUO@@@@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?pass@@YAHU?$WP@UUO@@@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = call ptr @"??$?0UUO@@X@?$WP@$$CBUUO@@@@QEAA@AEBU?$WP@UUO@@@@@Z"(ptr %m0, ptr %v44)
  %t1 = call i32 @"?take@@YAHAEBU?$WP@$$CBUUO@@@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$WP@UUO@@@@QEAA@XZ"(ptr %v47)
  store i32 5, ptr %v47, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v47, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?pass@@YAHU?$WP@UUO@@@@@Z"(i32 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$?0UUO@@X@?$WP@$$CBUUO@@@@QEAA@AEBU?$WP@UUO@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0UUO@@X@?$WP@$$CBUUO@@@@QEAA@AEBU?$WP@UUO@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$WP@UUO@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$WP@UUO@@@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

