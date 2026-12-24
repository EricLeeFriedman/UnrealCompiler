target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca i32, align 4
  %v27 = alloca [4 x i8], align 4
  store i32 0, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  store i32 7, ptr %v26, align 4
  %t0 = call ptr @"??4Mid@@QEAAAEAU0@PEAH@Z"(ptr %v24, ptr %v26)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v25, ptr align 4 %v24, i64 4, i1 false)
  store i32 0, ptr %v27, align 4
  store i32 3, ptr %v27, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v24, ptr align 4 %v27, i64 4, i1 false)
  %t1 = load i32, ptr %v24, align 4
  %t2 = load i32, ptr %v25, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?zeros@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??4Mid@@QEAAAEAU0@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4Mid@@QEAAAEAU0@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?zeros@@YAHXZ"() comdat {
L0:
  %v20 = alloca i32, align 4
  %v21 = alloca i64, align 8
  %v22 = alloca ptr, align 8
  store i32 0, ptr %v20, align 4
  store i64 0, ptr %v21, align 8
  store ptr null, ptr %v22, align 8
  %t0 = load i32, ptr %v20, align 4
  %t1 = load i64, ptr %v21, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v22, align 8
  %t5 = icmp eq ptr %t4, null
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?zeros@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

