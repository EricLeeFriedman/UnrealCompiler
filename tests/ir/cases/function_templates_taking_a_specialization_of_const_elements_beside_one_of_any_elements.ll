target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i64 %a0) {
L0:
  %v39 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 8, i1 false)
  store i32 3, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 4, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v38, ptr align 1 %m0, i64 1, i1 false)
  %t1 = call i64 @"??$Make@HUFAlloc@@@H@@SA?AU?$TRange@$$CBH@@AEBU?$TArr@HUFAlloc@@@@@Z"(ptr %v37)
  store i64 %t1, ptr %m1, align 8
  %t2 = load i64, ptr %m1, align 8
  %t3 = call i32 @"lambda.0"(ptr %v38, i64 %t2)
  ret i32 %t3
}

define linkonce_odr dso_local i64 @"??$Make@HUFAlloc@@@H@@SA?AU?$TRange@$$CBH@@AEBU?$TArr@HUFAlloc@@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v31, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %m0, align 8
  %t4 = load i64, ptr %m0, align 8
  ret i64 %t4
}

$"??$Make@HUFAlloc@@@H@@SA?AU?$TRange@$$CBH@@AEBU?$TArr@HUFAlloc@@@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

