target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v57, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal void @"lambda.0"(ptr %closure, ptr sret([16 x i8]) align 8 %ret) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?t0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v57 = alloca [16 x i8], align 8
  %v58 = alloca [8 x i8], align 8
  %v59 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v57, i32 0)
  store ptr %v57, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v58, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.0"(ptr %v58, ptr sret([16 x i8]) align 8 %v59)
  %t1 = call i32 @"lambda.1"(ptr %v59)
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v61 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v61, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal void @"lambda.2"(ptr %closure, ptr sret([16 x i8]) align 8 %ret) {
L0:
  %v61 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v61 = alloca [16 x i8], align 8
  %v62 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v61, i32 0)
  store ptr %v61, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v62, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.2"(ptr %v62, ptr sret([16 x i8]) align 8 %m1)
  %t1 = call i32 @"??$call@V<lambda_1>@?1???R1?1??t1@@YAHXZ@QEBA@XZ@@@YAHV<lambda_1>@?1???R0?1??t1@@YAHXZ@QEBA@XZ@@Z"(ptr %m1)
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v64, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal void @"lambda.4"(ptr %closure, ptr sret([16 x i8]) align 8 %ret) {
L0:
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define internal void @"lambda.5"(ptr %closure, ptr sret([16 x i8]) align 8 %ret) {
L0:
  %v65 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  call void @"lambda.4"(ptr %t0, ptr sret([16 x i8]) align 8 %ret)
  ret void
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v64 = alloca [16 x i8], align 8
  %v65 = alloca [8 x i8], align 8
  %v66 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v64, i32 0)
  store ptr %v64, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v65, ptr align 8 %m0, i64 8, i1 false)
  store ptr %v65, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v66, ptr align 8 %m1, i64 8, i1 false)
  call void @"lambda.5"(ptr %v66, ptr sret([16 x i8]) align 8 %m2)
  %t1 = call i32 @"lambda.6"(ptr %m2)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v70 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v70, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %v68 = alloca [16 x i8], align 8
  %v69 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v68, i32 0)
  %t1 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v69, i32 4)
  %t2 = call i32 @"lambda.7"(ptr %v69)
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v72 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v72, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v74 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = call i32 @"lambda.8"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %v72 = alloca [16 x i8], align 8
  %v73 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v72, i32 0)
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v73, ptr %v72)
  %t2 = call i32 @"lambda.9"(ptr %v73)
  ret i32 %t2
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v76, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  %v76 = alloca [16 x i8], align 8
  %v77 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v76, i32 0)
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v77, ptr %v76)
  %t2 = call i32 @"lambda.10"(ptr %v77)
  ret i32 %t2
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v79 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v79, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal zeroext i1 @"lambda.12"(ptr %closure) {
L0:
  %v79 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

define dso_local i32 @"?t6@@YAHXZ"() {
L0:
  %v79 = alloca [16 x i8], align 8
  %v80 = alloca [16 x i8], align 8
  %v81 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v79, i32 0)
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v80, ptr %v79)
  %t2 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v81, ptr %v79)
  %t3 = call i32 @"lambda.11"(ptr %v80)
  %t4 = call zeroext i1 @"lambda.12"(ptr %v81)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v83, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?t8@@YAHXZ"() {
L0:
  %v83 = alloca [16 x i8], align 8
  %v84 = alloca [16 x i8], align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v83, i32 0)
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v84, ptr %v83)
  store ptr %v84, ptr %v85, align 8
  %t2 = load ptr, ptr %v85, align 8
  %t3 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v86, ptr %t2)
  %t4 = call i32 @"lambda.13"(ptr %v86)
  ret i32 %t4
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v88 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v88, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal zeroext i1 @"lambda.15"(ptr %closure) {
L0:
  %v88 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

define dso_local i32 @"?t9@@YAHXZ"() {
L0:
  %v88 = alloca [16 x i8], align 8
  %v89 = alloca [16 x i8], align 8
  %v90 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v88, i32 0)
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v89, ptr %v88)
  %t2 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v90, ptr %v88)
  %t3 = call i32 @"lambda.14"(ptr %v89)
  %t4 = call zeroext i1 @"lambda.15"(ptr %v90)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %v92 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v92, align 8
  %t0 = load ptr, ptr %v92, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v92, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = sext i32 3 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t3, %t9
  ret i32 %t10
}

define dso_local i32 @"?t10@@YAHXZ"() {
L0:
  %v92 = alloca [56 x i8], align 8
  %v93 = alloca [56 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v92, i8 0, i64 56, i1 false)
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v92, i32 0)
  %t1 = getelementptr inbounds i8, ptr %v92, i64 16
  %t2 = sext i32 3 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store i32 7, ptr %t4, align 4
  %t5 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v93, ptr %v92)
  %t6 = getelementptr inbounds i8, ptr %v93, i64 16
  %t7 = getelementptr inbounds i8, ptr %v92, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t6, ptr align 4 %t7, i64 40, i1 false)
  %t8 = call i32 @"lambda.16"(ptr %v93)
  ret i32 %t8
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v97, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v98, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v98, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?t11@@YAHXZ"() {
L0:
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  %v97 = alloca [16 x i8], align 8
  %v98 = alloca i32, align 4
  %v99 = alloca [24 x i8], align 8
  store i32 0, ptr %v95, align 4
  store i32 0, ptr %v96, align 4
  %t0 = call ptr @"??0R@@QEAA@PEAH@Z"(ptr %v97, ptr %v95)
  store i32 0, ptr %v98, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v98, align 4
  %t2 = icmp slt i32 %t1, 3
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %v99, ptr %v97)
  %t4 = getelementptr inbounds i8, ptr %v99, i64 16
  %t5 = load i32, ptr %v98, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = call i32 @"lambda.17"(ptr %v99)
  %t7 = load i32, ptr %v96, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v96, align 4
  call void @"??1R@@QEAA@XZ"(ptr %v99)
  br label %L3
L3:
  %t9 = load i32, ptr %v98, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v98, align 4
  br label %L1
L4:
  call void @"??1R@@QEAA@XZ"(ptr %v97)
  %t11 = load i32, ptr %v96, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = load i32, ptr %v95, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %v102 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v102, align 8
  %t0 = load ptr, ptr %v102, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal void @"lambda.18"(ptr %closure, ptr sret([16 x i8]) align 8 %ret) {
L0:
  %v102 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v102, align 8
  %t0 = load ptr, ptr %v102, align 8
  %t1 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?t12@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v101 = alloca i32, align 4
  %v102 = alloca [16 x i8], align 8
  %v103 = alloca [8 x i8], align 8
  %v104 = alloca [16 x i8], align 8
  %v105 = alloca [16 x i8], align 8
  store i32 0, ptr %v101, align 4
  %t0 = call ptr @"??0R@@QEAA@PEAH@Z"(ptr %v102, ptr %v101)
  store ptr %v102, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v103, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.18"(ptr %v103, ptr sret([16 x i8]) align 8 %v104)
  call void @"lambda.18"(ptr %v103, ptr sret([16 x i8]) align 8 %v105)
  %t1 = call i32 @"lambda.19"(ptr %v104)
  call void @"lambda.18"(ptr %v103, ptr sret([16 x i8]) align 8 %m1)
  call void @"??1R@@QEAA@XZ"(ptr %m1)
  call void @"lambda.18"(ptr %v103, ptr sret([16 x i8]) align 8 %m2)
  %t2 = call i32 @"lambda.19"(ptr %m2)
  call void @"??1R@@QEAA@XZ"(ptr %m2)
  call void @"??1R@@QEAA@XZ"(ptr %v105)
  call void @"??1R@@QEAA@XZ"(ptr %v104)
  call void @"??1R@@QEAA@XZ"(ptr %v102)
  %t3 = load i32, ptr %v101, align 4
  ret i32 %t3
}

define internal i32 @"lambda.20"(ptr %closure) {
L0:
  %v107 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v107, align 8
  %t0 = load ptr, ptr %v107, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v107, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?t13@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v107 = alloca [16 x i8], align 8
  %v108 = alloca [16 x i8], align 8
  %v109 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v107, i32 0)
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v108, ptr %v107)
  %t2 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v108)
  %t3 = call ptr @"??0?$Hold@V<lambda_1>@?1??t13@@YAHXZ@@@QEAA@V<lambda_1>@?1??t13@@YAHXZ@@Z"(ptr %v109, ptr %m0)
  %t4 = call i32 @"??R?$Hold@V<lambda_1>@?1??t13@@YAHXZ@@@QEBAHXZ"(ptr %v109)
  ret i32 %t4
}

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %v113 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v113, align 8
  %t0 = load ptr, ptr %v113, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?t14@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %v111 = alloca i32, align 4
  %v112 = alloca i32, align 4
  %v113 = alloca [16 x i8], align 8
  %v114 = alloca i32, align 4
  %v115 = alloca i32, align 4
  store i32 0, ptr %v111, align 4
  store i32 1, ptr %v112, align 4
  %t0 = call ptr @"??0R@@QEAA@PEAH@Z"(ptr %v113, ptr %v111)
  %t1 = load i32, ptr %v112, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v113)
  store i8 1, ptr %m1, align 1
  %t4 = call i32 @"lambda.21"(ptr %m0)
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 5, %L2 ]
  store i32 %t5, ptr %v115, align 4
  %t6 = load i8, ptr %m1, align 1
  %t7 = icmp ne i8 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  call void @"??1R@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L5
L5:
  %t8 = load i32, ptr %v115, align 4
  store i32 %t8, ptr %v114, align 4
  %t9 = load i32, ptr %v114, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v111, align 4
  %t12 = add nsw i32 %t10, %t11
  call void @"??1R@@QEAA@XZ"(ptr %v113)
  ret i32 %t12
}

define internal zeroext i1 @"lambda.23"(ptr %closure) {
L0:
  %v117 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v117, align 8
  %t0 = load ptr, ptr %v117, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  %v117 = alloca ptr, align 8
  %v119 = alloca ptr, align 8
  %v120 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v117, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v119, align 8
  %t0 = load ptr, ptr %v117, align 8
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v120, ptr %t0)
  %t2 = call zeroext i1 @"lambda.23"(ptr %v120)
  %t3 = load ptr, ptr %v117, align 8
  %t4 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t3)
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 %t2 to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = load ptr, ptr %v119, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load ptr, ptr %v119, align 8
  %t12 = icmp eq ptr %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 4
  %t15 = add nsw i32 %t8, %t14
  ret i32 %t15
}

define dso_local i32 @"?t15@@YAHXZ"() {
L0:
  %v117 = alloca [16 x i8], align 8
  %v118 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v117, i32 0)
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v118, ptr %v117)
  %t2 = getelementptr inbounds i8, ptr %v118, i64 16
  store ptr %v117, ptr %t2, align 8
  %t3 = call i32 @"lambda.22"(ptr %v118)
  ret i32 %t3
}

define internal i32 @"lambda.25"(ptr %closure) {
L0:
  %v122 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v122, align 8
  %t0 = load ptr, ptr %v122, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v122, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal i32 @"lambda.26"(ptr %closure, ptr %a0) {
L0:
  %v124 = alloca ptr, align 8
  store ptr %a0, ptr %v124, align 8
  %t0 = load ptr, ptr %v124, align 8
  %t1 = call i32 @"lambda.25"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?t16@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %v122 = alloca [16 x i8], align 8
  %v123 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v122, i32 0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v123, ptr align 1 %m0, i64 1, i1 false)
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v122)
  %t2 = call i32 @"lambda.26"(ptr %v123, ptr %m1)
  ret i32 %t2
}

define internal i32 @"lambda.27"(ptr %closure) {
L0:
  %v126 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v126, align 8
  %t0 = load ptr, ptr %v126, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v126, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?t17@@YAHXZ"() {
L0:
  %v126 = alloca [16 x i8], align 8
  %v127 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v126, i32 0)
  call void @llvm.memset.p0.i64(ptr align 8 %v127, i8 0, i64 24, i1 false)
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v127, ptr %v126)
  %t2 = getelementptr inbounds i8, ptr %v127, i64 16
  store i32 3, ptr %t2, align 4
  %t3 = call i32 @"lambda.27"(ptr %v127)
  %t4 = getelementptr inbounds i8, ptr %v127, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.28"(ptr %closure) {
L0:
  %v129 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v129, align 8
  %t0 = load ptr, ptr %v129, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v129, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?t18@@YAHXZ"() {
L0:
  %v129 = alloca [16 x i8], align 8
  %v130 = alloca ptr, align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v129, i32 0)
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t2 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %t1, ptr %v129)
  store ptr %t1, ptr %v130, align 8
  %t3 = load ptr, ptr %v130, align 8
  %t4 = call i32 @"lambda.28"(ptr %t3)
  ret i32 %t4
}

define internal zeroext i1 @"lambda.29"(ptr %closure) {
L0:
  %v132 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v132, align 8
  %t0 = load ptr, ptr %v132, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

define dso_local i32 @"?t20@@YAHXZ"() {
L0:
  %v132 = alloca [16 x i8], align 8
  %v133 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v132, i32 0)
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v133, ptr %v132)
  %t2 = call zeroext i1 @"lambda.29"(ptr %v133)
  br i1 %t2, label %L1, label %L2
L1:
  ret i32 5
L2:
  ret i32 6
}

define internal zeroext i1 @"lambda.30"(ptr %closure) {
L0:
  %v135 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v135, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

define dso_local i32 @"?t21@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %v135 = alloca [16 x i8], align 8
  %v136 = alloca i32, align 4
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v135, i32 0)
  br i1 true, label %L1, label %L2
L1:
  %t1 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v135)
  store i8 1, ptr %m1, align 1
  %t2 = call zeroext i1 @"lambda.30"(ptr %m0)
  %t3 = zext i1 %t2 to i32
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 0, %L2 ]
  store i32 %t4, ptr %v136, align 4
  %t5 = load i8, ptr %m1, align 1
  %t6 = icmp ne i8 %t5, 0
  br i1 %t6, label %L4, label %L5
L4:
  store i8 0, ptr %m1, align 1
  br label %L5
L5:
  %t7 = load i32, ptr %v136, align 4
  ret i32 %t7
}

define internal zeroext i1 @"lambda.31"(ptr %closure) {
L0:
  %v142 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

define internal i32 @"lambda.32"(ptr %closure) {
L0:
  %v143 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v143, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v138, align 8
  %t0 = load ptr, ptr %v143, align 8
  %t1 = call zeroext i1 @"lambda.31"(ptr %t0)
  %t2 = load ptr, ptr %v138, align 8
  %t3 = call zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %t2)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define internal i32 @"lambda.33"(ptr %closure) {
L0:
  %v146 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v146, align 8
  %t0 = load ptr, ptr %v146, align 8
  %t1 = call i32 @"lambda.32"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?t22@@YAHXZ"() {
L0:
  %v138 = alloca [16 x i8], align 8
  %v142 = alloca [16 x i8], align 8
  %v143 = alloca [16 x i8], align 8
  %v144 = alloca [32 x i8], align 8
  %v145 = alloca [32 x i8], align 8
  %t0 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v138, i32 0)
  %t1 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v142, i32 0)
  %t2 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v143, ptr %v142)
  %t3 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v144, ptr %v143)
  %t4 = getelementptr inbounds i8, ptr %v144, i64 16
  %t5 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %t4, ptr %v138)
  %t6 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %v145, ptr %v144)
  %t7 = getelementptr inbounds i8, ptr %v145, i64 16
  %t8 = getelementptr inbounds i8, ptr %v144, i64 16
  %t9 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = call i32 @"lambda.33"(ptr %v145)
  %t11 = getelementptr inbounds i8, ptr %v145, i64 16
  %t12 = getelementptr inbounds i8, ptr %v144, i64 16
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 11
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t1@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 11
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t2@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 11
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t3@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 14
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t4@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 11
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t5@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 11
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"?t6@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 12
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"?t8@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 12
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"?t9@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 12
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"?t10@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 17
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"?t11@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 630
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"?t12@@YAHXZ"()
  %t23 = icmp ne i32 %t22, 0
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = call i32 @"?t13@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 13
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t26 = call i32 @"?t14@@YAHXZ"()
  %t27 = icmp ne i32 %t26, 21
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 14
L28:
  %t28 = call i32 @"?t15@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 7
  br i1 %t29, label %L29, label %L30
L29:
  ret i32 15
L30:
  %t30 = call i32 @"?t16@@YAHXZ"()
  %t31 = icmp ne i32 %t30, 11
  br i1 %t31, label %L31, label %L32
L31:
  ret i32 16
L32:
  %t32 = call i32 @"?t17@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 14
  br i1 %t33, label %L33, label %L34
L33:
  ret i32 17
L34:
  %t34 = call i32 @"?t18@@YAHXZ"()
  %t35 = icmp ne i32 %t34, 11
  br i1 %t35, label %L35, label %L36
L35:
  ret i32 18
L36:
  %t36 = call i32 @"?t20@@YAHXZ"()
  %t37 = icmp ne i32 %t36, 5
  br i1 %t37, label %L37, label %L38
L37:
  ret i32 19
L38:
  %t38 = call i32 @"?t21@@YAHXZ"()
  %t39 = icmp ne i32 %t38, 1
  br i1 %t39, label %L39, label %L40
L39:
  ret i32 20
L40:
  %t40 = call i32 @"?t22@@YAHXZ"()
  %t41 = icmp ne i32 %t40, 3
  br i1 %t41, label %L41, label %L42
L41:
  ret i32 21
L42:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0Self@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v26, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Self@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t3, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Self@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ok@Self@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = icmp eq ptr %t1, %t2
  ret i1 %t3
}

$"?ok@Self@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?1???R1?1??t1@@YAHXZ@QEBA@XZ@@@YAHV<lambda_1>@?1???R0?1??t1@@YAHXZ@QEBA@XZ@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?1???R1?1??t1@@YAHXZ@QEBA@XZ@@@YAHV<lambda_1>@?1???R0?1??t1@@YAHXZ@QEBA@XZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0R@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v17, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t4, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t10, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0R@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, -1
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1R@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Hold@V<lambda_1>@?1??t13@@YAHXZ@@@QEAA@V<lambda_1>@?1??t13@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = call ptr @"??0Self@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Hold@V<lambda_1>@?1??t13@@YAHXZ@@@QEAA@V<lambda_1>@?1??t13@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Hold@V<lambda_1>@?1??t13@@YAHXZ@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.20"(ptr %t0)
  ret i32 %t1
}

$"??R?$Hold@V<lambda_1>@?1??t13@@YAHXZ@@@QEBAHXZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

