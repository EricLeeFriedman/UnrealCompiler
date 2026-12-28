target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [4 x i8], align 4
  store i32 3, ptr %v23, align 4
  %t0 = call i32 @"?run_it@A@@QEAAHXZ"(ptr %v23)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v21, align 4
  %t2 = call i32 @"?Bar@Base@@QEAAHH@Z"(ptr %t0, i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?run_it@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v20 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v20, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.1"(ptr %v20, i32 5)
  ret i32 %t1
}

$"?run_it@A@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Bar@Base@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

$"?Bar@Base@@QEAAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

