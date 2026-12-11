target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca i32, align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  store i32 1, ptr %v45, align 4
  %t0 = call ptr @"??0Map@@QEAA@PEAH@Z"(ptr %v46, ptr %v45)
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v47, i8 0, i64 1, i1 false)
  %t1 = call ptr @"??$?4UVec@@@Map@@QEAAAEAU0@AEBU?$DenseBase@UVec@@@@@Z"(ptr %v46, ptr %v47)
  %t2 = call ptr @"??$?YUVec@@@?$MB@UMap@@@@QEAAAEAUMap@@AEBU?$DenseBase@UVec@@@@@Z"(ptr %v46, ptr %v47)
  %t3 = load i32, ptr %v46, align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0Map@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Map@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4UVec@@@Map@@QEAAAEAU0@AEBU?$DenseBase@UVec@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??$?4UVec@@@Map@@QEAAAEAU0@AEBU?$DenseBase@UVec@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?YUVec@@@?$MB@UMap@@@@QEAAAEAUMap@@AEBU?$DenseBase@UVec@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 50
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?YUVec@@@?$MB@UMap@@@@QEAAAEAUMap@@AEBU?$DenseBase@UVec@@@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

