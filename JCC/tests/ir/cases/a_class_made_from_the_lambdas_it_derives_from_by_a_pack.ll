target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v23, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = load ptr, ptr %v23, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, double %a0) {
L0:
  %v26 = alloca double, align 8
  store double %a0, ptr %v26, align 8
  %t0 = load double, ptr %v26, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v23 = alloca i32, align 4
  %v24 = alloca [4 x i8], align 4
  store i32 5, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t2 = load i8, ptr %m2, align 1
  %t3 = call ptr @"??0?$overloader@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@Z"(ptr %v24, i32 %t1, i8 %t2)
  %t4 = call i32 @"lambda.0"(ptr %v24, i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = getelementptr inbounds i8, ptr %v24, i64 4
  %t7 = call i32 @"lambda.1"(ptr %t6, double 0x4008000000000000)
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0?$overloader@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  store i8 %a1, ptr %v29, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v28, i64 4, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$overloader@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

