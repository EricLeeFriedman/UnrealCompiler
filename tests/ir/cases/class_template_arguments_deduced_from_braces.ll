target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0?$TLocked@UFMode@@@@QEAA@AEAU?$TBase@UFMode@@@@@Z"(ptr %v30, ptr %v29)
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %v32 = alloca [8 x i8], align 4
  %v33 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0?$TLocked@UFMode@@@@QEAA@AEAU?$TBase@UFMode@@@@@Z"(ptr %v33, ptr %v32)
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %v35 = alloca [8 x i8], align 4
  %v36 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0?$TLocked@UFMode@@@@QEAA@AEAU?$TBase@UFMode@@@@@Z"(ptr %v36, ptr %v35)
  %t1 = load ptr, ptr %v36, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  %t1 = call i32 @"?a2@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?a3@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0?$TLocked@UFMode@@@@QEAA@AEAU?$TBase@UFMode@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %v22, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$TLocked@UFMode@@@@QEAA@AEAU?$TBase@UFMode@@@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

