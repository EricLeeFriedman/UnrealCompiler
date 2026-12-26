target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?g@@YAHH_N@Z"(i32 %a0, i1 zeroext %a1) {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i8, align 1
  store i32 %a0, ptr %v25, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v26, align 1
  %t1 = load i32, ptr %v25, align 4
  %t2 = load i8, ptr %v26, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?gr@@YAHHAEB_N@Z"(i32 %a0, ptr %a1) {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  store i32 %a0, ptr %v28, align 4
  store ptr %a1, ptr %v29, align 8
  %t0 = load i32, ptr %v28, align 4
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  ret i32 %t5
}

define dso_local zeroext i1 @"?nb@@YA_N_N@Z"(i1 zeroext %a0) {
L0:
  %v31 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v31, align 1
  %t1 = load i8, ptr %v31, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

define dso_local i32 @"?ov@@YAHH_N@Z"(i32 %a0, i1 zeroext %a1) {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca i8, align 1
  store i32 %a0, ptr %v33, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v34, align 1
  %t1 = load i8, ptr %v34, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?ov@@YAHNAEB_N@Z"(double %a0, ptr %a1) {
L0:
  %v36 = alloca double, align 8
  %v37 = alloca ptr, align 8
  store double %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t3, 4
  ret i32 %t4
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i8, align 1
  store i32 0, ptr %v45, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v46, align 1
  store ptr %v45, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a1@@YAHXZ@@@YAHV<lambda_1>@?1??a1@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v50 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v50, align 1
  store ptr %v50, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a2@@YAHXZ@@@YAHV<lambda_1>@?1??a2@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v54 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v54, align 1
  %t1 = load i8, ptr %v54, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"??$Z@V<lambda_1>@?1??a3@@YAHXZ@@@YAHV<lambda_1>@?1??a3@@YAHXZ@@Z"(i8 %t4)
  ret i32 %t5
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v58 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v58, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a4@@YAHXZ@@@YAHV<lambda_1>@?1??a4@@YAHXZ@@Z"(i8 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v61 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v61, align 1
  store ptr %v61, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a5@@YAHXZ@@@YAHV<lambda_1>@?1??a5@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v64 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v64, align 1
  store ptr %v64, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a6@@YAHXZ@@@YAHV<lambda_1>@?1??a6@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v67 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v67, align 1
  store ptr %v67, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a7@@YAHXZ@@@YAHV<lambda_1>@?1??a7@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v70 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v70, align 1
  store ptr %v70, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a8@@YAHXZ@@@YAHV<lambda_1>@?1??a8@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a9@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v73 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v73, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a9@@YAHXZ@@@YAHV<lambda_1>@?1??a9@@YAHXZ@@Z"(i8 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v77 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v77, align 1
  store ptr %v77, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??b1@@YAHXZ@@@YAHV<lambda_1>@?1??b1@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v80 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v80, align 1
  store ptr %v80, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??b2@@YAHXZ@@@YAHV<lambda_1>@?1??b2@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v83 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v83, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??b3@@YAHXZ@@@YAHV<lambda_1>@?1??b3@@YAHXZ@@Z"(i8 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v87 = alloca i32, align 4
  store i32 2, ptr %v87, align 4
  store ptr %v87, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$Z@V<lambda_1>@?1??b4@@YAHXZ@@@YAHV<lambda_1>@?1??b4@@YAHXZ@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?b5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v91 = alloca i32, align 4
  store i32 2, ptr %v91, align 4
  store ptr %v91, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$Z@V<lambda_1>@?1??b5@@YAHXZ@@@YAHV<lambda_1>@?1??b5@@YAHXZ@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?b6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v95 = alloca i32, align 4
  store i32 2, ptr %v95, align 4
  store ptr %v95, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$Z@V<lambda_1>@?1??b6@@YAHXZ@@@YAHV<lambda_1>@?1??b6@@YAHXZ@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?b7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v100 = alloca i32, align 4
  store i32 2, ptr %v100, align 4
  store ptr %v100, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$Z@V<lambda_1>@?1??b7@@YAHXZ@@@YAHV<lambda_1>@?1??b7@@YAHXZ@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?b8@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v103 = alloca i32, align 4
  store i32 2, ptr %v103, align 4
  store ptr %v103, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$Z@V<lambda_1>@?1??b8@@YAHXZ@@@YAHV<lambda_1>@?1??b8@@YAHXZ@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?b9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tt@H@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?c0x@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tu@H@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v45 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v45, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = call i32 @"?mk@?$Cr@H@@QEAAH_NH@Z"(ptr %v48, i1 zeroext true, i32 0)
  %t1 = load ptr, ptr %v45, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a1@@YAHXZ@@@YAHV<lambda_1>@?1??a1@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.17"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a1@@YAHXZ@@@YAHV<lambda_1>@?1??a1@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.18"(ptr %closure, i32 %a0) {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v50, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = call i32 @"?mk@?$Cr@H@@QEAAH_NH@Z"(ptr %v52, i1 zeroext %t2, i32 0)
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a2@@YAHXZ@@@YAHV<lambda_1>@?1??a2@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.18"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a2@@YAHXZ@@@YAHV<lambda_1>@?1??a2@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v56 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = load ptr, ptr %v54, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = call i32 @"?mk@?$Cr@H@@QEAAH_NH@Z"(ptr %v56, i1 zeroext %t3, i32 %t0)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a3@@YAHXZ@@@YAHV<lambda_1>@?1??a3@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.19"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a3@@YAHXZ@@@YAHV<lambda_1>@?1??a3@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.20"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = call i32 @"?g@@YAHH_N@Z"(i32 %t0, i1 zeroext true)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a4@@YAHXZ@@@YAHV<lambda_1>@?1??a4@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.20"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a4@@YAHXZ@@@YAHV<lambda_1>@?1??a4@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.21"(ptr %closure, i32 %a0) {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v61, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = load i32, ptr %v62, align 4
  %t4 = call i32 @"?g@@YAHH_N@Z"(i32 %t3, i1 zeroext %t2)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a5@@YAHXZ@@@YAHV<lambda_1>@?1??a5@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.21"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a5@@YAHXZ@@@YAHV<lambda_1>@?1??a5@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.22"(ptr %closure, i32 %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = call zeroext i1 @"?nb@@YA_N_N@Z"(i1 zeroext %t2)
  %t4 = load i32, ptr %v65, align 4
  %t5 = zext i1 %t3 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a6@@YAHXZ@@@YAHV<lambda_1>@?1??a6@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.22"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a6@@YAHXZ@@@YAHV<lambda_1>@?1??a6@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.23"(ptr %closure, i32 %a0) {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v67, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load i32, ptr %v68, align 4
  %t2 = call i32 @"?gr@@YAHHAEB_N@Z"(i32 %t1, ptr %t0)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a7@@YAHXZ@@@YAHV<lambda_1>@?1??a7@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.23"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a7@@YAHXZ@@@YAHV<lambda_1>@?1??a7@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.24"(ptr %closure, i32 %a0) {
L0:
  %v70 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v70, align 8
  store i32 %a0, ptr %v71, align 4
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = load i32, ptr %v71, align 4
  %t4 = call i32 @"?ov@@YAHH_N@Z"(i32 %t3, i1 zeroext %t2)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a8@@YAHXZ@@@YAHV<lambda_1>@?1??a8@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.24"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a8@@YAHXZ@@@YAHV<lambda_1>@?1??a8@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.25"(ptr %closure, i32 %a0) {
L0:
  %v74 = alloca i32, align 4
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = zext i1 true to i32
  store i32 %t0, ptr %v75, align 4
  %t1 = load i32, ptr %v75, align 4
  %t2 = load i32, ptr %v74, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a9@@YAHXZ@@@YAHV<lambda_1>@?1??a9@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.25"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a9@@YAHXZ@@@YAHV<lambda_1>@?1??a9@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.26"(ptr %closure, i32 %a0) {
L0:
  %v77 = alloca ptr, align 8
  %v78 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v77, align 8
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = load ptr, ptr %v77, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b1@@YAHXZ@@@YAHV<lambda_1>@?1??b1@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.26"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b1@@YAHXZ@@@YAHV<lambda_1>@?1??b1@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.27"(ptr %closure, i32 %a0) {
L0:
  %v80 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v80, align 8
  store i32 %a0, ptr %v81, align 4
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = load i32, ptr %v81, align 4
  %t4 = call i32 @"??$tby@H@@YAHH_N@Z"(i32 %t3, i1 zeroext %t2)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b2@@YAHXZ@@@YAHV<lambda_1>@?1??b2@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.27"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b2@@YAHXZ@@@YAHV<lambda_1>@?1??b2@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.28"(ptr %closure, i32 %a0) {
L0:
  %v84 = alloca i32, align 4
  %v85 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v84, align 4
  %t0 = call i32 @"?mk@?$Cr@H@@QEAAH_NH@Z"(ptr %v85, i1 zeroext true, i32 0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b3@@YAHXZ@@@YAHV<lambda_1>@?1??b3@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.28"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b3@@YAHXZ@@@YAHV<lambda_1>@?1??b3@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.29"(ptr %closure, i32 %a0) {
L0:
  %v87 = alloca ptr, align 8
  %v88 = alloca i32, align 4
  %v89 = alloca [4 x i32], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v87, align 8
  store i32 %a0, ptr %v88, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v89, i8 0, i64 16, i1 false)
  store i32 1, ptr %v89, align 4
  %t0 = getelementptr inbounds i8, ptr %v89, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v89, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v89, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = load ptr, ptr %v87, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v89, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v88, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b4@@YAHXZ@@@YAHV<lambda_1>@?1??b4@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.29"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b4@@YAHXZ@@@YAHV<lambda_1>@?1??b4@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.31"(ptr %closure) {
L0:
  %v92 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v92, align 8
  %t0 = icmp ne i32 2, 0
  %t1 = load ptr, ptr %v92, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?g@@YAHH_N@Z"(i32 %t2, i1 zeroext %t0)
  ret i32 %t3
}

define internal i32 @"lambda.30"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v91 = alloca ptr, align 8
  %v92 = alloca i32, align 4
  %v93 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v91, align 8
  store i32 %a0, ptr %v92, align 4
  store ptr %v92, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v93, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call i32 @"lambda.31"(ptr %v93)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b5@@YAHXZ@@@YAHV<lambda_1>@?1??b5@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.30"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b5@@YAHXZ@@@YAHV<lambda_1>@?1??b5@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.33"(ptr %closure, i32 %a0) {
L0:
  %v98 = alloca i32, align 4
  store i32 %a0, ptr %v98, align 4
  %t0 = load i32, ptr %v98, align 4
  ret i32 %t0
}

define internal i32 @"lambda.32"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v95 = alloca ptr, align 8
  %v96 = alloca i32, align 4
  %v97 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v95, align 8
  store i32 %a0, ptr %v96, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v97, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load ptr, ptr %v95, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"lambda.33"(ptr %v97, i32 %t1)
  %t3 = load i32, ptr %v96, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b6@@YAHXZ@@@YAHV<lambda_1>@?1??b6@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.32"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b6@@YAHXZ@@@YAHV<lambda_1>@?1??b6@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.34"(ptr %closure, i32 %a0) {
L0:
  %v100 = alloca ptr, align 8
  %v101 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v100, align 8
  store i32 %a0, ptr %v101, align 4
  %t0 = icmp ne i32 1, 0
  %t1 = load i32, ptr %v101, align 4
  %t2 = call i32 @"?g@@YAHH_N@Z"(i32 %t1, i1 zeroext %t0)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b7@@YAHXZ@@@YAHV<lambda_1>@?1??b7@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.34"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b7@@YAHXZ@@@YAHV<lambda_1>@?1??b7@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.35"(ptr %closure, i32 %a0) {
L0:
  %v103 = alloca ptr, align 8
  %v104 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v103, align 8
  store i32 %a0, ptr %v104, align 4
  %t0 = trunc i64 4 to i32
  %t1 = load ptr, ptr %v103, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v104, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 3, %L2 ]
  %t6 = add nsw i32 %t0, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b8@@YAHXZ@@@YAHV<lambda_1>@?1??b8@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.35"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b8@@YAHXZ@@@YAHV<lambda_1>@?1??b8@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tt@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v106 = alloca i32, align 4
  %v109 = alloca i8, align 1
  store i32 %a0, ptr %v106, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v109, align 1
  store ptr %v106, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1???$tt@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tt@H@@YAHH@Z@@Z"(i64 %t1)
  ret i32 %t2
}

$"??$tt@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.37"(ptr %closure, i32 %a0) {
L0:
  %v115 = alloca ptr, align 8
  %v119 = alloca i32, align 4
  %v120 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v115, align 8
  store i32 %a0, ptr %v119, align 4
  %t0 = call i32 @"?mk@?$Cr@H@@QEAAH_NH@Z"(ptr %v120, i1 zeroext true, i32 0)
  %t1 = load ptr, ptr %v115, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$tu@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v115 = alloca i32, align 4
  %v118 = alloca i8, align 1
  store i32 %a0, ptr %v115, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v118, align 1
  store ptr %v115, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1???$tu@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tu@H@@YAHH@Z@@Z"(i64 %t1)
  ret i32 %t2
}

$"??$tu@H@@YAHH@Z" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?a2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?a3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?a4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?a5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?a7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?a8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?a9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?b2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?b3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?b5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?b7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"?b9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"?c0x@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  ret void
}

define linkonce_odr dso_local i32 @"?mk@?$Cr@H@@QEAAH_NH@Z"(ptr %this, i1 zeroext %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i8, align 1
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v20, align 1
  store i32 %a1, ptr %v21, align 4
  %t1 = load i8, ptr %v20, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = load i32, ptr %v21, align 4
  %t4 = zext i1 %t2 to i32
  %t5 = add nsw i32 %t4, %t3
  ret i32 %t5
}

$"?mk@?$Cr@H@@QEAAH_NH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tby@H@@YAHH_N@Z"(i32 %a0, i1 zeroext %a1) comdat {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i8, align 1
  store i32 %a0, ptr %v40, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v41, align 1
  %t1 = load i8, ptr %v41, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$tby@H@@YAHH_N@Z" = comdat any

define internal i32 @"lambda.38"(ptr %closure, i32 %a0) {
L0:
  %v106 = alloca ptr, align 8
  %v110 = alloca i32, align 4
  %v111 = alloca [8 x i8], align 8
  %v112 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v106, align 8
  store i32 %a0, ptr %v110, align 4
  %t0 = call i32 @"?mk@?$Cr@H@@QEAAH_NH@Z"(ptr %v111, i1 zeroext true, i32 0)
  %t1 = call i32 @"?mk@?$Cr@H@@QEAAH_NH@Z"(ptr %v112, i1 zeroext true, i32 0)
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v106, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1???$tt@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tt@H@@YAHH@Z@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.38"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1???$tt@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tt@H@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1???$tu@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tu@H@@YAHH@Z@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.37"(ptr %v12, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1???$tu@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tu@H@@YAHH@Z@@Z" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v123, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v123, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

