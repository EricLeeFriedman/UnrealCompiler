target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %v12 = alloca [1 x i8], align 1
  %v14 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  %v22 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v26 = alloca [1 x i8], align 1
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v12, ptr align 1 %m0, i64 1, i1 false)
  store ptr @"lambda.3.invoke", ptr %v14, align 8
  store ptr @"lambda.4.invoke", ptr %v16, align 8
  store ptr @"lambda.5.invoke", ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v20, ptr align 1 %m1, i64 1, i1 false)
  store ptr @"lambda.6.invoke", ptr %v22, align 8
  store ptr @"lambda.7.invoke", ptr %v24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m2, i64 1, i1 false)
  store ptr @"lambda.2", ptr %v30, align 8
  store i32 42, ptr %v31, align 4
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %v31, align 4
  %t2 = call i32 %t0(i32 %t1)
  %t3 = load ptr, ptr %v16, align 8
  %t4 = call i32 %t3(ptr %v31)
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v18, align 8
  %t7 = call i32 %t6(ptr %v31)
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr %v22, align 8
  %t10 = call i32 %t9(ptr %v31)
  %t11 = add nsw i32 %t8, %t10
  %t12 = load ptr, ptr %v24, align 8
  store i32 7, ptr %m3, align 4
  %t13 = call i32 %t12(ptr %m3)
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v30, align 8
  %t16 = call i32 %t15(ptr %v26, i32 2)
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define internal i32 @"lambda.3.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.4.invoke"(ptr %a0) {
L0:
  %r = call i32 @"lambda.4"(ptr null, ptr %a0)
  ret i32 %r
}

define internal i32 @"lambda.5.invoke"(ptr %a0) {
L0:
  %r = call i32 @"lambda.5"(ptr null, ptr %a0)
  ret i32 %r
}

define internal i32 @"lambda.6.invoke"(ptr %a0) {
L0:
  %r = call i32 @"lambda.6"(ptr null, ptr %a0)
  ret i32 %r
}

define internal i32 @"lambda.7.invoke"(ptr %a0) {
L0:
  %r = call i32 @"lambda.7"(ptr null, ptr %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

