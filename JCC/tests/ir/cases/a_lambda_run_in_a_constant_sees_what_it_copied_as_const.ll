target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?constants@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = icmp eq i32 246, 246
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = icmp eq i32 666, 666
  br label %L2
L2:
  %t2 = phi i1 [ false, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L3, label %L4
L3:
  %t3 = icmp eq i32 66, 66
  br label %L4
L4:
  %t4 = phi i1 [ false, %L2 ], [ %t3, %L3 ]
  br i1 %t4, label %L5, label %L6
L5:
  %t5 = icmp eq i32 66, 66
  br label %L6
L6:
  %t6 = phi i1 [ false, %L4 ], [ %t5, %L5 ]
  br i1 %t6, label %L7, label %L8
L7:
  %t7 = icmp eq i32 56, 56
  br label %L8
L8:
  %t8 = phi i1 [ false, %L6 ], [ %t7, %L7 ]
  br i1 %t8, label %L9, label %L10
L9:
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t9 = call i32 @"?copy@M@@QEAAHXZ"(ptr %m0)
  %t10 = icmp eq i32 %t9, 622
  br label %L10
L10:
  %t11 = phi i1 [ false, %L8 ], [ %t10, %L9 ]
  br i1 %t11, label %L11, label %L12
L11:
  %t12 = icmp eq i32 511, 511
  br label %L12
L12:
  %t13 = phi i1 [ false, %L10 ], [ %t12, %L11 ]
  %t14 = zext i1 %t13 to i32
  ret i32 %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %t0 = call i32 @"?constants@@YAHXZ"()
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 4, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?members@@YAHUQ@@@Z"(i32 %t1)
  %t3 = icmp eq i32 %t2, 246
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = add nsw i32 %t0, %t5
  %t7 = call i32 @"?reference@@YAHH@Z"(i32 4)
  %t8 = icmp eq i32 %t7, 666
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 %t9, 4
  %t11 = add nsw i32 %t6, %t10
  %t12 = call i32 @"?elements@@YAHH@Z"(i32 4)
  %t13 = icmp eq i32 %t12, 66
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 8
  %t16 = add nsw i32 %t11, %t15
  %t17 = call i32 @"?parts@@YAHH@Z"(i32 4)
  %t18 = icmp eq i32 %t17, 66
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 16
  %t21 = add nsw i32 %t16, %t20
  %t22 = call i32 @"?of_mutable@@YAHH@Z"(i32 4)
  %t23 = icmp eq i32 %t22, 56
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 32
  %t26 = add nsw i32 %t21, %t25
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 4, ptr %m1, align 4
  %t27 = call i32 @"?copy@M@@QEAAHXZ"(ptr %m1)
  %t28 = icmp eq i32 %t27, 622
  %t29 = zext i1 %t28 to i32
  %t30 = mul nsw i32 %t29, 64
  %t31 = add nsw i32 %t26, %t30
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 4, ptr %m2, align 4
  %t32 = call i32 @"?same@M@@QEAAHXZ"(ptr %m2)
  %t33 = icmp eq i32 %t32, 511
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 128
  %t36 = add nsw i32 %t31, %t35
  ret i32 %t36
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %v63, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = call i32 @"?h@@YAHAEBH@Z"(ptr %t1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = call i32 @"?own@M@@QEBAHXZ"(ptr %t4)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = call i32 @"?own@M@@QEBAHXZ"(ptr %t8)
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?copy@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t1
}

$"?copy@M@@QEAAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v34 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call i32 @"??BQ@@QEBAHXZ"(ptr %t0)
  store i32 %t1, ptr %v36, align 4
  %t2 = load ptr, ptr %v34, align 8
  %t3 = call i32 @"?get@Q@@QEBAHXZ"(ptr %t2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = load ptr, ptr %v34, align 8
  %t6 = call i32 @"??AQ@@QEBAHH@Z"(ptr %t5, i32 1)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = load i32, ptr %v36, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?members@@YAHUQ@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v34, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v34, i64 4, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t0
}

$"?members@@YAHUQ@@@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  store ptr %t0, ptr %v39, align 8
  %t1 = load ptr, ptr %v37, align 8
  store ptr %t1, ptr %v40, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = call i32 @"?h@@YAHAEBH@Z"(ptr %t2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = load ptr, ptr %v40, align 8
  %t6 = call i32 @"?hp@@YAHPEBH@Z"(ptr %t5)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %v37, align 8
  %t10 = call i32 @"?h@@YAHAEBH@Z"(ptr %t9)
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"?reference@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t1
}

$"?reference@@YAHH@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  store i32 0, ptr %v44, align 4
  %t0 = load ptr, ptr %v43, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v45, align 8
  %t6 = load i32, ptr %v44, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v45, align 8
  %t9 = call i32 @"?h@@YAHAEBH@Z"(ptr %t8)
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v44, align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store ptr %t12, ptr %m0, align 8
  br label %L1
L4:
  %t13 = load i32, ptr %v44, align 4
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?elements@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v41 = alloca i32, align 4
  %v43 = alloca [2 x i32], align 4
  store i32 %a0, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v41, align 4
  store i32 %t0, ptr %v43, align 4
  %t1 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v43, i64 8, i1 false)
  %t2 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t2
}

$"?elements@@YAHH@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  store ptr %t0, ptr %v49, align 8
  %t1 = load ptr, ptr %v49, align 8
  store ptr %t1, ptr %v50, align 8
  %t2 = load ptr, ptr %v49, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store ptr %t3, ptr %v51, align 8
  %t4 = load ptr, ptr %v50, align 8
  %t5 = call i32 @"?h@@YAHAEBH@Z"(ptr %t4)
  %t6 = mul nsw i32 %t5, 10
  %t7 = load ptr, ptr %v51, align 8
  %t8 = call i32 @"?h@@YAHAEBH@Z"(ptr %t7)
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?parts@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v46 = alloca i32, align 4
  %v48 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v46, align 4
  store i32 %t0, ptr %v48, align 4
  %t1 = getelementptr inbounds i8, ptr %v48, i64 4
  store i32 2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v48, i64 8, i1 false)
  %t2 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t2
}

$"?parts@@YAHH@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v52 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  store ptr %t0, ptr %v55, align 8
  %t1 = load ptr, ptr %v55, align 8
  %t2 = call i32 @"?h@@YAHAEBH@Z"(ptr %t1)
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  store ptr %t0, ptr %v54, align 8
  %t1 = load ptr, ptr %v54, align 8
  %t2 = call i32 @"?h@@YAHAEAH@Z"(ptr %t1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v52, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %m0, align 4
  %t6 = call i32 @"lambda.6"(ptr %m0)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?of_mutable@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t1
}

$"?of_mutable@@YAHH@Z" = comdat any

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %v64, align 8
  %t1 = load ptr, ptr %v64, align 8
  %t2 = call i32 @"?h@@YAHAEAH@Z"(ptr %t1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = call i32 @"?own@M@@QEAAHXZ"(ptr %t4)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = call i32 @"?own@M@@QEAAHXZ"(ptr %t8)
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?same@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.7"(ptr %m0)
  ret i32 %t1
}

$"?same@M@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 6
}

$"?h@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?own@M@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?own@M@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BQ@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"??BQ@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Q@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?get@Q@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??AQ@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  ret i32 4
}

$"??AQ@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?hp@@YAHPEBH@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 6
}

$"?hp@@YAHPEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  ret i32 5
}

$"?h@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?own@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?own@M@@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

