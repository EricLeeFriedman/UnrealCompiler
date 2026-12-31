target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pair@@3U?$Two@HF@@A" = dso_local global [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v108 = alloca ptr, align 8
  %v109 = alloca [8 x i8], align 4
  %v110 = alloca ptr, align 8
  %v111 = alloca ptr, align 8
  store ptr @"?pair@@3U?$Two@HF@@A", ptr %v106, align 8
  %t0 = load ptr, ptr %v106, align 8
  store ptr %t0, ptr %v107, align 8
  %t1 = load ptr, ptr %v106, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store ptr %t2, ptr %v108, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v109, ptr align 4 @"?pair@@3U?$Two@HF@@A", i64 8, i1 false)
  store ptr %v109, ptr %v110, align 8
  %t3 = getelementptr inbounds i8, ptr %v109, i64 4
  store ptr %t3, ptr %v111, align 8
  %t4 = mul nsw i32 3, 1000
  %t5 = add nsw i32 %t4, 113
  ret i32 %t5
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t0, ptr @"?in_initializer@@3HA", align 4
  ret void
}

@"?in_initializer@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?in_default@@YAHH@Z"(i32 %a0) {
L0:
  %v112 = alloca i32, align 4
  store i32 %a0, ptr %v112, align 4
  %t0 = load i32, ptr %v112, align 4
  ret i32 %t0
}

define internal void @"lambda.2"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, ptr %a0, i32 %a1) {
L0:
  %v133 = alloca ptr, align 8
  %v134 = alloca i32, align 4
  store ptr %a0, ptr %v133, align 8
  store i32 %a1, ptr %v134, align 4
  %t0 = load ptr, ptr %v133, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load i32, ptr %v134, align 4
  store i32 %t3, ptr %t2, align 4
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  ret void
}

define internal void @"lambda.4"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v133 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  %v389 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v133, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v134, align 8
  store i32 %a0, ptr %v389, align 4
  %t0 = load ptr, ptr %v133, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load ptr, ptr %v134, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %ret, i64 8
  %t6 = load i32, ptr %v389, align 4
  store i32 %t6, ptr %t5, align 4
  ret void
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v134 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  %v133 = alloca ptr, align 8
  %v121 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v134, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v135, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v133, align 8
  store i32 %a0, ptr %v121, align 4
  %t0 = load ptr, ptr %v135, align 8
  %t1 = load ptr, ptr %v134, align 8
  %t2 = call i32 @"??$sum@US@@H@@YAHAEBUS@@AEBH@Z"(ptr %t1, ptr %t0)
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %v133, align 8
  %t5 = call i32 @"??$sum@H@@YAHAEBH@Z"(ptr %t4)
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v121, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal void @"lambda.7"(ptr %closure, ptr sret([1 x i8]) align 1 %ret) {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

define internal void @"lambda.9"(ptr %closure, ptr sret([16 x i8]) align 8 %ret, i32 %a0, ptr %a1, ptr %a2) {
L0:
  %v133 = alloca i32, align 4
  %v134 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  store i32 %a0, ptr %v133, align 4
  store ptr %a1, ptr %v134, align 8
  store ptr %a2, ptr %v135, align 8
  %t0 = load i32, ptr %v133, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  %t2 = load ptr, ptr %v134, align 8
  %t3 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %ret, i64 8
  %t5 = load ptr, ptr %v135, align 8
  store ptr %t5, ptr %t4, align 8
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  ret void
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v133 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  %v121 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v133, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v134, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v135, align 8
  store i32 %a0, ptr %v121, align 4
  %t0 = call i32 @"??$sum@$$V@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = load ptr, ptr %v135, align 8
  %t3 = load ptr, ptr %v134, align 8
  %t4 = load ptr, ptr %v133, align 8
  %t5 = call i32 @"??$sum@HUS@@PEBD@@YAHAEBHAEBUS@@AEBQEBD@Z"(ptr %t4, ptr %t3, ptr %t2)
  %t6 = add nsw i32 %t1, %t5
  %t7 = load i32, ptr %v121, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?two_packs@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %v118 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v118, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %m1, i32 1)
  call void @"lambda.2"(ptr %v118, ptr sret([8 x i8]) align 4 %m2, ptr %m1, i32 2)
  call void @"lambda.4"(ptr %m2, ptr sret([12 x i8]) align 4 %m3, i32 3)
  %t1 = call i32 @"lambda.6"(ptr %m3, i32 4)
  call void @"lambda.7"(ptr %v118, ptr sret([1 x i8]) align 1 %m4)
  %t2 = call ptr @"??0S@@QEAA@H@Z"(ptr %m5, i32 6)
  call void @"lambda.9"(ptr %m4, ptr sret([16 x i8]) align 8 %m6, i32 5, ptr %m5, ptr @.str.0)
  %t3 = call i32 @"lambda.11"(ptr %m6, i32 7)
  %t4 = add nsw i32 %t1, %t3
  %t5 = getelementptr inbounds i8, ptr %m6, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t5)
  call void @"??1S@@QEAA@XZ"(ptr %m3)
  call void @"??1S@@QEAA@XZ"(ptr %m2)
  ret i32 %t4
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v113 = alloca [8 x i8], align 4
  %v114 = alloca ptr, align 8
  %v115 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v113, ptr align 4 @"?pair@@3U?$Two@HF@@A", i64 8, i1 false)
  store ptr %v113, ptr %v114, align 8
  %t0 = getelementptr inbounds i8, ptr %v113, i64 4
  store ptr %t0, ptr %v115, align 8
  %t1 = mul nsw i32 3, 100
  %t2 = load ptr, ptr %v115, align 8
  %t3 = load i16, ptr %t2, align 2
  %t4 = sext i16 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %v131 = alloca i32, align 4
  store i32 2068, ptr %v131, align 4
  %t0 = load i32, ptr %v131, align 4
  %t1 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 5)
  %t2 = call i32 @"??$made@US@@@@YAHUS@@@Z"(ptr %m0)
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$referred@H@@YAHH@Z"(i32 4)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?of_none@@YAHH@Z"(i32 2)
  %t7 = add nsw i32 %t5, %t6
  %t8 = call ptr @"??0S@@QEAA@H@Z"(ptr %m1, i32 9)
  %t9 = call i32 @"??$in_fold@HUS@@@@YAHHUS@@@Z"(i32 1, ptr %m1)
  %t10 = add nsw i32 %t7, %t9
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 5, ptr %m2, align 4
  %t11 = load i32, ptr %m2, align 4
  %t12 = call i32 @"??$bound_in_fold@U?$One@H@@@@YAHU?$One@H@@@Z"(i32 %t11)
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr @"?in_initializer@@3HA", align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"lambda.12"(ptr %m3)
  %t17 = call i32 @"?in_default@@YAHH@Z"(i32 %t16)
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?two_packs@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  %t21 = call ptr @"??0S@@QEAA@H@Z"(ptr %m4, i32 2)
  %t22 = call i32 @"??$four_packs@HUS@@@@YAHHUS@@@Z"(i32 1, ptr %m4)
  %t23 = add nsw i32 %t20, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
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
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@US@@H@@YAHAEBUS@@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v133 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v133, align 8
  store ptr %a1, ptr %v134, align 8
  store i32 7, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %v133, align 8
  %t3 = call i32 @"?val@@YAHAEBUS@@@Z"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v45, align 4
  %t5 = load i32, ptr %v45, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = load ptr, ptr %v134, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = call i32 @"?val@@YAHH@Z"(i32 %t8)
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr %v45, align 4
  %t11 = load i32, ptr %v45, align 4
  ret i32 %t11
}

$"??$sum@US@@H@@YAHAEBUS@@AEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v133 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v133, align 8
  store i32 7, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %v133, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?val@@YAHH@Z"(i32 %t3)
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v45, align 4
  %t6 = load i32, ptr %v45, align 4
  ret i32 %t6
}

$"??$sum@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@$$V@@YAHXZ"() comdat {
L0:
  %v45 = alloca i32, align 4
  store i32 7, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  ret i32 %t0
}

$"??$sum@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HUS@@PEBD@@YAHAEBHAEBUS@@AEBQEBD@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v133 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v133, align 8
  store ptr %a1, ptr %v134, align 8
  store ptr %a2, ptr %v135, align 8
  store i32 7, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %v133, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?val@@YAHH@Z"(i32 %t3)
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v45, align 4
  %t6 = load i32, ptr %v45, align 4
  %t7 = mul nsw i32 %t6, 3
  %t8 = load ptr, ptr %v134, align 8
  %t9 = call i32 @"?val@@YAHAEBUS@@@Z"(ptr %t8)
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v45, align 4
  %t11 = load i32, ptr %v45, align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = load ptr, ptr %v135, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call i32 @"?val@@YAHPEBD@Z"(ptr %t14)
  %t16 = add nsw i32 %t12, %t15
  store i32 %t16, ptr %v45, align 4
  %t17 = load i32, ptr %v45, align 4
  ret i32 %t17
}

$"??$sum@HUS@@PEBD@@YAHAEBHAEBUS@@AEBQEBD@Z" = comdat any

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v133 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v133, align 8
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v133, align 8
  %t3 = call i32 @"??$sum@US@@@@YAHAEBUS@@@Z"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal void @"lambda.13"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v133 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define linkonce_odr dso_local i32 @"??$made@US@@@@YAHUS@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v133 = alloca ptr, align 8
  store ptr %a0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @"lambda.13"(ptr %m0, ptr sret([4 x i8]) align 4 %m1)
  %t2 = call i32 @"lambda.14"(ptr %m1)
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  ret i32 %t2
}

$"??$made@US@@@@YAHUS@@@Z" = comdat any

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v133 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v133, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 0
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$referred@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v133 = alloca i32, align 4
  store i32 %a0, ptr %v133, align 4
  store ptr %v133, ptr %m0, align 8
  %t0 = call i32 @"lambda.15"(ptr %m0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v133, align 4
  %t3 = add nsw i32 %t2, 0
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$referred@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  ret i32 7
}

define internal void @"lambda.18"(ptr %closure, ptr sret([1 x i8]) align 1 %ret) {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %v134 = alloca ptr, align 8
  %v133 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v134, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = call i32 @"?val@@YAHAEBUS@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v134, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?val@@YAHH@Z"(i32 %t3)
  %t5 = add nsw i32 %t4, 7
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define internal void @"lambda.20"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, ptr %a0, i32 %a1) {
L0:
  %v133 = alloca ptr, align 8
  %v134 = alloca i32, align 4
  store ptr %a0, ptr %v133, align 8
  store i32 %a1, ptr %v134, align 4
  %t0 = load i32, ptr %v134, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  %t2 = load ptr, ptr %v133, align 8
  %t3 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  ret void
}

define internal i32 @"lambda.24"(ptr %closure) {
L0:
  %t0 = call i32 @"??$sum@$$V@@YAHXZ"()
  ret i32 %t0
}

define internal i8 @"lambda.23"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i8 @"lambda.22"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define linkonce_odr dso_local i32 @"?of_none@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v87 = alloca i32, align 4
  %v89 = alloca [1 x i8], align 1
  %v91 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v87, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v89, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v91, ptr align 1 %m1, i64 1, i1 false)
  call void @"lambda.18"(ptr %v89, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call i32 @"lambda.19"(ptr %m2)
  %t1 = load i32, ptr %v87, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load i32, ptr %v87, align 4
  %t4 = call ptr @"??0S@@QEAA@H@Z"(ptr %m3, i32 %t3)
  call void @"lambda.20"(ptr %v89, ptr sret([8 x i8]) align 4 %m4, ptr %m3, i32 2)
  %t5 = call i32 @"lambda.21"(ptr %m4)
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i8 @"lambda.22"(ptr %v91)
  store i8 %t7, ptr %m5, align 1
  %t8 = call i8 @"lambda.23"(ptr %m5)
  store i8 %t8, ptr %m6, align 1
  %t9 = call i32 @"lambda.24"(ptr %m6)
  %t10 = add nsw i32 %t6, %t9
  %t11 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t11)
  ret i32 %t10
}

$"?of_none@@YAHH@Z" = comdat any

define internal i32 @"lambda.26"(ptr %closure) {
L0:
  %v133 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?val@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.25"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v133 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.26"(ptr %m0)
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

define internal i32 @"lambda.28"(ptr %closure) {
L0:
  %v134 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v134, align 8
  %t0 = load ptr, ptr %v134, align 8
  %t1 = call i32 @"?val@@YAHAEBUS@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.27"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v134 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v134, align 8
  %t0 = load ptr, ptr %v134, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"lambda.28"(ptr %m0)
  %t3 = mul nsw i32 %t2, 2
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$in_fold@HUS@@@@YAHHUS@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v133 = alloca i32, align 4
  %v134 = alloca ptr, align 8
  store i32 %a0, ptr %v133, align 4
  store ptr %a1, ptr %v134, align 8
  store ptr %v133, ptr %m0, align 8
  %t0 = call i32 @"lambda.25"(ptr %m0)
  %t1 = load ptr, ptr %v134, align 8
  store ptr %t1, ptr %m1, align 8
  %t2 = call i32 @"lambda.27"(ptr %m1)
  %t3 = add nsw i32 %t2, 0
  %t4 = add nsw i32 %t0, %t3
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  ret i32 %t4
}

$"??$in_fold@HUS@@@@YAHHUS@@@Z" = comdat any

define internal i32 @"lambda.29"(ptr %closure) {
L0:
  %v133 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  store ptr %t0, ptr %v102, align 8
  %t1 = load ptr, ptr %v102, align 8
  store ptr %t1, ptr %v103, align 8
  %t2 = load ptr, ptr %v103, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?val@@YAHH@Z"(i32 %t3)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$bound_in_fold@U?$One@H@@@@YAHU?$One@H@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v133 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v133, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v133, i64 4, i1 false)
  %t0 = call i32 @"lambda.29"(ptr %m0)
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

$"??$bound_in_fold@U?$One@H@@@@YAHU?$One@H@@@Z" = comdat any

define internal i32 @"lambda.36"(ptr %closure) {
L0:
  %v134 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  %v136 = alloca ptr, align 8
  %v137 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %v139 = alloca ptr, align 8
  %v133 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v134, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v135, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v136, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c3, ptr %v137, align 8
  %c4 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c4, ptr %v138, align 8
  %c5 = getelementptr inbounds i8, ptr %closure, i64 20
  store ptr %c5, ptr %v139, align 8
  %c6 = getelementptr inbounds i8, ptr %closure, i64 24
  store ptr %c6, ptr %v133, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = load ptr, ptr %v134, align 8
  %t2 = call i32 @"??$sum@HUS@@@@YAHAEBHAEBUS@@@Z"(ptr %t1, ptr %t0)
  %t3 = load ptr, ptr %v136, align 8
  %t4 = call i32 @"??$sum@H@@YAHAEBH@Z"(ptr %t3)
  %t5 = mul nsw i32 %t4, 2
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v137, align 8
  %t8 = call i32 @"??$sum@US@@@@YAHAEBUS@@@Z"(ptr %t7)
  %t9 = mul nsw i32 %t8, 3
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v139, align 8
  %t12 = load ptr, ptr %v138, align 8
  %t13 = call i32 @"??$sum@HH@@YAHAEBH0@Z"(ptr %t12, ptr %t11)
  %t14 = mul nsw i32 %t13, 5
  %t15 = add nsw i32 %t10, %t14
  %t16 = load ptr, ptr %v133, align 8
  %t17 = call i32 @"??$sum@US@@@@YAHAEBUS@@@Z"(ptr %t16)
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

define internal i32 @"lambda.35"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [28 x i8], align 4
  %v134 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  %v136 = alloca ptr, align 8
  %v137 = alloca ptr, align 8
  %v133 = alloca ptr, align 8
  %v389 = alloca i32, align 4
  %v390 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v134, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v135, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v136, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c3, ptr %v137, align 8
  %c4 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c4, ptr %v133, align 8
  store i32 %a0, ptr %v389, align 4
  store i32 %a1, ptr %v390, align 4
  %t0 = load ptr, ptr %v135, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v136, align 8
  %t4 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load ptr, ptr %v137, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %m0, i64 12
  %t9 = load ptr, ptr %v133, align 8
  %t10 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t8, ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %m0, i64 16
  %t12 = load i32, ptr %v389, align 4
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %m0, i64 20
  %t14 = load i32, ptr %v390, align 4
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %m0, i64 24
  %t16 = load ptr, ptr %v134, align 8
  %t17 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t15, ptr %t16)
  %t18 = call i32 @"lambda.36"(ptr %m0)
  %t19 = getelementptr inbounds i8, ptr %m0, i64 24
  call void @"??1S@@QEAA@XZ"(ptr %t19)
  %t20 = getelementptr inbounds i8, ptr %m0, i64 12
  call void @"??1S@@QEAA@XZ"(ptr %t20)
  %t21 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t21)
  ret i32 %t18
}

define internal i32 @"lambda.33"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [20 x i8], align 4
  %v134 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  %v133 = alloca ptr, align 8
  %v389 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v134, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v135, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v133, align 8
  store ptr %a0, ptr %v389, align 8
  %t0 = load ptr, ptr %v389, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v134, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load ptr, ptr %v135, align 8
  %t7 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t5, ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %m0, i64 12
  %t9 = load ptr, ptr %v133, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t8, align 4
  %t11 = getelementptr inbounds i8, ptr %m0, i64 16
  %t12 = load ptr, ptr %v389, align 8
  %t13 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t11, ptr %t12)
  %t14 = call i32 @"lambda.35"(ptr %m0, i32 4, i32 5)
  %t15 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @"??1S@@QEAA@XZ"(ptr %t15)
  %t16 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @"??1S@@QEAA@XZ"(ptr %t16)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  ret i32 %t14
}

define internal i32 @"lambda.31"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v133 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  %v389 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v133, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v134, align 8
  store i32 %a0, ptr %v389, align 4
  %t0 = load ptr, ptr %v133, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v134, align 8
  %t4 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load i32, ptr %v389, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = call ptr @"??0S@@QEAA@H@Z"(ptr %m1, i32 3)
  %t8 = call i32 @"lambda.33"(ptr %m0, ptr %m1)
  %t9 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t9)
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$four_packs@HUS@@@@YAHHUS@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v133 = alloca i32, align 4
  %v134 = alloca ptr, align 8
  store i32 %a0, ptr %v133, align 4
  store ptr %a1, ptr %v134, align 8
  %t0 = load i32, ptr %v133, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v134, align 8
  %t3 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = call i32 @"lambda.31"(ptr %m0, i32 2)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t5)
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  ret i32 %t4
}

$"??$four_packs@HUS@@@@YAHHUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?val@@YAHAEBUS@@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?val@@YAHAEBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?val@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  ret i32 %t0
}

$"?val@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?val@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

$"?val@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@US@@@@YAHAEBUS@@@Z"(ptr %a0) comdat {
L0:
  %v133 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v133, align 8
  store i32 7, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %v133, align 8
  %t3 = call i32 @"?val@@YAHAEBUS@@@Z"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v45, align 4
  %t5 = load i32, ptr %v45, align 4
  ret i32 %t5
}

$"??$sum@US@@@@YAHAEBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HUS@@@@YAHAEBHAEBUS@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v133 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v133, align 8
  store ptr %a1, ptr %v134, align 8
  store i32 7, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %v133, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?val@@YAHH@Z"(i32 %t3)
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v45, align 4
  %t6 = load i32, ptr %v45, align 4
  %t7 = mul nsw i32 %t6, 3
  %t8 = load ptr, ptr %v134, align 8
  %t9 = call i32 @"?val@@YAHAEBUS@@@Z"(ptr %t8)
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v45, align 4
  %t11 = load i32, ptr %v45, align 4
  ret i32 %t11
}

$"??$sum@HUS@@@@YAHAEBHAEBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@@YAHAEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v133 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v133, align 8
  store ptr %a1, ptr %v134, align 8
  store i32 7, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %v133, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?val@@YAHH@Z"(i32 %t3)
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v45, align 4
  %t6 = load i32, ptr %v45, align 4
  %t7 = mul nsw i32 %t6, 3
  %t8 = load ptr, ptr %v134, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = call i32 @"?val@@YAHH@Z"(i32 %t9)
  %t11 = add nsw i32 %t7, %t10
  store i32 %t11, ptr %v45, align 4
  %t12 = load i32, ptr %v45, align 4
  ret i32 %t12
}

$"??$sum@HH@@YAHAEBH0@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

