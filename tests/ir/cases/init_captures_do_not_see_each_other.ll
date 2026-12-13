target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v26 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v25, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v25, align 8
  %t4 = call ptr @"??CP@@QEBAPEAUD@@XZ"(ptr %t3)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i32, ptr %v27, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?Use@@YAHPEAUP@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v22 = alloca ptr, align 8
  %v24 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call ptr @"??CP@@QEBAPEAUD@@XZ"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load ptr, ptr %v22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %t3, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v24, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call i32 @"lambda.0"(ptr %v24, i32 1)
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v32, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v32, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?Two@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v28 = alloca i32, align 4
  %v30 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load i32, ptr %v28, align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v30, ptr align 4 %m0, i64 8, i1 false)
  %t5 = call i32 @"lambda.1"(ptr %v30)
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 4, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 8, i1 false)
  store ptr %v34, ptr %v35, align 8
  %t0 = call i32 @"?Use@@YAHPEAUP@@@Z"(ptr %v35)
  %t1 = call i32 @"?Two@@YAHH@Z"(i32 3)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??CP@@QEBAPEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??CP@@QEBAPEAUD@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

