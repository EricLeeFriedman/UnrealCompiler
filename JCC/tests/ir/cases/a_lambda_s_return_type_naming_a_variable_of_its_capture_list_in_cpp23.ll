target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v15 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v17 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal ptr @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v13, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v12 = alloca i32, align 4
  %v13 = alloca i32, align 4
  %v14 = alloca [4 x i8], align 4
  %v16 = alloca [4 x i8], align 4
  %v18 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  store i32 2, ptr %v12, align 4
  store i32 5, ptr %v13, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v14, ptr align 4 %m0, i64 4, i1 false)
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v16, ptr align 4 %m1, i64 4, i1 false)
  %t4 = load i32, ptr %v13, align 4
  store i32 %t4, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v18, ptr align 4 %m2, i64 4, i1 false)
  store i32 4, ptr %v20, align 4
  %t5 = call i32 @"lambda.0"(ptr %v14)
  %t6 = mul nsw i32 %t5, 100
  %t7 = call i32 @"lambda.1"(ptr %v16)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = call ptr @"lambda.2"(ptr %v18, ptr %v20)
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

