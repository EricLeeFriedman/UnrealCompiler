target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 1, ptr %v41, align 4
  %t0 = call i32 @"?m1@A@?A0x74C3D617@en@cl@@QEAAHH@Z"(ptr %v41, i32 2)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?m2@A@?A0x74C3D617@en@cl@@QEAAHH@Z"(ptr %v41, i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?m1@A@?A0x74C3D617@en@cl@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v36 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = call ptr @"??0MV@loc@en@cl@@QEAA@H@Z"(ptr %v36, i32 %t0)
  %t2 = load i32, ptr %v36, align 4
  ret i32 %t2
}

define internal i32 @"?m2@A@?A0x74C3D617@en@cl@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %v38, align 4
  %t1 = load i32, ptr %v38, align 4
  %t2 = call ptr @"??0MV@loc@en@cl@@QEAA@H@Z"(ptr %v39, i32 %t1)
  %t3 = load i32, ptr %v39, align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0MV@loc@en@cl@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0MV@loc@en@cl@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

