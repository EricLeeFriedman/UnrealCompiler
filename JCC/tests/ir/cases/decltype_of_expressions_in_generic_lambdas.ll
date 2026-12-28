target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = call i32 @"??$GetNumWords@AEBUId@@@@YAII@Z"(i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = call i32 @"??$GetNumWords@AEBUBig@@@@YAII@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?go@@YAIPEBUId@@PEBUBig@@@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v27 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call i32 @"lambda.1"(ptr %v27, ptr %t0, i32 3)
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call i32 @"lambda.2"(ptr %v27, ptr %t2, i32 5)
  %t4 = mul i32 %t3, 100
  %t5 = add i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.4"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = call i32 @"??$GetNumWords@AEBUBig@@@@YAII@Z"(i32 %t0)
  %t2 = call i32 @"??$GetNumWords@I@@YAII@Z"(i32 1)
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?go2@@YAIPEBUBig@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca ptr, align 8
  %v32 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call i32 @"lambda.4"(ptr %v32, ptr %t0, i32 2)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [1 x [8 x i8]], align 4
  %v38 = alloca [1 x [12 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 12, i1 false)
  %t0 = call i32 @"?go@@YAIPEBUId@@PEBUBig@@@Z"(ptr %v37, ptr %v38)
  %t1 = call i32 @"?go2@@YAIPEBUBig@@@Z"(ptr %v38)
  %t2 = mul i32 %t1, 10000
  %t3 = add i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$GetNumWords@AEBUId@@@@YAII@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 8, %t0
  %t2 = load i32, ptr %v12, align 4
  %t3 = zext i32 %t2 to i64
  %t4 = mul i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$GetNumWords@AEBUId@@@@YAII@Z" = comdat any

define linkonce_odr dso_local i32 @"??$GetNumWords@AEBUBig@@@@YAII@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 12, %t0
  %t2 = load i32, ptr %v12, align 4
  %t3 = zext i32 %t2 to i64
  %t4 = mul i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$GetNumWords@AEBUBig@@@@YAII@Z" = comdat any

define linkonce_odr dso_local i32 @"??$GetNumWords@I@@YAII@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 4, %t0
  %t2 = load i32, ptr %v12, align 4
  %t3 = zext i32 %t2 to i64
  %t4 = mul i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$GetNumWords@I@@YAII@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

