target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?shared@Holder@@2UValue@@B" = dso_local constant [4 x i8] c"\01\00\00\00", align 4

define dso_local void @"?make@@YA?AUHolder@@XZ"(ptr sret([16 x i8]) align 4 %ret) {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 2, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 7, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  ret void
}

define dso_local void @"?make_around@@YA?AUAround@@XZ"(ptr sret([16 x i8]) align 4 %ret) {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 2, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 7, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  ret void
}

define dso_local void @"?make_through@@YA?AUThrough@@XZ"(ptr sret([16 x i8]) align 4 %ret) {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 2, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 7, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  ret void
}

define dso_local i32 @"?on_named@@YAHAEAUHolder@@@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call i32 @"?get@Holder@@QEGAAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %v50, align 8
  %t3 = call i32 @"??AHolder@@QEGAAHH@Z"(ptr %t2, i32 0)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v50, align 8
  %t7 = call i32 @"??RHolder@@QEGAAHXZ"(ptr %t6)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v50, align 8
  %t11 = call i32 @"??7Holder@@QEGAAHXZ"(ptr %t10)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v50, align 8
  %t15 = call ptr @"??DHolder@@QEGAAAEAUValue@@XZ"(ptr %t14)
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t13, %t17
  %t19 = load ptr, ptr %v50, align 8
  %t20 = call ptr @"??CHolder@@QEGAAPEAUValue@@XZ"(ptr %t19)
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 100000
  %t23 = add nsw i32 %t18, %t22
  ret i32 %t23
}

define dso_local i32 @"?on_constant@@YAHAEBUHolder@@@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = call i32 @"?get@Holder@@QEGBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %v52, align 8
  %t3 = call i32 @"??AHolder@@QEGBAHH@Z"(ptr %t2, i32 0)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v52, align 8
  %t7 = call i32 @"??RHolder@@QEGBAHXZ"(ptr %t6)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v52, align 8
  %t11 = call i32 @"??7Holder@@QEGBAHXZ"(ptr %t10)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v52, align 8
  %t15 = call ptr @"??DHolder@@QEGBAAEBUValue@@XZ"(ptr %t14)
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t13, %t17
  %t19 = load ptr, ptr %v52, align 8
  %t20 = call ptr @"??CHolder@@QEGBAPEBUValue@@XZ"(ptr %t19)
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 100000
  %t23 = add nsw i32 %t18, %t22
  ret i32 %t23
}

define dso_local i32 @"?on_returned@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [16 x i8], align 4
  %m4 = alloca [16 x i8], align 4
  %m5 = alloca [16 x i8], align 4
  call void @"?make@@YA?AUHolder@@XZ"(ptr sret([16 x i8]) align 4 %m0)
  %t0 = call i32 @"?get@Holder@@QEGBAHXZ"(ptr %m0)
  call void @"?make@@YA?AUHolder@@XZ"(ptr sret([16 x i8]) align 4 %m1)
  %t1 = call i32 @"??AHolder@@QEGBAHH@Z"(ptr %m1, i32 0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  call void @"?make@@YA?AUHolder@@XZ"(ptr sret([16 x i8]) align 4 %m2)
  %t4 = call i32 @"??RHolder@@QEGBAHXZ"(ptr %m2)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  call void @"?make@@YA?AUHolder@@XZ"(ptr sret([16 x i8]) align 4 %m3)
  %t7 = call i32 @"??7Holder@@QEGBAHXZ"(ptr %m3)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  call void @"?make@@YA?AUHolder@@XZ"(ptr sret([16 x i8]) align 4 %m4)
  %t10 = call ptr @"??DHolder@@QEGBAAEBUValue@@XZ"(ptr %m4)
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t9, %t12
  call void @"?make@@YA?AUHolder@@XZ"(ptr sret([16 x i8]) align 4 %m5)
  %t14 = call ptr @"??CHolder@@QEGBAPEBUValue@@XZ"(ptr %m5)
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100000
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define dso_local i32 @"?on_moved@@YAHAEAUHolder@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 4
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = call i32 @"?get@Holder@@QEGBAHXZ"(ptr %t0)
  call void @"?make_around@@YA?AUAround@@XZ"(ptr sret([16 x i8]) align 4 %m0)
  %t2 = call i32 @"?get@Holder@@QEGBAHXZ"(ptr %m0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v55, align 8
  %t6 = call ptr @"??DHolder@@QEGBAAEBUValue@@XZ"(ptr %t5)
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define dso_local i32 @"?through_two@@YAHAEAUThrough@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = call ptr @"??CThrough@@QEGAAAEAUHolder@@XZ"(ptr %t0)
  %t2 = call ptr @"??CHolder@@QEGAAPEAUValue@@XZ"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  call void @"?make_through@@YA?AUThrough@@XZ"(ptr sret([16 x i8]) align 4 %m0)
  call void @"??CThrough@@QEGBA?AUHolder@@XZ"(ptr %m0, ptr sret([16 x i8]) align 4 %m1)
  %t4 = call ptr @"??CHolder@@QEGBAPEBUValue@@XZ"(ptr %m1)
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?over_all@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  store i32 0, ptr %v60, align 4
  call void @"?make@@YA?AUHolder@@XZ"(ptr sret([16 x i8]) align 4 %m0)
  %t0 = call ptr @"?begin@Holder@@QEGAAPEAHXZ"(ptr %m0)
  store ptr %t0, ptr %m1, align 8
  %t1 = call ptr @"?end@Holder@@QEGAAPEAHXZ"(ptr %m0)
  store ptr %t1, ptr %m2, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m1, align 8
  %t3 = load ptr, ptr %m2, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m1, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v61, align 4
  %t7 = load i32, ptr %v61, align 4
  %t8 = load i32, ptr %v60, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v60, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m1, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m1, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v60, align 4
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v63 = alloca [16 x i8], align 4
  %v64 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  store i32 2, ptr %v63, align 4
  %t0 = getelementptr inbounds i8, ptr %v63, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 7, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v63, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  store i32 2, ptr %v64, align 4
  %t3 = getelementptr inbounds i8, ptr %v64, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  store i32 7, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v64, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = call i32 @"?on_named@@YAHAEAUHolder@@@Z"(ptr %v63)
  %t7 = call i32 @"?on_constant@@YAHAEBUHolder@@@Z"(ptr %v63)
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?on_returned@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 5
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?on_moved@@YAHAEAUHolder@@@Z"(ptr %v63)
  %t14 = mul nsw i32 %t13, 7
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?through_two@@YAHAEAUThrough@@@Z"(ptr %v64)
  %t17 = mul nsw i32 %t16, 11
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?over_all@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 13
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"?get@Holder@@QEGAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?get@Holder@@QEGAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??AHolder@@QEGAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  ret i32 2
}

$"??AHolder@@QEGAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RHolder@@QEGAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??RHolder@@QEGAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??7Holder@@QEGAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??7Holder@@QEGAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??DHolder@@QEGAAAEAUValue@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??DHolder@@QEGAAAEAUValue@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??CHolder@@QEGAAPEAUValue@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??CHolder@@QEGAAPEAUValue@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Holder@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?get@Holder@@QEGBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??AHolder@@QEGBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  ret i32 1
}

$"??AHolder@@QEGBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RHolder@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??RHolder@@QEGBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??7Holder@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??7Holder@@QEGBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??DHolder@@QEGBAAEBUValue@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?shared@Holder@@2UValue@@B"
}

$"??DHolder@@QEGBAAEBUValue@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??CHolder@@QEGBAPEBUValue@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?shared@Holder@@2UValue@@B"
}

$"??CHolder@@QEGBAPEBUValue@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??CThrough@@QEGAAAEAUHolder@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??CThrough@@QEGAAAEAUHolder@@XZ" = comdat any

define linkonce_odr dso_local void @"??CThrough@@QEGBA?AUHolder@@XZ"(ptr %this, ptr sret([16 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 16, i1 false)
  ret void
}

$"??CThrough@@QEGBA?AUHolder@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@Holder@@QEGAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"?begin@Holder@@QEGAAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@Holder@@QEGAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  ret ptr %t4
}

$"?end@Holder@@QEGAAPEAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

