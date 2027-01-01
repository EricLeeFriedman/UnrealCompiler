target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 1, ptr %v30, align 4
  %t0 = call i32 @"?With@P@@QEAAHXZ"(ptr %v30)
  ret i32 %t0
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v25, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t1 to i32
  %t5 = sext i8 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t0, align 4
  ret void
}

define linkonce_odr dso_local i32 @"?With@P@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [24 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v24 = alloca i8, align 1
  %v25 = alloca i8, align 1
  %v26 = alloca [8 x i8], align 1
  %v27 = alloca [24 x i8], align 1
  %v28 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v24, align 1
  %t1 = trunc i32 2 to i8
  store i8 %t1, ptr %v25, align 1
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 8
  %t4 = call ptr @"??0?$Storage@V<lambda_1>@?1??With@P@@QEAAHXZ@@@QEAA@V<lambda_1>@?1??With@P@@QEAAHXZ@@Z"(ptr %v26, i64 %t3)
  %t5 = load i8, ptr %v24, align 1
  store i8 %t5, ptr %m3, align 1
  %t6 = getelementptr inbounds i8, ptr %m3, i64 16
  %t7 = load i8, ptr %v25, align 1
  store i8 %t7, ptr %t6, align 1
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %t8, ptr %t9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 24, i1 false)
  %t10 = call ptr @"??0?$Storage@V<lambda_2>@?1??With@P@@QEAAHXZ@@@QEAA@V<lambda_2>@?1??With@P@@QEAAHXZ@@Z"(ptr %v27, ptr %m2)
  %t11 = load ptr, ptr %this.addr, align 8
  store ptr %t11, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v28, ptr align 8 %m4, i64 8, i1 false)
  %t12 = call i32 @"?held@?$Storage@V<lambda_1>@?1??With@P@@QEAAHXZ@@@QEBAHXZ"(ptr %v26)
  %t13 = mul nsw i32 %t12, 10000
  %t14 = call i32 @"?held@?$Storage@V<lambda_2>@?1??With@P@@QEAAHXZ@@@QEBAHXZ"(ptr %v27)
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t13, %t15
  %t17 = trunc i64 8 to i32
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

$"?With@P@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Storage@V<lambda_1>@?1??With@P@@QEAAHXZ@@@QEAA@V<lambda_1>@?1??With@P@@QEAAHXZ@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Storage@V<lambda_1>@?1??With@P@@QEAAHXZ@@@QEAA@V<lambda_1>@?1??With@P@@QEAAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Storage@V<lambda_2>@?1??With@P@@QEAAHXZ@@@QEAA@V<lambda_2>@?1??With@P@@QEAAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Storage@V<lambda_2>@?1??With@P@@QEAAHXZ@@@QEAA@V<lambda_2>@?1??With@P@@QEAAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?held@?$Storage@V<lambda_1>@?1??With@P@@QEAAHXZ@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?held@?$Storage@V<lambda_1>@?1??With@P@@QEAAHXZ@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?held@?$Storage@V<lambda_2>@?1??With@P@@QEAAHXZ@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 24 to i32
  ret i32 %t0
}

$"?held@?$Storage@V<lambda_2>@?1??With@P@@QEAAHXZ@@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

