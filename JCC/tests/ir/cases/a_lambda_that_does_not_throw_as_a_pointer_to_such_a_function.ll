target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = internal global i32 0, align 4

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v54 = alloca [24 x i8], align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v60 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  %v64 = alloca i32, align 4
  store ptr %v54, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %v55, align 8
  call void @"??$begin@UNoted@@@@YAXPEAU?$Shared@UNoted@@@@@Z"(ptr %t2)
  %t3 = load ptr, ptr %v55, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %v55, align 8
  call void %t4(ptr %t5)
  store ptr @"lambda.2.invoke", ptr %v56, align 8
  store ptr @"lambda.3.invoke", ptr %v58, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v60, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v62, ptr align 1 %m3, i64 1, i1 false)
  %t6 = load i32, ptr @"?ended@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v56, align 8
  %t9 = call i32 %t8(i32 1)
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr %v58, align 8
  %t12 = call i32 %t11(i32 1)
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v64, align 4
  %t14 = load i32, ptr %v64, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = call i32 @"?call_quiet@@YAHP6AHH@_E@Z"(ptr @"lambda.0.invoke")
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"?call_loud@@YAHP6AHH@Z@Z"(ptr @"lambda.0.invoke")
  %t19 = add nsw i32 %t17, %t18
  %t20 = call i32 @"?call_loud@@YAHP6AHH@Z@Z"(ptr @"lambda.1.invoke")
  %t21 = add nsw i32 %t19, %t20
  %t22 = call i32 @"?which@@YAHP6AHH@_E@Z"(ptr @"lambda.0.invoke")
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v64, align 4
  %t24 = load i32, ptr %v64, align 4
  %t25 = mul nsw i32 %t24, 16
  %t26 = zext i1 true to i32
  %t27 = add nsw i32 %t25, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 2, %t28
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 4, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 true to i32
  %t35 = mul nsw i32 8, %t34
  %t36 = add nsw i32 %t33, %t35
  ret i32 %t36
}

define internal void @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  call void @"??1Noted@@QEAA@XZ"(ptr %t1)
  ret void
}

define internal void @"??$begin@UNoted@@@@YAXPEAU?$Shared@UNoted@@@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  store ptr @"lambda.4.invoke", ptr %t0, align 8
  ret void
}

define internal i32 @"?call_quiet@@YAHP6AHH@_E@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define internal i32 @"?call_loud@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call i32 %t0(i32 2)
  ret i32 %t1
}

define internal i32 @"?which@@YAHP6AHH@_E@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 1
}

define linkonce_odr dso_local void @"??1Noted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Noted@@QEAA@XZ" = comdat any

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.3.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

define internal void @"lambda.4.invoke"(ptr %a0) {
L0:
  call void @"lambda.4"(ptr null, ptr %a0)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

