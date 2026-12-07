target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v27 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v27, ptr %m1)
  store i32 %t0, ptr %m2, align 4
  %t1 = load i32, ptr %m2, align 4
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v32 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v36, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 8, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?b@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v31 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v31, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  store i32 1, ptr %m2, align 4
  %t0 = call i32 @"lambda.3"(ptr %v31, ptr %m1, ptr %m2)
  store i32 %t0, ptr %m3, align 4
  %t1 = load i32, ptr %m3, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?b@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

