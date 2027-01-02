target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @.const.0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v23, align 4
  %t5 = mul nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v20 = alloca [3 x i32], align 4
  %v22 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 12, i1 false)
  store i32 3, ptr %v20, align 4
  %t0 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v20, i64 8
  store i32 5, ptr %t1, align 4
  store ptr @"lambda.0.invoke", ptr %v22, align 8
  %t2 = load ptr, ptr %v22, align 8
  %t3 = call i32 %t2(i32 2)
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = getelementptr inbounds i8, ptr @.const.3, i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v28, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca [8 x i8], align 4
  %v27 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v25, ptr align 4 @.const.2, i64 8, i1 false)
  store ptr @"lambda.1.invoke", ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 %t0(i32 2)
  ret i32 %t1
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v30 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v30, ptr align 4 @.const.5, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v30, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 4
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_5@@YAHXZ@@@YAHV<lambda_1>@?1??c_5@@YAHXZ@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v33 = alloca [2 x [8 x i8]], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 @.const.6, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$size@V<lambda_1>@?1??c_11@@YAHXZ@@@YAHV<lambda_1>@?1??c_11@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @.const.0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v36 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 12, i1 false)
  store i32 3, ptr %v36, align 4
  %t0 = getelementptr inbounds i8, ptr %v36, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v36, i64 8
  store i32 5, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"??$size@V<lambda_1>@?1??c_13@@YAHXZ@@@YAHV<lambda_1>@?1??c_13@@YAHXZ@@Z"(i8 %t2)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca i32, align 4
  store i32 0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v39, align 4
  %t4 = load i32, ptr %v39, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v39, align 4
  %t8 = load i32, ptr %v39, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_5@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v39, align 4
  %t12 = load i32, ptr %v39, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_11@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v39, align 4
  %t16 = load i32, ptr %v39, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_13@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v39, align 4
  %t20 = load i32, ptr %v39, align 4
  %t21 = and i32 %t20, 2147483647
  ret i32 %t21
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v31, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_5@@YAHXZ@@@YAHV<lambda_1>@?1??c_5@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v16 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v16, align 4
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.6"(ptr %v16, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_5@@YAHXZ@@@YAHV<lambda_1>@?1??c_5@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @.const.7, i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v34, align 4
  %t6 = mul nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_11@@YAHXZ@@@YAHV<lambda_1>@?1??c_11@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v16 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v16, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.7"(ptr %v16, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_11@@YAHXZ@@@YAHV<lambda_1>@?1??c_11@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@V<lambda_1>@?1??c_13@@YAHXZ@@@YAHV<lambda_1>@?1??c_13@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v16 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v16, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.4"(ptr %v16, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$size@V<lambda_1>@?1??c_13@@YAHXZ@@@YAHV<lambda_1>@?1??c_13@@YAHXZ@@Z" = comdat any

@.const.0 = private unnamed_addr constant [12 x i8] c"\03\00\00\00\02\00\00\00\05\00\00\00", align 4

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

@.const.2 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\02\00\00\00", align 4

@.const.3 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\02\00\00\00", align 4

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

@.const.5 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\02\00\00\00", align 4

@.const.6 = private unnamed_addr constant [16 x i8] c"\03\00\00\00\02\00\00\00\04\00\00\00\05\00\00\00", align 4

@.const.7 = private unnamed_addr constant [16 x i8] c"\03\00\00\00\02\00\00\00\04\00\00\00\05\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

