target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 @"?first@Mask@@QEBAHXZ"(ptr %t0)
  store i32 %t1, ptr %v23, align 4
  %t2 = load ptr, ptr %v22, align 8
  %t3 = call i32 @"?first@Mask@@QEBAHXZ"(ptr %t2)
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr %v24, align 4
  %t5 = load i32, ptr %v23, align 4
  %t6 = load i32, ptr %v24, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 @"?first@Mask@@QEBAHXZ"(ptr %t0)
  store i32 %t1, ptr %v28, align 4
  %t2 = load i32, ptr %v28, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v19 = alloca [4 x i8], align 4
  %v20 = alloca ptr, align 8
  %v21 = alloca [4 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 4, i1 false)
  store i32 7, ptr %v19, align 4
  store ptr %v19, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v21, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 3, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v25, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %m1, i64 4, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %v21)
  %t2 = call i32 @"lambda.1"(ptr %v26)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?first@Mask@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?first@Mask@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

