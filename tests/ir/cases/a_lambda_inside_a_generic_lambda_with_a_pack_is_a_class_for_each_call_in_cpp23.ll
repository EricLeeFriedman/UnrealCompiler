target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 4 to i32
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca i32, align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = call i32 @"??$first@H$$V@@YAHH@Z"(i32 %t0)
  store i32 %t1, ptr %v20, align 4
  store ptr %v20, ptr %m0, align 8
  %t2 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = trunc i64 1 to i32
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca i8, align 1
  %v43 = alloca i32, align 4
  %v20 = alloca i8, align 1
  store i8 %a0, ptr %v42, align 1
  store i32 %a1, ptr %v43, align 4
  %t0 = load i8, ptr %v42, align 1
  %t1 = load i32, ptr %v43, align 4
  %t2 = call i8 @"??$first@DH@@YADDH@Z"(i8 %t0, i32 %t1)
  store i8 %t2, ptr %v20, align 1
  store ptr %v20, ptr %m0, align 8
  %t3 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t3
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = trunc i64 8 to i32
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.5"(ptr %closure, double %a0, i8 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca double, align 8
  %v43 = alloca i8, align 1
  %v20 = alloca double, align 8
  store double %a0, ptr %v42, align 8
  store i8 %a1, ptr %v43, align 1
  %t0 = load double, ptr %v42, align 8
  %t1 = load i8, ptr %v43, align 1
  %t2 = call double @"??$first@ND@@YANND@Z"(double %t0, i8 %t1)
  store double %t2, ptr %v20, align 8
  store ptr %v20, ptr %m0, align 8
  %t3 = call i32 @"lambda.6"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?run1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v18, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v18, i32 1)
  %t1 = call i32 @"lambda.3"(ptr %v18, i8 97, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.5"(ptr %v18, double 0x4000000000000000, i8 97)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 4 to i32
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  store i32 %t0, ptr %v25, align 4
  store ptr %v25, ptr %m0, align 8
  %t1 = call i32 @"lambda.11"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = call i32 @"??$first@H$$V@@YAHH@Z"(i32 %t0)
  %t2 = call i32 @"lambda.10"(ptr %m0, i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = trunc i64 1 to i32
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.14"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v24 = alloca i8, align 1
  %v25 = alloca i8, align 1
  store i8 %a0, ptr %v24, align 1
  %t0 = load i8, ptr %v24, align 1
  store i8 %t0, ptr %v25, align 1
  store ptr %v25, ptr %m0, align 8
  %t1 = call i32 @"lambda.15"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.12"(ptr %closure, i8 %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v42 = alloca i8, align 1
  %v43 = alloca i32, align 4
  store i8 %a0, ptr %v42, align 1
  store i32 %a1, ptr %v43, align 4
  %t0 = load i8, ptr %v42, align 1
  %t1 = load i32, ptr %v43, align 4
  %t2 = call i8 @"??$first@DH@@YADDH@Z"(i8 %t0, i32 %t1)
  %t3 = call i32 @"lambda.14"(ptr %m0, i8 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = trunc i64 8 to i32
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.18"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v24 = alloca double, align 8
  %v25 = alloca double, align 8
  store double %a0, ptr %v24, align 8
  %t0 = load double, ptr %v24, align 8
  store double %t0, ptr %v25, align 8
  store ptr %v25, ptr %m0, align 8
  %t1 = call i32 @"lambda.19"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.16"(ptr %closure, double %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v42 = alloca double, align 8
  %v43 = alloca i8, align 1
  store double %a0, ptr %v42, align 8
  store i8 %a1, ptr %v43, align 1
  %t0 = load double, ptr %v42, align 8
  %t1 = load i8, ptr %v43, align 1
  %t2 = call double @"??$first@ND@@YANND@Z"(double %t0, i8 %t1)
  %t3 = call i32 @"lambda.18"(ptr %m0, double %t2)
  ret i32 %t3
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v22, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.8"(ptr %v22, i32 1)
  %t1 = call i32 @"lambda.12"(ptr %v22, i8 97, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.16"(ptr %v22, double 0x4000000000000000, i8 97)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 4 to i32
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$first@H$$V@@YAHH@Z"(i32 %t1)
  store i32 %t2, ptr %v29, align 4
  store ptr %v29, ptr %m0, align 8
  %t3 = call i32 @"lambda.23"(ptr %m0)
  ret i32 %t3
}

define internal i32 @"lambda.21"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  store ptr %v42, ptr %m0, align 8
  %t0 = call i32 @"lambda.22"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.26"(ptr %closure) {
L0:
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = trunc i64 1 to i32
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.25"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v29 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v42, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v43, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i8 @"??$first@DH@@YADDH@Z"(i8 %t1, i32 %t3)
  store i8 %t4, ptr %v29, align 1
  store ptr %v29, ptr %m0, align 8
  %t5 = call i32 @"lambda.26"(ptr %m0)
  ret i32 %t5
}

define internal i32 @"lambda.24"(ptr %closure, i8 %a0, i32 %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v42 = alloca i8, align 1
  %v43 = alloca i32, align 4
  store i8 %a0, ptr %v42, align 1
  store i32 %a1, ptr %v43, align 4
  store ptr %v42, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v43, ptr %t0, align 8
  %t1 = call i32 @"lambda.25"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.29"(ptr %closure) {
L0:
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = trunc i64 8 to i32
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.28"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v29 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v42, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v43, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = call double @"??$first@ND@@YANND@Z"(double %t1, i8 %t3)
  store double %t4, ptr %v29, align 8
  store ptr %v29, ptr %m0, align 8
  %t5 = call i32 @"lambda.29"(ptr %m0)
  ret i32 %t5
}

define internal i32 @"lambda.27"(ptr %closure, double %a0, i8 %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v42 = alloca double, align 8
  %v43 = alloca i8, align 1
  store double %a0, ptr %v42, align 8
  store i8 %a1, ptr %v43, align 1
  store ptr %v42, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v43, ptr %t0, align 8
  %t1 = call i32 @"lambda.28"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?run4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.21"(ptr %v27, i32 1)
  %t1 = call i32 @"lambda.24"(ptr %v27, i8 97, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.27"(ptr %v27, double 0x4000000000000000, i8 97)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.32"(ptr %closure) {
L0:
  %v34 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v34, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v32, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 4 to i32
  %t3 = mul nsw i32 %t1, %t2
  %t4 = trunc i64 4 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.31"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v32 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = call i32 @"??$first@H$$V@@YAHH@Z"(i32 %t0)
  store i32 %t1, ptr %v34, align 4
  store ptr %v34, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v32, ptr %t2, align 8
  %t3 = call i32 @"lambda.32"(ptr %m0)
  ret i32 %t3
}

define internal i32 @"lambda.34"(ptr %closure) {
L0:
  %v34 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v34, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v32, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = trunc i64 1 to i32
  %t4 = mul nsw i32 %t2, %t3
  %t5 = trunc i64 4 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.33"(ptr %closure, i32 %a0, i8 %a1, i32 %a2) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v32 = alloca i32, align 4
  %v42 = alloca i8, align 1
  %v43 = alloca i32, align 4
  %v34 = alloca i8, align 1
  store i32 %a0, ptr %v32, align 4
  store i8 %a1, ptr %v42, align 1
  store i32 %a2, ptr %v43, align 4
  %t0 = load i8, ptr %v42, align 1
  %t1 = load i32, ptr %v43, align 4
  %t2 = call i8 @"??$first@DH@@YADDH@Z"(i8 %t0, i32 %t1)
  store i8 %t2, ptr %v34, align 1
  store ptr %v34, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v32, ptr %t3, align 8
  %t4 = call i32 @"lambda.34"(ptr %m0)
  ret i32 %t4
}

define internal i32 @"lambda.36"(ptr %closure) {
L0:
  %v34 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v34, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v32, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = trunc i64 8 to i32
  %t4 = mul nsw i32 %t2, %t3
  %t5 = trunc i64 4 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.35"(ptr %closure, i32 %a0, double %a1, i8 %a2) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v32 = alloca i32, align 4
  %v42 = alloca double, align 8
  %v43 = alloca i8, align 1
  %v34 = alloca double, align 8
  store i32 %a0, ptr %v32, align 4
  store double %a1, ptr %v42, align 8
  store i8 %a2, ptr %v43, align 1
  %t0 = load double, ptr %v42, align 8
  %t1 = load i8, ptr %v43, align 1
  %t2 = call double @"??$first@ND@@YANND@Z"(double %t0, i8 %t1)
  store double %t2, ptr %v34, align 8
  store ptr %v34, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v32, ptr %t3, align 8
  %t4 = call i32 @"lambda.36"(ptr %m0)
  ret i32 %t4
}

define dso_local i32 @"?run5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v31, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.31"(ptr %v31, i32 1, i32 1)
  %t1 = call i32 @"lambda.33"(ptr %v31, i32 1, i8 97, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.35"(ptr %v31, i32 1, double 0x4000000000000000, i8 97)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.39"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i64 4 to i32
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.38"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = call i32 @"??$first@H$$V@@YAHH@Z"(i32 %t0)
  store i32 %t1, ptr %v39, align 4
  store ptr %v39, ptr %m0, align 8
  %t2 = call i32 @"lambda.39"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.41"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = trunc i64 1 to i32
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.40"(ptr %closure, i8 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca i8, align 1
  %v43 = alloca i32, align 4
  %v39 = alloca i8, align 1
  store i8 %a0, ptr %v42, align 1
  store i32 %a1, ptr %v43, align 4
  %t0 = load i8, ptr %v42, align 1
  %t1 = load i32, ptr %v43, align 4
  %t2 = call i8 @"??$first@DH@@YADDH@Z"(i8 %t0, i32 %t1)
  store i8 %t2, ptr %v39, align 1
  store ptr %v39, ptr %m0, align 8
  %t3 = call i32 @"lambda.41"(ptr %m0)
  ret i32 %t3
}

define internal i32 @"lambda.43"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = trunc i64 8 to i32
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.42"(ptr %closure, double %a0, i8 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca double, align 8
  %v43 = alloca i8, align 1
  %v39 = alloca double, align 8
  store double %a0, ptr %v42, align 8
  store i8 %a1, ptr %v43, align 1
  %t0 = load double, ptr %v42, align 8
  %t1 = load i8, ptr %v43, align 1
  %t2 = call double @"??$first@ND@@YANND@Z"(double %t0, i8 %t1)
  store double %t2, ptr %v39, align 8
  store ptr %v39, ptr %m0, align 8
  %t3 = call i32 @"lambda.43"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?run6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v36, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.38"(ptr %v36, i32 1)
  %t1 = call i32 @"lambda.40"(ptr %v36, i8 97, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.42"(ptr %v36, double 0x4000000000000000, i8 97)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run1@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1
  %t2 = add nsw i32 0, %t1
  %t3 = call i32 @"?run2@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?run4@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 3
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?run5@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 4
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?run6@@YAHXZ"()
  %t13 = mul nsw i32 %t12, 5
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"??$first@H$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  ret i32 %t0
}

$"??$first@H$$V@@YAHH@Z" = comdat any

define linkonce_odr dso_local i8 @"??$first@DH@@YADDH@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v13 = alloca i8, align 1
  %v42 = alloca i32, align 4
  store i8 %a0, ptr %v13, align 1
  store i32 %a1, ptr %v42, align 4
  %t0 = load i8, ptr %v13, align 1
  ret i8 %t0
}

$"??$first@DH@@YADDH@Z" = comdat any

define linkonce_odr dso_local double @"??$first@ND@@YANND@Z"(double %a0, i8 %a1) comdat {
L0:
  %v13 = alloca double, align 8
  %v42 = alloca i8, align 1
  store double %a0, ptr %v13, align 8
  store i8 %a1, ptr %v42, align 1
  %t0 = load double, ptr %v13, align 8
  ret double %t0
}

$"??$first@ND@@YANND@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

