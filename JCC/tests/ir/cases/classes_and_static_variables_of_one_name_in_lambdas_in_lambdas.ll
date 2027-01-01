target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v85 = alloca i32, align 4
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  store i32 %a1, ptr %v86, align 4
  %t0 = sext i32 5 to i64
  %t1 = icmp ugt i64 2, %t0
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 0
L2:
  %t2 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.5"(ptr %closure, i64 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v85 = alloca i64, align 8
  store i64 %a0, ptr %v85, align 8
  %t0 = sext i32 5 to i64
  %t1 = icmp ugt i64 1, %t0
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 0
L2:
  %t2 = call i32 @"lambda.6"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure, i8 %a0) {
L0:
  %v33 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v33, align 1
  %t0 = call i32 @"lambda.3"(ptr %v33, i32 1, i32 2)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.5"(ptr %v33, i64 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??__Evariable@@3HA@@YAXXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.2"(ptr %m0, i8 %t0)
  store i32 %t1, ptr @"?variable@@3HA", align 4
  ret void
}

$"??__Evariable@@3HA@@YAXXZ" = comdat any

$"?variable@@3HA" = comdat any

@"?variable@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?defaulted@@YAHH@Z"(i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  ret i32 %t0
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"static.56.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.56.0", align 4
  %t2 = load i32, ptr @"static.56.0", align 4
  ret i32 %t2
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.11"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"static.56.1", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.56.1", align 4
  %t2 = load i32, ptr @"static.56.1", align 4
  ret i32 %t2
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.13"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %t0 = call i32 @"?f@S@?1???R<lambda_1>@?1???$?RH$00@<lambda_2>@?1??written@@YAHXZ@QEBA@XZ@QEBA@XZ@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.15"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %t0 = call i32 @"?f@S@?1???R<lambda_1>@?1???$?RH$01@<lambda_2>@?1??written@@YAHXZ@QEBA@XZ@QEBA@XZ@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.17"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.20"(ptr %closure, i8 %a0) {
L0:
  %v68 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v68, align 1
  %t0 = load i32, ptr @"static.69.2", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.69.2", align 4
  %t2 = load i32, ptr @"static.69.2", align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = mul nsw i32 1, 10
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t5, 4
  ret i32 %t6
}

define internal i32 @"lambda.18"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v66 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v66, align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.20"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.23"(ptr %closure, i8 %a0) {
L0:
  %v68 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v68, align 1
  %t0 = load i32, ptr @"static.69.3", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.69.3", align 4
  %t2 = load i32, ptr @"static.69.3", align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = mul nsw i32 2, 10
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t5, 4
  ret i32 %t6
}

define internal i32 @"lambda.21"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v66 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v66, align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.23"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?written@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v54 = alloca [1 x i8], align 1
  %v57 = alloca [1 x i8], align 1
  %v64 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v54, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v57, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v64, ptr align 1 %m2, i64 1, i1 false)
  %t0 = call i32 @"lambda.10"(ptr %v54)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.12"(ptr %v54)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.14"(ptr %v57)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"lambda.16"(ptr %v57)
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i8, ptr %m3, align 1
  %t11 = call i32 @"lambda.18"(ptr %v64, i8 %t10)
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i8, ptr %m4, align 1
  %t14 = call i32 @"lambda.21"(ptr %v64, i8 %t13)
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define internal i32 @"lambda.25"(ptr %closure, i8 %a0, i32 %a1) {
L0:
  %v73 = alloca i8, align 1
  %v74 = alloca i32, align 4
  %v79 = alloca [8 x i8], align 4
  store i8 %a0, ptr %v73, align 1
  store i32 %a1, ptr %v74, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v74, align 4
  store i32 %t0, ptr %v79, align 4
  %t1 = getelementptr inbounds i8, ptr %v79, i64 4
  %t2 = load i8, ptr %v73, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load i32, ptr %v79, align 4
  %t4 = trunc i64 8 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.27"(ptr %closure, i32 %a0) {
L0:
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = trunc i64 0 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?plain_parameters@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v71 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v71, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.25"(ptr %v71, i8 97, i32 5)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.27"(ptr %m1, i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.32"(ptr %closure) {
L0:
  %v25 = alloca ptr, align 8
  %v30 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v30, align 4
  %t2 = call i32 @"?size@Loc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@QEAAHXZ"(ptr %v30)
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i32 @"??$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.31"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  store ptr %v25, ptr %m0, align 8
  %t0 = call i32 @"lambda.32"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.34"(ptr %closure) {
L0:
  %v25 = alloca ptr, align 8
  %v30 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i64, ptr %t0, align 8
  store i64 %t1, ptr %v30, align 8
  %t2 = call i32 @"?size@Loc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@QEAAHXZ"(ptr %v30)
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i32 @"??$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.33"(ptr %closure, i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v25 = alloca i64, align 8
  store i64 %a0, ptr %v25, align 8
  store ptr %v25, ptr %m0, align 8
  %t0 = call i32 @"lambda.34"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.30"(ptr %closure, i8 %a0) {
L0:
  %v24 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v24, align 1
  %t0 = call i32 @"lambda.31"(ptr %v24, i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.33"(ptr %v24, i64 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.36"(ptr %closure, ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i64 @"lambda.55"(ptr %closure) {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 4, %t0
  %t2 = call i32 @"??$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@2?1??defaulted@@YAHH@Z@QEBA@H@Z@QEBA@XZ@@@YAHXZ"()
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  ret i64 %t4
}

define internal i64 @"lambda.54"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = call i64 @"lambda.55"(ptr %m0)
  ret i64 %t0
}

define internal i64 @"lambda.57"(ptr %closure) {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 8, %t0
  %t2 = call i32 @"??$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@2?1??defaulted@@YAHH@Z@QEBA@_J@Z@QEBA@XZ@@@YAHXZ"()
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  ret i64 %t4
}

define internal i64 @"lambda.56"(ptr %closure, i64 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v48 = alloca i64, align 8
  store i64 %a0, ptr %v48, align 8
  %t0 = call i64 @"lambda.57"(ptr %m0)
  ret i64 %t0
}

define internal i64 @"lambda.53"(ptr %closure, i8 %a0) {
L0:
  %v47 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v47, align 1
  %t0 = call i64 @"lambda.54"(ptr %v47, i32 1)
  %t1 = sext i32 100 to i64
  %t2 = mul i64 %t0, %t1
  %t3 = call i64 @"lambda.56"(ptr %v47, i64 2)
  %t4 = add i64 %t2, %t3
  ret i64 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [1 x i8], align 1
  %v83 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t0 = load i8, ptr %m2, align 1
  %t1 = call i32 @"lambda.30"(ptr %m1, i8 %t0)
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %m5, align 4
  %t3 = call i32 @"lambda.36"(ptr %m4, ptr %m5)
  store i32 %t3, ptr %t2, align 4
  %t4 = load i32, ptr %m0, align 4
  %t5 = mul nsw i32 %t4, 3
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %m9, i64 1, i1 false)
  %t6 = load i8, ptr %m8, align 1
  %t7 = call i32 @"lambda.30"(ptr %m7, i8 %t6)
  store i32 %t7, ptr %m6, align 4
  %t8 = getelementptr inbounds i8, ptr %m6, i64 4
  store i32 3, ptr %m11, align 4
  %t9 = call i32 @"lambda.36"(ptr %m10, ptr %m11)
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %m6, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t5, %t11
  store i32 %t12, ptr %v83, align 4
  %t13 = load i32, ptr %v83, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = load i32, ptr @"?variable@@3HA", align 4
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v83, align 4
  %t17 = load i32, ptr %v83, align 4
  %t18 = mul nsw i32 %t17, 3
  %t19 = load i32, ptr @"?a@?$Shared@H@@2HA", align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = load i32, ptr @"?a@?$Shared@_J@@2HA", align 4
  %t22 = mul nsw i32 %t21, 7
  %t23 = add nsw i32 %t20, %t22
  store i32 %t23, ptr %v83, align 4
  %t24 = load i32, ptr %v83, align 4
  %t25 = mul nsw i32 %t24, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m13, ptr align 1 %m14, i64 1, i1 false)
  %t26 = load i8, ptr %m13, align 1
  %t27 = call i64 @"lambda.53"(ptr %m12, i8 %t26)
  %t28 = trunc i64 %t27 to i32
  %t29 = call i32 @"?defaulted@@YAHH@Z"(i32 %t28)
  %t30 = add nsw i32 %t25, %t29
  store i32 %t30, ptr %v83, align 4
  %t31 = load i32, ptr %v83, align 4
  %t32 = mul nsw i32 %t31, 3
  %t33 = call i32 @"?written@@YAHXZ"()
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr %v83, align 4
  %t35 = load i32, ptr %v83, align 4
  %t36 = mul nsw i32 %t35, 3
  %t37 = call i32 @"?plain_parameters@@YAHXZ"()
  %t38 = add nsw i32 %t36, %t37
  ret i32 %t38
}

define linkonce_odr dso_local i32 @"??$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr @"?unused@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ@4HA", null
  %t1 = zext i1 %t0 to i32
  %t2 = add nsw i32 1, %t1
  %t3 = load i32, ptr @"?of@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?of@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  %t5 = load i32, ptr @"?of@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  ret i32 %t5
}

$"??$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr @"?unused@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA", null
  %t1 = zext i1 %t0 to i32
  %t2 = add nsw i32 1, %t1
  %t3 = load i32, ptr @"?of@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?of@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  %t5 = load i32, ptr @"?of@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  ret i32 %t5
}

$"??$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ" = comdat any

define internal i32 @"?f@S@?1???R<lambda_1>@?1???$?RH$00@<lambda_2>@?1??written@@YAHXZ@QEBA@XZ@QEBA@XZ@SAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.63.12", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.63.12", align 4
  %t2 = load i32, ptr @"static.63.12", align 4
  ret i32 %t2
}

define internal i32 @"?f@S@?1???R<lambda_1>@?1???$?RH$01@<lambda_2>@?1??written@@YAHXZ@QEBA@XZ@QEBA@XZ@SAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.63.13", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"static.63.13", align 4
  %t2 = load i32, ptr @"static.63.13", align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?size@Loc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"?size@Loc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr @"?unused@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ@4HA", null
  %t1 = zext i1 %t0 to i32
  %t2 = add nsw i32 1, %t1
  %t3 = load i32, ptr @"?of@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?of@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  %t5 = load i32, ptr @"?of@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  ret i32 %t5
}

$"??$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@Loc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?size@Loc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr @"?unused@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA", null
  %t1 = zext i1 %t0 to i32
  %t2 = add nsw i32 1, %t1
  %t3 = load i32, ptr @"?of@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?of@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  %t5 = load i32, ptr @"?of@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA", align 4
  ret i32 %t5
}

$"??$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ" = comdat any

define internal i32 @"??$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@2?1??defaulted@@YAHH@Z@QEBA@H@Z@QEBA@XZ@@@YAHXZ"() {
L0:
  %t0 = icmp eq ptr @"static.14.18", null
  %t1 = zext i1 %t0 to i32
  %t2 = add nsw i32 1, %t1
  %t3 = load i32, ptr @"static.15.19", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"static.15.19", align 4
  %t5 = load i32, ptr @"static.15.19", align 4
  ret i32 %t5
}

define internal i32 @"??$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@2?1??defaulted@@YAHH@Z@QEBA@_J@Z@QEBA@XZ@@@YAHXZ"() {
L0:
  %t0 = icmp eq ptr @"static.14.20", null
  %t1 = zext i1 %t0 to i32
  %t2 = add nsw i32 1, %t1
  %t3 = load i32, ptr @"static.15.21", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"static.15.21", align 4
  %t5 = load i32, ptr @"static.15.21", align 4
  ret i32 %t5
}

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__Evariable@@3HA@@YAXXZ", ptr @"?variable@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?a@?$Shared@H@@2HA@@YAXXZ", ptr @"?a@?$Shared@H@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?a@?$Shared@_J@@2HA@@YAXXZ", ptr @"?a@?$Shared@_J@@2HA" }]

@llvm.used = appending global [3 x ptr] [ptr @"?variable@@3HA", ptr @"?a@?$Shared@H@@2HA", ptr @"?a@?$Shared@_J@@2HA"], section "llvm.metadata"

@"static.56.0" = internal global i32 5, align 4

@"static.56.1" = internal global i32 5, align 4

@"static.69.2" = internal global i32 0, align 4

@"static.69.3" = internal global i32 0, align 4

$"?n@?1???R<lambda_3_8d2e32824d274ce3>@a@?$Shared@H@@QEBA@XZ@4HA" = comdat any

@"?n@?1???R<lambda_3_8d2e32824d274ce3>@a@?$Shared@H@@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 4, comdat, align 4

$"?n@?1???R<lambda_3_a26b8443582a5af3>@a@?$Shared@H@@QEBA@XZ@4HA" = comdat any

@"?n@?1???R<lambda_3_a26b8443582a5af3>@a@?$Shared@H@@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 8, comdat, align 4

define internal i32 @"lambda.41"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?n@?1???R<lambda_3_8d2e32824d274ce3>@a@?$Shared@H@@QEBA@XZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???R<lambda_3_8d2e32824d274ce3>@a@?$Shared@H@@QEBA@XZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???R<lambda_3_8d2e32824d274ce3>@a@?$Shared@H@@QEBA@XZ@4HA", align 4
  ret i32 %t2
}

define internal i32 @"lambda.40"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = call i32 @"lambda.41"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.43"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?n@?1???R<lambda_3_a26b8443582a5af3>@a@?$Shared@H@@QEBA@XZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???R<lambda_3_a26b8443582a5af3>@a@?$Shared@H@@QEBA@XZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???R<lambda_3_a26b8443582a5af3>@a@?$Shared@H@@QEBA@XZ@4HA", align 4
  ret i32 %t2
}

define internal i32 @"lambda.42"(ptr %closure, i64 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca i64, align 8
  store i64 %a0, ptr %v44, align 8
  %t0 = call i32 @"lambda.43"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.39"(ptr %closure, i8 %a0) {
L0:
  %v43 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  %t0 = call i32 @"lambda.40"(ptr %v43, i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.42"(ptr %v43, i64 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??__E?a@?$Shared@H@@2HA@@YAXXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.39"(ptr %m0, i8 %t0)
  store i32 %t1, ptr @"?a@?$Shared@H@@2HA", align 4
  ret void
}

$"??__E?a@?$Shared@H@@2HA@@YAXXZ" = comdat any

$"?a@?$Shared@H@@2HA" = comdat any

@"?a@?$Shared@H@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?n@?1???R<lambda_3_8d2e32824d274ce3>@a@?$Shared@_J@@QEBA@XZ@4_JA" = comdat any

@"?n@?1???R<lambda_3_8d2e32824d274ce3>@a@?$Shared@_J@@QEBA@XZ@4_JA" = linkonce_odr dso_local global i64 4, comdat, align 8

$"?n@?1???R<lambda_3_a26b8443582a5af3>@a@?$Shared@_J@@QEBA@XZ@4_JA" = comdat any

@"?n@?1???R<lambda_3_a26b8443582a5af3>@a@?$Shared@_J@@QEBA@XZ@4_JA" = linkonce_odr dso_local global i64 8, comdat, align 8

define internal i32 @"lambda.48"(ptr %closure) {
L0:
  %t0 = load i64, ptr @"?n@?1???R<lambda_3_8d2e32824d274ce3>@a@?$Shared@_J@@QEBA@XZ@4_JA", align 8
  %t1 = sext i32 1 to i64
  %t2 = add nsw i64 %t0, %t1
  store i64 %t2, ptr @"?n@?1???R<lambda_3_8d2e32824d274ce3>@a@?$Shared@_J@@QEBA@XZ@4_JA", align 8
  %t3 = load i64, ptr @"?n@?1???R<lambda_3_8d2e32824d274ce3>@a@?$Shared@_J@@QEBA@XZ@4_JA", align 8
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

define internal i32 @"lambda.47"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = call i32 @"lambda.48"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.50"(ptr %closure) {
L0:
  %t0 = load i64, ptr @"?n@?1???R<lambda_3_a26b8443582a5af3>@a@?$Shared@_J@@QEBA@XZ@4_JA", align 8
  %t1 = sext i32 1 to i64
  %t2 = add nsw i64 %t0, %t1
  store i64 %t2, ptr @"?n@?1???R<lambda_3_a26b8443582a5af3>@a@?$Shared@_J@@QEBA@XZ@4_JA", align 8
  %t3 = load i64, ptr @"?n@?1???R<lambda_3_a26b8443582a5af3>@a@?$Shared@_J@@QEBA@XZ@4_JA", align 8
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

define internal i32 @"lambda.49"(ptr %closure, i64 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca i64, align 8
  store i64 %a0, ptr %v44, align 8
  %t0 = call i32 @"lambda.50"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.46"(ptr %closure, i8 %a0) {
L0:
  %v43 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  %t0 = call i32 @"lambda.47"(ptr %v43, i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.49"(ptr %v43, i64 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??__E?a@?$Shared@_J@@2HA@@YAXXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.46"(ptr %m0, i8 %t0)
  store i32 %t1, ptr @"?a@?$Shared@_J@@2HA", align 4
  ret void
}

$"??__E?a@?$Shared@_J@@2HA@@YAXXZ" = comdat any

$"?a@?$Shared@_J@@2HA" = comdat any

@"?a@?$Shared@_J@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?unused@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ@4HA" = comdat any

@"?unused@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?of@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ@4HA" = comdat any

@"?of@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?RHH@<lambda_2>@variable@@QEBA@HH@Z@QEBA@XZ@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?unused@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA" = comdat any

@"?unused@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?of@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA" = comdat any

@"?of@?1???$number_of@PEAULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@variable@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"static.63.12" = internal global i32 6, align 4

@"static.63.13" = internal global i32 6, align 4

$"?unused@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ@4HA" = comdat any

@"?unused@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?of@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ@4HA" = comdat any

@"?of@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?RH@<lambda_2>@q@Member@@QEBA@H@Z@QEBA@XZ@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?unused@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA" = comdat any

@"?unused@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?of@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA" = comdat any

@"?of@?1???$number_of@ULoc@?1???R<lambda_1>@?1???$?R_J@<lambda_2>@q@Member@@QEBA@_J@Z@QEBA@XZ@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"static.14.18" = internal global i32 0, align 4

@"static.15.19" = internal global i32 0, align 4

@"static.14.20" = internal global i32 0, align 4

@"static.15.21" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

