target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca [8 x i8], align 8
  store i32 1, ptr %v41, align 4
  store ptr %v41, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v42, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v45 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca [8 x i8], align 8
  store i32 1, ptr %v45, align 4
  store ptr %v45, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v49 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v49 = alloca i32, align 4
  %v50 = alloca [8 x i8], align 8
  store i32 1, ptr %v49, align 4
  store ptr %v49, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v50, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v53 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [8 x i8], align 8
  store i32 1, ptr %v53, align 4
  store ptr %v53, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v54, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v57 = alloca i32, align 4
  %v58 = alloca [8 x i8], align 8
  store i32 1, ptr %v57, align 4
  store ptr %v57, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v58, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v61 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v61 = alloca i32, align 4
  %v62 = alloca [8 x i8], align 8
  store i32 1, ptr %v61, align 4
  store ptr %v61, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v65 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v65 = alloca i32, align 4
  %v66 = alloca [8 x i8], align 8
  store i32 1, ptr %v65, align 4
  store ptr %v65, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v66, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v69 = alloca i32, align 4
  %v70 = alloca [8 x i8], align 8
  store i32 1, ptr %v69, align 4
  store ptr %v69, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v70, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v73 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a9@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v73 = alloca i32, align 4
  %v74 = alloca [8 x i8], align 8
  store i32 1, ptr %v73, align 4
  store ptr %v73, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v74, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  %t1 = call i32 @"?a2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?a3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?a4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?a5@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?a6@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?a7@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?a8@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"?a9@@YAHXZ"()
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

