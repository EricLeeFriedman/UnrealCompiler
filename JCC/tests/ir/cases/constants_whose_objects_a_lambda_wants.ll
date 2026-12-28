target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?cr@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  store i32 3, ptr %m0, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??$mx@H@@YAAEBHAEBH0@Z"(ptr %t0, ptr %m0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?ax1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v25 = alloca i32, align 4
  store i32 5, ptr %v25, align 4
  store ptr %v25, ptr %m0, align 8
  %t0 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  store ptr %t0, ptr %v28, align 8
  %t1 = load ptr, ptr %v28, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?ax2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v27 = alloca i32, align 4
  store i32 5, ptr %v27, align 4
  store ptr %v27, ptr %m0, align 8
  %t0 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  store ptr %t0, ptr %v31, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?ax3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  store i32 5, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %v34, align 8
  %t1 = load ptr, ptr %v34, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?ax4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v33 = alloca i32, align 4
  store i32 5, ptr %v33, align 4
  store ptr %v33, ptr %m0, align 8
  %t0 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @"??0Q@@QEAA@AEBH@Z"(ptr %v37, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v37, i64 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?ax5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca i32, align 4
  store i32 5, ptr %v36, align 4
  store ptr %v36, ptr %m0, align 8
  %t0 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call ptr @"??0Q@@QEAA@AEBH@Z"(ptr %v40, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v40, i64 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?ax6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca i32, align 4
  store i32 5, ptr %v39, align 4
  store ptr %v39, ptr %m0, align 8
  %t0 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  store ptr %t0, ptr %v43, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?ax7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca i32, align 4
  store i32 5, ptr %v42, align 4
  store ptr %v42, ptr %m0, align 8
  %t0 = call i32 @"lambda.6"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v45 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call i32 @"?cr@@YAHAEBH@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?ax8@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  store i32 5, ptr %v45, align 4
  store ptr %v45, ptr %m0, align 8
  %t0 = call i32 @"lambda.7"(ptr %m0)
  ret i32 %t0
}

define internal zeroext i1 @"lambda.8"(ptr %closure) {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v47, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v48, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %v48, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp eq ptr %t0, %t2
  ret i1 %t3
}

define dso_local i32 @"?ax9@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v47 = alloca i32, align 4
  %v48 = alloca ptr, align 8
  store i32 5, ptr %v47, align 4
  store ptr %v47, ptr %v48, align 8
  store ptr %v47, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v48, ptr %t0, align 8
  %t1 = call zeroext i1 @"lambda.8"(ptr %m0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  store ptr %t0, ptr %v51, align 8
  %t1 = load ptr, ptr %v51, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?bx1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v50 = alloca i32, align 4
  store i32 5, ptr %v50, align 4
  store ptr %v50, ptr %m0, align 8
  %t0 = call i32 @"lambda.9"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  store ptr %t0, ptr %v54, align 8
  %t1 = load ptr, ptr %v54, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v53 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.11"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?bx2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v53 = alloca i32, align 4
  store i32 5, ptr %v53, align 4
  store ptr %v53, ptr %m0, align 8
  %t0 = call i32 @"lambda.10"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v56, align 8
  store i32 %a0, ptr %v57, align 4
  %t0 = load ptr, ptr %v56, align 8
  store ptr %t0, ptr %v58, align 8
  %t1 = load ptr, ptr %v58, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v57, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?bx3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v56 = alloca i32, align 4
  store i32 5, ptr %v56, align 4
  store ptr %v56, ptr %m0, align 8
  %t0 = call i32 @"lambda.13"(ptr %m0, i32 1)
  ret i32 %t0
}

define internal zeroext i1 @"lambda.14"(ptr %closure) {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  store ptr %t0, ptr %v61, align 8
  %t1 = load ptr, ptr %v61, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  ret i1 %t3
}

define dso_local i32 @"?bx4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v60 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v60, align 1
  store ptr %v60, ptr %m0, align 8
  %t1 = call zeroext i1 @"lambda.14"(ptr %m0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v63 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  store ptr %t0, ptr %v65, align 8
  %t1 = load ptr, ptr %v65, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?bx5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v63 = alloca i32, align 4
  %v64 = alloca [8 x i8], align 8
  store i32 5, ptr %v63, align 4
  store ptr %v63, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v64, ptr align 8 %m0, i64 8, i1 false)
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %v67 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  store ptr %t0, ptr %v69, align 8
  %t1 = load ptr, ptr %v69, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?bx6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v67 = alloca i32, align 4
  %v68 = alloca [4 x i8], align 4
  store i32 5, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v68, ptr align 4 %m0, i64 4, i1 false)
  %t1 = trunc i64 4 to i32
  ret i32 %t1
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  ret i32 5
}

define dso_local i32 @"?bx7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v71 = alloca i32, align 4
  %v72 = alloca [1 x i8], align 1
  store i32 5, ptr %v71, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v72, ptr align 1 %m0, i64 1, i1 false)
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %v74 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = call i32 @"?cr@@YAHAEBH@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?bx8@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v74 = alloca i32, align 4
  %v75 = alloca [8 x i8], align 8
  store i32 5, ptr %v74, align 4
  store ptr %v74, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v75, ptr align 8 %m0, i64 8, i1 false)
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v77, align 8
  store i32 3, ptr %m0, align 4
  %t0 = load ptr, ptr %v77, align 8
  %t1 = call ptr @"??$mx@H@@YAAEBHAEBH0@Z"(ptr %t0, ptr %m0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?bx9@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v77 = alloca i32, align 4
  %v78 = alloca [8 x i8], align 8
  store i32 5, ptr %v77, align 4
  store ptr %v77, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v78, ptr align 8 %m0, i64 8, i1 false)
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define internal i32 @"lambda.20"(ptr %closure) {
L0:
  ret i32 5
}

define dso_local i32 @"?cx1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v80 = alloca i32, align 4
  %v81 = alloca [1 x i8], align 1
  store i32 5, ptr %v80, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v81, ptr align 1 %m0, i64 1, i1 false)
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"?cr@@YAHAEBH@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?cx2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v83 = alloca i32, align 4
  %v84 = alloca [8 x i8], align 8
  store i32 5, ptr %v83, align 4
  store ptr %v83, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v84, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call i32 @"lambda.21"(ptr %v84)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 8, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  %v86 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?cx3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v86 = alloca i32, align 4
  %v87 = alloca [8 x i8], align 8
  store i32 5, ptr %v86, align 4
  store ptr %v86, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v87, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call i32 @"lambda.22"(ptr %v87)
  ret i32 %t0
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %v89 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v89, align 8
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?cx4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v89 = alloca i32, align 4
  %v90 = alloca [8 x i8], align 8
  store i32 5, ptr %v89, align 4
  store ptr %v89, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v90, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call i32 @"lambda.23"(ptr %v90)
  ret i32 %t0
}

define internal ptr @"lambda.24"(ptr %closure) {
L0:
  %v92 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v92, align 8
  %t0 = load ptr, ptr %v92, align 8
  ret ptr %t0
}

define dso_local i32 @"?cx5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v92 = alloca i32, align 4
  %v93 = alloca [8 x i8], align 8
  store i32 5, ptr %v92, align 4
  store ptr %v92, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v93, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call ptr @"lambda.24"(ptr %v93)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.25"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v96 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v96, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v97, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v94, align 8
  store i32 3, ptr %m0, align 4
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v96, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v97, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  %t6 = call ptr @"??$mx@H@@YAAEBHAEBH0@Z"(ptr %t5, ptr %m0)
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define dso_local i32 @"?cx6@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v94 = alloca i8, align 1
  %v96 = alloca i32, align 4
  %v97 = alloca i32, align 4
  %v98 = alloca [24 x i8], align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v94, align 1
  store i32 5, ptr %v96, align 4
  store i32 6, ptr %v97, align 4
  store ptr %v96, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v97, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v94, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v98, ptr align 8 %m0, i64 24, i1 false)
  %t3 = call i32 @"lambda.25"(ptr %v98)
  ret i32 %t3
}

define internal i32 @"lambda.27"(ptr %closure, ptr %a0) {
L0:
  %v102 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  %t0 = load ptr, ptr %v102, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.26"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v100 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v100, align 8
  %t0 = load ptr, ptr %v100, align 8
  %t1 = call i32 @"lambda.27"(ptr %m0, ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?cx7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v100 = alloca i32, align 4
  %v101 = alloca [8 x i8], align 8
  store i32 5, ptr %v100, align 4
  store ptr %v100, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v101, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call i32 @"lambda.26"(ptr %v101)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??$mx@H@@YAAEBHAEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  store ptr %a1, ptr %v13, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v13, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v13, align 8
  br label %L3
L2:
  %t6 = load ptr, ptr %v12, align 8
  br label %L3
L3:
  %t7 = phi ptr [ %t5, %L1 ], [ %t6, %L2 ]
  ret ptr %t7
}

$"??$mx@H@@YAAEBHAEBH0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v20, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Q@@QEAA@AEBH@Z" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"?ax1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?ax2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?ax3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?ax4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?ax5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?ax6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?ax7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?ax8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?ax9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?bx1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?bx2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?bx3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"?bx4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"?bx5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"?bx6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"?bx7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"?cx2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"?cx3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"?cx4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 @"?cx5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"?cx6@@YAH_N@Z"(i1 zeroext true)
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"?cx7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t21)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v104 = alloca i32, align 4
  store i32 %a0, ptr %v104, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v104, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

