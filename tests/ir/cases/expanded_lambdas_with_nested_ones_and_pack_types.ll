target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = dso_local global i32 7, align 4

define dso_local void @"?mix@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3IA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$nested@HHH@@YAXHHH@Z"(i32 1, i32 2, i32 3)
  %t0 = call i32 @"??$folds@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  call void @"??$f@HH@?$S@HF@@SAXHH@Z"(i32 1, i32 2)
  %t1 = sext i32 2 to i64
  call void @"??$two@H_JHH@@YAXH_JHH@Z"(i32 1, i64 %t1, i32 3, i32 4)
  call void @"??$two@DHH@@YAXDHH@Z"(i8 1, i32 2, i32 3)
  %t2 = load i32, ptr @"?h@@3IA", align 4
  %t3 = urem i32 %t2, 1000000
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v56 = alloca ptr, align 8
  %v26 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.7"(ptr %v26)
  ret i32 %t2
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v55 = alloca ptr, align 8
  %v26 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.9"(ptr %v26)
  ret i32 %t2
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca ptr, align 8
  %v26 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.11"(ptr %v26)
  ret i32 %t2
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 4
  ret i32 %t2
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.13"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 4
  ret i32 %t2
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.15"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 4
  ret i32 %t2
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.17"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
}

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.19"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
}

define internal i32 @"lambda.20"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.21"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
}

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.23"(ptr %m0)
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$nested@HHH@@YAXHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [4 x i8], align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  store i32 %a2, ptr %v56, align 4
  store ptr %v56, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  store ptr %v55, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 8, i1 false)
  %t1 = load i64, ptr %m2, align 8
  store ptr %v54, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t2 = load i64, ptr %m4, align 8
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i64 %t2, i64 %t1, i64 %t0)
  %t3 = load i32, ptr %v56, align 4
  store i32 %t3, ptr %m7, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %m7, i64 4, i1 false)
  %t4 = load i32, ptr %m6, align 4
  %t5 = load i32, ptr %v55, align 4
  store i32 %t5, ptr %m9, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %m9, i64 4, i1 false)
  %t6 = load i32, ptr %m8, align 4
  %t7 = load i32, ptr %v54, align 4
  store i32 %t7, ptr %m11, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %m11, i64 4, i1 false)
  %t8 = load i32, ptr %m10, align 4
  call void @"??$g@V<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %t8, i32 %t6, i32 %t4)
  %t9 = load i32, ptr %v56, align 4
  store i32 %t9, ptr %m13, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m12, ptr align 4 %m13, i64 4, i1 false)
  %t10 = load i32, ptr %m12, align 4
  %t11 = load i32, ptr %v55, align 4
  store i32 %t11, ptr %m15, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m14, ptr align 4 %m15, i64 4, i1 false)
  %t12 = load i32, ptr %m14, align 4
  %t13 = load i32, ptr %v54, align 4
  store i32 %t13, ptr %m17, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m16, ptr align 4 %m17, i64 4, i1 false)
  %t14 = load i32, ptr %m16, align 4
  call void @"??$g@V<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %t14, i32 %t12, i32 %t10)
  %t15 = load i32, ptr %v56, align 4
  store i32 %t15, ptr %m19, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m18, ptr align 4 %m19, i64 4, i1 false)
  %t16 = load i32, ptr %m18, align 4
  %t17 = load i32, ptr %v55, align 4
  store i32 %t17, ptr %m21, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m20, ptr align 4 %m21, i64 4, i1 false)
  %t18 = load i32, ptr %m20, align 4
  %t19 = load i32, ptr %v54, align 4
  store i32 %t19, ptr %m23, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m22, ptr align 4 %m23, i64 4, i1 false)
  %t20 = load i32, ptr %m22, align 4
  call void @"??$g@V<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %t20, i32 %t18, i32 %t16)
  ret void
}

$"??$nested@HHH@@YAXHHH@Z" = comdat any

define internal i32 @"lambda.25"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  %v151 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v55, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v56, align 8
  store i32 %a0, ptr %v150, align 4
  store i32 %a1, ptr %v151, align 4
  %t0 = load i32, ptr %v150, align 4
  %t1 = load i32, ptr %v151, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v54, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.27"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  %v151 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v55, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v56, align 8
  store i32 %a0, ptr %v150, align 4
  store i32 %a1, ptr %v151, align 4
  %t0 = load i32, ptr %v150, align 4
  %t1 = load i32, ptr %v151, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v55, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.29"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  %v151 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v55, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v56, align 8
  store i32 %a0, ptr %v150, align 4
  store i32 %a1, ptr %v151, align 4
  %t0 = load i32, ptr %v150, align 4
  %t1 = load i32, ptr %v151, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v56, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$folds@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  store i32 %a2, ptr %v56, align 4
  %t0 = load i32, ptr %v54, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v55, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v56, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = call i32 @"lambda.25"(ptr %m0, i32 1, i32 2)
  %t6 = load i32, ptr %v54, align 4
  store i32 %t6, ptr %m1, align 4
  %t7 = getelementptr inbounds i8, ptr %m1, i64 4
  %t8 = load i32, ptr %v55, align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %m1, i64 8
  %t10 = load i32, ptr %v56, align 4
  store i32 %t10, ptr %t9, align 4
  %t11 = call i32 @"lambda.27"(ptr %m1, i32 1, i32 2)
  %t12 = load i32, ptr %v54, align 4
  store i32 %t12, ptr %m2, align 4
  %t13 = getelementptr inbounds i8, ptr %m2, i64 4
  %t14 = load i32, ptr %v55, align 4
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %m2, i64 8
  %t16 = load i32, ptr %v56, align 4
  store i32 %t16, ptr %t15, align 4
  %t17 = call i32 @"lambda.29"(ptr %m2, i32 1, i32 2)
  %t18 = add nsw i32 %t11, %t17
  %t19 = add nsw i32 %t5, %t18
  ret i32 %t19
}

$"??$folds@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@HH@?$S@HF@@SAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %v54, align 4
  store i32 %t1, ptr %m1, align 4
  call void @"??$given@V<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_1_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %m1, ptr %m0)
  call void @"??$given@V<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_2_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %m3, ptr %m2)
  call void @"??$given@V<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_3_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_3_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %m5, ptr %m4)
  %t2 = load i32, ptr %v55, align 4
  store i32 %t2, ptr %m6, align 4
  %t3 = load i32, ptr %v54, align 4
  store i32 %t3, ptr %m7, align 4
  call void @"??$given@V<lambda_4_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_4_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_4_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_4_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %m7, ptr %m6)
  ret void
}

$"??$f@HH@?$S@HF@@SAXHH@Z" = comdat any

define internal i32 @"lambda.38"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.39"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i64 @"lambda.40"(ptr %closure) {
L0:
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

define internal i32 @"lambda.41"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$two@H_JHH@@YAXH_JHH@Z"(i32 %a0, i64 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v54 = alloca i32, align 4
  %v55 = alloca i64, align 8
  %v150 = alloca i32, align 4
  %v151 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  store i64 %a1, ptr %v55, align 8
  store i32 %a2, ptr %v150, align 4
  store i32 %a3, ptr %v151, align 4
  %t0 = load i32, ptr %v151, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load i32, ptr %v150, align 4
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  store ptr %v55, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t4 = load i64, ptr %m4, align 8
  store ptr %v54, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m7, i64 8, i1 false)
  %t5 = load i64, ptr %m6, align 8
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@@Z"(i64 %t5, i64 %t4, i32 %t3, i32 %t1)
  ret void
}

$"??$two@H_JHH@@YAXH_JHH@Z" = comdat any

define internal i32 @"lambda.42"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.43"(ptr %closure) {
L0:
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i8 @"lambda.44"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i8, ptr %t0, align 1
  ret i8 %t1
}

define linkonce_odr dso_local void @"??$two@DHH@@YAXDHH@Z"(i8 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v54 = alloca i8, align 1
  %v150 = alloca i32, align 4
  %v151 = alloca i32, align 4
  store i8 %a0, ptr %v54, align 1
  store i32 %a1, ptr %v150, align 4
  store i32 %a2, ptr %v151, align 4
  %t0 = load i32, ptr %v151, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load i32, ptr %v150, align 4
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  store ptr %v54, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t4 = load i64, ptr %m4, align 8
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@DHH@@YAXDHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@DHH@@YAXDHH@Z@@Z"(i64 %t4, i32 %t3, i32 %t1)
  ret void
}

$"??$two@DHH@@YAXDHH@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i64 %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v54 = alloca [8 x i8], align 8
  %v55 = alloca [8 x i8], align 8
  %v56 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v54, align 8
  store i64 %a1, ptr %v55, align 8
  store i64 %a2, ptr %v56, align 8
  %t0 = call i32 @"lambda.4"(ptr %v54)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"lambda.2"(ptr %v55)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.0"(ptr %v56)
  call void @"?mix@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  store i32 %a2, ptr %v56, align 4
  %t0 = call i32 @"lambda.10"(ptr %v54)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"lambda.8"(ptr %v55)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.6"(ptr %v56)
  call void @"?mix@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$g@V<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  store i32 %a2, ptr %v56, align 4
  %t0 = call i32 @"lambda.16"(ptr %v54)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"lambda.14"(ptr %v55)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.12"(ptr %v56)
  call void @"?mix@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$g@V<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  store i32 %a2, ptr %v56, align 4
  %t0 = call i32 @"lambda.22"(ptr %v54)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"lambda.20"(ptr %v55)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.18"(ptr %v56)
  call void @"?mix@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$g@V<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z" = comdat any

define internal i32 @"lambda.45"(ptr %closure, i32 %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v41, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t4, 4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define internal i32 @"lambda.46"(ptr %closure, i16 %a0) {
L0:
  %v55 = alloca ptr, align 8
  %v41 = alloca i16, align 2
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  store i16 %a0, ptr %v41, align 2
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i16, ptr %v41, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 2
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

define linkonce_odr dso_local void @"??$given@V<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_1_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = call i32 @"lambda.45"(ptr %t0, i32 1)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v55, align 8
  %t3 = trunc i32 1 to i16
  %t4 = call i32 @"lambda.46"(ptr %t2, i16 %t3)
  call void @"?mix@@YAXH@Z"(i32 %t4)
  ret void
}

$"??$given@V<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_1_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z" = comdat any

define internal i32 @"lambda.47"(ptr %closure, ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i16 @"lambda.48"(ptr %closure, ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i16, ptr %t0, align 2
  ret i16 %t1
}

define linkonce_odr dso_local void @"??$given@V<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_2_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [2 x i8], align 2
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  %t0 = load ptr, ptr %v54, align 8
  store i32 1, ptr %m0, align 4
  %t1 = call i32 @"lambda.47"(ptr %t0, ptr %m0)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v55, align 8
  %t3 = trunc i32 1 to i16
  store i16 %t3, ptr %m1, align 2
  %t4 = call i16 @"lambda.48"(ptr %t2, ptr %m1)
  %t5 = sext i16 %t4 to i32
  call void @"?mix@@YAXH@Z"(i32 %t5)
  ret void
}

$"??$given@V<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_2_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z" = comdat any

define internal i32 @"lambda.49"(ptr %closure, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define internal i16 @"lambda.50"(ptr %closure, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = add nsw i32 %t2, 2
  %t4 = trunc i32 %t3 to i16
  ret i16 %t4
}

define linkonce_odr dso_local void @"??$given@V<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_3_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_3_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [2 x i8], align 2
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  %t0 = load ptr, ptr %v54, align 8
  store i32 1, ptr %m0, align 4
  %t1 = call i32 @"lambda.49"(ptr %t0, ptr %m0)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v55, align 8
  %t3 = trunc i32 1 to i16
  store i16 %t3, ptr %m1, align 2
  %t4 = call i16 @"lambda.50"(ptr %t2, ptr %m1)
  %t5 = sext i16 %t4 to i32
  call void @"?mix@@YAXH@Z"(i32 %t5)
  ret void
}

$"??$given@V<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_3_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_3_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z" = comdat any

define internal i32 @"lambda.51"(ptr %closure, i32 %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  store i32 %t0, ptr %v45, align 4
  %t1 = load i32, ptr %v45, align 4
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 4
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

define internal i32 @"lambda.52"(ptr %closure, i32 %a0) {
L0:
  %v55 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i16, align 2
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = trunc i32 %t0 to i16
  store i16 %t1, ptr %v45, align 2
  %t2 = load i16, ptr %v45, align 2
  %t3 = load ptr, ptr %v55, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i16 %t2 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t7, 2
  %t9 = trunc i64 %t8 to i32
  ret i32 %t9
}

define linkonce_odr dso_local void @"??$given@V<lambda_4_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_4_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_4_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_4_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = call i32 @"lambda.51"(ptr %t0, i32 1)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v55, align 8
  %t3 = call i32 @"lambda.52"(ptr %t2, i32 1)
  call void @"?mix@@YAXH@Z"(i32 %t3)
  ret void
}

$"??$given@V<lambda_4_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_4_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_4_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_4_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@@Z"(i64 %a0, i64 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v54 = alloca [8 x i8], align 8
  %v55 = alloca [8 x i8], align 8
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v54, align 8
  store i64 %a1, ptr %v55, align 8
  store i32 %a2, ptr %v56, align 4
  store i32 %a3, ptr %v57, align 4
  %t0 = call i32 @"lambda.41"(ptr %v54)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  %t1 = call i64 @"lambda.40"(ptr %v55)
  %t2 = trunc i64 %t1 to i32
  call void @"?mix@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"lambda.39"(ptr %v56)
  call void @"?mix@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"lambda.38"(ptr %v57)
  call void @"?mix@@YAXH@Z"(i32 %t4)
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_JHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_JHH@@YAXH0HH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@DHH@@YAXDHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@DHH@@YAXDHH@Z@@Z"(i64 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v54 = alloca [8 x i8], align 8
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v54, align 8
  store i32 %a1, ptr %v55, align 4
  store i32 %a2, ptr %v56, align 4
  %t0 = call i8 @"lambda.44"(ptr %v54)
  %t1 = sext i8 %t0 to i32
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.43"(ptr %v55)
  call void @"?mix@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"lambda.42"(ptr %v56)
  call void @"?mix@@YAXH@Z"(i32 %t3)
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@DHH@@YAXDHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@DHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@DHH@@YAXDHH@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

