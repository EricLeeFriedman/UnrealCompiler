target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v75 = alloca [8 x i8], align 4
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  store i32 3, ptr %v75, align 4
  %t0 = getelementptr inbounds i8, ptr %v75, i64 4
  store i32 7, ptr %t0, align 4
  %t1 = call i32 @"?b@A@@QEAAHXZ"(ptr %v75)
  store i32 %t1, ptr %v76, align 4
  %t2 = call i32 @"?others@A@@QEAAHN@Z"(ptr %v75, double 0x3FF0000000000000)
  store i32 %t2, ptr %v77, align 4
  %t3 = call i32 @"?in_static@A@@SAHXZ"()
  store i32 %t3, ptr %v78, align 4
  %t4 = load i32, ptr %v76, align 4
  %t5 = load i32, ptr %v77, align 4
  %t6 = mul nsw i32 %t5, 7
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v78, align 4
  %t9 = mul nsw i32 %t8, 13
  %t10 = add nsw i32 %t7, %t9
  %t11 = mul nsw i32 %t10, 100000
  %t12 = load i32, ptr @"?seen@@3HA", align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define internal void @"lambda.6"(ptr %closure, double %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca double, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v63, align 8
  %t0 = load double, ptr %v63, align 8
  call void @"?f@A@@SAXN@Z"(double %t0)
  ret void
}

define internal void @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v63, align 4
  call void @"?f@A@@QEAAXH@Z"(ptr %t0, i32 %t1)
  ret void
}

define internal void @"lambda.8"(ptr %closure, double %a0) {
L0:
  %v65 = alloca double, align 8
  store double %a0, ptr %v65, align 8
  %t0 = load double, ptr %v65, align 8
  call void @"?g@A@@SAXN@Z"(double %t0)
  ret void
}

define internal void @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  call void @"?g@A@@SAXH@Z"(i32 %t0)
  ret void
}

define internal void @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  ret void
}

define internal void @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  call void @"?f@A@@SAXN@Z"(double 0x4003333333333333)
  ret void
}

define internal void @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v71, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?f@A@@QEAAXH@Z"(ptr %t0, i32 3)
  ret void
}

define internal void @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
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
  %v61 = alloca i32, align 4
  %v62 = alloca [8 x i8], align 8
  %v64 = alloca [1 x i8], align 1
  %v66 = alloca [1 x i8], align 1
  %v68 = alloca [1 x i8], align 1
  %v70 = alloca [8 x i8], align 8
  %v72 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v61, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i32, ptr %v61, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = icmp eq i64 8, 8
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v61, align 4
  call void @"lambda.6"(ptr %v62, double 0x0000000000000000)
  call void @"lambda.7"(ptr %v62, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v64, ptr align 1 %m1, i64 1, i1 false)
  %t6 = load i32, ptr %v61, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = icmp eq i64 1, 8
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v61, align 4
  call void @"lambda.8"(ptr %v64, double 0x0000000000000000)
  call void @"lambda.9"(ptr %v64, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v66, ptr align 1 %m2, i64 1, i1 false)
  %t11 = load i32, ptr %v61, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = icmp eq i64 1, 8
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v61, align 4
  call void @"lambda.10"(ptr %v66, i32 0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v68, ptr align 1 %m3, i64 1, i1 false)
  %t16 = load ptr, ptr %this.addr, align 8
  store ptr %t16, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v70, ptr align 8 %m4, i64 8, i1 false)
  %t17 = load i32, ptr %v61, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = icmp eq i64 1, 8
  %t20 = zext i1 %t19 to i32
  %t21 = add nsw i32 %t18, %t20
  store i32 %t21, ptr %v61, align 4
  %t22 = load i32, ptr %v61, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = icmp eq i64 8, 8
  %t25 = zext i1 %t24 to i32
  %t26 = add nsw i32 %t23, %t25
  store i32 %t26, ptr %v61, align 4
  call void @"lambda.11"(ptr %v68, i32 0)
  call void @"lambda.12"(ptr %v70, i32 0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v72, ptr align 1 %m5, i64 1, i1 false)
  %t27 = load i32, ptr %v61, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = icmp eq i64 1, 8
  %t30 = zext i1 %t29 to i32
  %t31 = add nsw i32 %t28, %t30
  store i32 %t31, ptr %v61, align 4
  call void @"lambda.13"(ptr %v72, i32 0)
  %t32 = load i32, ptr %v61, align 4
  ret i32 %t32
}

$"?b@A@@QEAAHXZ" = comdat any

define internal void @"lambda.14"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load double, ptr %t0, align 8
  call void @"?f@A@@SAXN@Z"(double %t1)
  ret void
}

define internal void @"lambda.21"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v46, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load double, ptr %t0, align 8
  call void @"?f@A@@SAXN@Z"(double %t1)
  ret void
}

define internal void @"lambda.22"(ptr %closure, i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  store i32 %a0, ptr %v51, align 4
  store ptr null, ptr %v52, align 8
  ret void
}

define internal void @"lambda.23"(ptr %closure, i32 %a0) {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  ret void
}

define internal void @"lambda.24"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?h@B@@QEAAXH@Z"(ptr %t0, i32 1)
  ret void
}

define internal void @"lambda.25"(ptr %closure, i32 %a0) {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  call void @"?h@B@@SAXN@Z"(double 0x3FF0000000000000)
  ret void
}

define internal void @"lambda.26"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v60, align 4
  call void @"?h@B@@QEAAXH@Z"(ptr %t0, i32 %t1)
  ret void
}

define linkonce_odr dso_local i32 @"?others@A@@QEAAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v39 = alloca double, align 8
  %v45 = alloca i32, align 4
  %v46 = alloca double, align 8
  %v47 = alloca [8 x i8], align 8
  %v48 = alloca [8 x i8], align 8
  %v50 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  %v55 = alloca [8 x i8], align 8
  %v57 = alloca [1 x i8], align 1
  %v59 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v39, align 8
  store i32 0, ptr %v45, align 4
  store double 0x4000000000000000, ptr %v46, align 8
  store ptr %v39, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v47, ptr align 8 %m0, i64 8, i1 false)
  store ptr %v46, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v48, ptr align 8 %m1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v50, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v53, ptr align 1 %m3, i64 1, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v55, ptr align 8 %m4, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v57, ptr align 1 %m5, i64 1, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v59, ptr align 8 %m6, i64 8, i1 false)
  call void @"lambda.14"(ptr %v47)
  call void @"lambda.21"(ptr %v48, i32 0)
  call void @"lambda.22"(ptr %v50, i32 0)
  call void @"lambda.23"(ptr %v53, i32 0)
  call void @"lambda.24"(ptr %v55, i32 0)
  call void @"lambda.25"(ptr %v57, i32 0)
  call void @"lambda.26"(ptr %v59, i32 4)
  %t2 = load i32, ptr %v45, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = icmp eq i64 8, 8
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v45, align 4
  %t7 = load i32, ptr %v45, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = icmp eq i64 8, 8
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v45, align 4
  %t12 = load i32, ptr %v45, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = sext i32 1 to i64
  %t15 = icmp eq i64 1, %t14
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v45, align 4
  %t18 = load i32, ptr %v45, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = sext i32 1 to i64
  %t21 = icmp eq i64 1, %t20
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t19, %t22
  store i32 %t23, ptr %v45, align 4
  %t24 = load i32, ptr %v45, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = icmp eq i64 8, 8
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t25, %t27
  store i32 %t28, ptr %v45, align 4
  %t29 = load i32, ptr %v45, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = sext i32 1 to i64
  %t32 = icmp eq i64 1, %t31
  %t33 = zext i1 %t32 to i32
  %t34 = add nsw i32 %t30, %t33
  store i32 %t34, ptr %v45, align 4
  %t35 = load i32, ptr %v45, align 4
  %t36 = mul nsw i32 %t35, 10
  %t37 = icmp eq i64 8, 8
  %t38 = zext i1 %t37 to i32
  %t39 = add nsw i32 %t36, %t38
  store i32 %t39, ptr %v45, align 4
  %t40 = load i32, ptr %v45, align 4
  ret i32 %t40
}

$"?others@A@@QEAAHN@Z" = comdat any

define internal void @"lambda.29"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  call void @"?f@A@@SAXN@Z"(double 0x4003333333333333)
  ret void
}

define internal void @"lambda.28"(ptr %closure) {
L0:
  call void @"?f@A@@SAXN@Z"(double 0x3FF8000000000000)
  call void @"?g@A@@SAXH@Z"(i32 3)
  ret void
}

define linkonce_odr dso_local i32 @"?in_static@A@@SAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v42, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.29"(ptr %v42, i32 0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v44, ptr align 1 %m1, i64 1, i1 false)
  call void @"lambda.28"(ptr %v44)
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 1, %t0
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = sext i32 1 to i64
  %t5 = icmp eq i64 1, %t4
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?in_static@A@@SAHXZ" = comdat any

define linkonce_odr dso_local void @"?f@A@@SAXN@Z"(double %a0) comdat {
L0:
  %v32 = alloca double, align 8
  store double %a0, ptr %v32, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr @"?seen@@3HA", align 4
  ret void
}

$"?f@A@@SAXN@Z" = comdat any

define linkonce_odr dso_local void @"?f@A@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  %t5 = load i32, ptr @"?seen@@3HA", align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr @"?seen@@3HA", align 4
  ret void
}

$"?f@A@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?g@A@@SAXN@Z"(double %a0) comdat {
L0:
  %v36 = alloca double, align 8
  store double %a0, ptr %v36, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = add nsw i32 %t0, 2000
  store i32 %t1, ptr @"?seen@@3HA", align 4
  ret void
}

$"?g@A@@SAXN@Z" = comdat any

define linkonce_odr dso_local void @"?g@A@@SAXH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?seen@@3HA", align 4
  ret void
}

$"?g@A@@SAXH@Z" = comdat any

define linkonce_odr dso_local void @"?x@O@@SAXN@Z"(double %a0) comdat {
L0:
  %v18 = alloca double, align 8
  store double %a0, ptr %v18, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = add nsw i32 %t0, 5
  store i32 %t1, ptr @"?seen@@3HA", align 4
  ret void
}

$"?x@O@@SAXN@Z" = comdat any

define linkonce_odr dso_local void @"?h@B@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?seen@@3HA", align 4
  ret void
}

$"?h@B@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?h@B@@SAXN@Z"(double %a0) comdat {
L0:
  %v25 = alloca double, align 8
  store double %a0, ptr %v25, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = add nsw i32 %t0, 300
  store i32 %t1, ptr @"?seen@@3HA", align 4
  ret void
}

$"?h@B@@SAXN@Z" = comdat any

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

