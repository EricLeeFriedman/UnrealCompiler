target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v39, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV<lambda_1>@?1??run@@YAHXZ@H@Z"(ptr sret([8 x i8]) align 4 %ret, i8 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v12 = alloca [1 x i8], align 1
  %v13 = alloca i32, align 4
  store i8 %a0, ptr %v12, align 1
  store i32 %a1, ptr %v13, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v12, i64 1, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  %t1 = load i32, ptr %v13, align 4
  store i32 %t1, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV<lambda_1>@?1??run@@YAHXZ@H@Z" = comdat any

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV1?1??run@@YAHXZ@H@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV0?1??run@@YAHXZ@H@Z@H@Z"(ptr sret([12 x i8]) align 4 %ret, i64 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v12 = alloca [8 x i8], align 4
  %v13 = alloca i32, align 4
  store i64 %a0, ptr %v12, align 4
  store i32 %a1, ptr %v13, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v12, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %v13, align 4
  store i32 %t1, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV1?1??run@@YAHXZ@H@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV0?1??run@@YAHXZ@H@Z@H@Z" = comdat any

define internal void @"?exec2@@YA@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define linkonce_odr dso_local void @"?exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v26, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"?exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"?exec@?$impl@V<lambda_2_8d2e32824d274ce3>@?1??exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@$0A@@@SA@V<lambda_2_8d2e32824d274ce3>@?1??0?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@@Z"(ptr sret([8 x i8]) align 4 %ret, i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v26 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v26, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v26, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"?exec@?$impl@V<lambda_2_8d2e32824d274ce3>@?1??exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@$0A@@@SA@V<lambda_2_8d2e32824d274ce3>@?1??0?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v19 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v19, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v17, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal void @"lambda.8"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v17 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v20 = getelementptr inbounds i8, ptr %ret, i64 0
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v17, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v20, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

define internal void @"lambda.9"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v26 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %m0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v29, i64 8, i1 false)
  %t3 = load i64, ptr %m1, align 4
  call void @"?exec@?$impl@V<lambda_2_8d2e32824d274ce3>@?1??exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@$0A@@@SA@V<lambda_2_8d2e32824d274ce3>@?1??0?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@@Z"(ptr sret([8 x i8]) align 4 %m2, i64 %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m2, i64 8, i1 false)
  ret void
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v12, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v13, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i32, ptr %v47, align 4
  %t2 = load ptr, ptr %v13, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"lambda.0"(ptr %t0, i32 %t3, i32 %t1)
  ret i32 %t4
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v12, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v13, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load ptr, ptr %v13, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.11"(ptr %t0, i32 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.12"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %v26 = alloca ptr, align 8
  %v28 = alloca i8, align 1
  %v29 = alloca [12 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  store i8 %a0, ptr %v28, align 1
  %t0 = load ptr, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load i8, ptr %v28, align 1
  store i8 %t2, ptr %t1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %m0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v29, i64 12, i1 false)
  %t3 = call i32 @"?exec@?$impl@V<lambda_2_7fa3b3f2c5cfc10f>@?1??exec@?$impl@V<lambda_2_8d2e32824d274ce3>@?1??exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@$0A@@@SA@V<lambda_2_8d2e32824d274ce3>@?1??2?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@@Z@$00@@SA@V<lambda_2_7fa3b3f2c5cfc10f>@?1??0?$impl@V<lambda_2_8d2e32824d274ce3>@?1??exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@$0A@@@SA@V<lambda_2_8d2e32824d274ce3>@?1??0?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@@Z@@Z"(ptr %m1)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 4
  %v37 = alloca [1 x i8], align 1
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca [12 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca [1 x i8], align 1
  %v45 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v37, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"??$wrap@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV<lambda_1>@?1??run@@YAHXZ@H@Z"(ptr sret([8 x i8]) align 4 %m2, i8 %t0, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v40, ptr align 4 %m2, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v40, i64 8, i1 false)
  %t1 = load i64, ptr %m3, align 4
  call void @"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV1?1??run@@YAHXZ@H@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_PV0?1??run@@YAHXZ@H@Z@H@Z"(ptr sret([12 x i8]) align 4 %m4, i64 %t1, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 %m4, i64 12, i1 false)
  call void @"?exec2@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m5, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v42, ptr align 4 %m5, i64 4, i1 false)
  call void @"lambda.8"(ptr %v42, ptr sret([8 x i8]) align 4 %m6, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v43, ptr align 4 %m6, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m7, ptr align 1 %v37, i64 1, i1 false)
  %t2 = load i8, ptr %m7, align 1
  call void @"?exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %m8, i8 %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v44, ptr align 1 %m8, i64 1, i1 false)
  call void @"lambda.9"(ptr %v44, ptr sret([8 x i8]) align 4 %m9, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v45, ptr align 4 %m9, i64 8, i1 false)
  %t3 = call i32 @"lambda.10"(ptr %v41)
  %t4 = mul nsw i32 %t3, 10000
  %t5 = call i32 @"lambda.4"(ptr %v43)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = trunc i32 6 to i8
  %t9 = call i32 @"lambda.12"(ptr %v45, i8 %t8)
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define internal i32 @"lambda.15"(ptr %closure, i8 %a0) {
L0:
  %v26 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v47 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v28, align 8
  store i8 %a0, ptr %v47, align 1
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i8, ptr %v47, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = load ptr, ptr %v28, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"lambda.0"(ptr %t0, i32 %t4, i32 %t2)
  ret i32 %t5
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v26 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v28, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %v28, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = call i32 @"lambda.15"(ptr %t0, i8 %t2)
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?exec@?$impl@V<lambda_2_7fa3b3f2c5cfc10f>@?1??exec@?$impl@V<lambda_2_8d2e32824d274ce3>@?1??exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@$0A@@@SA@V<lambda_2_8d2e32824d274ce3>@?1??2?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@@Z@$00@@SA@V<lambda_2_7fa3b3f2c5cfc10f>@?1??0?$impl@V<lambda_2_8d2e32824d274ce3>@?1??exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@$0A@@@SA@V<lambda_2_8d2e32824d274ce3>@?1??0?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@@Z@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call i32 @"lambda.14"(ptr %t0)
  ret i32 %t1
}

$"?exec@?$impl@V<lambda_2_7fa3b3f2c5cfc10f>@?1??exec@?$impl@V<lambda_2_8d2e32824d274ce3>@?1??exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@$0A@@@SA@V<lambda_2_8d2e32824d274ce3>@?1??2?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@@Z@$00@@SA@V<lambda_2_7fa3b3f2c5cfc10f>@?1??0?$impl@V<lambda_2_8d2e32824d274ce3>@?1??exec@?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@$0A@@@SA@V<lambda_2_8d2e32824d274ce3>@?1??0?$impl@V<lambda_1>@?1??run@@YAHXZ@$0A@@@SA@V<lambda_1>@?1??run@@YAHXZ@@Z@@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

