target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?l@@3V<lambda_1>@0@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?l@@3V<lambda_1>@0@B" = comdat any

@"?sl@@3V<lambda_1>@0@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?sl@@3V<lambda_1>@0@B" = comdat any

@"?g@@3V<lambda_1>@0@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?g@@3V<lambda_1>@0@B" = comdat any

define dso_local i32 @"?m@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?s@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?o@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?a@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?b@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?c@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v91 = alloca i32, align 4
  store i32 %a0, ptr %v91, align 4
  %t0 = load i32, ptr %v91, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v95, align 4
  %t0 = load i32, ptr %v95, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v94 = alloca [1 x i8], align 1
  %v96 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v94, ptr align 1 %m0, i64 1, i1 false)
  store ptr @"?twice@@YAHH@Z", ptr %v96, align 8
  %t0 = call i32 @"?m@@YAHXZ"()
  %t1 = call i32 @"?s@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?o@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?a@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?b@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?c@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = load ptr, ptr %v96, align 8
  %t26 = call i32 @"lambda.0"(ptr %v94, i32 1)
  %t27 = call i32 %t25(i32 %t26)
  %t28 = mul nsw i32 1000, %t27
  %t29 = add nsw i32 %t24, %t28
  ret i32 %t29
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

