target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  store i32 %a0, ptr %v18, align 4
  store ptr %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %v18, align 4
  call void @"?on@M@@QEAAXH@Z"(ptr %t0, i32 %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v17 = alloca [1 x i8], align 1
  %v23 = alloca ptr, align 8
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v17, ptr align 1 %m0, i64 1, i1 false)
  store ptr @"lambda.0.invoke", ptr %v23, align 8
  store i32 3, ptr %v24, align 4
  %t0 = load ptr, ptr %v23, align 8
  call void %t0(i32 4, ptr %v24)
  store ptr @"lambda.0.invoke", ptr %v25, align 8
  %t1 = load ptr, ptr %v25, align 8
  call void %t1(i32 10, ptr %v24)
  %t2 = load i32, ptr %v24, align 4
  ret i32 %t2
}

define linkonce_odr dso_local void @"?on@M@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?on@M@@QEAAXH@Z" = comdat any

define internal void @"lambda.0.invoke"(i32 %a0, ptr %a1) {
L0:
  call void @"lambda.0"(ptr null, i32 %a0, ptr %a1)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

