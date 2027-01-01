target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = add nsw i32 %t0, 8
  ret i32 %t1
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.10"(ptr %v29, i32 1)
  %t1 = call i32 @"??$uid_of@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@Z"(ptr %v29)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = add nsw i32 %t0, 8
  ret i32 %t1
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.12"(ptr %v29, i32 1)
  %t1 = call i32 @"??$uid_of@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@Z"(ptr %v29)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.8"(ptr %closure, i8 %a0) {
L0:
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  %t0 = call i32 @"lambda.9"(ptr %v27)
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"lambda.11"(ptr %v27)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.16"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

define internal i32 @"lambda.17"(ptr %closure, i64 %a0) {
L0:
  %v36 = alloca i64, align 8
  store i64 %a0, ptr %v36, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define internal i32 @"lambda.15"(ptr %closure, i8 %a0) {
L0:
  %v32 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v32, align 1
  %t0 = call i32 @"lambda.16"(ptr %v32, i32 1, i32 2)
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"lambda.17"(ptr %v32, i64 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.8"(ptr %m0, i8 %t0)
  store i32 %t1, ptr %v26, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t2 = load i8, ptr %m4, align 1
  %t3 = call i32 @"lambda.15"(ptr %m3, i8 %t2)
  store i32 %t3, ptr %v31, align 4
  %t4 = load i32, ptr %v26, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = load i32, ptr %v31, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.23"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = add nsw i32 %t0, 8
  ret i32 %t1
}

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.23"(ptr %v29, i32 1)
  %t1 = call i32 @"??$uid_of@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@Z"(ptr %v29)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.25"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = add nsw i32 %t0, 8
  ret i32 %t1
}

define internal i32 @"lambda.24"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.25"(ptr %v29, i32 1)
  %t1 = call i32 @"??$uid_of@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@Z"(ptr %v29)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.21"(ptr %closure, i8 %a0) {
L0:
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  %t0 = call i32 @"lambda.22"(ptr %v27)
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"lambda.24"(ptr %v27)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.29"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

define internal i32 @"lambda.30"(ptr %closure, i64 %a0) {
L0:
  %v36 = alloca i64, align 8
  store i64 %a0, ptr %v36, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define internal i32 @"lambda.28"(ptr %closure, i8 %a0) {
L0:
  %v32 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v32, align 1
  %t0 = call i32 @"lambda.29"(ptr %v32, i32 1, i32 2)
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"lambda.30"(ptr %v32, i64 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.18"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.21"(ptr %m0, i8 %t0)
  store i32 %t1, ptr %v26, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t2 = load i8, ptr %m4, align 1
  %t3 = call i32 @"lambda.28"(ptr %m3, i8 %t2)
  store i32 %t3, ptr %v31, align 4
  %t4 = load i32, ptr %v26, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = load i32, ptr %v31, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.4"(ptr %closure, i8 %a0) {
L0:
  %v22 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v22, align 1
  %t0 = call i32 @"lambda.5"(ptr %v22, i32 1)
  %t1 = mul nsw i32 %t0, 7
  %t2 = sext i8 97 to i32
  %t3 = call i32 @"lambda.18"(ptr %v22, i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure, i64 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v20 = alloca i64, align 8
  %v21 = alloca i32, align 4
  store i64 %a0, ptr %v20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.4"(ptr %m0, i8 %t0)
  store i32 %t1, ptr %v21, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = mul nsw i32 %t2, 3
  ret i32 %t3
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.1"(ptr %m0, i64 2)
  store i32 %t0, ptr @"?b@@3HA", align 4
  ret void
}

@"?b@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?b@@3HA", align 4
  %t1 = srem i32 %t0, 251
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$uid_of@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = call i32 @"??$uid@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHXZ"()
  ret i32 %t0
}

$"??$uid_of@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$uid_of@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = call i32 @"??$uid@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHXZ"()
  ret i32 %t0
}

$"??$uid_of@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$uid_of@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = call i32 @"??$uid@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHXZ"()
  ret i32 %t0
}

$"??$uid_of@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$uid_of@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = call i32 @"??$uid@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHXZ"()
  ret i32 %t0
}

$"??$uid_of@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHAEBV<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$uid@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?mine@?1???$uid@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?mine@?1???$uid@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?mine@?1???$uid@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$uid@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$uid@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?mine@?1???$uid@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?mine@?1???$uid@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?mine@?1???$uid@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$uid@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$uid@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?mine@?1???$uid@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?mine@?1???$uid@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?mine@?1???$uid@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$uid@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$uid@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?mine@?1???$uid@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?mine@?1???$uid@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?mine@?1???$uid@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$uid@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?mine@?1???$uid@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHXZ@4HA" = comdat any

@"?mine@?1???$uid@V<lambda_6_d46ecc233eb74457>@b@?A0x74C3D617@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?mine@?1???$uid@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHXZ@4HA" = comdat any

@"?mine@?1???$uid@V<lambda_6_bf792f67046d34a9>@b@?A0x74C3D617@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?mine@?1???$uid@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHXZ@4HA" = comdat any

@"?mine@?1???$uid@V<lambda_6_a777fb256530219d>@b@?A0x74C3D617@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?mine@?1???$uid@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHXZ@4HA" = comdat any

@"?mine@?1???$uid@V<lambda_6_8e537590df4dd99b>@b@?A0x74C3D617@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

