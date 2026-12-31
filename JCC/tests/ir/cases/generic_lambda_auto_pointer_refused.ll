target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v36, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  %v37 = alloca [8 x i8], align 8
  %v39 = alloca [1 x i8], align 1
  store i32 3, ptr %v36, align 4
  store ptr %v36, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v39, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"??$asks@V<lambda_1>@?1??run@@YAHXZ@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$asks@V<lambda_2>@?1??run@@YAHXZ@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.2"(ptr %v37, ptr %v36)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$asks@V<lambda_1>@?1??run@@YAHXZ@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$asks@V<lambda_1>@?1??run@@YAHXZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asks@V<lambda_2>@?1??run@@YAHXZ@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$asks@V<lambda_2>@?1??run@@YAHXZ@@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

