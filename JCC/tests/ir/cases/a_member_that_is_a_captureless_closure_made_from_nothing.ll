target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = internal global i32 0, align 4

@"?deleter@@3V<lambda_1>@0@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?deleter@@3V<lambda_1>@0@B" = comdat any

@"?more@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

define internal void @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  ret void
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca [16 x i8], align 8
  %v55 = alloca [16 x i8], align 8
  %v56 = alloca [16 x i8], align 8
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [8 x i8], align 4
  store i32 1, ptr %v51, align 4
  store i32 20, ptr %v52, align 4
  store i32 300, ptr %v53, align 4
  %t0 = call ptr @"??0?$owner@H$$CBV<lambda_1>@deleter@@@@QEAA@PEAH@Z"(ptr %v54, ptr %v51)
  %t1 = call ptr @"??0?$pair_@PEAH$$CBV<lambda_1>@deleter@@@@QEAA@DPEAH@Z"(ptr %v55, i8 97, ptr %v53)
  %t2 = getelementptr inbounds i8, ptr %v55, i64 8
  %t3 = load ptr, ptr %t2, align 8
  call void @"lambda.0"(ptr %v55, ptr %t3)
  %t4 = call ptr @"??0?$pair_@PEAH$$CBV<lambda_1>@deleter@@@@QEAA@HPEAH@Z"(ptr %v56, i32 0, ptr %v52)
  %t5 = getelementptr inbounds i8, ptr %v56, i64 8
  %t6 = load ptr, ptr %t5, align 8
  call void @"lambda.0"(ptr %v56, ptr %t6)
  call void @"??1?$owner@H$$CBV<lambda_1>@deleter@@@@QEAA@XZ"(ptr %v54)
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 8, i1 false)
  store i8 0, ptr %v58, align 1
  %t7 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 3, ptr %t7, align 4
  %t8 = load i32, ptr @"?ended@@3HA", align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = call i32 @"lambda.1"(ptr %v57, i32 1)
  %t11 = add nsw i32 %t9, %t10
  %t12 = getelementptr inbounds i8, ptr %v58, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = call i32 @"lambda.1"(ptr %v58, i32 %t13)
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0?$owner@H$$CBV<lambda_1>@deleter@@@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = call ptr @"??$?0PEAH@?$pair_@PEAH$$CBV<lambda_1>@deleter@@@@QEAA@PEAH@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$owner@H$$CBV<lambda_1>@deleter@@@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$pair_@PEAH$$CBV<lambda_1>@deleter@@@@QEAA@DPEAH@Z"(ptr %this, i8 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i8, align 1
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v25, align 1
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i8 0, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v26, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$pair_@PEAH$$CBV<lambda_1>@deleter@@@@QEAA@DPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$pair_@PEAH$$CBV<lambda_1>@deleter@@@@QEAA@HPEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v23, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$pair_@PEAH$$CBV<lambda_1>@deleter@@@@QEAA@HPEAH@Z" = comdat any

define linkonce_odr dso_local void @"??1?$owner@H$$CBV<lambda_1>@deleter@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %t2, align 8
  call void @"lambda.0"(ptr %t0, ptr %t3)
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$owner@H$$CBV<lambda_1>@deleter@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAH@?$pair_@PEAH$$CBV<lambda_1>@deleter@@@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i8 0, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v19, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0PEAH@?$pair_@PEAH$$CBV<lambda_1>@deleter@@@@QEAA@PEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

