target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  ret i32 3
}

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v12 = alloca [1 x i8], align 1
  %v14 = alloca i32, align 4
  %v15 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v12, ptr align 1 %m0, i64 1, i1 false)
  store i32 0, ptr %v14, align 4
  store ptr %v14, ptr %v15, align 8
  %t0 = call i32 @"lambda.1"(ptr %v12, ptr %v15)
  ret i32 %t0
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v24 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v24, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret i32 1
}

define internal i32 @"lambda.8"(ptr %closure, double %a0) {
L0:
  %v42 = alloca double, align 8
  store double %a0, ptr %v42, align 8
  ret i32 3
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  ret i32 3
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v39 = alloca [2 x i8], align 1
  %v44 = alloca [3 x i32], align 4
  %v46 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 12, i1 false)
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call i32 @"lambda.7"(ptr %v39, ptr %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = getelementptr inbounds i8, ptr %v39, i64 1
  %t4 = call i32 @"lambda.8"(ptr %t3, double 0x3FF0000000000000)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = getelementptr inbounds i8, ptr %v39, i64 1
  %t8 = call i32 @"lambda.9"(ptr %t7, i32 1)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = zext i1 true to i32
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  ret i32 1
}

define internal i32 @"lambda.14"(ptr %closure, ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  ret i32 2
}

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  ret i32 3
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v53 = alloca [2 x i8], align 1
  %t0 = call i32 @"lambda.13"(ptr %v53, i32 0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = getelementptr inbounds i8, ptr %v53, i64 1
  %t3 = call i32 @"lambda.14"(ptr %t2, ptr @"?f@S@@QEAAJD@Z")
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = getelementptr inbounds i8, ptr %v53, i64 2
  %t7 = call i32 @"lambda.15"(ptr %t6, i32 1)
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"lambda.18"(ptr %closure, ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  ret i32 2
}

define internal i32 @"lambda.19"(ptr %closure, ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  ret i32 1
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v59 = alloca [1 x i8], align 1
  %v62 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  store ptr null, ptr %v62, align 8
  store i32 0, ptr %v63, align 4
  %t0 = getelementptr inbounds i8, ptr %v59, i64 1
  %t1 = call i32 @"lambda.18"(ptr %t0, ptr %v62)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"lambda.19"(ptr %v59, ptr %v63)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.22"(ptr %closure, ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  ret i32 1
}

define internal i32 @"lambda.23"(ptr %closure, ptr %a0) {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  ret i32 2
}

define internal i32 @"lambda.24"(ptr %closure, ptr %a0) {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  ret i32 2
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v65 = alloca [1 x i8], align 1
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  store ptr null, ptr %v68, align 8
  store ptr null, ptr %v69, align 8
  store i32 0, ptr %v70, align 4
  %t0 = call i32 @"lambda.22"(ptr %v65, ptr %v68)
  %t1 = mul nsw i32 %t0, 100
  %t2 = getelementptr inbounds i8, ptr %v65, i64 1
  %t3 = call i32 @"lambda.23"(ptr %t2, ptr %v69)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = getelementptr inbounds i8, ptr %v65, i64 1
  %t7 = call i32 @"lambda.24"(ptr %t6, ptr %v70)
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"lambda.27"(ptr %closure, ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  ret i32 2
}

define internal i32 @"lambda.28"(ptr %closure, ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  ret i32 2
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v72 = alloca [1 x i8], align 1
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  store ptr null, ptr %v75, align 8
  store ptr null, ptr %v76, align 8
  %t0 = getelementptr inbounds i8, ptr %v72, i64 1
  %t1 = call i32 @"lambda.27"(ptr %t0, ptr %v75)
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v72, i64 1
  %t4 = call i32 @"lambda.28"(ptr %t3, ptr %v76)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca i32, align 4
  store i32 0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v78, align 4
  %t4 = load i32, ptr %v78, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v78, align 4
  %t8 = load i32, ptr %v78, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v78, align 4
  %t12 = load i32, ptr %v78, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v78, align 4
  %t16 = load i32, ptr %v78, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v78, align 4
  %t20 = load i32, ptr %v78, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v78, align 4
  %t24 = load i32, ptr %v78, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v78, align 4
  %t28 = load i32, ptr %v78, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_h@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v78, align 4
  %t32 = load i32, ptr %v78, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"?f@S@@QEAAJD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v50, align 1
  ret i32 0
}

$"?f@S@@QEAAJD@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

