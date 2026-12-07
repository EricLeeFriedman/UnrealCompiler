target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.3"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = trunc i64 2 to i32
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v34, align 8
  store ptr %a2, ptr %v35, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = call i32 @"lambda.3"(ptr %m0, ptr %t0, ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?b@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  store i32 1, ptr %m2, align 4
  store i32 2, ptr %m3, align 4
  %t0 = call i32 @"lambda.1"(ptr %m0, ptr %m1, ptr %m2, ptr %m3)
  ret i32 %t0
}

define internal i32 @"lambda.7"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = trunc i64 2 to i32
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = call i32 @"lambda.7"(ptr %m0, ptr %t0, ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?d@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  store i32 2, ptr %m2, align 4
  %t0 = call i32 @"lambda.5"(ptr %m0, ptr %m1, ptr %m2)
  ret i32 %t0
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  store i32 %a1, ptr %v27, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.9"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"lambda.10"(ptr %m0, i32 %t1, i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  store i32 2, ptr %m2, align 4
  %t0 = call i32 @"lambda.9"(ptr %m0, ptr %m1, ptr %m2)
  ret i32 %t0
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  store i32 %a1, ptr %v31, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = load i32, ptr %v31, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.12"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = call i32 @"lambda.14"(ptr %m0, i32 1, i32 2)
  ret i32 %t0
}

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  store i32 2, ptr %m2, align 4
  %t0 = call i32 @"lambda.12"(ptr %m0, ptr %m1, ptr %m2)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?b@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?d@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?g@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

