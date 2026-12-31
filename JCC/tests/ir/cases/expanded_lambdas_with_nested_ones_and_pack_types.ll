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

define dso_local void @"?first@@YAXHF@Z"(i32 %a0, i16 %a1) {
L0:
  %v75 = alloca i32, align 4
  %v76 = alloca i16, align 2
  store i32 %a0, ptr %v75, align 4
  store i16 %a1, ptr %v76, align 2
  ret void
}

define dso_local void @"?second@@YAX_JD@Z"(i64 %a0, i8 %a1) {
L0:
  %v78 = alloca i64, align 8
  %v79 = alloca i8, align 1
  store i64 %a0, ptr %v78, align 8
  store i8 %a1, ptr %v79, align 1
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$nested@HHH@@YAXHHH@Z"(i32 1, i32 2, i32 3)
  %t0 = call i32 @"??$folds@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  call void @"??$f@HH@?$S@HF@@SAXHH@Z"(i32 1, i32 2)
  %t1 = sext i32 2 to i64
  call void @"??$two@H_J$$ZHH@@YAXH_JHH@Z"(i32 1, i64 %t1, i32 3, i32 4)
  call void @"??$two@D$$ZHH@@YAXDHH@Z"(i8 1, i32 2, i32 3)
  call void @"??$often@HF$$Z_JD@@YAXP6AXHF@ZP6AX_JD@Z@Z"(ptr @"?first@@YAXHF@Z", ptr @"?second@@YAX_JD@Z")
  %t2 = load i32, ptr @"?h@@3IA", align 4
  %t3 = urem i32 %t2, 1000000
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v84 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v84 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v85 = alloca ptr, align 8
  %v26 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.7"(ptr %v26)
  ret i32 %t2
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v84 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v84 = alloca ptr, align 8
  %v26 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.9"(ptr %v26)
  ret i32 %t2
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v83 = alloca ptr, align 8
  %v26 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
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
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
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
  %v84 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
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
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.17"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
}

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.19"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %v84 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
}

define internal i32 @"lambda.20"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v84 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.21"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
}

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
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
  %v83 = alloca i32, align 4
  %v84 = alloca i32, align 4
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v83, align 4
  store i32 %a1, ptr %v84, align 4
  store i32 %a2, ptr %v85, align 4
  store ptr %v85, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  store ptr %v84, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 8, i1 false)
  %t1 = load i64, ptr %m2, align 8
  store ptr %v83, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t2 = load i64, ptr %m4, align 8
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i64 %t2, i64 %t1, i64 %t0)
  %t3 = load i32, ptr %v85, align 4
  store i32 %t3, ptr %m7, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %m7, i64 4, i1 false)
  %t4 = load i32, ptr %m6, align 4
  %t5 = load i32, ptr %v84, align 4
  store i32 %t5, ptr %m9, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %m9, i64 4, i1 false)
  %t6 = load i32, ptr %m8, align 4
  %t7 = load i32, ptr %v83, align 4
  store i32 %t7, ptr %m11, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %m11, i64 4, i1 false)
  %t8 = load i32, ptr %m10, align 4
  call void @"??$g@V<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %t8, i32 %t6, i32 %t4)
  %t9 = load i32, ptr %v85, align 4
  store i32 %t9, ptr %m13, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m12, ptr align 4 %m13, i64 4, i1 false)
  %t10 = load i32, ptr %m12, align 4
  %t11 = load i32, ptr %v84, align 4
  store i32 %t11, ptr %m15, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m14, ptr align 4 %m15, i64 4, i1 false)
  %t12 = load i32, ptr %m14, align 4
  %t13 = load i32, ptr %v83, align 4
  store i32 %t13, ptr %m17, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m16, ptr align 4 %m17, i64 4, i1 false)
  %t14 = load i32, ptr %m16, align 4
  call void @"??$g@V<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %t14, i32 %t12, i32 %t10)
  %t15 = load i32, ptr %v85, align 4
  store i32 %t15, ptr %m19, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m18, ptr align 4 %m19, i64 4, i1 false)
  %t16 = load i32, ptr %m18, align 4
  %t17 = load i32, ptr %v84, align 4
  store i32 %t17, ptr %m21, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m20, ptr align 4 %m21, i64 4, i1 false)
  %t18 = load i32, ptr %m20, align 4
  %t19 = load i32, ptr %v83, align 4
  store i32 %t19, ptr %m23, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m22, ptr align 4 %m23, i64 4, i1 false)
  %t20 = load i32, ptr %m22, align 4
  call void @"??$g@V<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %t20, i32 %t18, i32 %t16)
  ret void
}

$"??$nested@HHH@@YAXHHH@Z" = comdat any

define internal i32 @"lambda.25"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v339 = alloca i32, align 4
  %v340 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v84, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v85, align 8
  store i32 %a0, ptr %v339, align 4
  store i32 %a1, ptr %v340, align 4
  %t0 = load i32, ptr %v339, align 4
  %t1 = load i32, ptr %v340, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v83, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.27"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v339 = alloca i32, align 4
  %v340 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v84, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v85, align 8
  store i32 %a0, ptr %v339, align 4
  store i32 %a1, ptr %v340, align 4
  %t0 = load i32, ptr %v339, align 4
  %t1 = load i32, ptr %v340, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v84, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.29"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v339 = alloca i32, align 4
  %v340 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v84, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v85, align 8
  store i32 %a0, ptr %v339, align 4
  store i32 %a1, ptr %v340, align 4
  %t0 = load i32, ptr %v339, align 4
  %t1 = load i32, ptr %v340, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v85, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$folds@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %v83 = alloca i32, align 4
  %v84 = alloca i32, align 4
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v83, align 4
  store i32 %a1, ptr %v84, align 4
  store i32 %a2, ptr %v85, align 4
  %t0 = load i32, ptr %v83, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v84, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v85, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = call i32 @"lambda.25"(ptr %m0, i32 1, i32 2)
  %t6 = load i32, ptr %v83, align 4
  store i32 %t6, ptr %m1, align 4
  %t7 = getelementptr inbounds i8, ptr %m1, i64 4
  %t8 = load i32, ptr %v84, align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %m1, i64 8
  %t10 = load i32, ptr %v85, align 4
  store i32 %t10, ptr %t9, align 4
  %t11 = call i32 @"lambda.27"(ptr %m1, i32 1, i32 2)
  %t12 = load i32, ptr %v83, align 4
  store i32 %t12, ptr %m2, align 4
  %t13 = getelementptr inbounds i8, ptr %m2, i64 4
  %t14 = load i32, ptr %v84, align 4
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %m2, i64 8
  %t16 = load i32, ptr %v85, align 4
  store i32 %t16, ptr %t15, align 4
  %t17 = call i32 @"lambda.29"(ptr %m2, i32 1, i32 2)
  %t18 = add nsw i32 %t11, %t17
  %t19 = add nsw i32 %t5, %t18
  ret i32 %t19
}

$"??$folds@HHH@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.30"(ptr %closure, i16 %a0) {
L0:
  %v84 = alloca ptr, align 8
  %v41 = alloca i16, align 2
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v84, align 8
  store i16 %a0, ptr %v41, align 2
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i16, ptr %v41, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 2
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

define internal i32 @"lambda.31"(ptr %closure, i32 %a0) {
L0:
  %v83 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v41, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t4, 4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define internal i16 @"lambda.32"(ptr %closure, ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i16, ptr %t0, align 2
  ret i16 %t1
}

define internal i32 @"lambda.33"(ptr %closure, ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i16 @"lambda.34"(ptr %closure, ptr %a0) {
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

define internal i32 @"lambda.35"(ptr %closure, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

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
  %v83 = alloca i32, align 4
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v83, align 4
  store i32 %a1, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %v83, align 4
  store i32 %t1, ptr %m1, align 4
  call void @"??$given@V<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_1_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %m1, ptr %m0)
  call void @"??$given@V<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_2_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %m3, ptr %m2)
  call void @"??$given@V<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_3_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_3_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %m5, ptr %m4)
  %t2 = load i32, ptr %v84, align 4
  store i32 %t2, ptr %m6, align 4
  %t3 = load i32, ptr %v83, align 4
  store i32 %t3, ptr %m7, align 4
  call void @"??$given@V<lambda_4_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_4_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_4_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_4_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %m7, ptr %m6)
  ret void
}

$"??$f@HH@?$S@HF@@SAXHH@Z" = comdat any

define internal i32 @"lambda.38"(ptr %closure) {
L0:
  %v86 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.39"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i64 @"lambda.40"(ptr %closure) {
L0:
  %v84 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

define internal i32 @"lambda.41"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$two@H_J$$ZHH@@YAXH_JHH@Z"(i32 %a0, i64 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v83 = alloca i32, align 4
  %v84 = alloca i64, align 8
  %v339 = alloca i32, align 4
  %v340 = alloca i32, align 4
  store i32 %a0, ptr %v83, align 4
  store i64 %a1, ptr %v84, align 8
  store i32 %a2, ptr %v339, align 4
  store i32 %a3, ptr %v340, align 4
  %t0 = load i32, ptr %v340, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load i32, ptr %v339, align 4
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  store ptr %v84, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t4 = load i64, ptr %m4, align 8
  store ptr %v83, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m7, i64 8, i1 false)
  %t5 = load i64, ptr %m6, align 8
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@@Z"(i64 %t5, i64 %t4, i32 %t3, i32 %t1)
  ret void
}

$"??$two@H_J$$ZHH@@YAXH_JHH@Z" = comdat any

define internal i32 @"lambda.42"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.43"(ptr %closure) {
L0:
  %v84 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i8 @"lambda.44"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i8, ptr %t0, align 1
  ret i8 %t1
}

define linkonce_odr dso_local void @"??$two@D$$ZHH@@YAXDHH@Z"(i8 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v83 = alloca i8, align 1
  %v339 = alloca i32, align 4
  %v340 = alloca i32, align 4
  store i8 %a0, ptr %v83, align 1
  store i32 %a1, ptr %v339, align 4
  store i32 %a2, ptr %v340, align 4
  %t0 = load i32, ptr %v340, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load i32, ptr %v339, align 4
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  store ptr %v83, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t4 = load i64, ptr %m4, align 8
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@D$$ZHH@@YAXDHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@D$$ZHH@@YAXDHH@Z@@Z"(i64 %t4, i32 %t3, i32 %t1)
  ret void
}

$"??$two@D$$ZHH@@YAXDHH@Z" = comdat any

define linkonce_odr dso_local void @"??$often@HF$$Z_JD@@YAXP6AXHF@ZP6AX_JD@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v60 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  store ptr %a1, ptr %v62, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  call void @"??$add@V<lambda_1_bbb95d6e3d6e919f>@?1???$often@HF$$Z_JD@@YAXP6AXHF@ZP6AX_JD@Z@Z@V<lambda_1_eb791ed090057d3>@?1???$often@HF$$Z_JD@@YAX02@Z@@@YAXHV<lambda_1_bbb95d6e3d6e919f>@?1???$often@HF$$Z_JD@@YAXP6AXHF@ZP6AX_JD@Z@Z@V<lambda_1_eb791ed090057d3>@?1???$often@HF$$Z_JD@@YAX02@Z@@Z"(i32 3, i8 %t1, i8 %t0)
  ret void
}

$"??$often@HF$$Z_JD@@YAXP6AXHF@ZP6AX_JD@Z@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i64 %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v83 = alloca [8 x i8], align 8
  %v84 = alloca [8 x i8], align 8
  %v85 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v83, align 8
  store i64 %a1, ptr %v84, align 8
  store i64 %a2, ptr %v85, align 8
  %t0 = call i32 @"lambda.4"(ptr %v83)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"lambda.2"(ptr %v84)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.0"(ptr %v85)
  call void @"?mix@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_1_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v83 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v83, align 4
  store i32 %a1, ptr %v84, align 4
  store i32 %a2, ptr %v85, align 4
  %t0 = call i32 @"lambda.10"(ptr %v83)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"lambda.8"(ptr %v84)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.6"(ptr %v85)
  call void @"?mix@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$g@V<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_2_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_2_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v83 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v83, align 4
  store i32 %a1, ptr %v84, align 4
  store i32 %a2, ptr %v85, align 4
  %t0 = call i32 @"lambda.16"(ptr %v83)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"lambda.14"(ptr %v84)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.12"(ptr %v85)
  call void @"?mix@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$g@V<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_3_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_3_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v83 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v83, align 4
  store i32 %a1, ptr %v84, align 4
  store i32 %a2, ptr %v85, align 4
  %t0 = call i32 @"lambda.22"(ptr %v83)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"lambda.20"(ptr %v84)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.18"(ptr %v85)
  call void @"?mix@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$g@V<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@@YAXV<lambda_4_bbb95d6e3d6e919f>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_eb791ed090057d3>@?1???$nested@HHH@@YAXHHH@Z@V<lambda_4_a661cef192e182f1>@?1???$nested@HHH@@YAXHHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$given@V<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_1_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v84, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"lambda.31"(ptr %t0, i32 1)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v84, align 8
  %t3 = trunc i32 1 to i16
  %t4 = call i32 @"lambda.30"(ptr %t2, i16 %t3)
  call void @"?mix@@YAXH@Z"(i32 %t4)
  ret void
}

$"??$given@V<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_1_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_1_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$given@V<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_2_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [2 x i8], align 2
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v84, align 8
  %t0 = load ptr, ptr %v83, align 8
  store i32 1, ptr %m0, align 4
  %t1 = call i32 @"lambda.33"(ptr %t0, ptr %m0)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v84, align 8
  %t3 = trunc i32 1 to i16
  store i16 %t3, ptr %m1, align 2
  %t4 = call i16 @"lambda.32"(ptr %t2, ptr %m1)
  %t5 = sext i16 %t4 to i32
  call void @"?mix@@YAXH@Z"(i32 %t5)
  ret void
}

$"??$given@V<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_2_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_2_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$given@V<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_3_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_3_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [2 x i8], align 2
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v84, align 8
  %t0 = load ptr, ptr %v83, align 8
  store i32 1, ptr %m0, align 4
  %t1 = call i32 @"lambda.35"(ptr %t0, ptr %m0)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v84, align 8
  %t3 = trunc i32 1 to i16
  store i16 %t3, ptr %m1, align 2
  %t4 = call i16 @"lambda.34"(ptr %t2, ptr %m1)
  %t5 = sext i16 %t4 to i32
  call void @"?mix@@YAXH@Z"(i32 %t5)
  ret void
}

$"??$given@V<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_3_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_3_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_3_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z" = comdat any

define internal i32 @"lambda.47"(ptr %closure, i32 %a0) {
L0:
  %v83 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  store i32 %t0, ptr %v45, align 4
  %t1 = load i32, ptr %v45, align 4
  %t2 = load ptr, ptr %v83, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 4
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

define internal i32 @"lambda.48"(ptr %closure, i32 %a0) {
L0:
  %v84 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i16, align 2
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v84, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = trunc i32 %t0 to i16
  store i16 %t1, ptr %v45, align 2
  %t2 = load i16, ptr %v45, align 2
  %t3 = load ptr, ptr %v84, align 8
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
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v84, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"lambda.47"(ptr %t0, i32 1)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v84, align 8
  %t3 = call i32 @"lambda.48"(ptr %t2, i32 1)
  call void @"?mix@@YAXH@Z"(i32 %t3)
  ret void
}

$"??$given@V<lambda_4_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@V<lambda_4_eb791ed090057d3>@?1???$f@HH@2@SAXHH@Z@@@YAX$$QEAV<lambda_4_bbb95d6e3d6e919f>@?1???$f@HH@?$S@HF@@SAXHH@Z@$$QEAV<lambda_4_eb791ed090057d3>@?1???$f@HH@1@SAXHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@@Z"(i64 %a0, i64 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v83 = alloca [8 x i8], align 8
  %v84 = alloca [8 x i8], align 8
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v83, align 8
  store i64 %a1, ptr %v84, align 8
  store i32 %a2, ptr %v85, align 4
  store i32 %a3, ptr %v86, align 4
  %t0 = call i32 @"lambda.41"(ptr %v83)
  call void @"?mix@@YAXH@Z"(i32 %t0)
  %t1 = call i64 @"lambda.40"(ptr %v84)
  %t2 = trunc i64 %t1 to i32
  call void @"?mix@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"lambda.39"(ptr %v85)
  call void @"?mix@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"lambda.38"(ptr %v86)
  call void @"?mix@@YAXH@Z"(i32 %t4)
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH_JHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@H_J$$ZHH@@YAXH0HH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@D$$ZHH@@YAXDHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@D$$ZHH@@YAXDHH@Z@@Z"(i64 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v83 = alloca [8 x i8], align 8
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v83, align 8
  store i32 %a1, ptr %v84, align 4
  store i32 %a2, ptr %v85, align 4
  %t0 = call i8 @"lambda.44"(ptr %v83)
  %t1 = sext i8 %t0 to i32
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"lambda.43"(ptr %v84)
  call void @"?mix@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"lambda.42"(ptr %v85)
  call void @"?mix@@YAXH@Z"(i32 %t3)
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@D$$ZHH@@YAXDHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_bbb95d6e3d6e919f>@?1???$two@D$$ZHH@@YAXDHH@Z@V<lambda_2_eb791ed090057d3>@?1???$two@D$$ZHH@@YAXDHH@Z@@Z" = comdat any

define internal i32 @"lambda.49"(ptr %closure, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %v73 = alloca i32, align 4
  %v74 = alloca i64, align 8
  store i32 %a0, ptr %v65, align 4
  store i32 1, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  store i32 %t0, ptr %v67, align 4
  %t1 = load i32, ptr %v67, align 4
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v68, align 4
  %t4 = load i32, ptr %v68, align 4
  store i32 %t4, ptr %v69, align 4
  %t5 = load i32, ptr %v69, align 4
  store i32 %t5, ptr %v70, align 4
  %t6 = load i32, ptr %v70, align 4
  store i32 %t6, ptr %v71, align 4
  %t7 = load i32, ptr %v71, align 4
  store i32 %t7, ptr %v72, align 4
  %t8 = load i32, ptr %v72, align 4
  store i32 %t8, ptr %v73, align 4
  %t9 = sext i32 2 to i64
  store i64 %t9, ptr %v74, align 8
  %t10 = load i32, ptr %v73, align 4
  %t11 = load i64, ptr %v74, align 8
  %t12 = sext i32 %t10 to i64
  %t13 = add nsw i64 %t12, %t11
  %t14 = trunc i64 %t13 to i32
  %t15 = load i32, ptr %v65, align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define internal i32 @"lambda.50"(ptr %closure, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  %v66 = alloca i16, align 2
  %v67 = alloca i16, align 2
  %v68 = alloca i16, align 2
  %v69 = alloca i16, align 2
  %v70 = alloca i16, align 2
  %v71 = alloca i16, align 2
  %v72 = alloca i16, align 2
  %v73 = alloca i16, align 2
  %v74 = alloca i8, align 1
  store i32 %a0, ptr %v65, align 4
  %t0 = trunc i32 1 to i16
  store i16 %t0, ptr %v66, align 2
  %t1 = load i16, ptr %v66, align 2
  store i16 %t1, ptr %v67, align 2
  %t2 = load i16, ptr %v67, align 2
  %t3 = trunc i64 2 to i16
  %t4 = sext i16 %t2 to i32
  %t5 = sext i16 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = trunc i32 %t6 to i16
  store i16 %t7, ptr %v68, align 2
  %t8 = load i16, ptr %v68, align 2
  store i16 %t8, ptr %v69, align 2
  %t9 = load i16, ptr %v69, align 2
  store i16 %t9, ptr %v70, align 2
  %t10 = load i16, ptr %v70, align 2
  store i16 %t10, ptr %v71, align 2
  %t11 = load i16, ptr %v71, align 2
  store i16 %t11, ptr %v72, align 2
  %t12 = load i16, ptr %v72, align 2
  store i16 %t12, ptr %v73, align 2
  %t13 = trunc i32 2 to i8
  store i8 %t13, ptr %v74, align 1
  %t14 = load i16, ptr %v73, align 2
  %t15 = load i8, ptr %v74, align 1
  %t16 = sext i16 %t14 to i32
  %t17 = sext i8 %t15 to i32
  %t18 = add nsw i32 %t16, %t17
  %t19 = load i32, ptr %v65, align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define linkonce_odr dso_local void @"??$add@V<lambda_1_bbb95d6e3d6e919f>@?1???$often@HF$$Z_JD@@YAXP6AXHF@ZP6AX_JD@Z@Z@V<lambda_1_eb791ed090057d3>@?1???$often@HF$$Z_JD@@YAX02@Z@@@YAXHV<lambda_1_bbb95d6e3d6e919f>@?1???$often@HF$$Z_JD@@YAXP6AXHF@ZP6AX_JD@Z@Z@V<lambda_1_eb791ed090057d3>@?1???$often@HF$$Z_JD@@YAX02@Z@@Z"(i32 %a0, i8 %a1, i8 %a2) comdat {
L0:
  %v53 = alloca i32, align 4
  %v83 = alloca [1 x i8], align 1
  %v84 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v53, align 4
  store i8 %a1, ptr %v83, align 1
  store i8 %a2, ptr %v84, align 1
  %t0 = load i32, ptr %v53, align 4
  %t1 = call i32 @"lambda.49"(ptr %v83, i32 %t0)
  call void @"?mix@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr %v53, align 4
  %t3 = call i32 @"lambda.50"(ptr %v84, i32 %t2)
  call void @"?mix@@YAXH@Z"(i32 %t3)
  ret void
}

$"??$add@V<lambda_1_bbb95d6e3d6e919f>@?1???$often@HF$$Z_JD@@YAXP6AXHF@ZP6AX_JD@Z@Z@V<lambda_1_eb791ed090057d3>@?1???$often@HF$$Z_JD@@YAX02@Z@@@YAXHV<lambda_1_bbb95d6e3d6e919f>@?1???$often@HF$$Z_JD@@YAXP6AXHF@ZP6AX_JD@Z@Z@V<lambda_1_eb791ed090057d3>@?1???$often@HF$$Z_JD@@YAX02@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

