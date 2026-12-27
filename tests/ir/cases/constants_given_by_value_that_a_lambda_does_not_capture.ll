target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?g@@YAHH_N@Z"(i32 %a0, i1 zeroext %a1) {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i8, align 1
  store i32 %a0, ptr %v28, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v29, align 1
  %t1 = load i32, ptr %v28, align 4
  %t2 = load i8, ptr %v29, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local zeroext i1 @"?nb@@YA_N_N@Z"(i1 zeroext %a0) {
L0:
  %v41 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v41, align 1
  %t1 = load i8, ptr %v41, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0, i1 zeroext %a1) {
L0:
  %v65 = alloca i32, align 4
  %v66 = alloca i8, align 1
  store i32 %a0, ptr %v65, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v66, align 1
  %t1 = load i32, ptr %v65, align 4
  %t2 = load i8, ptr %v66, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 1, i1 zeroext true)
  ret i32 %t1
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v64 = alloca [1 x i8], align 1
  %v67 = alloca i8, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v64, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v67, align 1
  store ptr %v64, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call i32 @"??$Z@V<lambda_2>@?1??a1@@YAHXZ@@@YAHV<lambda_2>@?1??a1@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v71 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(i32 1, i1 zeroext true)
  ret i32 %t2
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v71 = alloca ptr, align 8
  %v72 = alloca i8, align 1
  store ptr @"?g@@YAHH_N@Z", ptr %v71, align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v72, align 1
  store ptr %v71, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a2@@YAHXZ@@@YAHV<lambda_1>@?1??a2@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v75 = alloca i32, align 4
  %v76 = alloca ptr, align 8
  store i32 %a0, ptr %v75, align 4
  store ptr %a1, ptr %v76, align 8
  %t0 = load i32, ptr %v75, align 4
  %t1 = load ptr, ptr %v76, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  ret i32 %t5
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v77 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v77, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load ptr, ptr %v77, align 8
  %t2 = call i32 @"lambda.3"(ptr %t0, i32 1, ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v74 = alloca [1 x i8], align 1
  %v77 = alloca i8, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v74, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v77, align 1
  store ptr %v77, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v74, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 16, i1 false)
  %t2 = call i32 @"??$Z@V<lambda_2>@?1??a3@@YAHXZ@@@YAHV<lambda_2>@?1??a3@@YAHXZ@@Z"(ptr %m1)
  ret i32 %t2
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0, i1 zeroext %a1) {
L0:
  %v80 = alloca i32, align 4
  %v81 = alloca i8, align 1
  store i32 %a0, ptr %v80, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v81, align 1
  %t1 = load i32, ptr %v80, align 4
  %t2 = load i8, ptr %v81, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v79 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = call i32 @"lambda.7"(ptr %t0, i32 1, i1 zeroext true)
  ret i32 %t1
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v79 = alloca [1 x i8], align 1
  %v82 = alloca i8, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v79, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v82, align 1
  store ptr %v79, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call i32 @"??$Z@V<lambda_2>@?1??a4@@YAHXZ@@@YAHV<lambda_2>@?1??a4@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v85 = alloca i32, align 4
  %v86 = alloca ptr, align 8
  store i32 %a0, ptr %v85, align 4
  store ptr %a1, ptr %v86, align 8
  %t0 = load i32, ptr %v85, align 4
  %t1 = load ptr, ptr %v86, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  ret i32 %t5
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v87 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v87, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load ptr, ptr %v87, align 8
  %t2 = call i32 @"lambda.10"(ptr %t0, i32 1, ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v84 = alloca [1 x i8], align 1
  %v87 = alloca i8, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v84, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v87, align 1
  store ptr %v87, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v84, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 16, i1 false)
  %t2 = call i32 @"??$Z@V<lambda_2>@?1??a5@@YAHXZ@@@YAHV<lambda_2>@?1??a5@@YAHXZ@@Z"(ptr %m1)
  ret i32 %t2
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v91 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v91, align 8
  %t0 = load ptr, ptr %v91, align 8
  %t1 = call i32 @"??R?$fun@$$A6AHH_N@Z@std@@QEBAHH_N@Z"(ptr %t0, i32 1, i1 zeroext true)
  ret i32 %t1
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v91 = alloca [8 x i8], align 8
  %v92 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v91, i8 0, i64 8, i1 false)
  store ptr @"?g@@YAHH_N@Z", ptr %v91, align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v92, align 1
  store ptr %v91, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a6@@YAHXZ@@@YAHV<lambda_1>@?1??a6@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v95 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v95, align 8
  %t0 = load ptr, ptr %v95, align 8
  %t1 = call i32 @"?m@M@@QEBAH_N@Z"(ptr %t0, i1 zeroext true)
  ret i32 %t1
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v94 = alloca i8, align 1
  %v95 = alloca [8 x i8], align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v94, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v95, i8 0, i64 8, i1 false)
  store ptr %v95, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a7@@YAHXZ@@@YAHV<lambda_1>@?1??a7@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %t0 = call i32 @"??$byv@_N@@YAH_N@Z"(i1 zeroext true)
  ret i32 %t0
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v97 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v97, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a8@@YAHXZ@@@YAHV<lambda_1>@?1??a8@@YAHXZ@@Z"(i8 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v99 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  %t1 = call i32 @"??$byr@_N@@YAHAEB_N@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?a9@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v99 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v99, align 1
  store ptr %v99, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??a9@@YAHXZ@@@YAHV<lambda_1>@?1??a9@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v101 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v101, align 8
  %t0 = load ptr, ptr %v101, align 8
  %t1 = call i32 @"??$byf@AEB_N@@YAHAEB_N@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?b1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v101 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v101, align 1
  store ptr %v101, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??b1@@YAHXZ@@@YAHV<lambda_1>@?1??b1@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %t0 = call i32 @"??$pk@_NH@@YAH_NH@Z"(i1 zeroext true, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?b2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v103 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v103, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??b2@@YAHXZ@@@YAHV<lambda_1>@?1??b2@@YAHXZ@@Z"(i8 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v105 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v105, align 8
  store i32 1, ptr %m0, align 4
  %t0 = load ptr, ptr %v105, align 8
  %t1 = call i32 @"??$pf@AEB_NH@@YAHAEB_N$$QEAH@Z"(ptr %t0, ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?b3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v105 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v105, align 1
  store ptr %v105, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??b3@@YAHXZ@@@YAHV<lambda_1>@?1??b3@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %v110 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v110, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v109, align 8
  %t0 = load ptr, ptr %v110, align 8
  %t1 = load ptr, ptr %v109, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %t0, i1 zeroext true)
  ret i32 %t3
}

define dso_local i32 @"?b4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v107 = alloca i8, align 1
  %v109 = alloca ptr, align 8
  %v110 = alloca [8 x i8], align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v107, align 1
  store ptr @"?m@M@@QEBAH_N@Z", ptr %v109, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v110, i8 0, i64 8, i1 false)
  store ptr %v110, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v109, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??b4@@YAHXZ@@@YAHV<lambda_1>@?1??b4@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.19"(ptr %closure, i1 zeroext %a0) {
L0:
  %v114 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v114, align 1
  %t1 = load i8, ptr %v114, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t3, 5
  ret i32 %t4
}

define internal i32 @"lambda.20"(ptr %closure) {
L0:
  %v113 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v113, align 8
  %t0 = load ptr, ptr %v113, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(i1 zeroext true)
  ret i32 %t2
}

define dso_local i32 @"?b5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v112 = alloca i8, align 1
  %v113 = alloca [8 x i8], align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v112, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v113, i8 0, i64 8, i1 false)
  store ptr null, ptr %v113, align 8
  store ptr @"lambda.19.invoke", ptr %v113, align 8
  store ptr %v113, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call i32 @"??$Z@V<lambda_2>@?1??b5@@YAHXZ@@@YAHV<lambda_2>@?1??b5@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tt@H@@YAHH@Z"(i32 2)
  ret i32 %t0
}

define dso_local i32 @"?b7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tt@N@@YAHN@Z"(double 0x4000000000000000)
  ret i32 %t0
}

define dso_local i32 @"?b8@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$tu@UM@@@@YAHUM@@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?b9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tv@H@@YAHH@Z"(i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.22"(ptr %closure, i32 %a0, i1 zeroext %a1) {
L0:
  %v142 = alloca i32, align 4
  %v143 = alloca i8, align 1
  store i32 %a0, ptr %v142, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v143, align 1
  %t1 = load i32, ptr %v142, align 4
  %t2 = load i8, ptr %v143, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v141 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v141, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.22"(ptr %v141, i32 1, i1 zeroext true)
  ret i32 %t0
}

define dso_local i32 @"?d1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v140 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v140, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??d1@@YAHXZ@@@YAHV<lambda_1>@?1??d1@@YAHXZ@@Z"(i8 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.25"(ptr %closure, i32 %a0) {
L0:
  %v145 = alloca ptr, align 8
  %v147 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v145, align 8
  store i32 %a0, ptr %v147, align 4
  %t0 = load i32, ptr %v147, align 4
  %t1 = load ptr, ptr %v145, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = call zeroext i1 @"?nb@@YA_N_N@Z"(i1 zeroext %t3)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t0, %t5
  ret i32 %t6
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v145 = alloca ptr, align 8
  %v146 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v145, align 8
  %t0 = load ptr, ptr %v145, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v146, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.25"(ptr %v146, i32 1)
  ret i32 %t1
}

define dso_local i32 @"?d2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v145 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v145, align 1
  store ptr %v145, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??d2@@YAHXZ@@@YAHV<lambda_1>@?1??d2@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal zeroext i1 @"lambda.27"(ptr %closure, i1 zeroext %a0) {
L0:
  %v150 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v150, align 1
  %t1 = load i8, ptr %v150, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

define internal zeroext i1 @"lambda.26"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"lambda.27"(ptr %m0, i1 zeroext true)
  ret i1 %t0
}

define dso_local i32 @"?d4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v149 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v149, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$Z@V<lambda_1>@?1??d4@@YAHXZ@@@YAHV<lambda_1>@?1??d4@@YAHXZ@@Z"(i8 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.30"(ptr %closure, i32 %a0, i1 zeroext %a1) {
L0:
  %v154 = alloca i32, align 4
  %v155 = alloca i8, align 1
  store i32 %a0, ptr %v154, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v155, align 1
  %t1 = load i32, ptr %v154, align 4
  %t2 = load i8, ptr %v155, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.29"(ptr %closure) {
L0:
  %v153 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v153, align 8
  %t0 = load ptr, ptr %v153, align 8
  %t1 = call i32 @"lambda.30"(ptr %t0, i32 1, i1 zeroext true)
  ret i32 %t1
}

define dso_local i32 @"?d5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v152 = alloca i8, align 1
  %v153 = alloca [1 x i8], align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v152, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v153, ptr align 1 %m0, i64 1, i1 false)
  store ptr %v153, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call i32 @"??$Z@V<lambda_2>@?1??d5@@YAHXZ@@@YAHV<lambda_2>@?1??d5@@YAHXZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.31"(ptr %closure) {
L0:
  %v158 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v158, align 8
  %t0 = load ptr, ptr %v158, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?d6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v157 = alloca i32, align 4
  %v158 = alloca [4 x i32], align 4
  store i32 2, ptr %v157, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v158, i8 0, i64 16, i1 false)
  store i32 1, ptr %v158, align 4
  %t0 = getelementptr inbounds i8, ptr %v158, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v158, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v158, i64 12
  store i32 4, ptr %t2, align 4
  store ptr %v158, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 8
  %t4 = call i32 @"??$Z@V<lambda_1>@?1??d6@@YAHXZ@@@YAHV<lambda_1>@?1??d6@@YAHXZ@@Z"(i64 %t3)
  ret i32 %t4
}

define internal i32 @"lambda.32"(ptr %closure) {
L0:
  %v169 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v169, align 8
  %t0 = load ptr, ptr %v169, align 8
  %t1 = call i32 @"??AIx@@QEBAHH@Z"(ptr %t0, i32 2)
  %t2 = load ptr, ptr %v169, align 8
  %t3 = call i32 @"??RIx@@QEBAHH@Z"(ptr %t2, i32 2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v169, align 8
  %t6 = call i32 @"??HIx@@QEBAHH@Z"(ptr %t5, i32 2)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?d7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v168 = alloca i32, align 4
  %v169 = alloca [1 x i8], align 1
  store i32 2, ptr %v168, align 4
  store ptr %v169, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$Z@V<lambda_1>@?1??d7@@YAHXZ@@@YAHV<lambda_1>@?1??d7@@YAHXZ@@Z"(i64 %t0)
  ret i32 %t1
}

define dso_local i32 @"?fa@@YAHUAny@@@Z"(i32 %a0) {
L0:
  %v187 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v187, align 4
  %t0 = load i32, ptr %v187, align 4
  ret i32 %t0
}

define internal i32 @"lambda.33"(ptr %closure, i32 %a0) {
L0:
  %v196 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v196, align 4
  %t0 = load i32, ptr %v196, align 4
  ret i32 %t0
}

define internal i32 @"lambda.34"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v194 = alloca ptr, align 8
  %v195 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v194, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v195, align 8
  %t0 = load ptr, ptr %v195, align 8
  %t1 = load ptr, ptr %v194, align 8
  %t2 = call ptr @"??0Any@@QEAA@AEBH@Z"(ptr %m0, ptr %t1)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"lambda.33"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?g1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v194 = alloca i32, align 4
  %v195 = alloca [1 x i8], align 1
  store i32 5, ptr %v194, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v195, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v194, align 4
  store i32 %t0, ptr %m2, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v195, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 8, i1 false)
  %t2 = load i64, ptr %m1, align 4
  %t3 = call i32 @"??$sz@V<lambda_2>@?1??g1@@YAHXZ@@@YAHV<lambda_2>@?1??g1@@YAHXZ@@Z"(i64 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.35"(ptr %closure, i32 %a0) {
L0:
  %v200 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v200, align 4
  %t0 = load i32, ptr %v200, align 4
  ret i32 %t0
}

define internal i32 @"lambda.36"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v198 = alloca ptr, align 8
  %v199 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v198, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v199, align 8
  %t0 = load ptr, ptr %v199, align 8
  %t1 = load ptr, ptr %v198, align 8
  %t2 = call ptr @"??$?0H@AnyT@@QEAA@AEBH@Z"(ptr %m0, ptr %t1)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"lambda.35"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?g2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v198 = alloca i32, align 4
  %v199 = alloca [1 x i8], align 1
  store i32 5, ptr %v198, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v199, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v198, align 4
  store i32 %t0, ptr %m2, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v199, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 8, i1 false)
  %t2 = load i64, ptr %m1, align 4
  %t3 = call i32 @"??$sz@V<lambda_2>@?1??g2@@YAHXZ@@@YAHV<lambda_2>@?1??g2@@YAHXZ@@Z"(i64 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.37"(ptr %closure, i32 %a0) {
L0:
  %v204 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v204, align 4
  %t0 = load i32, ptr %v204, align 4
  ret i32 %t0
}

define internal i32 @"lambda.38"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v203 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v203, align 8
  %t0 = load ptr, ptr %v203, align 8
  %t1 = call ptr @"??0AnyV@@QEAA@H@Z"(ptr %m0, i32 5)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"lambda.37"(ptr %t0, i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?g3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v202 = alloca i32, align 4
  %v203 = alloca [1 x i8], align 1
  store i32 5, ptr %v202, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v203, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v203, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"??$sz@V<lambda_2>@?1??g3@@YAHXZ@@@YAHV<lambda_2>@?1??g3@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.39"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v206 = alloca ptr, align 8
  %v208 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v206, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v208, align 8
  %t0 = load ptr, ptr %v208, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v206, align 8
  %t3 = call ptr @"??0Any@@QEAA@AEBH@Z"(ptr %m0, ptr %t2)
  %t4 = load i32, ptr %m0, align 4
  %t5 = call i32 %t1(i32 %t4)
  ret i32 %t5
}

define dso_local i32 @"?g4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v206 = alloca i32, align 4
  %v208 = alloca ptr, align 8
  store i32 5, ptr %v206, align 4
  store ptr @"?fa@@YAHUAny@@@Z", ptr %v208, align 8
  %t0 = load i32, ptr %v206, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load ptr, ptr %v208, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call i32 @"??$sz@V<lambda_1>@?1??g4@@YAHXZ@@@YAHV<lambda_1>@?1??g4@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t3
}

define internal i32 @"lambda.40"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v210 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v210, align 8
  %t0 = load ptr, ptr %v210, align 8
  %t1 = call ptr @"??0Any@@QEAA@AEBH@Z"(ptr %m0, ptr %t0)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"?fa@@YAHUAny@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?g5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v210 = alloca i32, align 4
  store i32 5, ptr %v210, align 4
  %t0 = load i32, ptr %v210, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$sz@V<lambda_1>@?1??g5@@YAHXZ@@@YAHV<lambda_1>@?1??g5@@YAHXZ@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_2>@?1??a1@@YAHXZ@@@YAHV<lambda_2>@?1??a1@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.1"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_2>@?1??a1@@YAHXZ@@@YAHV<lambda_2>@?1??a1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a2@@YAHXZ@@@YAHV<lambda_1>@?1??a2@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.2"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a2@@YAHXZ@@@YAHV<lambda_1>@?1??a2@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_2>@?1??a3@@YAHXZ@@@YAHV<lambda_2>@?1??a3@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.4"(ptr %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = trunc i64 16 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$Z@V<lambda_2>@?1??a3@@YAHXZ@@@YAHV<lambda_2>@?1??a3@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_2>@?1??a4@@YAHXZ@@@YAHV<lambda_2>@?1??a4@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.6"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_2>@?1??a4@@YAHXZ@@@YAHV<lambda_2>@?1??a4@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_2>@?1??a5@@YAHXZ@@@YAHV<lambda_2>@?1??a5@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.9"(ptr %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = trunc i64 16 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$Z@V<lambda_2>@?1??a5@@YAHXZ@@@YAHV<lambda_2>@?1??a5@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$fun@$$A6AHH_N@Z@std@@QEBAHH_N@Z"(ptr %this, i32 %a0, i1 zeroext %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v217 = alloca i32, align 4
  %v218 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v217, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v218, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i8, ptr %v218, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = load i32, ptr %v217, align 4
  %t6 = call i32 %t2(i32 %t5, i1 zeroext %t4)
  ret i32 %t6
}

$"??R?$fun@$$A6AHH_N@Z@std@@QEBAHH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a6@@YAHXZ@@@YAHV<lambda_1>@?1??a6@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.11"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a6@@YAHXZ@@@YAHV<lambda_1>@?1??a6@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@M@@QEBAH_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v33, align 1
  %t1 = load i8, ptr %v33, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t3, 3
  ret i32 %t4
}

$"?m@M@@QEBAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a7@@YAHXZ@@@YAHV<lambda_1>@?1??a7@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.12"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a7@@YAHXZ@@@YAHV<lambda_1>@?1??a7@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$byv@_N@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v44 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v44, align 1
  %t1 = load i8, ptr %v44, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$byv@_N@@YAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a8@@YAHXZ@@@YAHV<lambda_1>@?1??a8@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.13"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a8@@YAHXZ@@@YAHV<lambda_1>@?1??a8@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$byr@_N@@YAHAEB_N@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$byr@_N@@YAHAEB_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??a9@@YAHXZ@@@YAHV<lambda_1>@?1??a9@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.14"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??a9@@YAHXZ@@@YAHV<lambda_1>@?1??a9@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$byf@AEB_N@@YAHAEB_N@Z"(ptr %a0) comdat {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$byf@AEB_N@@YAHAEB_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b1@@YAHXZ@@@YAHV<lambda_1>@?1??b1@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.15"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b1@@YAHXZ@@@YAHV<lambda_1>@?1??b1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pk@_NH@@YAH_NH@Z"(i1 zeroext %a0, i32 %a1) comdat {
L0:
  %v217 = alloca i8, align 1
  %v218 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v217, align 1
  store i32 %a1, ptr %v218, align 4
  %t1 = load i8, ptr %v217, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 0, %t3
  %t5 = load i32, ptr %v218, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$pk@_NH@@YAH_NH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b2@@YAHXZ@@@YAHV<lambda_1>@?1??b2@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.16"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b2@@YAHXZ@@@YAHV<lambda_1>@?1??b2@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pf@AEB_NH@@YAHAEB_N$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v217 = alloca ptr, align 8
  %v218 = alloca ptr, align 8
  store ptr %a0, ptr %v217, align 8
  store ptr %a1, ptr %v218, align 8
  %t0 = load ptr, ptr %v217, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 0, %t3
  %t5 = load ptr, ptr %v218, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$pf@AEB_NH@@YAHAEB_N$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b3@@YAHXZ@@@YAHV<lambda_1>@?1??b3@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.17"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??b3@@YAHXZ@@@YAHV<lambda_1>@?1??b3@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??b4@@YAHXZ@@@YAHV<lambda_1>@?1??b4@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.18"(ptr %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = trunc i64 16 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$Z@V<lambda_1>@?1??b4@@YAHXZ@@@YAHV<lambda_1>@?1??b4@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_2>@?1??b5@@YAHXZ@@@YAHV<lambda_2>@?1??b5@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.20"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_2>@?1??b5@@YAHXZ@@@YAHV<lambda_2>@?1??b5@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.41"(ptr %closure, i32 %a0, i1 zeroext %a1) {
L0:
  %v121 = alloca i32, align 4
  %v122 = alloca i8, align 1
  store i32 %a0, ptr %v121, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v122, align 1
  %t1 = load i32, ptr %v121, align 4
  %t2 = load i8, ptr %v122, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.42"(ptr %closure) {
L0:
  %v120 = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v120, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v116, align 8
  %t0 = load ptr, ptr %v120, align 8
  %t1 = load ptr, ptr %v116, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.41"(ptr %t0, i32 %t2, i1 zeroext true)
  %t4 = call i32 @"??$byv@_N@@YAH_N@Z"(i1 zeroext true)
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %v116, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = call i32 @"?g@@YAHH_N@Z"(i32 %t7, i1 zeroext true)
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$tt@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v116 = alloca i32, align 4
  %v119 = alloca i8, align 1
  %v120 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v116, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v119, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v120, ptr align 1 %m0, i64 1, i1 false)
  store ptr %v120, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v116, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 16, i1 false)
  %t2 = call i32 @"??$Z@V<lambda_2>@?1???$tt@H@@YAHH@Z@@@YAHV<lambda_2>@?1???$tt@H@@YAHH@Z@@Z"(ptr %m1)
  ret i32 %t2
}

$"??$tt@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.43"(ptr %closure, double %a0, i1 zeroext %a1) {
L0:
  %v121 = alloca double, align 8
  %v122 = alloca i8, align 1
  store double %a0, ptr %v121, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v122, align 1
  %t1 = load double, ptr %v121, align 8
  %t2 = load i8, ptr %v122, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = uitofp i1 %t3 to double
  %t5 = fadd double %t1, %t4
  %t6 = fptosi double %t5 to i32
  ret i32 %t6
}

define internal i32 @"lambda.44"(ptr %closure) {
L0:
  %v120 = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v120, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v116, align 8
  %t0 = load ptr, ptr %v120, align 8
  %t1 = load ptr, ptr %v116, align 8
  %t2 = load double, ptr %t1, align 8
  %t3 = call i32 @"lambda.43"(ptr %t0, double %t2, i1 zeroext true)
  %t4 = call i32 @"??$byv@_N@@YAH_N@Z"(i1 zeroext true)
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %v116, align 8
  %t7 = load double, ptr %t6, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = call i32 @"?g@@YAHH_N@Z"(i32 %t8, i1 zeroext true)
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$tt@N@@YAHN@Z"(double %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v116 = alloca double, align 8
  %v119 = alloca i8, align 1
  %v120 = alloca [1 x i8], align 1
  store double %a0, ptr %v116, align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v119, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v120, ptr align 1 %m0, i64 1, i1 false)
  store ptr %v120, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v116, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 16, i1 false)
  %t2 = call i32 @"??$Z@V<lambda_2>@?1???$tt@N@@YAHN@Z@@@YAHV<lambda_2>@?1???$tt@N@@YAHN@Z@@Z"(ptr %m1)
  ret i32 %t2
}

$"??$tt@N@@YAHN@Z" = comdat any

define internal i32 @"lambda.45"(ptr %closure) {
L0:
  %v126 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v126, align 8
  %t0 = load ptr, ptr %v126, align 8
  %t1 = call i32 @"?m@M@@QEBAH_N@Z"(ptr %t0, i1 zeroext false)
  %t2 = load ptr, ptr %v126, align 8
  %t3 = call i32 @"??$tm@_N@M@@QEBAH_N@Z"(ptr %t2, i1 zeroext false)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$tu@UM@@@@YAHUM@@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v126 = alloca [8 x i8], align 8
  %v129 = alloca i8, align 1
  store i64 %a0, ptr %v126, align 8
  %t0 = sext i32 4 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v129, align 1
  store ptr %v126, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 8
  %t4 = call i32 @"??$Z@V<lambda_1>@?1???$tu@UM@@@@YAHUM@@@Z@@@YAHV<lambda_1>@?1???$tu@UM@@@@YAHUM@@@Z@@Z"(i64 %t3)
  ret i32 %t4
}

$"??$tu@UM@@@@YAHUM@@@Z" = comdat any

define internal i32 @"lambda.47"(ptr %closure, i32 %a0) {
L0:
  %v137 = alloca i32, align 4
  store i32 %a0, ptr %v137, align 4
  %t0 = load i32, ptr %v137, align 4
  %t1 = call i32 @"?g@@YAHH_N@Z"(i32 1, i1 zeroext true)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.46"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v132 = alloca ptr, align 8
  %v136 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v132, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v136, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load ptr, ptr %v132, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"lambda.47"(ptr %v136, i32 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$tv@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v132 = alloca i32, align 4
  %v135 = alloca i8, align 1
  store i32 %a0, ptr %v132, align 4
  %t0 = sext i32 4 to i64
  %t1 = icmp eq i64 4, %t0
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v135, align 1
  store ptr %v132, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 8
  %t4 = call i32 @"??$Z@V<lambda_1>@?1???$tv@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tv@H@@YAHH@Z@@Z"(i64 %t3)
  ret i32 %t4
}

$"??$tv@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??d1@@YAHXZ@@@YAHV<lambda_1>@?1??d1@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.21"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??d1@@YAHXZ@@@YAHV<lambda_1>@?1??d1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??d2@@YAHXZ@@@YAHV<lambda_1>@?1??d2@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.23"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??d2@@YAHXZ@@@YAHV<lambda_1>@?1??d2@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??d4@@YAHXZ@@@YAHV<lambda_1>@?1??d4@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call zeroext i1 @"lambda.26"(ptr %v12)
  %t1 = zext i1 %t0 to i32
  %t2 = mul nsw i32 %t1, 1000
  %t3 = trunc i64 1 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$Z@V<lambda_1>@?1??d4@@YAHXZ@@@YAHV<lambda_1>@?1??d4@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_2>@?1??d5@@YAHXZ@@@YAHV<lambda_2>@?1??d5@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.29"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_2>@?1??d5@@YAHXZ@@@YAHV<lambda_2>@?1??d5@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??d6@@YAHXZ@@@YAHV<lambda_1>@?1??d6@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.31"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??d6@@YAHXZ@@@YAHV<lambda_1>@?1??d6@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??AIx@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v161 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v161, align 4
  %t0 = load i32, ptr %v161, align 4
  ret i32 %t0
}

$"??AIx@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RIx@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v163 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v163, align 4
  %t0 = load i32, ptr %v163, align 4
  ret i32 %t0
}

$"??RIx@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??HIx@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v165 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v165, align 4
  %t0 = load i32, ptr %v165, align 4
  ret i32 %t0
}

$"??HIx@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1??d7@@YAHXZ@@@YAHV<lambda_1>@?1??d7@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.32"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1??d7@@YAHXZ@@@YAHV<lambda_1>@?1??d7@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v173 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v173, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v173, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Any@@QEAA@AEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sz@V<lambda_2>@?1??g1@@YAHXZ@@@YAHV<lambda_2>@?1??g1@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v190 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v190, align 4
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.34"(ptr %v190)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sz@V<lambda_2>@?1??g1@@YAHXZ@@@YAHV<lambda_2>@?1??g1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@AnyT@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v179 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v179, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v179, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0H@AnyT@@QEAA@AEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sz@V<lambda_2>@?1??g2@@YAHXZ@@@YAHV<lambda_2>@?1??g2@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v190 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v190, align 4
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.36"(ptr %v190)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sz@V<lambda_2>@?1??g2@@YAHXZ@@@YAHV<lambda_2>@?1??g2@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0AnyV@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v185 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v185, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v185, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0AnyV@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sz@V<lambda_2>@?1??g3@@YAHXZ@@@YAHV<lambda_2>@?1??g3@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v190 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v190, align 1
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.38"(ptr %v190)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sz@V<lambda_2>@?1??g3@@YAHXZ@@@YAHV<lambda_2>@?1??g3@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sz@V<lambda_1>@?1??g4@@YAHXZ@@@YAHV<lambda_1>@?1??g4@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v190 = alloca ptr, align 8
  store ptr %a0, ptr %v190, align 8
  %t0 = trunc i64 16 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v190, align 8
  %t3 = call i32 @"lambda.39"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$sz@V<lambda_1>@?1??g4@@YAHXZ@@@YAHV<lambda_1>@?1??g4@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sz@V<lambda_1>@?1??g5@@YAHXZ@@@YAHV<lambda_1>@?1??g5@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v190 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v190, align 4
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.40"(ptr %v190)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sz@V<lambda_1>@?1??g5@@YAHXZ@@@YAHV<lambda_1>@?1??g5@@YAHXZ@@Z" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?a2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?a3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?a4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?a5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?a6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?a7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?a8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?a9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?b1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?b2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?b3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"?b4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"?b5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"?b6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"?b7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"?b8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"?b9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"?d1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 @"?d4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"?d5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"?d6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = call i32 @"?d7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = call i32 @"?g1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"?g2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = call i32 @"?g3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = call i32 @"?g4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = call i32 @"?g5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t27)
  ret void
}

define linkonce_odr dso_local i32 @"??$Z@V<lambda_2>@?1???$tt@H@@YAHH@Z@@@YAHV<lambda_2>@?1???$tt@H@@YAHH@Z@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.42"(ptr %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = trunc i64 16 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$Z@V<lambda_2>@?1???$tt@H@@YAHH@Z@@@YAHV<lambda_2>@?1???$tt@H@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_2>@?1???$tt@N@@YAHN@Z@@@YAHV<lambda_2>@?1???$tt@N@@YAHN@Z@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.44"(ptr %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = trunc i64 16 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$Z@V<lambda_2>@?1???$tt@N@@YAHN@Z@@@YAHV<lambda_2>@?1???$tt@N@@YAHN@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tm@_N@M@@QEBAH_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v38, align 1
  %t1 = load i8, ptr %v38, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

$"??$tm@_N@M@@QEBAH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1???$tu@UM@@@@YAHUM@@@Z@@@YAHV<lambda_1>@?1???$tu@UM@@@@YAHUM@@@Z@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.45"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1???$tu@UM@@@@YAHUM@@@Z@@@YAHV<lambda_1>@?1???$tu@UM@@@@YAHUM@@@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Z@V<lambda_1>@?1???$tv@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tv@H@@YAHH@Z@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.46"(ptr %v12)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Z@V<lambda_1>@?1???$tv@H@@YAHH@Z@@@YAHV<lambda_1>@?1???$tv@H@@YAHH@Z@@Z" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v212 = alloca i32, align 4
  store i32 %a0, ptr %v212, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v212, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define internal i32 @"lambda.19.invoke"(i1 zeroext %a0) {
L0:
  %r = call i32 @"lambda.19"(ptr null, i1 zeroext %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

