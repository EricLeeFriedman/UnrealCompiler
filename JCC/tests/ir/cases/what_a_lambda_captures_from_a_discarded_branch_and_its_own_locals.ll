target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?no_template@@YAH_J0@Z"(i64 %a0, i64 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v29 = alloca i64, align 8
  %v30 = alloca i64, align 8
  %v32 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v29, align 8
  store i64 %a1, ptr %v30, align 8
  store ptr %v29, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v32, ptr align 8 %m0, i64 8, i1 false)
  %t0 = sext i32 100 to i64
  %t1 = mul i64 8, %t0
  %t2 = call i32 @"lambda.0"(ptr %v32)
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v33, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v34, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?generic@@YAH_J0@Z"(i64 %a0, i64 %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v33 = alloca i64, align 8
  %v34 = alloca i64, align 8
  %v36 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v33, align 8
  store i64 %a1, ptr %v34, align 8
  store ptr %v33, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v34, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v36, ptr align 8 %m0, i64 16, i1 false)
  %t1 = sext i32 100 to i64
  %t2 = mul i64 16, %t1
  %t3 = call i32 @"lambda.2"(ptr %v36, i32 1)
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t2, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?add@@YAHPEBH@Z"(ptr %a0) {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v74 = alloca ptr, align 8
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v74, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i32, ptr %v76, align 4
  %t2 = call ptr @"??AItems@@QEBAAEBHH@Z"(ptr %t0, i32 %t1)
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v77, align 4
  %t4 = call i32 @"?add@@YAHPEBH@Z"(ptr %v77)
  ret i32 %t4
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %v74 = alloca ptr, align 8
  %v75 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v74, align 8
  store i32 %a0, ptr %v75, align 4
  %t0 = load ptr, ptr %v74, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 16, i1 false)
  %t1 = call i32 @"??$run@V<lambda_1>@?1???R1?1??of_a_copy@@YAHAEBUItems@@@Z@QEBA@H@Z@@@YAHV<lambda_1>@?1???R0?1??of_a_copy@@YAHAEBUItems@@@Z@QEBA@H@Z@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?of_a_copy@@YAHAEBUItems@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 4
  %v71 = alloca ptr, align 8
  %v73 = alloca [16 x i8], align 4
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v73, ptr align 4 %m0, i64 16, i1 false)
  %t1 = call i32 @"lambda.3"(ptr %v73, i32 0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v79 = alloca i32, align 4
  %v80 = alloca [16 x i8], align 4
  store i32 20, ptr %v79, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v79, align 4
  store i32 %t0, ptr %v80, align 4
  %t1 = getelementptr inbounds i8, ptr %v80, i64 4
  %t2 = load i32, ptr %v79, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %v80, i64 8
  %t5 = load i32, ptr %v79, align 4
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr %t4, align 4
  %t7 = getelementptr inbounds i8, ptr %v80, i64 12
  %t8 = load i32, ptr %v79, align 4
  %t9 = add nsw i32 %t8, 3
  store i32 %t9, ptr %t7, align 4
  %t10 = sext i32 2 to i64
  %t11 = load i32, ptr %v79, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = call i32 @"??$in_template@H@@YAH_J0@Z"(i64 %t12, i64 %t10)
  %t14 = sext i32 3 to i64
  %t15 = load i32, ptr %v79, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = call i32 @"??$in_template@D@@YAH_J0@Z"(i64 %t16, i64 %t14)
  %t18 = add nsw i32 %t13, %t17
  %t19 = sext i32 4 to i64
  %t20 = load i32, ptr %v79, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = call i32 @"??$by_copy@H@@YAH_J0@Z"(i64 %t21, i64 %t19)
  %t23 = add nsw i32 %t18, %t22
  %t24 = sext i32 5 to i64
  %t25 = load i32, ptr %v79, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = call i32 @"??$by_copy@D@@YAH_J0@Z"(i64 %t26, i64 %t24)
  %t28 = add nsw i32 %t23, %t27
  %t29 = sext i32 6 to i64
  %t30 = load i32, ptr %v79, align 4
  %t31 = sext i32 %t30 to i64
  %t32 = call i32 @"?no_template@@YAH_J0@Z"(i64 %t31, i64 %t29)
  %t33 = add nsw i32 %t28, %t32
  %t34 = sext i32 7 to i64
  %t35 = load i32, ptr %v79, align 4
  %t36 = sext i32 %t35 to i64
  %t37 = call i32 @"?generic@@YAH_J0@Z"(i64 %t36, i64 %t34)
  %t38 = add nsw i32 %t33, %t37
  %t39 = sext i32 8 to i64
  %t40 = load i32, ptr %v79, align 4
  %t41 = sext i32 %t40 to i64
  %t42 = call i32 @"??$nested@H@@YAH_J0@Z"(i64 %t41, i64 %t39)
  %t43 = add nsw i32 %t38, %t42
  %t44 = sext i32 9 to i64
  %t45 = load i32, ptr %v79, align 4
  %t46 = sext i32 %t45 to i64
  %t47 = call i32 @"??$nested@D@@YAH_J0@Z"(i64 %t46, i64 %t44)
  %t48 = add nsw i32 %t43, %t47
  %t49 = call i32 @"??$no_types_there@H@@YAHPEAH@Z"(ptr %v79)
  %t50 = add nsw i32 %t48, %t49
  %t51 = call i32 @"?of_a_copy@@YAHAEBUItems@@@Z"(ptr %v80)
  %t52 = add nsw i32 %t50, %t51
  ret i32 %t52
}

define linkonce_odr dso_local ptr @"??AItems@@QEBAAEBHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v63, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??AItems@@QEBAAEBHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$run@V<lambda_1>@?1???R1?1??of_a_copy@@YAHAEBUItems@@@Z@QEBA@H@Z@@@YAHV<lambda_1>@?1???R0?1??of_a_copy@@YAHAEBUItems@@@Z@QEBA@H@Z@@Z"(ptr %a0) comdat {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = call i32 @"lambda.4"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$run@V<lambda_1>@?1???R1?1??of_a_copy@@YAHAEBUItems@@@Z@QEBA@H@Z@@@YAHV<lambda_1>@?1???R0?1??of_a_copy@@YAHAEBUItems@@@Z@QEBA@H@Z@@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v18 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$in_template@H@@YAH_J0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v18 = alloca i64, align 8
  %v19 = alloca i64, align 8
  %v22 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v18, align 8
  store i64 %a1, ptr %v19, align 8
  store ptr %v18, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v22, ptr align 8 %m0, i64 8, i1 false)
  %t0 = sext i32 100 to i64
  %t1 = mul i64 8, %t0
  %t2 = call i32 @"lambda.5"(ptr %v22)
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$in_template@H@@YAH_J0@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v18, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v19, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = add nsw i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$in_template@D@@YAH_J0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v18 = alloca i64, align 8
  %v19 = alloca i64, align 8
  %v22 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v18, align 8
  store i64 %a1, ptr %v19, align 8
  store ptr %v18, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v19, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v22, ptr align 8 %m0, i64 16, i1 false)
  %t1 = sext i32 100 to i64
  %t2 = mul i64 16, %t1
  %t3 = call i32 @"lambda.6"(ptr %v22)
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t2, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

$"??$in_template@D@@YAH_J0@Z" = comdat any

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  ret i32 1
}

define linkonce_odr dso_local i32 @"??$by_copy@H@@YAH_J0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v24 = alloca i64, align 8
  %v25 = alloca i64, align 8
  %v28 = alloca [1 x i8], align 1
  store i64 %a0, ptr %v24, align 8
  store i64 %a1, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m0, i64 1, i1 false)
  %t0 = sext i32 100 to i64
  %t1 = mul i64 1, %t0
  %t2 = call i32 @"lambda.7"(ptr %v28)
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$by_copy@H@@YAH_J0@Z" = comdat any

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = add nsw i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$by_copy@D@@YAH_J0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v24 = alloca i64, align 8
  %v25 = alloca i64, align 8
  %v28 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v24, align 8
  store i64 %a1, ptr %v25, align 8
  %t0 = load i64, ptr %v24, align 8
  store i64 %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load i64, ptr %v25, align 8
  store i64 %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v28, ptr align 8 %m0, i64 16, i1 false)
  %t3 = sext i32 100 to i64
  %t4 = mul i64 16, %t3
  %t5 = call i32 @"lambda.8"(ptr %v28)
  %t6 = sext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  ret i32 %t8
}

$"??$by_copy@D@@YAH_J0@Z" = comdat any

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca ptr, align 8
  %v44 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 %m0, i64 8, i1 false)
  %t1 = trunc i64 8 to i32
  %t2 = call i32 @"lambda.10"(ptr %v44)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$nested@H@@YAH_J0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca i64, align 8
  %v40 = alloca i64, align 8
  %v43 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v39, align 8
  store i64 %a1, ptr %v40, align 8
  store ptr %v39, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v43, ptr align 8 %m0, i64 8, i1 false)
  %t0 = sext i32 100 to i64
  %t1 = mul i64 8, %t0
  %t2 = call i32 @"lambda.9"(ptr %v43)
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$nested@H@@YAH_J0@Z" = comdat any

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v40, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = add nsw i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v44 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v40, align 8
  %t0 = load ptr, ptr %v39, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v40, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 %m0, i64 16, i1 false)
  %t3 = trunc i64 16 to i32
  %t4 = call i32 @"lambda.12"(ptr %v44)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$nested@D@@YAH_J0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v39 = alloca i64, align 8
  %v40 = alloca i64, align 8
  %v43 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v39, align 8
  store i64 %a1, ptr %v40, align 8
  store ptr %v39, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v40, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v43, ptr align 8 %m0, i64 16, i1 false)
  %t1 = sext i32 100 to i64
  %t2 = mul i64 16, %t1
  %t3 = call i32 @"lambda.11"(ptr %v43)
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t2, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

$"??$nested@D@@YAH_J0@Z" = comdat any

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %v53 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$no_types_there@H@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v53 = alloca ptr, align 8
  %v56 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v56, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.13"(ptr %v56)
  ret i32 %t1
}

$"??$no_types_there@H@@YAHPEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

