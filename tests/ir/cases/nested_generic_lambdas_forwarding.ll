target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %t0 = trunc i64 0 to i32
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %m0, ptr %m1)
  ret i32 %t0
}

define internal i32 @"lambda.7"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = trunc i64 2 to i32
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v22 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v30, align 8
  store ptr %a2, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??$fwd@$$QEAH@@YA$$QEAHAEAH@Z"(ptr %t0)
  %t2 = load ptr, ptr %v31, align 8
  %t3 = call ptr @"??$fwd@$$QEAH@@YA$$QEAHAEAH@Z"(ptr %t2)
  %t4 = call i32 @"lambda.7"(ptr %m0, ptr %t1, ptr %t3)
  ret i32 %t4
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
  %t0 = call i32 @"lambda.5"(ptr %m0, ptr %m1, ptr %m2, ptr %m3)
  ret i32 %t0
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %t0 = trunc i64 0 to i32
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.11"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.9"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?b@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?c@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??$fwd@$$QEAH@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$fwd@$$QEAH@@YA$$QEAHAEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

