target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHH@Z"(i32 3)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load ptr, ptr %v15, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure, i64 %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v14 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v11, align 8
  store i64 %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"lambda.1"(ptr %v14, i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure, i8 %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v14 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v11, align 8
  store i8 %a0, ptr %v14, align 1
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"lambda.3"(ptr %v14, i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?f@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v11 = alloca i32, align 4
  %v13 = alloca [4 x i8], align 4
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v13, ptr align 4 %m0, i64 4, i1 false)
  store i32 10, ptr %v15, align 4
  store ptr %v15, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call i32 @"lambda.2"(ptr %v13, i64 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m4, i64 1, i1 false)
  %t3 = load i8, ptr %m3, align 1
  %t4 = call i32 @"lambda.4"(ptr %v13, i8 %t3)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?f@@YAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

