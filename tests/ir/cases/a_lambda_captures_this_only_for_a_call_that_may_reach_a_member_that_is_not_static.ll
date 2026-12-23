target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 7, ptr %v44, align 4
  %t0 = call i32 @"?b@A@@QEAAHXZ"(ptr %v44)
  store i32 %t0, ptr %v45, align 4
  %t1 = load i32, ptr %v45, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?seen@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal void @"lambda.6"(ptr %closure, double %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca double, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v32, align 8
  %t0 = load double, ptr %v32, align 8
  call void @"?f@A@@SAXN@Z"(double %t0)
  ret void
}

define internal void @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v32, align 4
  call void @"?f@A@@QEAAXH@Z"(ptr %t0, i32 %t1)
  ret void
}

define internal void @"lambda.8"(ptr %closure, double %a0) {
L0:
  %v34 = alloca double, align 8
  store double %a0, ptr %v34, align 8
  %t0 = load double, ptr %v34, align 8
  call void @"?g@A@@SAXN@Z"(double %t0)
  ret void
}

define internal void @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  call void @"?g@A@@SAXH@Z"(i32 %t0)
  ret void
}

define internal void @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  ret void
}

define internal void @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  call void @"?f@A@@SAXN@Z"(double 0x4003333333333333)
  ret void
}

define internal void @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?f@A@@QEAAXH@Z"(ptr %t0, i32 3)
  ret void
}

define internal void @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  call void @"?x@O@@SAXN@Z"(double 0x4003333333333333)
  ret void
}

define linkonce_odr dso_local i32 @"?b@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %v31 = alloca [8 x i8], align 8
  %v33 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v39 = alloca [8 x i8], align 8
  %v41 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v31, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i32, ptr %v30, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = icmp eq i64 8, 8
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v30, align 4
  call void @"lambda.6"(ptr %v31, double 0x0000000000000000)
  call void @"lambda.7"(ptr %v31, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v33, ptr align 1 %m1, i64 1, i1 false)
  %t6 = load i32, ptr %v30, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = icmp eq i64 1, 8
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v30, align 4
  call void @"lambda.8"(ptr %v33, double 0x0000000000000000)
  call void @"lambda.9"(ptr %v33, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v35, ptr align 1 %m2, i64 1, i1 false)
  %t11 = load i32, ptr %v30, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = icmp eq i64 1, 8
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v30, align 4
  call void @"lambda.10"(ptr %v35, i32 0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %m3, i64 1, i1 false)
  %t16 = load ptr, ptr %this.addr, align 8
  store ptr %t16, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v39, ptr align 8 %m4, i64 8, i1 false)
  %t17 = load i32, ptr %v30, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = icmp eq i64 1, 8
  %t20 = zext i1 %t19 to i32
  %t21 = add nsw i32 %t18, %t20
  store i32 %t21, ptr %v30, align 4
  %t22 = load i32, ptr %v30, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = icmp eq i64 8, 8
  %t25 = zext i1 %t24 to i32
  %t26 = add nsw i32 %t23, %t25
  store i32 %t26, ptr %v30, align 4
  call void @"lambda.11"(ptr %v37, i32 0)
  call void @"lambda.12"(ptr %v39, i32 0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 %m5, i64 1, i1 false)
  %t27 = load i32, ptr %v30, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = icmp eq i64 1, 8
  %t30 = zext i1 %t29 to i32
  %t31 = add nsw i32 %t28, %t30
  store i32 %t31, ptr %v30, align 4
  call void @"lambda.13"(ptr %v41, i32 0)
  %t32 = load i32, ptr %v30, align 4
  ret i32 %t32
}

$"?b@A@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?f@A@@SAXN@Z"(double %a0) comdat {
L0:
  %v23 = alloca double, align 8
  store double %a0, ptr %v23, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr @"?seen@@3HA", align 4
  ret void
}

$"?f@A@@SAXN@Z" = comdat any

define linkonce_odr dso_local void @"?f@A@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?seen@@3HA", align 4
  ret void
}

$"?f@A@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?g@A@@SAXN@Z"(double %a0) comdat {
L0:
  %v27 = alloca double, align 8
  store double %a0, ptr %v27, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = add nsw i32 %t0, 2000
  store i32 %t1, ptr @"?seen@@3HA", align 4
  ret void
}

$"?g@A@@SAXN@Z" = comdat any

define linkonce_odr dso_local void @"?g@A@@SAXH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?seen@@3HA", align 4
  ret void
}

$"?g@A@@SAXH@Z" = comdat any

define linkonce_odr dso_local void @"?x@O@@SAXN@Z"(double %a0) comdat {
L0:
  %v16 = alloca double, align 8
  store double %a0, ptr %v16, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = add nsw i32 %t0, 5
  store i32 %t1, ptr @"?seen@@3HA", align 4
  ret void
}

$"?x@O@@SAXN@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

