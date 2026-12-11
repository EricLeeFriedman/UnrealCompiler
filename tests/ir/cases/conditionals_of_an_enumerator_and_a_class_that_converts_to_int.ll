target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0PG@@QEAA@H@Z"(ptr %v29, i32 4)
  %t1 = call i32 @"?f@@YAHPEAUPG@@@Z"(ptr %v29)
  %t2 = call i32 @"?f@@YAHPEAUPG@@@Z"(ptr null)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0PG@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = call ptr @"??0EID@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0PG@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@@YAHPEAUPG@@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v27 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0PG@@QEAA@H@Z"(ptr %v27, i32 4294967295)
  br label %L3
L2:
  %t3 = load ptr, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %t3, i64 4, i1 false)
  br label %L3
L3:
  %t4 = load i32, ptr %v27, align 4
  ret i32 %t4
}

$"?f@@YAHPEAUPG@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0EID@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0EID@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

