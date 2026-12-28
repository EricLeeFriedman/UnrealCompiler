target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?get@@YAHAEBU?$TWeak@$$CBUUObject@@@@@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?get@@YAHU?$TWeak@UUObject@@@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v26 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = call ptr @"??$?0UUObject@@@?$TWeak@$$CBUUObject@@@@QEAA@AEBU?$TWeak@UUObject@@@@@Z"(ptr %m0, ptr %v26)
  %t1 = call i32 @"?get@@YAHAEBU?$TWeak@$$CBUUObject@@@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$TWeak@UUObject@@@@QEAA@XZ"(ptr %v29)
  store i32 5, ptr %v29, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v29, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?get@@YAHU?$TWeak@UUObject@@@@@Z"(i32 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$?0UUObject@@@?$TWeak@$$CBUUObject@@@@QEAA@AEBU?$TWeak@UUObject@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UUObject@@@?$TWeak@$$CBUUObject@@@@QEAA@AEBU?$TWeak@UUObject@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TWeak@UUObject@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$TWeak@UUObject@@@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

