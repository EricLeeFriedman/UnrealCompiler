target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

@"?h@@3IA" = dso_local global i32 7, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  call void @"??$by_reference@HNH@@YAXHNH@Z"(i32 1, double 0x4000000000000000, i32 3)
  %t0 = trunc i32 3 to i16
  %t1 = trunc i32 1 to i8
  call void @"??$by_copy@DHF@@YAXDHF@Z"(i8 %t1, i32 2, i16 %t0)
  call void @"??$by_default@HH@@YAXHH@Z"(i32 4, i32 5)
  %t2 = call ptr @"??0C@@QEAA@H@Z"(ptr %m0, i32 3)
  %t3 = call ptr @"??0C@@QEAA@H@Z"(ptr %m1, i32 2)
  %t4 = call ptr @"??0C@@QEAA@H@Z"(ptr %m2, i32 1)
  call void @"??$objects@UC@@U1@U1@@@YAXUC@@00@Z"(ptr %m2, ptr %m1, ptr %m0)
  call void @"??$with_others@HN@@YAXHN@Z"(i32 1, double 0x4000000000000000)
  call void @"??$two@HH@?$S@HH@@SAXHHHH@Z"(i32 1, i32 2, i32 3, i32 4)
  %t5 = load i32, ptr @"?h@@3IA", align 4
  %t6 = load i32, ptr @"?copies@@3HA", align 4
  %t7 = add i32 %t5, %t6
  %t8 = urem i32 %t7, 1000000
  ret i32 %t8
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$by_reference@HNH@@YAXHNH@Z"(i32 %a0, double %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v56 = alloca i32, align 4
  %v57 = alloca double, align 8
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store double %a1, ptr %v57, align 8
  store i32 %a2, ptr %v58, align 4
  store ptr %v58, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  store ptr %v57, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 8, i1 false)
  %t1 = load i64, ptr %m2, align 8
  store ptr %v56, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t2 = load i64, ptr %m4, align 8
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_a661cef192e182f1>@?1???$by_reference@HNH@@YAXHNH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_a661cef192e182f1>@?1???$by_reference@HNH@@YAXHNH@Z@@Z"(i64 %t2, i64 %t1, i64 %t0)
  ret void
}

$"??$by_reference@HNH@@YAXHNH@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$by_copy@DHF@@YAXDHF@Z"(i8 %a0, i32 %a1, i16 %a2) comdat {
L0:
  %m0 = alloca [2 x i8], align 2
  %m1 = alloca [2 x i8], align 2
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v56 = alloca i8, align 1
  %v57 = alloca i32, align 4
  %v58 = alloca i16, align 2
  store i8 %a0, ptr %v56, align 1
  store i32 %a1, ptr %v57, align 4
  store i16 %a2, ptr %v58, align 2
  %t0 = load i16, ptr %v58, align 2
  store i16 %t0, ptr %m1, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %m0, ptr align 2 %m1, i64 2, i1 false)
  %t1 = load i16, ptr %m0, align 2
  %t2 = load i32, ptr %v57, align 4
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  %t4 = load i8, ptr %v56, align 1
  store i8 %t4, ptr %m5, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t5 = load i8, ptr %m4, align 1
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_eb791ed090057d3>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_a661cef192e182f1>@?1???$by_copy@DHF@@YAXDHF@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_eb791ed090057d3>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_a661cef192e182f1>@?1???$by_copy@DHF@@YAXDHF@Z@@Z"(i8 %t5, i32 %t3, i16 %t1)
  ret void
}

$"??$by_copy@DHF@@YAXDHF@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$by_default@HH@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load i32, ptr %v56, align 4
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@Z"(i32 %t3, i32 %t1)
  store ptr %v57, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t4 = load i64, ptr %m4, align 8
  store ptr %v56, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m7, i64 8, i1 false)
  %t5 = load i64, ptr %m6, align 8
  call void @"??$g@V<lambda_2_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@@YAXV<lambda_2_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@Z"(i64 %t5, i64 %t4)
  ret void
}

$"??$by_default@HH@@YAXHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$objects@UC@@U1@U1@@@YAXUC@@00@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = load ptr, ptr %v57, align 8
  %t3 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t2)
  %t4 = load ptr, ptr %v56, align 8
  %t5 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m2, ptr %t4)
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$objects@UC@@U1@U1@@@YAXUC@@00@Z@V<lambda_1_eb791ed090057d3>@?1???$objects@UC@@U1@U1@@@YAX000@Z@V<lambda_1_a661cef192e182f1>@?1???$objects@UC@@U1@U1@@@YAX000@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$objects@UC@@U1@U1@@@YAXUC@@00@Z@V<lambda_1_eb791ed090057d3>@?1???$objects@UC@@U1@U1@@@YAX000@Z@V<lambda_1_a661cef192e182f1>@?1???$objects@UC@@U1@U1@@@YAX000@Z@@Z"(ptr %m2, ptr %m1, ptr %m0)
  ret void
}

$"??$objects@UC@@U1@U1@@@YAXUC@@00@Z" = comdat any

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v57, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v56, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$with_others@HN@@YAXHN@Z"(i32 %a0, double %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v56 = alloca i32, align 4
  %v57 = alloca double, align 8
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store double %a1, ptr %v57, align 8
  store i32 1000, ptr %v44, align 4
  %t0 = load double, ptr %v57, align 8
  store double %t0, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v44, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t2 = load i32, ptr %v56, align 4
  store i32 %t2, ptr %m3, align 4
  %t3 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %v44, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 16, i1 false)
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$with_others@HN@@YAXHN@Z@V<lambda_1_eb791ed090057d3>@?1???$with_others@HN@@YAXHN@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$with_others@HN@@YAXHN@Z@V<lambda_1_eb791ed090057d3>@?1???$with_others@HN@@YAXHN@Z@@Z"(ptr %m2, ptr %m0)
  ret void
}

$"??$with_others@HN@@YAXHN@Z" = comdat any

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v59, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v59, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v58, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$two@HH@?$S@HH@@SAXHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v152 = alloca i32, align 4
  %v153 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  store i32 %a2, ptr %v152, align 4
  store i32 %a3, ptr %v153, align 4
  %t0 = load i32, ptr %v57, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = load i32, ptr %v153, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 4
  %t4 = load i32, ptr %v56, align 4
  store i32 %t4, ptr %m3, align 4
  %t5 = getelementptr inbounds i8, ptr %m3, i64 4
  %t6 = load i32, ptr %v152, align 4
  store i32 %t6, ptr %t5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 8, i1 false)
  %t7 = load i64, ptr %m2, align 4
  call void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@HH@?$S@HH@@SAXHHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@HH@2@SAXHHHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@HH@?$S@HH@@SAXHHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@HH@1@SAXHHHH@Z@@Z"(i64 %t7, i64 %t3)
  ret void
}

$"??$two@HH@?$S@HH@@SAXHHHH@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_a661cef192e182f1>@?1???$by_reference@HNH@@YAXHNH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_a661cef192e182f1>@?1???$by_reference@HNH@@YAXHNH@Z@@Z"(i64 %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca [8 x i8], align 8
  %v58 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v56, align 8
  store i64 %a1, ptr %v57, align 8
  store i64 %a2, ptr %v58, align 8
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"lambda.2"(ptr %v56)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add i32 %t1, %t3
  %t5 = trunc i64 8 to i32
  %t6 = add i32 %t4, %t5
  store i32 %t6, ptr @"?h@@3IA", align 4
  %t7 = load i32, ptr @"?h@@3IA", align 4
  %t8 = mul i32 %t7, 31
  %t9 = call i32 @"lambda.1"(ptr %v57)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add i32 %t8, %t10
  %t12 = trunc i64 8 to i32
  %t13 = add i32 %t11, %t12
  store i32 %t13, ptr @"?h@@3IA", align 4
  %t14 = load i32, ptr @"?h@@3IA", align 4
  %t15 = mul i32 %t14, 31
  %t16 = call i32 @"lambda.0"(ptr %v58)
  %t17 = mul nsw i32 %t16, 10
  %t18 = add i32 %t15, %t17
  %t19 = trunc i64 8 to i32
  %t20 = add i32 %t18, %t19
  store i32 %t20, ptr @"?h@@3IA", align 4
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_a661cef192e182f1>@?1???$by_reference@HNH@@YAXHNH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_reference@HNH@@YAXHNH@Z@V<lambda_1_a661cef192e182f1>@?1???$by_reference@HNH@@YAXHNH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_eb791ed090057d3>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_a661cef192e182f1>@?1???$by_copy@DHF@@YAXDHF@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_eb791ed090057d3>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_a661cef192e182f1>@?1???$by_copy@DHF@@YAXDHF@Z@@Z"(i8 %a0, i32 %a1, i16 %a2) comdat {
L0:
  %v56 = alloca [1 x i8], align 1
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [2 x i8], align 2
  store i8 %a0, ptr %v56, align 1
  store i32 %a1, ptr %v57, align 4
  store i16 %a2, ptr %v58, align 2
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"lambda.5"(ptr %v56)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add i32 %t1, %t3
  %t5 = trunc i64 1 to i32
  %t6 = add i32 %t4, %t5
  store i32 %t6, ptr @"?h@@3IA", align 4
  %t7 = load i32, ptr @"?h@@3IA", align 4
  %t8 = mul i32 %t7, 31
  %t9 = call i32 @"lambda.4"(ptr %v57)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add i32 %t8, %t10
  %t12 = trunc i64 4 to i32
  %t13 = add i32 %t11, %t12
  store i32 %t13, ptr @"?h@@3IA", align 4
  %t14 = load i32, ptr @"?h@@3IA", align 4
  %t15 = mul i32 %t14, 31
  %t16 = call i32 @"lambda.3"(ptr %v58)
  %t17 = mul nsw i32 %t16, 10
  %t18 = add i32 %t15, %t17
  %t19 = trunc i64 2 to i32
  %t20 = add i32 %t18, %t19
  store i32 %t20, ptr @"?h@@3IA", align 4
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_eb791ed090057d3>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_a661cef192e182f1>@?1???$by_copy@DHF@@YAXDHF@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_eb791ed090057d3>@?1???$by_copy@DHF@@YAXDHF@Z@V<lambda_1_a661cef192e182f1>@?1???$by_copy@DHF@@YAXDHF@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"lambda.7"(ptr %v56)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add i32 %t1, %t3
  %t5 = trunc i64 4 to i32
  %t6 = add i32 %t4, %t5
  store i32 %t6, ptr @"?h@@3IA", align 4
  %t7 = load i32, ptr @"?h@@3IA", align 4
  %t8 = mul i32 %t7, 31
  %t9 = call i32 @"lambda.6"(ptr %v57)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add i32 %t8, %t10
  %t12 = trunc i64 4 to i32
  %t13 = add i32 %t11, %t12
  store i32 %t13, ptr @"?h@@3IA", align 4
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_1_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_2_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@@YAXV<lambda_2_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v56, align 8
  store i64 %a1, ptr %v57, align 8
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"lambda.9"(ptr %v56)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add i32 %t1, %t3
  %t5 = trunc i64 8 to i32
  %t6 = add i32 %t4, %t5
  store i32 %t6, ptr @"?h@@3IA", align 4
  %t7 = load i32, ptr @"?h@@3IA", align 4
  %t8 = mul i32 %t7, 31
  %t9 = call i32 @"lambda.8"(ptr %v57)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add i32 %t8, %t10
  %t12 = trunc i64 8 to i32
  %t13 = add i32 %t11, %t12
  store i32 %t13, ptr @"?h@@3IA", align 4
  ret void
}

$"??$g@V<lambda_2_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@@YAXV<lambda_2_bbb95d6e3d6e919f>@?1???$by_default@HH@@YAXHH@Z@V<lambda_2_eb791ed090057d3>@?1???$by_default@HH@@YAXHH@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$objects@UC@@U1@U1@@@YAXUC@@00@Z@V<lambda_1_eb791ed090057d3>@?1???$objects@UC@@U1@U1@@@YAX000@Z@V<lambda_1_a661cef192e182f1>@?1???$objects@UC@@U1@U1@@@YAX000@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$objects@UC@@U1@U1@@@YAXUC@@00@Z@V<lambda_1_eb791ed090057d3>@?1???$objects@UC@@U1@U1@@@YAX000@Z@V<lambda_1_a661cef192e182f1>@?1???$objects@UC@@U1@U1@@@YAX000@Z@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load ptr, ptr %v56, align 8
  %t3 = call i32 @"lambda.12"(ptr %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add i32 %t1, %t4
  %t6 = trunc i64 4 to i32
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr @"?h@@3IA", align 4
  %t8 = load i32, ptr @"?h@@3IA", align 4
  %t9 = mul i32 %t8, 31
  %t10 = load ptr, ptr %v57, align 8
  %t11 = call i32 @"lambda.11"(ptr %t10)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add i32 %t9, %t12
  %t14 = trunc i64 4 to i32
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr @"?h@@3IA", align 4
  %t16 = load i32, ptr @"?h@@3IA", align 4
  %t17 = mul i32 %t16, 31
  %t18 = load ptr, ptr %v58, align 8
  %t19 = call i32 @"lambda.10"(ptr %t18)
  %t20 = mul nsw i32 %t19, 10
  %t21 = add i32 %t17, %t20
  %t22 = trunc i64 4 to i32
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr @"?h@@3IA", align 4
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$objects@UC@@U1@U1@@@YAXUC@@00@Z@V<lambda_1_eb791ed090057d3>@?1???$objects@UC@@U1@U1@@@YAX000@Z@V<lambda_1_a661cef192e182f1>@?1???$objects@UC@@U1@U1@@@YAX000@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$objects@UC@@U1@U1@@@YAXUC@@00@Z@V<lambda_1_eb791ed090057d3>@?1???$objects@UC@@U1@U1@@@YAX000@Z@V<lambda_1_a661cef192e182f1>@?1???$objects@UC@@U1@U1@@@YAX000@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$with_others@HN@@YAXHN@Z@V<lambda_1_eb791ed090057d3>@?1???$with_others@HN@@YAXHN@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$with_others@HN@@YAXHN@Z@V<lambda_1_eb791ed090057d3>@?1???$with_others@HN@@YAXHN@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load ptr, ptr %v56, align 8
  %t3 = call i32 @"lambda.14"(ptr %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add i32 %t1, %t4
  %t6 = trunc i64 16 to i32
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr @"?h@@3IA", align 4
  %t8 = load i32, ptr @"?h@@3IA", align 4
  %t9 = mul i32 %t8, 31
  %t10 = load ptr, ptr %v57, align 8
  %t11 = call i32 @"lambda.13"(ptr %t10)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add i32 %t9, %t12
  %t14 = trunc i64 16 to i32
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr @"?h@@3IA", align 4
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$with_others@HN@@YAXHN@Z@V<lambda_1_eb791ed090057d3>@?1???$with_others@HN@@YAXHN@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$with_others@HN@@YAXHN@Z@V<lambda_1_eb791ed090057d3>@?1???$with_others@HN@@YAXHN@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@HH@?$S@HH@@SAXHHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@HH@2@SAXHHHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@HH@?$S@HH@@SAXHHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@HH@1@SAXHHHH@Z@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v56 = alloca [8 x i8], align 4
  %v57 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v56, align 4
  store i64 %a1, ptr %v57, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"lambda.16"(ptr %v56)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add i32 %t1, %t3
  %t5 = trunc i64 8 to i32
  %t6 = add i32 %t4, %t5
  store i32 %t6, ptr @"?h@@3IA", align 4
  %t7 = load i32, ptr @"?h@@3IA", align 4
  %t8 = mul i32 %t7, 31
  %t9 = call i32 @"lambda.15"(ptr %v57)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add i32 %t8, %t10
  %t12 = trunc i64 8 to i32
  %t13 = add i32 %t11, %t12
  store i32 %t13, ptr @"?h@@3IA", align 4
  ret void
}

$"??$g@V<lambda_1_bbb95d6e3d6e919f>@?1???$two@HH@?$S@HH@@SAXHHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@HH@2@SAXHHHH@Z@@@YAXV<lambda_1_bbb95d6e3d6e919f>@?1???$two@HH@?$S@HH@@SAXHHHH@Z@V<lambda_1_eb791ed090057d3>@?1???$two@HH@1@SAXHHHH@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

