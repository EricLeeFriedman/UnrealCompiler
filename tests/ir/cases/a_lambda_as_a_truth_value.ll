target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gTI@n0@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?g@n0@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v14 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v14, align 1
  %t1 = load i8, ptr %v14, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 5, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?g@n0@@YAHUS@1@@Z"(i8 %a0) {
L0:
  %v16 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v16, align 1
  ret i32 2
}

define dso_local i32 @"?h@n0@@YAHAEB_N@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t3
}

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  ret void
}

define dso_local zeroext i1 @"?f5@n0@@YA_NXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  ret i1 true
}

define dso_local i32 @"?g106@n0@@YAHAEAPEBH@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  ret i32 1
}

define dso_local i32 @"?g106@n0@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v41 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v41, align 1
  ret i32 2
}

define dso_local i32 @"?g115@n0@@YAHUS@1@@Z"(i8 %a0) {
L0:
  %v43 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v76 = alloca i32, align 4
  store i32 7, ptr %v76, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v76, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v76, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v76, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v76, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v76, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v76, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v76, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v76, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v76, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v76, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v76, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v76, align 4
  %t18 = call i32 @"?t1@n1@@YAHXZ"()
  %t19 = load i32, ptr %v76, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v76, align 4
  %t21 = call i32 @"?t2@n1@@YAHXZ"()
  %t22 = load i32, ptr %v76, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v76, align 4
  %t24 = call i32 @"?t3@n1@@YAHXZ"()
  %t25 = load i32, ptr %v76, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v76, align 4
  %t27 = call i32 @"?t4@n1@@YAHXZ"()
  %t28 = load i32, ptr %v76, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v76, align 4
  %t30 = load i32, ptr %v76, align 4
  %t31 = and i32 %t30, 2147483647
  ret i32 %t31
}

define internal void @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  ret void
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@n0@@YAH_N@Z"(i1 zeroext true)
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v72 = alloca i32, align 4
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  store i32 %a1, ptr %v73, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v73, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.5"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  ret void
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v21 = alloca i8, align 1
  %v22 = alloca i32, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v21, align 1
  %t1 = load i8, ptr %v21, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v22, align 4
  br i1 true, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v22, align 4
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v22, align 4
  br label %L2
L2:
  %t6 = icmp ne ptr @"lambda.4.invoke", null
  %t7 = xor i1 %t6, true
  br i1 %t7, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t8 = phi i32 [ 4, %L3 ], [ 0, %L4 ]
  %t9 = load i32, ptr %v22, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v22, align 4
  %t11 = xor i1 true, true
  br i1 %t11, label %L6, label %L7
L6:
  br label %L8
L7:
  br label %L8
L8:
  %t12 = phi i32 [ 8, %L6 ], [ 16, %L7 ]
  %t13 = load i32, ptr %v22, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v22, align 4
  br i1 true, label %L9, label %L10
L9:
  br label %L10
L10:
  %t15 = phi i1 [ false, %L8 ], [ true, %L9 ]
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 32
  %t18 = load i32, ptr %v22, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v22, align 4
  %t20 = load i32, ptr %v22, align 4
  ret i32 %t20
}

define internal void @"lambda.7"(ptr %closure) {
L0:
  ret void
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %m1, align 1
  %t1 = call i32 @"?h@n0@@YAHAEB_N@Z"(ptr %m1)
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  ret i32 %t0
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  %v29 = alloca i8, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v29, align 1
  %t1 = call i32 @"?g@n0@@YAH_N@Z"(i1 zeroext true)
  %t2 = load i8, ptr %v29, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  br i1 true, label %L1, label %L2
L1:
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ true, %L1 ]
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  br i1 true, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t11 = phi i32 [ 1000, %L3 ], [ 0, %L4 ]
  %t12 = add nsw i32 %t10, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define internal void @"lambda.9"(ptr %closure) {
L0:
  ret void
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca [2 x i8], align 1
  %t0 = call ptr @"??0M@n0@@QEAA@XZ"(ptr %v37)
  call void @llvm.memset.p0.i64(ptr align 1 %v38, i8 0, i64 2, i1 false)
  %t1 = icmp ne ptr @"lambda.9.invoke", null
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v38, align 1
  %t3 = call zeroext i1 @"?f5@n0@@YA_NXZ"()
  %t4 = load i8, ptr %v37, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 10
  %t8 = zext i1 %t3 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = sext i32 0 to i64
  %t11 = getelementptr inbounds i8, ptr %v38, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t9, %t15
  %t17 = sext i32 1 to i64
  %t18 = getelementptr inbounds i8, ptr %v38, i64 %t17
  %t19 = load i8, ptr %t18, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t16, %t22
  ret i32 %t23
}

define internal void @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  ret void
}

define internal void @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  ret void
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g106@n0@@YAH_N@Z"(i1 zeroext true)
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"?gTI@n0@@3HA", align 4
  %t3 = call i32 @"??$g115@H@n0@@YAH_NH@Z"(i1 zeroext true, i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
  ret i32 %t0
}

define internal i32 @"?t1@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v61 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v61, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  ret i32 %t0
}

define internal i32 @"?t2@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v64 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v64, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  ret i32 %t0
}

define internal i32 @"?t3@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v67 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v67, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  ret i32 %t0
}

define internal i32 @"?t4@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v70 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v70, ptr align 1 %m0, i64 1, i1 false)
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  br label %L5
L5:
  %t1 = phi i1 [ false, %L3 ], [ true, %L4 ]
  %t2 = zext i1 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal void @"lambda.16"(ptr %closure) {
L0:
  ret void
}

define linkonce_odr dso_local ptr @"??0M@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$g115@H@n0@@YAH_NH@Z"(i1 zeroext %a0, i32 %a1) comdat {
L0:
  %v46 = alloca i8, align 1
  %v47 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v46, align 1
  store i32 %a1, ptr %v47, align 4
  %t1 = load i8, ptr %v46, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 2, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

$"??$g115@H@n0@@YAH_NH@Z" = comdat any

define internal void @"lambda.4.invoke"() {
L0:
  call void @"lambda.4"(ptr null)
  ret void
}

define internal void @"lambda.9.invoke"() {
L0:
  call void @"lambda.9"(ptr null)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

