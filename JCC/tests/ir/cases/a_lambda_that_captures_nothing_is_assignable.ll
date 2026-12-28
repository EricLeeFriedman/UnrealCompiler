target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v29, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v27 = alloca [1 x i8], align 1
  %v29 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  %v36 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  store i32 5, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v30, ptr align 4 %m1, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %v27, i64 1, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 1, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v35, ptr align 1 %v27, i64 1, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v35, i64 4
  store i32 2, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %v35, i64 8, i1 false)
  %t3 = mul nsw i32 1, 10000
  %t4 = mul nsw i32 1, 1000
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 0, 100
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 1, 10
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v36, align 4
  %t10 = load i32, ptr %v36, align 4
  %t11 = getelementptr inbounds i8, ptr %v34, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = call i32 @"lambda.0"(ptr %v34, i32 %t12)
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

