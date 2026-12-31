target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHAEAH@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 1
}

define dso_local i32 @"?pick@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  ret i32 2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call i32 @"?pick@@YAHAEBH@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v39, align 8
  %t4 = call i32 @"?pick@@YAHAEBH@Z"(ptr %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?of_const@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = call i32 @"?pick@@YAHAEBH@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v43 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.7"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %v43, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.6"(ptr %m0, i32 1)
  ret i32 %t1
}

define dso_local i32 @"?of_const_made@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.4"(ptr %m0, i32 2)
  ret i32 %t1
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v46 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call i32 @"?pick@@YAHAEAH@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v46 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.10"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.9"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?of_own@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.8"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %v48 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v48 = alloca ptr, align 8
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v50, ptr %t0)
  %t2 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v51, ptr %v50)
  %t3 = call i32 @"lambda.13"(ptr %v51)
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"lambda.13"(ptr %v50)
  %t6 = add nsw i32 %t4, %t5
  call void @"??1S@@QEAA@XZ"(ptr %v51)
  call void @"??1S@@QEAA@XZ"(ptr %v50)
  ret i32 %t6
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v48 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.12"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?moved@@YAHUS@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"lambda.11"(ptr %m0)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  ret i32 %t2
}

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v54, align 8
  store i32 %a0, ptr %v55, align 4
  ret i32 101
}

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v54, align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = load ptr, ptr %v54, align 8
  store ptr %t0, ptr %v57, align 8
  %t1 = load ptr, ptr %v57, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load ptr, ptr %v52, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 101, %t3
  ret i32 %t4
}

define dso_local i32 @"?declared@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v52 = alloca i32, align 4
  %v54 = alloca ptr, align 8
  store i32 %a0, ptr %v52, align 4
  store ptr %v52, ptr %v54, align 8
  %t0 = load i32, ptr %v52, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = call i32 @"lambda.15"(ptr %m0, i32 1)
  %t5 = load i32, ptr %v52, align 4
  store i32 %t5, ptr %m1, align 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  %t7 = load ptr, ptr %v54, align 8
  store ptr %t7, ptr %t6, align 8
  %t8 = call i32 @"lambda.17"(ptr %m1, i32 1)
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v52, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define internal void @"lambda.20"(ptr %closure, ptr sret([8 x i8]) align 4 %ret) {
L0:
  %v70 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define internal void @"lambda.19"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  ret void
}

define internal i32 @"lambda.22"(ptr %closure, i32 %a0) {
L0:
  %v70 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v70, align 8
  store i32 %a0, ptr %v71, align 4
  %t0 = load ptr, ptr %v70, align 8
  %t1 = call i32 @"?val@@YAHAEBUS@@@Z"(ptr %t0)
  %t2 = load i32, ptr %v71, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define internal void @"lambda.24"(ptr %closure, ptr sret([8 x i8]) align 8 %ret) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v70 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

define internal void @"lambda.23"(ptr %closure, ptr sret([8 x i8]) align 8 %ret, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v69 = alloca double, align 8
  store double %a0, ptr %v69, align 8
  %t0 = load double, ptr %v69, align 8
  store double %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

define internal i32 @"lambda.26"(ptr %closure, i32 %a0) {
L0:
  %v70 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v70, align 8
  store i32 %a0, ptr %v71, align 4
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = call i32 @"?val@@YAHN@Z"(double %t1)
  %t3 = load i32, ptr %v71, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?each_call@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v68 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v68, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %m1, i32 5)
  call void @"lambda.19"(ptr %v68, ptr sret([8 x i8]) align 4 %m2, ptr %m1)
  call void @"lambda.20"(ptr %m2, ptr sret([8 x i8]) align 4 %m3)
  %t1 = call i32 @"lambda.22"(ptr %m3, i32 3)
  %t2 = mul nsw i32 %t1, 100
  call void @"lambda.23"(ptr %v68, ptr sret([8 x i8]) align 8 %m4, double 0x4004000000000000)
  call void @"lambda.24"(ptr %m4, ptr sret([8 x i8]) align 8 %m5)
  %t3 = call i32 @"lambda.26"(ptr %m5, i32 2)
  %t4 = add nsw i32 %t2, %t3
  call void @"??1S@@QEAA@XZ"(ptr %m3)
  call void @"??1S@@QEAA@XZ"(ptr %m2)
  ret i32 %t4
}

define internal void @"lambda.29"(ptr %closure, ptr sret([8 x i8]) align 4 %ret) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v76, ptr %t0)
  %t2 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %v76)
  call void @"??1S@@QEAA@XZ"(ptr %v76)
  ret void
}

define internal void @"lambda.28"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  ret void
}

define internal i32 @"lambda.32"(ptr %closure, i32 %a0) {
L0:
  %v76 = alloca ptr, align 8
  %v78 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  store i32 %a0, ptr %v78, align 4
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call i32 @"?val@@YAHAEBUS@@@Z"(ptr %t0)
  %t2 = load i32, ptr %v78, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define internal void @"lambda.31"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v76 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define internal void @"lambda.34"(ptr %closure, ptr sret([8 x i8]) align 8 %ret) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v75 = alloca ptr, align 8
  %v76 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %v76, align 8
  %t2 = load double, ptr %v76, align 8
  store double %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

define internal void @"lambda.33"(ptr %closure, ptr sret([8 x i8]) align 8 %ret, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v74 = alloca double, align 8
  store double %a0, ptr %v74, align 8
  %t0 = load double, ptr %v74, align 8
  store double %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

define internal i32 @"lambda.37"(ptr %closure, i32 %a0) {
L0:
  %v76 = alloca ptr, align 8
  %v78 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  store i32 %a0, ptr %v78, align 4
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = call i32 @"?val@@YAHN@Z"(double %t1)
  %t3 = load i32, ptr %v78, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define internal void @"lambda.36"(ptr %closure, ptr sret([8 x i8]) align 8 %ret, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

define dso_local i32 @"?each_call_deep@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v73 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v73, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %m1, i32 5)
  call void @"lambda.28"(ptr %v73, ptr sret([8 x i8]) align 4 %m2, ptr %m1)
  call void @"lambda.29"(ptr %m2, ptr sret([8 x i8]) align 4 %m3)
  call void @"lambda.31"(ptr %m3, ptr sret([8 x i8]) align 4 %m4, i32 3)
  %t1 = call i32 @"lambda.32"(ptr %m4, i32 2)
  %t2 = mul nsw i32 %t1, 100
  call void @"lambda.33"(ptr %v73, ptr sret([8 x i8]) align 8 %m5, double 0x3FF8000000000000)
  call void @"lambda.34"(ptr %m5, ptr sret([8 x i8]) align 8 %m6)
  call void @"lambda.36"(ptr %m6, ptr sret([8 x i8]) align 8 %m7, i32 2)
  %t3 = call i32 @"lambda.37"(ptr %m7, i32 3)
  %t4 = add nsw i32 %t2, %t3
  call void @"??1S@@QEAA@XZ"(ptr %m4)
  call void @"??1S@@QEAA@XZ"(ptr %m3)
  call void @"??1S@@QEAA@XZ"(ptr %m2)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call i32 @"?of_const@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?of_const_made@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?of_own@@YAHH@Z"(i32 1)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 4)
  %t8 = call i32 @"?moved@@YAHUS@@@Z"(ptr %m0)
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?declared@@YAHH@Z"(i32 3)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"??$declared_in@N@@YAHN@Z"(double 0x4004000000000000)
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"??$declared_in@H@@YAHH@Z"(i32 3)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"?each_call@@YAHXZ"()
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"?each_call_deep@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v24, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t4, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?val@@YAHAEBUS@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?val@@YAHAEBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?val@@YAHN@Z"(double %a0) comdat {
L0:
  %v33 = alloca double, align 8
  store double %a0, ptr %v33, align 8
  %t0 = load double, ptr %v33, align 8
  %t1 = sitofp i32 4 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

$"?val@@YAHN@Z" = comdat any

define internal i32 @"lambda.39"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v62, align 8
  store i32 %a0, ptr %v63, align 4
  ret i32 101
}

define internal i32 @"lambda.43"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v65, align 8
  store i32 %a0, ptr %v66, align 4
  ret i32 111
}

define internal i32 @"lambda.41"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v59 = alloca ptr, align 8
  %v64 = alloca i32, align 4
  %v65 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  store i32 %a0, ptr %v64, align 4
  %t0 = load ptr, ptr %v59, align 8
  store ptr %t0, ptr %v65, align 8
  %t1 = load ptr, ptr %v59, align 8
  %t2 = load double, ptr %t1, align 8
  store double %t2, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load ptr, ptr %v65, align 8
  %t5 = load double, ptr %t4, align 8
  store double %t5, ptr %t3, align 8
  %t6 = call i32 @"lambda.43"(ptr %m0, i32 1)
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$declared_in@N@@YAHN@Z"(double %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v59 = alloca double, align 8
  %v62 = alloca ptr, align 8
  store double %a0, ptr %v59, align 8
  store ptr %v59, ptr %v62, align 8
  %t0 = load double, ptr %v59, align 8
  store double %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v62, align 8
  %t3 = load double, ptr %t2, align 8
  store double %t3, ptr %t1, align 8
  %t4 = call i32 @"lambda.39"(ptr %m0, i32 1)
  %t5 = load double, ptr %v59, align 8
  store double %t5, ptr %m1, align 8
  %t6 = call i32 @"lambda.41"(ptr %m1, i32 2)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$declared_in@N@@YAHN@Z" = comdat any

define internal i32 @"lambda.45"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v62, align 8
  store i32 %a0, ptr %v63, align 4
  ret i32 101
}

define internal i32 @"lambda.49"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v65, align 8
  store i32 %a0, ptr %v66, align 4
  ret i32 111
}

define internal i32 @"lambda.47"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v59 = alloca ptr, align 8
  %v64 = alloca i32, align 4
  %v65 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  store i32 %a0, ptr %v64, align 4
  %t0 = load ptr, ptr %v59, align 8
  store ptr %t0, ptr %v65, align 8
  %t1 = load ptr, ptr %v59, align 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  %t4 = load ptr, ptr %v65, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = call i32 @"lambda.49"(ptr %m0, i32 1)
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$declared_in@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v59 = alloca i32, align 4
  %v62 = alloca ptr, align 8
  store i32 %a0, ptr %v59, align 4
  store ptr %v59, ptr %v62, align 8
  %t0 = load i32, ptr %v59, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v62, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = call i32 @"lambda.45"(ptr %m0, i32 1)
  %t5 = load i32, ptr %v59, align 4
  store i32 %t5, ptr %m1, align 4
  %t6 = call i32 @"lambda.47"(ptr %m1, i32 2)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$declared_in@H@@YAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

