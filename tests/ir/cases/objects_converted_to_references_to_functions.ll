target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?global@@3UPlain@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??BPlain@@QEBAA6AHH@ZXZ"(ptr @"?global@@3UPlain@@A")
  store ptr %t0, ptr @"?global_ref@@3A6AHH@ZEA", align 8
  ret void
}

@"?global_ref@@3A6AHH@ZEA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?plus_two@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?use@@YAHA6AHH@Z@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local ptr @"?give@@YAA6AHH@ZAEBUPlain@@@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = call ptr @"??BPlain@@QEBAA6AHH@ZXZ"(ptr %t0)
  ret ptr %t1
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca [8 x i8], align 8
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 8
  store ptr @"?twice@@YAHH@Z", ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??BPlain@@QEBAA6AHH@ZXZ"(ptr %v36)
  store ptr %t0, ptr %v38, align 8
  %t1 = call ptr @"??BBase@@QEAAA6AHH@ZXZ"(ptr %v37)
  store ptr %t1, ptr %v39, align 8
  %t2 = call ptr @"??BPlain@@QEBAA6AHH@ZXZ"(ptr %v36)
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 %m0, i64 8, i1 false)
  %t3 = call ptr @"??BPlain@@QEBAA6AHH@ZXZ"(ptr %v36)
  %t4 = call i32 @"?use@@YAHA6AHH@Z@Z"(ptr %t3)
  %t5 = call ptr @"??BBase@@QEAAA6AHH@ZXZ"(ptr %v37)
  %t6 = call i32 @"?use@@YAHA6AHH@Z@Z"(ptr %t5)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %v38, align 8
  %t10 = call i32 %t9(i32 2)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = call ptr @"?give@@YAA6AHH@ZAEBUPlain@@@Z"(ptr %v36)
  %t14 = call i32 %t13(i32 3)
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr %v39, align 8
  %t18 = call i32 %t17(i32 4)
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t16, %t19
  %t21 = call i32 @"lambda.0"(ptr %v40)
  %t22 = mul nsw i32 %t21, 100000
  %t23 = add nsw i32 %t20, %t22
  %t24 = load ptr, ptr @"?global_ref@@3A6AHH@ZEA", align 8
  %t25 = call i32 %t24(i32 5)
  %t26 = mul nsw i32 %t25, 1000000
  %t27 = add nsw i32 %t23, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??BPlain@@QEBAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?plus_two@@YAHH@Z"
}

$"??BPlain@@QEBAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BBase@@QEAAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BBase@@QEAAA6AHH@ZXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

