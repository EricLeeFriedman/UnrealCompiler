target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?use@@YAHUBox@@@Z"(i32 %a0) {
L0:
  %v21 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v24 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %v24 = alloca i32, align 4
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store i32 6, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v25, ptr align 4 %m0, i64 4, i1 false)
  br i1 true, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v25, i64 4, i1 false)
  %t1 = load i32, ptr %m2, align 4
  %t2 = call ptr @"??$?0V<lambda_1>@?0??run@@YAHXZ@@Box@@QEAA@V<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m1, i32 %t1)
  br label %L3
L2:
  call void @llvm.memset.p0.i64(ptr align 1 %m3, i8 0, i64 1, i1 false)
  %t3 = load i8, ptr %m3, align 1
  %t4 = call ptr @"??$?0UOne@@@Box@@QEAA@UOne@@@Z"(ptr %m1, i8 %t3)
  br label %L3
L3:
  %t5 = load i32, ptr %m1, align 4
  %t6 = call i32 @"?use@@YAHUBox@@@Z"(i32 %t5)
  store i32 %t6, ptr %v26, align 4
  br i1 false, label %L4, label %L5
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v25, i64 4, i1 false)
  %t7 = load i32, ptr %m5, align 4
  %t8 = call ptr @"??$?0V<lambda_1>@?0??run@@YAHXZ@@Box@@QEAA@V<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m4, i32 %t7)
  br label %L6
L5:
  call void @llvm.memset.p0.i64(ptr align 1 %m6, i8 0, i64 1, i1 false)
  %t9 = load i8, ptr %m6, align 1
  %t10 = call ptr @"??$?0UOne@@@Box@@QEAA@UOne@@@Z"(ptr %m4, i8 %t9)
  br label %L6
L6:
  %t11 = load i32, ptr %m4, align 4
  %t12 = call i32 @"?use@@YAHUBox@@@Z"(i32 %t11)
  store i32 %t12, ptr %v27, align 4
  %t13 = load i32, ptr %v26, align 4
  %t14 = load i32, ptr %v27, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0??run@@YAHXZ@@Box@@QEAA@V<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"lambda.0"(ptr %v18)
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0V<lambda_1>@?0??run@@YAHXZ@@Box@@QEAA@V<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UOne@@@Box@@QEAA@UOne@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v18, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"??ROne@@QEBAHXZ"(ptr %v18)
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0UOne@@@Box@@QEAA@UOne@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??ROne@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??ROne@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

