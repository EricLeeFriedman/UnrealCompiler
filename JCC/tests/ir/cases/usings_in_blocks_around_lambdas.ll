target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = call i32 @"??__K_ms@lit@@YAH_K@Z"(i64 1)
  ret i32 %t0
}

define dso_local i32 @"?bb@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v30)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v34, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v34, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v34, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??Hops@@YAHUZ@lit@@0@Z"(i32 %t1, i32 %t0)
  ret i32 %t2
}

define dso_local i32 @"?cc@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v33 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v33, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 4, ptr %m1, align 4
  %t0 = load i32, ptr %m1, align 4
  %t1 = call i32 @"lambda.1"(ptr %v33, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v38 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load ptr, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 @"??Gops@@YAHUZ@lit@@0@Z"(i32 %t3, i32 %t1)
  ret i32 %t4
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v40 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v38, align 4
  store ptr %v38, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call i32 @"lambda.4"(ptr %v40)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v38, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v38, i64 4, i1 false)
  %t2 = load i32, ptr %m2, align 4
  %t3 = call i32 @"??Hops@@YAHUZ@lit@@0@Z"(i32 %t2, i32 %t1)
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define dso_local i32 @"?dd@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v37 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 5, ptr %m1, align 4
  %t0 = load i32, ptr %m1, align 4
  %t1 = call i32 @"lambda.3"(ptr %v37, i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?ee@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@L@?1??ee@@YAHXZ@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?bb@@YAHXZ"()
  %t1 = call i32 @"?cc@@YAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?dd@@YAHXZ"()
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?ee@@YAHXZ"()
  %t8 = mul nsw i32 10000, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??__K_ms@lit@@YAH_K@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca i64, align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = load i64, ptr %v12, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??__K_ms@lit@@YAH_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??Hops@@YAHUZ@lit@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v18 = alloca [4 x i8], align 4
  %v19 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = load i32, ptr %v19, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??Hops@@YAHUZ@lit@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??Gops@@YAHUZ@lit@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v21 = alloca [4 x i8], align 4
  %v22 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v22, align 4
  %t2 = sub nsw i32 %t0, %t1
  ret i32 %t2
}

$"??Gops@@YAHUZ@lit@@0@Z" = comdat any

define internal i32 @"?f@L@?1??ee@@YAHXZ@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??__K_ms@lit@@YAH_K@Z"(i64 7)
  ret i32 %t0
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

