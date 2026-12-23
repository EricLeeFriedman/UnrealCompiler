target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v23 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v24 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v24 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  %v23 = alloca i32, align 4
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [8 x i8], align 8
  store i32 1, ptr %v23, align 4
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %v24, i32 2)
  %t1 = load i32, ptr %v23, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v25, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v24)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %m1, i64 4, i1 false)
  store ptr %v24, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v27, ptr align 8 %m2, i64 8, i1 false)
  %t3 = zext i1 true to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v25, i64 4, i1 false)
  %t8 = load i32, ptr %m3, align 4
  %t9 = call i32 @"??$f@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %t8)
  %t10 = add nsw i32 %t7, %t9
  %t11 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m4, ptr %v26)
  %t12 = call i32 @"??$f@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %m4)
  %t13 = add nsw i32 %t10, %t12
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %v27, i64 8, i1 false)
  %t14 = load i64, ptr %m5, align 8
  %t15 = call i32 @"??$f@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z"(i64 %t14)
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 true to i32
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = call i32 @"lambda.0"(ptr %v12)
  ret i32 %t0
}

$"??$f@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  ret i32 50
}

$"??$f@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.2"(ptr %v12)
  ret i32 %t0
}

$"??$f@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

