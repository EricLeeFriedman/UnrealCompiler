target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v37, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = load ptr, ptr %v37, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v36, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = load ptr, ptr %v37, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v36, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t3, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [48 x i8], align 8
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [12 x i8], align 4
  %v36 = alloca [2 x i32], align 4
  %v37 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 8, i1 false)
  store i32 3, ptr %v36, align 4
  %t0 = getelementptr inbounds i8, ptr %v36, i64 4
  store i32 4, ptr %t0, align 4
  store i32 5, ptr %v37, align 4
  store ptr %v37, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"??$make@V<lambda_1>@?1??run@@YAHXZ@@@YA?AU?$Range@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@PEAHV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr sret([32 x i8]) align 8 %m0, ptr %v36, i64 %t1)
  %t2 = call i32 @"??$sum@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHU?$Range@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@@Z"(ptr %m0)
  %t3 = load i32, ptr %v37, align 4
  store i32 %t3, ptr %m5, align 4
  %t4 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t4, ptr align 1 %v36, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %m5, i64 12, i1 false)
  call void @"??$make@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$Range@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@PEAHV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr sret([48 x i8]) align 8 %m3, ptr %v36, ptr %m4)
  %t5 = call i32 @"??$sum@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHU?$Range@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@@Z"(ptr %m3)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local void @"??$make@V<lambda_1>@?1??run@@YAHXZ@@@YA?AU?$Range@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@PEAHV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr sret([32 x i8]) align 8 %ret, ptr %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v27, align 8
  store i64 %a1, ptr %v28, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v27, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t4, ptr align 1 %v28, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  %t5 = load ptr, ptr %v27, align 8
  store ptr %t5, ptr %m1, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t6, ptr align 1 %v28, i64 8, i1 false)
  %t7 = call ptr @"??0?$Range@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@QEAA@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@0@Z"(ptr %ret, ptr %m1, ptr %m0)
  ret void
}

$"??$make@V<lambda_1>@?1??run@@YAHXZ@@@YA?AU?$Range@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@PEAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHU?$Range@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"lambda.0"(ptr %t1, i32 %t4)
  %t6 = load ptr, ptr %v32, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 16
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %v32, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 16
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = call i32 @"lambda.0"(ptr %t8, i32 %t12)
  %t14 = add nsw i32 %t5, %t13
  ret i32 %t14
}

$"??$sum@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHU?$Range@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$make@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$Range@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@PEAHV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr sret([48 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t0 = load ptr, ptr %v27, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v28, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t4, ptr align 1 %t5, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  %t6 = load ptr, ptr %v27, align 8
  store ptr %t6, ptr %m1, align 8
  %t7 = getelementptr inbounds i8, ptr %m1, i64 8
  %t8 = load ptr, ptr %v28, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t7, ptr align 1 %t8, i64 12, i1 false)
  %t9 = call ptr @"??0?$Range@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@QEAA@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@0@Z"(ptr %ret, ptr %m1, ptr %m0)
  ret void
}

$"??$make@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$Range@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@PEAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHU?$Range@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"lambda.1"(ptr %t1, i32 %t4)
  %t6 = load ptr, ptr %v32, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 24
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %v32, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 24
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = call i32 @"lambda.1"(ptr %t8, i32 %t12)
  %t14 = add nsw i32 %t5, %t13
  ret i32 %t14
}

$"??$sum@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHU?$Range@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Range@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@QEAA@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 16, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = load ptr, ptr %v24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %t4, i64 16, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Range@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@@@QEAA@U?$Filter@V<lambda_1>@?1??run@@YAHXZ@@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Range@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@QEAA@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 24, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 24
  %t4 = load ptr, ptr %v24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %t4, i64 24, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Range@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@@@QEAA@U?$Filter@V<lambda_2>@?1??run@@YAHXZ@@@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

