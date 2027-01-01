target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [8 x i8], align 8
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  store i32 0, ptr %v31, align 4
  store i32 0, ptr %v32, align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 %m0, i64 4, i1 false)
  %t0 = load i32, ptr %v31, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v35, ptr align 4 %m1, i64 4, i1 false)
  store ptr %v31, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v36, ptr align 8 %m2, i64 8, i1 false)
  %t1 = load i32, ptr %v32, align 4
  store i32 %t1, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v37, ptr align 4 %m3, i64 4, i1 false)
  store i32 0, ptr %v38, align 4
  %t2 = load i32, ptr %v38, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 false to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v38, align 4
  %t6 = load i32, ptr %v38, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v38, align 4
  %t10 = load i32, ptr %v38, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = zext i1 false to i32
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v38, align 4
  %t14 = load i32, ptr %v38, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = zext i1 true to i32
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v38, align 4
  %t18 = load i32, ptr %v38, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = zext i1 true to i32
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v38, align 4
  %t22 = load i32, ptr %v38, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = zext i1 false to i32
  %t25 = add nsw i32 %t23, %t24
  store i32 %t25, ptr %v38, align 4
  %t26 = load i32, ptr %v38, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = zext i1 false to i32
  %t29 = add nsw i32 %t27, %t28
  store i32 %t29, ptr %v38, align 4
  %t30 = load i32, ptr %v38, align 4
  ret i32 %t30
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

