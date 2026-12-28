target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v53 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v53, align 8
  store i32 %a0, ptr %v55, align 4
  ret i32 1
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  %v53 = alloca [8 x i8], align 8
  %v54 = alloca [8 x i8], align 8
  store i32 0, ptr %v52, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v53, ptr %v52)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v54, ptr %v53)
  call void @"??1Q@@QEAA@XZ"(ptr %v54)
  call void @"??1Q@@QEAA@XZ"(ptr %v53)
  %t2 = load i32, ptr %v52, align 4
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v58 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v58, align 8
  store i32 %a0, ptr %v60, align 4
  ret i32 1
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v57 = alloca i32, align 4
  %v58 = alloca [8 x i8], align 8
  %v59 = alloca [8 x i8], align 8
  %v61 = alloca [8 x i8], align 8
  store i32 0, ptr %v57, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v58, ptr %v57)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v59, ptr %v58)
  %t2 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v59)
  %t3 = call ptr @"??0?$Dv@V<lambda_1>@?2??a2@@YAHXZ@@@QEAA@V<lambda_1>@?2??a2@@YAHXZ@@Z"(ptr %v61, ptr %m0)
  call void @"??1Q@@QEAA@XZ"(ptr %v61)
  call void @"??1Q@@QEAA@XZ"(ptr %v59)
  call void @"??1Q@@QEAA@XZ"(ptr %v58)
  %t4 = load i32, ptr %v57, align 4
  ret i32 %t4
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v64, align 8
  store i32 %a0, ptr %v66, align 4
  ret i32 1
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %v63 = alloca i32, align 4
  %v64 = alloca [8 x i8], align 8
  %v65 = alloca [8 x i8], align 8
  %v67 = alloca [8 x i8], align 8
  store i32 0, ptr %v63, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v64, ptr %v63)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v65, ptr %v64)
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v67, ptr %v65)
  call void @"??1Q@@QEAA@XZ"(ptr %v67)
  call void @"??1Q@@QEAA@XZ"(ptr %v65)
  call void @"??1Q@@QEAA@XZ"(ptr %v64)
  %t3 = load i32, ptr %v63, align 4
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v70 = alloca ptr, align 8
  %v72 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v70, align 8
  store i8 %a0, ptr %v72, align 1
  ret i32 2
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v69 = alloca i32, align 4
  %v70 = alloca [8 x i8], align 8
  %v71 = alloca [8 x i8], align 8
  store i32 0, ptr %v69, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v70, ptr %v69)
  call void @llvm.memset.p0.i64(ptr align 8 %v71, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v70)
  %t2 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v71, ptr %m0)
  call void @"??1Q@@QEAA@XZ"(ptr %m0)
  call void @"??1Q@@QEAA@XZ"(ptr %v71)
  call void @"??1Q@@QEAA@XZ"(ptr %v70)
  %t3 = load i32, ptr %v69, align 4
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v75 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  store i32 %a0, ptr %v77, align 4
  ret i32 1
}

define internal i32 @"lambda.5"(ptr %closure, i8 %a0) {
L0:
  %v75 = alloca ptr, align 8
  %v79 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  store i8 %a0, ptr %v79, align 1
  ret i32 2
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v74 = alloca i32, align 4
  %v75 = alloca [8 x i8], align 8
  %v76 = alloca [8 x i8], align 8
  %v78 = alloca [16 x i8], align 8
  store i32 0, ptr %v74, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v75, ptr %v74)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v76, ptr %v75)
  call void @llvm.memset.p0.i64(ptr align 8 %v78, i8 0, i64 16, i1 false)
  %t2 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v78, ptr %v76)
  %t3 = getelementptr inbounds i8, ptr %v78, i64 8
  %t4 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v75)
  %t5 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %t3, ptr %m0)
  call void @"??1Q@@QEAA@XZ"(ptr %m0)
  %t6 = getelementptr inbounds i8, ptr %v78, i64 8
  call void @"??1Q@@QEAA@XZ"(ptr %t6)
  call void @"??1Q@@QEAA@XZ"(ptr %v78)
  call void @"??1Q@@QEAA@XZ"(ptr %v76)
  call void @"??1Q@@QEAA@XZ"(ptr %v75)
  %t7 = load i32, ptr %v74, align 4
  ret i32 %t7
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v82 = alloca ptr, align 8
  %v84 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v82, align 8
  store i32 %a0, ptr %v84, align 4
  ret i32 1
}

define internal i32 @"lambda.7"(ptr %closure, i8 %a0) {
L0:
  %v82 = alloca ptr, align 8
  %v85 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v82, align 8
  store i8 %a0, ptr %v85, align 1
  ret i32 2
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v81 = alloca i32, align 4
  %v82 = alloca [8 x i8], align 8
  %v83 = alloca [16 x i8], align 8
  store i32 0, ptr %v81, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v82, ptr %v81)
  call void @llvm.memset.p0.i64(ptr align 8 %v83, i8 0, i64 16, i1 false)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v82)
  %t2 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v83, ptr %m0)
  %t3 = getelementptr inbounds i8, ptr %v83, i64 8
  %t4 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v82)
  %t5 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %t3, ptr %m1)
  call void @"??1Q@@QEAA@XZ"(ptr %m1)
  call void @"??1Q@@QEAA@XZ"(ptr %m0)
  %t6 = getelementptr inbounds i8, ptr %v83, i64 8
  call void @"??1Q@@QEAA@XZ"(ptr %t6)
  call void @"??1Q@@QEAA@XZ"(ptr %v83)
  call void @"??1Q@@QEAA@XZ"(ptr %v82)
  %t7 = load i32, ptr %v81, align 4
  ret i32 %t7
}

define internal i32 @"lambda.8"(ptr %closure, i8 %a0) {
L0:
  %v88 = alloca ptr, align 8
  %v90 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v88, align 8
  store i8 %a0, ptr %v90, align 1
  ret i32 2
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v87 = alloca i32, align 4
  %v88 = alloca [8 x i8], align 8
  %v89 = alloca [8 x i8], align 8
  store i32 0, ptr %v87, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v88, ptr %v87)
  call void @llvm.memset.p0.i64(ptr align 8 %v89, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v88)
  %t2 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v89, ptr %m0)
  call void @"??1Q@@QEAA@XZ"(ptr %m0)
  call void @"??1Q@@QEAA@XZ"(ptr %v89)
  call void @"??1Q@@QEAA@XZ"(ptr %v88)
  %t3 = load i32, ptr %v87, align 4
  ret i32 %t3
}

define internal i32 @"lambda.9"(ptr %closure, i8 %a0) {
L0:
  %v93 = alloca ptr, align 8
  %v95 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v93, align 8
  store i8 %a0, ptr %v95, align 1
  ret i32 2
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %v92 = alloca i32, align 4
  %v93 = alloca [8 x i8], align 8
  %v94 = alloca [8 x i8], align 8
  store i32 0, ptr %v92, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v93, ptr %v92)
  call void @llvm.memset.p0.i64(ptr align 8 %v94, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v94, ptr %v93)
  call void @"??1Q@@QEAA@XZ"(ptr %v94)
  call void @"??1Q@@QEAA@XZ"(ptr %v93)
  %t2 = load i32, ptr %v92, align 4
  ret i32 %t2
}

define internal i32 @"lambda.10"(ptr %closure, i8 %a0) {
L0:
  %v98 = alloca ptr, align 8
  %v100 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v98, align 8
  store i8 %a0, ptr %v100, align 1
  ret i32 2
}

define dso_local i32 @"?a9@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v97 = alloca i32, align 4
  %v98 = alloca [8 x i8], align 8
  %v99 = alloca [8 x i8], align 8
  %v101 = alloca [8 x i8], align 8
  store i32 0, ptr %v97, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v98, ptr %v97)
  call void @llvm.memset.p0.i64(ptr align 8 %v99, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v98)
  %t2 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v99, ptr %m0)
  call void @"??1Q@@QEAA@XZ"(ptr %m0)
  %t3 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v101, ptr %v99)
  call void @"??1Q@@QEAA@XZ"(ptr %v101)
  call void @"??1Q@@QEAA@XZ"(ptr %v99)
  call void @"??1Q@@QEAA@XZ"(ptr %v98)
  %t4 = load i32, ptr %v97, align 4
  ret i32 %t4
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v104 = alloca ptr, align 8
  %v106 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v104, align 8
  store i32 %a0, ptr %v106, align 4
  ret i32 1
}

define dso_local i32 @"?b1@@YAHXZ"() {
L0:
  %v103 = alloca i32, align 4
  %v104 = alloca [8 x i8], align 8
  %v105 = alloca [8 x i8], align 8
  %v107 = alloca [8 x i8], align 8
  %v108 = alloca [8 x i8], align 8
  %v109 = alloca [8 x i8], align 8
  store i32 0, ptr %v103, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v104, ptr %v103)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v105, ptr %v104)
  call void @llvm.memset.p0.i64(ptr align 8 %v107, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v107, ptr %v105)
  %t3 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v108, ptr %v107)
  %t4 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v109, ptr %v108)
  call void @"??1Q@@QEAA@XZ"(ptr %v109)
  call void @"??1Q@@QEAA@XZ"(ptr %v108)
  call void @"??1Q@@QEAA@XZ"(ptr %v107)
  call void @"??1Q@@QEAA@XZ"(ptr %v105)
  call void @"??1Q@@QEAA@XZ"(ptr %v104)
  %t5 = load i32, ptr %v103, align 4
  ret i32 %t5
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v112 = alloca ptr, align 8
  %v114 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v112, align 8
  store i32 %a0, ptr %v114, align 4
  ret i32 1
}

define dso_local i32 @"?b2@@YAHXZ"() {
L0:
  %v111 = alloca i32, align 4
  %v112 = alloca [8 x i8], align 8
  %v113 = alloca [8 x i8], align 8
  %v115 = alloca ptr, align 8
  store i32 0, ptr %v111, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v112, ptr %v111)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v113, ptr %v112)
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 8, i1 false)
  %t3 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %t2, ptr %v113)
  store ptr %t2, ptr %v115, align 8
  %t4 = load ptr, ptr %v115, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  call void @"??1Q@@QEAA@XZ"(ptr %t4)
  call void @"??3@YAXPEAX_K@Z"(ptr %t4, i64 8)
  br label %L2
L2:
  call void @"??1Q@@QEAA@XZ"(ptr %v113)
  call void @"??1Q@@QEAA@XZ"(ptr %v112)
  %t6 = load i32, ptr %v111, align 4
  ret i32 %t6
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v118 = alloca ptr, align 8
  %v120 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v118, align 8
  store i32 %a0, ptr %v120, align 4
  ret i32 1
}

define dso_local i32 @"?b3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v117 = alloca i32, align 4
  %v118 = alloca [8 x i8], align 8
  %v119 = alloca [8 x i8], align 8
  store i32 0, ptr %v117, align 4
  %t0 = call ptr @"??0Q@@QEAA@PEAH@Z"(ptr %v118, ptr %v117)
  %t1 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %v119, ptr %v118)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v119)
  call void @"??1Q@@QEAA@XZ"(ptr %m0)
  %t3 = load i32, ptr %v117, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %v117, align 4
  call void @"??1Q@@QEAA@XZ"(ptr %v119)
  call void @"??1Q@@QEAA@XZ"(ptr %v118)
  %t5 = load i32, ptr %v117, align 4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0Q@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Q@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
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
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Q@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Q@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Q@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Dv@V<lambda_1>@?2??a2@@YAHXZ@@@QEAA@V<lambda_1>@?2??a2@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v23, align 8
  %t2 = call ptr @"??0Q@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??1Q@@QEAA@XZ"(ptr %a0)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Dv@V<lambda_1>@?2??a2@@YAHXZ@@@QEAA@V<lambda_1>@?2??a2@@YAHXZ@@Z" = comdat any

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
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v122 = alloca i32, align 4
  store i32 %a0, ptr %v122, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v122, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

