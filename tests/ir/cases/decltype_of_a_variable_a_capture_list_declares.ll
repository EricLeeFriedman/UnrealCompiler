target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v15, align 4
  %t2 = load i32, ptr %v15, align 4
  ret i32 %t2
}

define dso_local i32 @"?B1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v12 = alloca i32, align 4
  %v13 = alloca [4 x i8], align 4
  store i32 3, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v13, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %v13)
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v21, ptr align 1 %t0, i64 1, i1 false)
  %t1 = call i32 @"lambda.1"(ptr %v21, i32 5)
  ret i32 %t1
}

define dso_local i32 @"?B2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v17 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v17, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v17, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v19, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.2"(ptr %v19)
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v26 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0, i32 6)
  ret i32 %t1
}

define dso_local i32 @"?B3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v23, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.4"(ptr %v25)
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  store i32 7, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  ret i32 %t0
}

define dso_local i32 @"?B4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v28 = alloca [1 x i8], align 1
  %v30 = alloca [8 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m0, i64 1, i1 false)
  store ptr %v28, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v30, ptr align 8 %m1, i64 8, i1 false)
  %t0 = call i32 @"lambda.6"(ptr %v30)
  ret i32 %t0
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  ret i32 %t0
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v34 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  store i32 8, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  ret i32 %t0
}

define dso_local i32 @"?B5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v34, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v36, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.8"(ptr %v36)
  ret i32 %t0
}

define internal void @"lambda.9"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v68 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %v71 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v68, align 8
  store i32 %a0, ptr %v70, align 4
  store i32 %a1, ptr %v71, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = icmp slt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  ret void
L2:
  %t2 = load i32, ptr %v70, align 4
  %t3 = load i32, ptr %v71, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = mul nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v68, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  ret void
}

define internal zeroext i1 @"lambda.10"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v68 = alloca ptr, align 8
  %v73 = alloca i32, align 4
  %v74 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v68, align 8
  store i32 %a0, ptr %v73, align 4
  store i32 %a1, ptr %v74, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = icmp slt i32 %t0, 5
  ret i1 %t1
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v67 = alloca [3 x i32], align 4
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  %v72 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 12, i1 false)
  store i32 4, ptr %v67, align 4
  %t0 = getelementptr inbounds i8, ptr %v67, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v67, i64 8
  store i32 6, ptr %t1, align 4
  store i32 0, ptr %v68, align 4
  store ptr %v68, ptr %m0, align 8
  %t2 = call i32 @"??$Apply@HV<lambda_1>@?1??run2@@YAHXZ@@@YAHPEBHH$$QEAV<lambda_1>@?1??run2@@YAHXZ@@Z"(ptr %v67, i32 3, ptr %m0)
  store i32 %t2, ptr %v69, align 4
  store ptr %v68, ptr %m1, align 8
  %t3 = call i32 @"??$Apply@HV<lambda_2>@?1??run2@@YAHXZ@@@YAHPEBHH$$QEAV<lambda_2>@?1??run2@@YAHXZ@@Z"(ptr %v67, i32 3, ptr %m1)
  store i32 %t3, ptr %v72, align 4
  %t4 = load i32, ptr %v68, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v69, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v72, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run2@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?B1@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?B2@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?B3@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"?B4@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"?B5@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define internal i32 @"lambda.11"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v60, align 8
  store ptr %a0, ptr %v61, align 8
  store i32 %a1, ptr %v62, align 4
  store i32 0, ptr %v64, align 4
  store i32 0, ptr %v65, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v65, align 4
  %t1 = load i32, ptr %v62, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v60, align 8
  %t4 = load ptr, ptr %v61, align 8
  %t5 = load i32, ptr %v65, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = load i32, ptr %v65, align 4
  call void @"lambda.9"(ptr %t3, i32 %t9, i32 %t10)
  %t11 = load i32, ptr %v64, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v64, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v65, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v65, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v64, align 4
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$Apply@HV<lambda_1>@?1??run2@@YAHXZ@@@YAHPEBHH$$QEAV<lambda_1>@?1??run2@@YAHXZ@@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v56 = alloca ptr, align 8
  %v59 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v54, align 8
  store i32 %a1, ptr %v55, align 4
  store ptr %a2, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call ptr @"??$fwd@V<lambda_1>@?1??run2@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run2@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v59, ptr align 8 %m0, i64 8, i1 false)
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %v55, align 4
  %t4 = call i32 @"lambda.11"(ptr %v59, ptr %t2, i32 %t3)
  ret i32 %t4
}

$"??$Apply@HV<lambda_1>@?1??run2@@YAHXZ@@@YAHPEBHH$$QEAV<lambda_1>@?1??run2@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.12"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v60, align 8
  store ptr %a0, ptr %v61, align 8
  store i32 %a1, ptr %v62, align 4
  store i32 0, ptr %v64, align 4
  store i32 0, ptr %v65, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v65, align 4
  %t1 = load i32, ptr %v62, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v60, align 8
  %t4 = load ptr, ptr %v61, align 8
  %t5 = load i32, ptr %v65, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = load i32, ptr %v65, align 4
  %t11 = call zeroext i1 @"lambda.10"(ptr %t3, i32 %t9, i32 %t10)
  %t12 = xor i1 %t11, true
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = load i32, ptr %v64, align 4
  ret i32 %t13
L6:
  %t14 = load i32, ptr %v64, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v64, align 4
  br label %L3
L3:
  %t16 = load i32, ptr %v65, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v65, align 4
  br label %L1
L4:
  %t18 = load i32, ptr %v64, align 4
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$Apply@HV<lambda_2>@?1??run2@@YAHXZ@@@YAHPEBHH$$QEAV<lambda_2>@?1??run2@@YAHXZ@@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v56 = alloca ptr, align 8
  %v59 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v54, align 8
  store i32 %a1, ptr %v55, align 4
  store ptr %a2, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call ptr @"??$fwd@V<lambda_2>@?1??run2@@YAHXZ@@@YA$$QEAV<lambda_2>@?1??run2@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v59, ptr align 8 %m0, i64 8, i1 false)
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %v55, align 4
  %t4 = call i32 @"lambda.12"(ptr %v59, ptr %t2, i32 %t3)
  ret i32 %t4
}

$"??$Apply@HV<lambda_2>@?1??run2@@YAHXZ@@@YAHPEBHH$$QEAV<lambda_2>@?1??run2@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_1>@?1??run2@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run2@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_1>@?1??run2@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run2@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_2>@?1??run2@@YAHXZ@@@YA$$QEAV<lambda_2>@?1??run2@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_2>@?1??run2@@YAHXZ@@@YA$$QEAV<lambda_2>@?1??run2@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

