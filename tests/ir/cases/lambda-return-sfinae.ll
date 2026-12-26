target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?two@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = load i32, ptr %v43, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?none@@YAHPEAXH@Z"(ptr %a0, i32 %a1) {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %a0, ptr %v45, align 8
  store i32 %a1, ptr %v46, align 4
  ret i32 7
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v69 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = load ptr, ptr %v69, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?two@@YAHHH@Z"(i32 %t2, i32 %t0)
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca i32, align 4
  %v70 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v70, ptr align 4 %m0, i64 4, i1 false)
  %t1 = zext i1 false to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"lambda.5"(ptr %v70, i32 2)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v73 = alloca i32, align 4
  %v74 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v74, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v74, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"?go@?$W@V<lambda_4_8d2e32824d274ce3>@?1??run@@YAHXZ@$0A@@@SAHV<lambda_4_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v77, align 4
  %t0 = load i32, ptr %v77, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v78, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v78, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"?go@?$X@V<lambda_6_8d2e32824d274ce3>@?1??run@@YAHXZ@@@SAHV<lambda_6_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v67 = alloca i32, align 4
  %v68 = alloca [1 x i8], align 1
  %v72 = alloca [1 x i8], align 1
  %v76 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$asked@PEBD@@YAHPEBD@Z"(ptr @.str.0)
  %t1 = mul nsw i32 %t0, 2
  %t2 = call i32 @"??$asked@H@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v67, align 4
  %t4 = load i32, ptr %v67, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = call i32 @"??$packed@H@@YAHH@Z"(i32 1)
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v67, align 4
  %t8 = load i32, ptr %v67, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = call i32 @"??$detected@H@@YAHH@Z"(i32 1)
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v67, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v68, ptr align 1 %m0, i64 1, i1 false)
  %t12 = load i32, ptr %v67, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = call i32 @"lambda.3"(ptr %v68, i32 1)
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v67, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v72, ptr align 1 %m1, i64 1, i1 false)
  %t16 = load i32, ptr %v67, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = call i32 @"lambda.6"(ptr %v72, i32 3)
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v67, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v76, ptr align 1 %m2, i64 1, i1 false)
  %t20 = load i32, ptr %v67, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = call i32 @"lambda.8"(ptr %v76, i32 4)
  %t23 = add nsw i32 %t21, %t22
  ret i32 %t23
}

define linkonce_odr dso_local i32 @"??$asked@PEBD@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v49 = alloca ptr, align 8
  %v52 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$asked@PEBD@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v49 = alloca i32, align 4
  %v52 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v49, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$asked@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$packed@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  %v58 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v55, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v58, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$packed@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v61 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = load ptr, ptr %v61, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?two@@YAHHH@Z"(i32 %t2, i32 %t0)
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$detected@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v61 = alloca i32, align 4
  %v64 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v64, ptr align 4 %m0, i64 4, i1 false)
  %t1 = zext i1 false to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"lambda.14"(ptr %v64, i32 3)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$detected@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v73 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v73, align 8
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = load ptr, ptr %v73, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?two@@YAHHH@Z"(i32 %t2, i32 %t0)
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?go@?$W@V<lambda_4_8d2e32824d274ce3>@?1??run@@YAHXZ@$0A@@@SAHV<lambda_4_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.15"(ptr %v34, i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?go@?$W@V<lambda_4_8d2e32824d274ce3>@?1??run@@YAHXZ@$0A@@@SAHV<lambda_4_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %v77 = alloca ptr, align 8
  %v79 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  store i32 %a0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = load ptr, ptr %v77, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?two@@YAHHH@Z"(i32 %t2, i32 %t0)
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?go@?$X@V<lambda_6_8d2e32824d274ce3>@?1??run@@YAHXZ@@@SAHV<lambda_6_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = call i32 @"lambda.16"(ptr %v40, i32 5)
  ret i32 %t0
}

$"?go@?$X@V<lambda_6_8d2e32824d274ce3>@?1??run@@YAHXZ@@@SAHV<lambda_6_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"s\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

