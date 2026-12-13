target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 7, ptr %v42, align 4
  %t0 = call ptr @"??0?$NonNull@UZP@@@@QEAA@PEAUZP@@@Z"(ptr %v43, ptr %v42)
  %t1 = call ptr @"??$?0AEAU?$NonNull@UZP@@@@@?$NotNull@PEBUZP@@@@QEAA@AEAU?$NonNull@UZP@@@@@Z"(ptr %m0, ptr %v43)
  %t2 = load i64, ptr %m0, align 8
  %t3 = call ptr @"??0ZId@@QEAA@U?$NotNull@PEBUZP@@@@@Z"(ptr %v44, i64 %t2)
  %t4 = load i32, ptr %v44, align 4
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 20
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$NonNull@UZP@@@@QEAA@PEAUZP@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0?$NonNull@UZP@@@@QEAA@PEAUZP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAU?$NonNull@UZP@@@@@?$NotNull@PEBUZP@@@@QEAA@AEAU?$NonNull@UZP@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = call ptr @"??B?$NonNull@UZP@@@@QEBAPEAUZP@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0AEAU?$NonNull@UZP@@@@@?$NotNull@PEBUZP@@@@QEAA@AEAU?$NonNull@UZP@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ZId@@QEAA@U?$NotNull@PEBUZP@@@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0ZId@@QEAA@U?$NotNull@PEBUZP@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$NonNull@UZP@@@@QEBAPEAUZP@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$NonNull@UZP@@@@QEBAPEAUZP@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

