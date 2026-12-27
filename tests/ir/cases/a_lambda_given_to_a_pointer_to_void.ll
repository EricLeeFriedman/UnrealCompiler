target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?taken@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  ret i32 1
}

define dso_local i32 @"?taken@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  ret i32 2
}

define dso_local i32 @"?plain@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v27 = alloca [4 x i8], align 4
  %t0 = call i32 @"?taken@@YAHPEAX@Z"(ptr @"lambda.0.invoke")
  %t1 = icmp ne i32 %t0, 2
  %t2 = zext i1 %t1 to i32
  store i32 %t2, ptr %v25, align 4
  %t3 = call i32 @"?taken@@YAHPEAX@Z"(ptr @"?plain@@YAHH@Z")
  %t4 = icmp ne i32 %t3, 2
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = load i32, ptr %v25, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v25, align 4
  %t9 = call ptr @"??0Taker@@QEAA@PEAX@Z"(ptr %v27, ptr @"lambda.1.invoke")
  %t10 = load i32, ptr %v27, align 4
  %t11 = icmp ne i32 %t10, 4
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 4
  %t14 = load i32, ptr %v25, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v25, align 4
  %t16 = load i32, ptr %v25, align 4
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0Taker@@QEAA@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Taker@@QEAA@PEAX@Z" = comdat any

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

