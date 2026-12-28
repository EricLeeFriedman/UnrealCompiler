target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?sum@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?passed_on@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  %v32 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v32, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v32, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @"??$number_first@V<lambda_1>@?1??passed_on@@YAXH@Z@@@YAXV<lambda_1>@?1??passed_on@@YAXH@Z@@Z"(i32 %t1)
  ret void
}

define dso_local void @"?passed_on_again@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  %v38 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v38, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v38, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @"??$class_first@V<lambda_1>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_1>@?1??passed_on_again@@YAXH@Z@@Z"(i32 %t1)
  ret void
}

define dso_local void @"?called@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v42 = alloca i32, align 4
  %v44 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v44, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @"??$number_first@V<lambda_1>@?1??called@@YAXH@Z@@@YAXV<lambda_1>@?1??called@@YAXH@Z@@Z"(i32 %t1)
  ret void
}

define dso_local void @"?named@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v50 = alloca i32, align 4
  %v52 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v52, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v52, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @"??$number_first@V<lambda_1>@?1??named@@YAXH@Z@@@YAXV<lambda_1>@?1??named@@YAXH@Z@@Z"(i32 %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?passed_on@@YAXH@Z"(i32 100)
  call void @"?passed_on_again@@YAXH@Z"(i32 1000)
  call void @"?called@@YAXH@Z"(i32 10000)
  call void @"?named@@YAXH@Z"(i32 100000)
  %t0 = load i32, ptr @"?sum@@3HA", align 4
  ret i32 %t0
}

define internal void @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v30 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  call void @"??$with_one@HV<lambda_2_9afcc224ca4997ef>@?1??passed_on@@YAXH@Z@@@YAXV<lambda_2_9afcc224ca4997ef>@?1??passed_on@@YAXH@Z@@Z"(i32 %t2)
  ret void
}

define internal void @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v30 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  call void @"??$with_one@UV@@V<lambda_2_be14af7e6ee972e3>@?1??passed_on@@YAXH@Z@@@YAXV<lambda_2_be14af7e6ee972e3>@?1??passed_on@@YAXH@Z@@Z"(i32 %t2)
  ret void
}

define linkonce_odr dso_local void @"??$number_first@V<lambda_1>@?1??passed_on@@YAXH@Z@@@YAXV<lambda_1>@?1??passed_on@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v23 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v23, align 4
  call void @"lambda.4"(ptr %v23, i32 0)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  call void @"lambda.6"(ptr %v23, ptr %m0)
  ret void
}

$"??$number_first@V<lambda_1>@?1??passed_on@@YAXH@Z@@@YAXV<lambda_1>@?1??passed_on@@YAXH@Z@@Z" = comdat any

define internal void @"lambda.8"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v36 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  call void @"??$with_one@UV@@V<lambda_2_be14af7e6ee972e3>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_2_be14af7e6ee972e3>@?1??passed_on_again@@YAXH@Z@@Z"(i32 %t2)
  ret void
}

define internal void @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v36 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  call void @"??$with_one@HV<lambda_2_9afcc224ca4997ef>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_2_9afcc224ca4997ef>@?1??passed_on_again@@YAXH@Z@@Z"(i32 %t2)
  ret void
}

define internal void @"lambda.12"(ptr %closure, i16 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v36 = alloca ptr, align 8
  %v40 = alloca i16, align 2
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store i16 %a0, ptr %v40, align 2
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  call void @"??$with_one@FV<lambda_2_f5090b4c1974a637>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_2_f5090b4c1974a637>@?1??passed_on_again@@YAXH@Z@@Z"(i32 %t2)
  ret void
}

define linkonce_odr dso_local void @"??$class_first@V<lambda_1>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_1>@?1??passed_on_again@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  call void @"lambda.8"(ptr %v27, ptr %m0)
  call void @"lambda.10"(ptr %v27, i32 0)
  call void @"lambda.12"(ptr %v27, i16 0)
  ret void
}

$"??$class_first@V<lambda_1>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_1>@?1??passed_on_again@@YAXH@Z@@Z" = comdat any

define internal void @"lambda.16"(ptr %closure, ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v42, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sum@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sum@@3HA", align 4
  ret void
}

define internal void @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %v47 = alloca [4 x i8], align 4
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v42, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v47, ptr align 4 %m0, i64 4, i1 false)
  store i32 0, ptr %v49, align 4
  call void @"lambda.16"(ptr %v47, ptr %v49)
  ret void
}

define internal void @"lambda.19"(ptr %closure, ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v42, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sum@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sum@@3HA", align 4
  ret void
}

define internal void @"lambda.17"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca [4 x i8], align 4
  %v49 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v42, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v47, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 16, i1 false)
  call void @"lambda.19"(ptr %v47, ptr %v49)
  ret void
}

define linkonce_odr dso_local void @"??$number_first@V<lambda_1>@?1??called@@YAXH@Z@@@YAXV<lambda_1>@?1??called@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v23 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v23, align 4
  call void @"lambda.14"(ptr %v23, i32 0)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  call void @"lambda.17"(ptr %v23, ptr %m0)
  ret void
}

$"??$number_first@V<lambda_1>@?1??called@@YAXH@Z@@@YAXV<lambda_1>@?1??called@@YAXH@Z@@Z" = comdat any

define internal void @"lambda.20"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v50 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  call void @"??$with_one@HV<lambda_2_9afcc224ca4997ef>@?1??named@@YAXH@Z@@@YAXV<lambda_2_9afcc224ca4997ef>@?1??named@@YAXH@Z@@Z"(i32 %t2)
  ret void
}

define internal void @"lambda.22"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v50 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  call void @"??$with_one@UV@@V<lambda_2_be14af7e6ee972e3>@?1??named@@YAXH@Z@@@YAXV<lambda_2_be14af7e6ee972e3>@?1??named@@YAXH@Z@@Z"(i32 %t2)
  ret void
}

define linkonce_odr dso_local void @"??$number_first@V<lambda_1>@?1??named@@YAXH@Z@@@YAXV<lambda_1>@?1??named@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v23 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v23, align 4
  call void @"lambda.20"(ptr %v23, i32 0)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  call void @"lambda.22"(ptr %v23, ptr %m0)
  ret void
}

$"??$number_first@V<lambda_1>@?1??named@@YAXH@Z@@@YAXV<lambda_1>@?1??named@@YAXH@Z@@Z" = comdat any

define internal void @"lambda.24"(ptr %closure, ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sum@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sum@@3HA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$with_one@HV<lambda_2_9afcc224ca4997ef>@?1??passed_on@@YAXH@Z@@@YAXV<lambda_2_9afcc224ca4997ef>@?1??passed_on@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca [4 x i8], align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 0, ptr %v21, align 4
  call void @"lambda.24"(ptr %v18, ptr %v21)
  ret void
}

$"??$with_one@HV<lambda_2_9afcc224ca4997ef>@?1??passed_on@@YAXH@Z@@@YAXV<lambda_2_9afcc224ca4997ef>@?1??passed_on@@YAXH@Z@@Z" = comdat any

define internal void @"lambda.25"(ptr %closure, ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sum@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sum@@3HA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$with_one@UV@@V<lambda_2_be14af7e6ee972e3>@?1??passed_on@@YAXH@Z@@@YAXV<lambda_2_be14af7e6ee972e3>@?1??passed_on@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca [4 x i8], align 4
  %v21 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v18, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v21, i8 0, i64 16, i1 false)
  call void @"lambda.25"(ptr %v18, ptr %v21)
  ret void
}

$"??$with_one@UV@@V<lambda_2_be14af7e6ee972e3>@?1??passed_on@@YAXH@Z@@@YAXV<lambda_2_be14af7e6ee972e3>@?1??passed_on@@YAXH@Z@@Z" = comdat any

define internal void @"lambda.26"(ptr %closure, ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sum@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sum@@3HA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$with_one@UV@@V<lambda_2_be14af7e6ee972e3>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_2_be14af7e6ee972e3>@?1??passed_on_again@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca [4 x i8], align 4
  %v21 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v18, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v21, i8 0, i64 16, i1 false)
  call void @"lambda.26"(ptr %v18, ptr %v21)
  ret void
}

$"??$with_one@UV@@V<lambda_2_be14af7e6ee972e3>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_2_be14af7e6ee972e3>@?1??passed_on_again@@YAXH@Z@@Z" = comdat any

define internal void @"lambda.27"(ptr %closure, ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sum@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sum@@3HA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$with_one@HV<lambda_2_9afcc224ca4997ef>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_2_9afcc224ca4997ef>@?1??passed_on_again@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca [4 x i8], align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 0, ptr %v21, align 4
  call void @"lambda.27"(ptr %v18, ptr %v21)
  ret void
}

$"??$with_one@HV<lambda_2_9afcc224ca4997ef>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_2_9afcc224ca4997ef>@?1??passed_on_again@@YAXH@Z@@Z" = comdat any

define internal void @"lambda.28"(ptr %closure, ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sum@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sum@@3HA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$with_one@FV<lambda_2_f5090b4c1974a637>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_2_f5090b4c1974a637>@?1??passed_on_again@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca [4 x i8], align 4
  %v21 = alloca i16, align 2
  store i32 %a0, ptr %v18, align 4
  store i16 0, ptr %v21, align 2
  call void @"lambda.28"(ptr %v18, ptr %v21)
  ret void
}

$"??$with_one@FV<lambda_2_f5090b4c1974a637>@?1??passed_on_again@@YAXH@Z@@@YAXV<lambda_2_f5090b4c1974a637>@?1??passed_on_again@@YAXH@Z@@Z" = comdat any

define internal void @"lambda.29"(ptr %closure, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr @"?sum@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?sum@@3HA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$with_one@HV<lambda_2_9afcc224ca4997ef>@?1??named@@YAXH@Z@@@YAXV<lambda_2_9afcc224ca4997ef>@?1??named@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca [4 x i8], align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 0, ptr %v21, align 4
  call void @"lambda.29"(ptr %v18, ptr %v21)
  ret void
}

$"??$with_one@HV<lambda_2_9afcc224ca4997ef>@?1??named@@YAXH@Z@@@YAXV<lambda_2_9afcc224ca4997ef>@?1??named@@YAXH@Z@@Z" = comdat any

define internal void @"lambda.30"(ptr %closure, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 16 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr @"?sum@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?sum@@3HA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$with_one@UV@@V<lambda_2_be14af7e6ee972e3>@?1??named@@YAXH@Z@@@YAXV<lambda_2_be14af7e6ee972e3>@?1??named@@YAXH@Z@@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca [4 x i8], align 4
  %v21 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v18, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v21, i8 0, i64 16, i1 false)
  call void @"lambda.30"(ptr %v18, ptr %v21)
  ret void
}

$"??$with_one@UV@@V<lambda_2_be14af7e6ee972e3>@?1??named@@YAXH@Z@@@YAXV<lambda_2_be14af7e6ee972e3>@?1??named@@YAXH@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

