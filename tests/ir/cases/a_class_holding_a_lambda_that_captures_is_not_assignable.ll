target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v18 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v18 = alloca i32, align 4
  %v19 = alloca [4 x i8], align 4
  %v20 = alloca [1 x i8], align 1
  %v23 = alloca i32, align 4
  %v24 = alloca [8 x i8], align 4
  %v25 = alloca [8 x i8], align 4
  store i32 3, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v19, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v20, ptr align 1 %m1, i64 1, i1 false)
  store i32 0, ptr %v23, align 4
  %t1 = zext i1 false to i32
  %t2 = shl i32 %t1, 0
  %t3 = load i32, ptr %v23, align 4
  %t4 = or i32 %t3, %t2
  store i32 %t4, ptr %v23, align 4
  %t5 = zext i1 true to i32
  %t6 = shl i32 %t5, 1
  %t7 = load i32, ptr %v23, align 4
  %t8 = or i32 %t7, %t6
  store i32 %t8, ptr %v23, align 4
  %t9 = zext i1 false to i32
  %t10 = shl i32 %t9, 2
  %t11 = load i32, ptr %v23, align 4
  %t12 = or i32 %t11, %t10
  store i32 %t12, ptr %v23, align 4
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 3
  %t15 = load i32, ptr %v23, align 4
  %t16 = or i32 %t15, %t14
  store i32 %t16, ptr %v23, align 4
  %t17 = zext i1 true to i32
  %t18 = shl i32 %t17, 4
  %t19 = load i32, ptr %v23, align 4
  %t20 = or i32 %t19, %t18
  store i32 %t20, ptr %v23, align 4
  %t21 = zext i1 true to i32
  %t22 = shl i32 %t21, 5
  %t23 = load i32, ptr %v23, align 4
  %t24 = or i32 %t23, %t22
  store i32 %t24, ptr %v23, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v24, ptr align 1 %v19, i64 4, i1 false)
  %t25 = getelementptr inbounds i8, ptr %v24, i64 4
  store i32 4, ptr %t25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v25, ptr align 4 %v24, i64 8, i1 false)
  %t26 = load i32, ptr %v23, align 4
  %t27 = mul nsw i32 %t26, 100
  %t28 = call i32 @"lambda.0"(ptr %v25)
  %t29 = add nsw i32 %t27, %t28
  %t30 = getelementptr inbounds i8, ptr %v25, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

