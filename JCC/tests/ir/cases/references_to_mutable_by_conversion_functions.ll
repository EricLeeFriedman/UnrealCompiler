target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0B@@QEAA@UTag@@H@Z"(ptr @"?sb@@3UB@@A", i8 %t0, i32 10)
  ret void
}

@"?sb@@3UB@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0D@@QEAA@UTag@@H@Z"(ptr @"?sd@@3UD@@A", i8 %t0, i32 20)
  ret void
}

@"?sd@@3UD@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0D@@QEAA@UTag@@H@Z"(ptr @"?d9@@3UD@@A", i8 %t0, i32 9)
  ret void
}

@"?d9@@3UD@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?f@@YAHAEAUB@@@Z"(ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?fc@@YAHAEBUB@@@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local ptr @"?back@@YAAEAUB@@AEAUA@@@Z"(ptr %a0) {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  %t1 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %t0)
  ret ptr %t1
}

define dso_local ptr @"?back@@YAAEAUB@@AEAUE@@@Z"(ptr %a0) {
L0:
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %t0)
  ret ptr %t1
}

define dso_local ptr @"?cback@@YAAEBUB@@AEAUE@@@Z"(ptr %a0) {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %t0)
  ret ptr %t1
}

define dso_local ptr @"?cback@@YAAEBUB@@AEAUA@@@Z"(ptr %a0) {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = call ptr @"??BA@@QEGAAAEBUB@@XZ"(ptr %t0)
  ret ptr %t1
}

define dso_local i32 @"?templates@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$by_template@UG@@@@YAHUG@@H@Z"(i8 %t0, i32 77)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i32 @"??$by_template@UG1@@@@YAHUG1@@H@Z"(i8 %t2, i32 78)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i8, ptr %m2, align 1
  %t6 = call i32 @"??$by_template@UG2@@@@YAHUG2@@H@Z"(i8 %t5, i32 9)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %t0 = call i32 @"?templates@@YAHXZ"()
  %t1 = mul nsw i32 10000, %t0
  %t2 = load i8, ptr %m1, align 1
  %t3 = call ptr @"??0A@@QEAA@UTag@@H@Z"(ptr %m0, i8 %t2, i32 1)
  %t4 = load i32, ptr %m0, align 4
  %t5 = call i32 @"??$all@UA@@@@YAHUA@@@Z"(i32 %t4)
  %t6 = add nsw i32 %t1, %t5
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t7 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t7, align 4
  %t8 = load i64, ptr %m2, align 4
  %t9 = call i32 @"??$all@UE@@@@YAHUE@@@Z"(i64 %t8)
  %t10 = mul nsw i32 100, %t9
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@UTag@@H@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  store i32 %a1, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B@@QEAA@UTag@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@UTag@@H@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v38, align 1
  store i32 %a1, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v39, align 4
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??0B@@QEAA@UTag@@H@Z"(ptr %t0, i8 %t2, i32 %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@@QEAA@UTag@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?sd@@3UD@@A"
}

$"??BA@@QEAAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?sd@@3UD@@A"
}

$"??BE@@QEAAAEAUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BA@@QEGAAAEBUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?sb@@3UB@@A"
}

$"??BA@@QEGAAAEBUB@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_template@UG@@@@YAHUG@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v120 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v124 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  store i8 %a0, ptr %v120, align 1
  store i32 %a1, ptr %v121, align 4
  %t0 = call ptr @"??$?BUB@@@G@@QEBAAEAUB@@XZ"(ptr %v120)
  store ptr %t0, ptr %v124, align 8
  %t1 = call ptr @"??BG@@QEBAAEBUB@@XZ"(ptr %v120)
  store ptr %t1, ptr %v125, align 8
  %t2 = load ptr, ptr %v124, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v121, align 4
  %t5 = icmp ne i32 %t3, %t4
  %t6 = call ptr @"??$?BUB@@@G@@QEBAAEAUB@@XZ"(ptr %v120)
  %t7 = call i32 @"?f@@YAHAEAUB@@@Z"(ptr %t6)
  %t8 = load i32, ptr %v121, align 4
  %t9 = icmp ne i32 %t7, %t8
  %t10 = zext i1 %t5 to i32
  %t11 = zext i1 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  %t13 = call ptr @"??$?BUB@@@G@@QEBAAEAUB@@XZ"(ptr %v120)
  %t14 = load i32, ptr %t13, align 4
  %t15 = load i32, ptr %v121, align 4
  %t16 = icmp ne i32 %t14, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  %t19 = load ptr, ptr %v125, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp ne i32 %t20, 10
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t18, %t22
  %t24 = call ptr @"??BG@@QEBAAEBUB@@XZ"(ptr %v120)
  %t25 = call i32 @"?fc@@YAHAEBUB@@@Z"(ptr %t24)
  %t26 = icmp ne i32 %t25, 10
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t23, %t27
  ret i32 %t28
}

$"??$by_template@UG@@@@YAHUG@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_template@UG1@@@@YAHUG1@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v120 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v124 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  store i8 %a0, ptr %v120, align 1
  store i32 %a1, ptr %v121, align 4
  %t0 = call ptr @"??$?BUB@@@G1@@QEAAAEAUB@@XZ"(ptr %v120)
  store ptr %t0, ptr %v124, align 8
  %t1 = call ptr @"??BG1@@QEAAAEBUB@@XZ"(ptr %v120)
  store ptr %t1, ptr %v125, align 8
  %t2 = load ptr, ptr %v124, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v121, align 4
  %t5 = icmp ne i32 %t3, %t4
  %t6 = call ptr @"??$?BUB@@@G1@@QEAAAEAUB@@XZ"(ptr %v120)
  %t7 = call i32 @"?f@@YAHAEAUB@@@Z"(ptr %t6)
  %t8 = load i32, ptr %v121, align 4
  %t9 = icmp ne i32 %t7, %t8
  %t10 = zext i1 %t5 to i32
  %t11 = zext i1 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  %t13 = call ptr @"??$?BUB@@@G1@@QEAAAEAUB@@XZ"(ptr %v120)
  %t14 = load i32, ptr %t13, align 4
  %t15 = load i32, ptr %v121, align 4
  %t16 = icmp ne i32 %t14, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  %t19 = load ptr, ptr %v125, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp ne i32 %t20, 10
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t18, %t22
  %t24 = call ptr @"??BG1@@QEAAAEBUB@@XZ"(ptr %v120)
  %t25 = call i32 @"?fc@@YAHAEBUB@@@Z"(ptr %t24)
  %t26 = icmp ne i32 %t25, 10
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t23, %t27
  ret i32 %t28
}

$"??$by_template@UG1@@@@YAHUG1@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_template@UG2@@@@YAHUG2@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v120 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v124 = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  store i8 %a0, ptr %v120, align 1
  store i32 %a1, ptr %v121, align 4
  %t0 = call ptr @"??BG2@@QEAAAEAUD@@XZ"(ptr %v120)
  store ptr %t0, ptr %v124, align 8
  %t1 = call ptr @"??BG2@@QEAAAEBUB@@XZ"(ptr %v120)
  store ptr %t1, ptr %v125, align 8
  %t2 = load ptr, ptr %v124, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v121, align 4
  %t5 = icmp ne i32 %t3, %t4
  %t6 = call ptr @"??BG2@@QEAAAEAUD@@XZ"(ptr %v120)
  %t7 = call i32 @"?f@@YAHAEAUB@@@Z"(ptr %t6)
  %t8 = load i32, ptr %v121, align 4
  %t9 = icmp ne i32 %t7, %t8
  %t10 = zext i1 %t5 to i32
  %t11 = zext i1 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  %t13 = call ptr @"??BG2@@QEAAAEAUD@@XZ"(ptr %v120)
  %t14 = load i32, ptr %t13, align 4
  %t15 = load i32, ptr %v121, align 4
  %t16 = icmp ne i32 %t14, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  %t19 = load ptr, ptr %v125, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp ne i32 %t20, 10
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t18, %t22
  %t24 = call ptr @"??BG2@@QEAAAEBUB@@XZ"(ptr %v120)
  %t25 = call i32 @"?fc@@YAHAEBUB@@@Z"(ptr %t24)
  %t26 = icmp ne i32 %t25, 10
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t23, %t27
  ret i32 %t28
}

$"??$by_template@UG2@@@@YAHUG2@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@UTag@@H@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca [1 x i8], align 1
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v19, align 1
  store i32 %a1, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@UTag@@H@Z" = comdat any

define internal ptr @"lambda.0"(ptr %closure) {
L0:
  %v80 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %t0)
  ret ptr %t1
}

define linkonce_odr dso_local i32 @"??$all@UA@@@@YAHUA@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v83 = alloca i32, align 4
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca [8 x i8], align 8
  %v87 = alloca [16 x i8], align 8
  %v88 = alloca [16 x i8], align 8
  %v89 = alloca [8 x i8], align 8
  %v91 = alloca i32, align 4
  %v92 = alloca [2 x [4 x i8]], align 4
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store i32 %a0, ptr %v80, align 4
  store i32 0, ptr %v83, align 4
  %t0 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %v80)
  store ptr %t0, ptr %v84, align 8
  %t1 = call ptr @"??BA@@QEGAAAEBUB@@XZ"(ptr %v80)
  store ptr %t1, ptr %v85, align 8
  store ptr %v80, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v86, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v87, i8 0, i64 16, i1 false)
  %t2 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %v80)
  store ptr %t2, ptr %v87, align 8
  %t3 = getelementptr inbounds i8, ptr %v87, i64 8
  %t4 = call ptr @"??BA@@QEGAAAEBUB@@XZ"(ptr %v80)
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v88, i8 0, i64 16, i1 false)
  %t5 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %v80)
  store ptr %t5, ptr %v88, align 8
  %t6 = getelementptr inbounds i8, ptr %v88, i64 8
  %t7 = call ptr @"??BA@@QEGAAAEBUB@@XZ"(ptr %v80)
  store ptr %t7, ptr %t6, align 8
  %t8 = call ptr @"??0M@@QEAA@AEAUA@@@Z"(ptr %v89, ptr %v80)
  %t9 = load atomic i32, ptr @"?$TSS0@?1???$all@UA@@@@YAHUA@@@Z@4HA" unordered, align 4
  %t10 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp sgt i32 %t9, %t11
  br i1 %t12, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$all@UA@@@@YAHUA@@@Z@4HA")
  %t13 = load atomic i32, ptr @"?$TSS0@?1???$all@UA@@@@YAHUA@@@Z@4HA" unordered, align 4
  %t14 = icmp eq i32 %t13, -1
  br i1 %t14, label %L2, label %L3
L2:
  %v90 = getelementptr inbounds i8, ptr @"?sr@?1???$all@UA@@@@YAHUA@@@Z@4AEAUB@@EA", i64 0
  %t15 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %v80)
  store ptr %t15, ptr %v90, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$all@UA@@@@YAHUA@@@Z@4HA")
  br label %L3
L3:
  %t16 = icmp eq i64 4, 4
  br i1 %t16, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t17 = phi i32 [ 10, %L4 ], [ 20, %L5 ]
  store i32 %t17, ptr %v91, align 4
  %t18 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %v80)
  %t19 = call i32 @"?f@@YAHAEAUB@@@Z"(ptr %t18)
  %t20 = icmp ne i32 %t19, 20
  br i1 %t20, label %L7, label %L8
L7:
  %t21 = load i32, ptr %v83, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v83, align 4
  br label %L8
L8:
  %t23 = load ptr, ptr %v84, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp ne i32 %t24, 20
  br i1 %t25, label %L9, label %L10
L9:
  %t26 = load i32, ptr %v83, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v83, align 4
  br label %L10
L10:
  %t28 = call ptr @"??BA@@QEGAAAEBUB@@XZ"(ptr %v80)
  %t29 = call i32 @"?fc@@YAHAEBUB@@@Z"(ptr %t28)
  %t30 = load i32, ptr %v91, align 4
  %t31 = icmp ne i32 %t29, %t30
  br i1 %t31, label %L11, label %L12
L11:
  %t32 = load i32, ptr %v83, align 4
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr %v83, align 4
  br label %L12
L12:
  %t34 = load ptr, ptr %v85, align 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = load i32, ptr %v91, align 4
  %t37 = icmp ne i32 %t35, %t36
  br i1 %t37, label %L13, label %L14
L13:
  %t38 = load i32, ptr %v83, align 4
  %t39 = add nsw i32 %t38, 1
  store i32 %t39, ptr %v83, align 4
  br label %L14
L14:
  %t40 = call ptr @"lambda.0"(ptr %v86)
  %t41 = load i32, ptr %t40, align 4
  %t42 = icmp ne i32 %t41, 20
  br i1 %t42, label %L15, label %L16
L15:
  %t43 = load i32, ptr %v83, align 4
  %t44 = add nsw i32 %t43, 1
  store i32 %t44, ptr %v83, align 4
  br label %L16
L16:
  %t45 = load ptr, ptr %v87, align 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = icmp ne i32 %t46, 20
  br i1 %t47, label %L17, label %L18
L17:
  %t48 = load i32, ptr %v83, align 4
  %t49 = add nsw i32 %t48, 1
  store i32 %t49, ptr %v83, align 4
  br label %L18
L18:
  %t50 = getelementptr inbounds i8, ptr %v87, i64 8
  %t51 = load ptr, ptr %t50, align 8
  %t52 = load i32, ptr %t51, align 4
  %t53 = load i32, ptr %v91, align 4
  %t54 = icmp ne i32 %t52, %t53
  br i1 %t54, label %L19, label %L20
L19:
  %t55 = load i32, ptr %v83, align 4
  %t56 = add nsw i32 %t55, 1
  store i32 %t56, ptr %v83, align 4
  br label %L20
L20:
  %t57 = load ptr, ptr %v88, align 8
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp ne i32 %t58, 20
  br i1 %t59, label %L21, label %L22
L21:
  %t60 = load i32, ptr %v83, align 4
  %t61 = add nsw i32 %t60, 1
  store i32 %t61, ptr %v83, align 4
  br label %L22
L22:
  %t62 = load ptr, ptr %v89, align 8
  %t63 = load i32, ptr %t62, align 4
  %t64 = icmp ne i32 %t63, 20
  br i1 %t64, label %L23, label %L24
L23:
  %t65 = load i32, ptr %v83, align 4
  %t66 = add nsw i32 %t65, 1
  store i32 %t66, ptr %v83, align 4
  br label %L24
L24:
  %t67 = load ptr, ptr @"?sr@?1???$all@UA@@@@YAHUA@@@Z@4AEAUB@@EA", align 8
  %t68 = load i32, ptr %t67, align 4
  %t69 = icmp ne i32 %t68, 20
  br i1 %t69, label %L25, label %L26
L25:
  %t70 = load i32, ptr %v83, align 4
  %t71 = add nsw i32 %t70, 1
  store i32 %t71, ptr %v83, align 4
  br label %L26
L26:
  %t72 = call ptr @"?back@@YAAEAUB@@AEAUA@@@Z"(ptr %v80)
  %t73 = load i32, ptr %t72, align 4
  %t74 = icmp ne i32 %t73, 20
  br i1 %t74, label %L27, label %L28
L27:
  %t75 = load i32, ptr %v83, align 4
  %t76 = add nsw i32 %t75, 1
  store i32 %t76, ptr %v83, align 4
  br label %L28
L28:
  %t77 = call ptr @"?cback@@YAAEBUB@@AEAUA@@@Z"(ptr %v80)
  %t78 = load i32, ptr %t77, align 4
  %t79 = load i32, ptr %v91, align 4
  %t80 = icmp ne i32 %t78, %t79
  br i1 %t80, label %L29, label %L30
L29:
  %t81 = load i32, ptr %v83, align 4
  %t82 = add nsw i32 %t81, 1
  store i32 %t82, ptr %v83, align 4
  br label %L30
L30:
  %t83 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %v80)
  %t84 = call i32 @"??$ft@H@@YAHHAEAUB@@@Z"(i32 1, ptr %t83)
  %t85 = icmp ne i32 %t84, 20
  br i1 %t85, label %L31, label %L32
L31:
  %t86 = load i32, ptr %v83, align 4
  %t87 = add nsw i32 %t86, 1
  store i32 %t87, ptr %v83, align 4
  br label %L32
L32:
  %t88 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %v80)
  %t89 = load i32, ptr %t88, align 4
  %t90 = icmp ne i32 %t89, 20
  br i1 %t90, label %L33, label %L34
L33:
  %t91 = load i32, ptr %v83, align 4
  %t92 = add nsw i32 %t91, 1
  store i32 %t92, ptr %v83, align 4
  br label %L34
L34:
  %t93 = call ptr @"??BA@@QEGAAAEBUB@@XZ"(ptr %v80)
  %t94 = load i32, ptr %t93, align 4
  %t95 = load i32, ptr %v91, align 4
  %t96 = icmp ne i32 %t94, %t95
  br i1 %t96, label %L35, label %L36
L35:
  %t97 = load i32, ptr %v83, align 4
  %t98 = add nsw i32 %t97, 1
  store i32 %t98, ptr %v83, align 4
  br label %L36
L36:
  br i1 true, label %L37, label %L38
L37:
  %t99 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %v80)
  br label %L39
L38:
  br label %L39
L39:
  %t100 = phi ptr [ %t99, %L37 ], [ @"?sb@@3UB@@A", %L38 ]
  %t101 = load i32, ptr %t100, align 4
  %t102 = icmp ne i32 %t101, 20
  br i1 %t102, label %L40, label %L41
L40:
  %t103 = load i32, ptr %v83, align 4
  %t104 = add nsw i32 %t103, 1
  store i32 %t104, ptr %v83, align 4
  br label %L41
L41:
  %t105 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %v80)
  %t106 = load i32, ptr %t105, align 4
  %t107 = icmp ne i32 %t106, 20
  br i1 %t107, label %L42, label %L43
L42:
  %t108 = load i32, ptr %v83, align 4
  %t109 = add nsw i32 %t108, 1
  store i32 %t109, ptr %v83, align 4
  br label %L43
L43:
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v92, ptr align 4 %v80, i64 4, i1 false)
  %t110 = getelementptr inbounds i8, ptr %v92, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t110, ptr align 4 %v80, i64 4, i1 false)
  store ptr %v92, ptr %m1, align 8
  %t111 = getelementptr inbounds i8, ptr %v92, i64 8
  store ptr %t111, ptr %m2, align 8
  br label %L44
L44:
  %t112 = load ptr, ptr %m1, align 8
  %t113 = load ptr, ptr %m2, align 8
  %t114 = icmp ne ptr %t112, %t113
  br i1 %t114, label %L45, label %L47
L45:
  %t115 = load ptr, ptr %m1, align 8
  %t116 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %t115)
  store ptr %t116, ptr %v93, align 8
  %t117 = load ptr, ptr %v93, align 8
  %t118 = load i32, ptr %t117, align 4
  %t119 = icmp ne i32 %t118, 20
  br i1 %t119, label %L48, label %L49
L48:
  %t120 = load i32, ptr %v83, align 4
  %t121 = add nsw i32 %t120, 1
  store i32 %t121, ptr %v83, align 4
  br label %L49
L49:
  br label %L46
L46:
  %t122 = load ptr, ptr %m1, align 8
  %t123 = getelementptr inbounds i8, ptr %t122, i64 4
  store ptr %t123, ptr %m1, align 8
  br label %L44
L47:
  store ptr %v92, ptr %m3, align 8
  %t124 = getelementptr inbounds i8, ptr %v92, i64 8
  store ptr %t124, ptr %m4, align 8
  br label %L50
L50:
  %t125 = load ptr, ptr %m3, align 8
  %t126 = load ptr, ptr %m4, align 8
  %t127 = icmp ne ptr %t125, %t126
  br i1 %t127, label %L51, label %L53
L51:
  %t128 = load ptr, ptr %m3, align 8
  %t129 = call ptr @"??BA@@QEGAAAEBUB@@XZ"(ptr %t128)
  store ptr %t129, ptr %v94, align 8
  %t130 = load ptr, ptr %v94, align 8
  %t131 = load i32, ptr %t130, align 4
  %t132 = load i32, ptr %v91, align 4
  %t133 = icmp ne i32 %t131, %t132
  br i1 %t133, label %L54, label %L55
L54:
  %t134 = load i32, ptr %v83, align 4
  %t135 = add nsw i32 %t134, 1
  store i32 %t135, ptr %v83, align 4
  br label %L55
L55:
  br label %L52
L52:
  %t136 = load ptr, ptr %m3, align 8
  %t137 = getelementptr inbounds i8, ptr %t136, i64 4
  store ptr %t137, ptr %m3, align 8
  br label %L50
L53:
  store ptr %v92, ptr %v95, align 8
  %t138 = load ptr, ptr %v95, align 8
  store ptr %t138, ptr %m5, align 8
  %t139 = getelementptr inbounds i8, ptr %t138, i64 8
  store ptr %t139, ptr %m6, align 8
  br label %L56
L56:
  %t140 = load ptr, ptr %m5, align 8
  %t141 = load ptr, ptr %m6, align 8
  %t142 = icmp ne ptr %t140, %t141
  br i1 %t142, label %L57, label %L59
L57:
  %t143 = load ptr, ptr %m5, align 8
  %t144 = call ptr @"??$?0AEBUA@@@B@@QEAA@AEBUA@@@Z"(ptr %m7, ptr %t143)
  store ptr %m7, ptr %v96, align 8
  %t145 = icmp ne i64 4, 4
  br i1 %t145, label %L60, label %L61
L60:
  %t146 = load ptr, ptr %v96, align 8
  %t147 = load i32, ptr %t146, align 4
  %t148 = icmp ne i32 %t147, 10
  br i1 %t148, label %L62, label %L63
L62:
  %t149 = load i32, ptr %v83, align 4
  %t150 = add nsw i32 %t149, 1
  store i32 %t150, ptr %v83, align 4
  br label %L63
L63:
  br label %L61
L61:
  br label %L58
L58:
  %t151 = load ptr, ptr %m5, align 8
  %t152 = getelementptr inbounds i8, ptr %t151, i64 4
  store ptr %t152, ptr %m5, align 8
  br label %L56
L59:
  %t153 = load i32, ptr %v83, align 4
  ret i32 %t153
}

$"??$all@UA@@@@YAHUA@@@Z" = comdat any

define internal ptr @"lambda.1"(ptr %closure) {
L0:
  %v80 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %t0)
  ret ptr %t1
}

define linkonce_odr dso_local i32 @"??$all@UE@@@@YAHUE@@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %v80 = alloca [8 x i8], align 4
  %v83 = alloca i32, align 4
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca [8 x i8], align 8
  %v87 = alloca [16 x i8], align 8
  %v88 = alloca [16 x i8], align 8
  %v89 = alloca [8 x i8], align 8
  %v91 = alloca i32, align 4
  %v92 = alloca [2 x [8 x i8]], align 4
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store i64 %a0, ptr %v80, align 4
  store i32 0, ptr %v83, align 4
  %t0 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  store ptr %t0, ptr %v84, align 8
  %t1 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  store ptr %t1, ptr %v85, align 8
  store ptr %v80, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v86, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v87, i8 0, i64 16, i1 false)
  %t2 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  store ptr %t2, ptr %v87, align 8
  %t3 = getelementptr inbounds i8, ptr %v87, i64 8
  %t4 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v88, i8 0, i64 16, i1 false)
  %t5 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  store ptr %t5, ptr %v88, align 8
  %t6 = getelementptr inbounds i8, ptr %v88, i64 8
  %t7 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  store ptr %t7, ptr %t6, align 8
  %t8 = call ptr @"??0M@@QEAA@AEAUE@@@Z"(ptr %v89, ptr %v80)
  %t9 = load atomic i32, ptr @"?$TSS0@?1???$all@UE@@@@YAHUE@@@Z@4HA" unordered, align 4
  %t10 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp sgt i32 %t9, %t11
  br i1 %t12, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$all@UE@@@@YAHUE@@@Z@4HA")
  %t13 = load atomic i32, ptr @"?$TSS0@?1???$all@UE@@@@YAHUE@@@Z@4HA" unordered, align 4
  %t14 = icmp eq i32 %t13, -1
  br i1 %t14, label %L2, label %L3
L2:
  %v90 = getelementptr inbounds i8, ptr @"?sr@?1???$all@UE@@@@YAHUE@@@Z@4AEAUB@@EA", i64 0
  %t15 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  store ptr %t15, ptr %v90, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$all@UE@@@@YAHUE@@@Z@4HA")
  br label %L3
L3:
  %t16 = icmp eq i64 8, 4
  br i1 %t16, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t17 = phi i32 [ 10, %L4 ], [ 20, %L5 ]
  store i32 %t17, ptr %v91, align 4
  %t18 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  %t19 = call i32 @"?f@@YAHAEAUB@@@Z"(ptr %t18)
  %t20 = icmp ne i32 %t19, 20
  br i1 %t20, label %L7, label %L8
L7:
  %t21 = load i32, ptr %v83, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v83, align 4
  br label %L8
L8:
  %t23 = load ptr, ptr %v84, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp ne i32 %t24, 20
  br i1 %t25, label %L9, label %L10
L9:
  %t26 = load i32, ptr %v83, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v83, align 4
  br label %L10
L10:
  %t28 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  %t29 = call i32 @"?fc@@YAHAEBUB@@@Z"(ptr %t28)
  %t30 = load i32, ptr %v91, align 4
  %t31 = icmp ne i32 %t29, %t30
  br i1 %t31, label %L11, label %L12
L11:
  %t32 = load i32, ptr %v83, align 4
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr %v83, align 4
  br label %L12
L12:
  %t34 = load ptr, ptr %v85, align 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = load i32, ptr %v91, align 4
  %t37 = icmp ne i32 %t35, %t36
  br i1 %t37, label %L13, label %L14
L13:
  %t38 = load i32, ptr %v83, align 4
  %t39 = add nsw i32 %t38, 1
  store i32 %t39, ptr %v83, align 4
  br label %L14
L14:
  %t40 = call ptr @"lambda.1"(ptr %v86)
  %t41 = load i32, ptr %t40, align 4
  %t42 = icmp ne i32 %t41, 20
  br i1 %t42, label %L15, label %L16
L15:
  %t43 = load i32, ptr %v83, align 4
  %t44 = add nsw i32 %t43, 1
  store i32 %t44, ptr %v83, align 4
  br label %L16
L16:
  %t45 = load ptr, ptr %v87, align 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = icmp ne i32 %t46, 20
  br i1 %t47, label %L17, label %L18
L17:
  %t48 = load i32, ptr %v83, align 4
  %t49 = add nsw i32 %t48, 1
  store i32 %t49, ptr %v83, align 4
  br label %L18
L18:
  %t50 = getelementptr inbounds i8, ptr %v87, i64 8
  %t51 = load ptr, ptr %t50, align 8
  %t52 = load i32, ptr %t51, align 4
  %t53 = load i32, ptr %v91, align 4
  %t54 = icmp ne i32 %t52, %t53
  br i1 %t54, label %L19, label %L20
L19:
  %t55 = load i32, ptr %v83, align 4
  %t56 = add nsw i32 %t55, 1
  store i32 %t56, ptr %v83, align 4
  br label %L20
L20:
  %t57 = load ptr, ptr %v88, align 8
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp ne i32 %t58, 20
  br i1 %t59, label %L21, label %L22
L21:
  %t60 = load i32, ptr %v83, align 4
  %t61 = add nsw i32 %t60, 1
  store i32 %t61, ptr %v83, align 4
  br label %L22
L22:
  %t62 = load ptr, ptr %v89, align 8
  %t63 = load i32, ptr %t62, align 4
  %t64 = icmp ne i32 %t63, 20
  br i1 %t64, label %L23, label %L24
L23:
  %t65 = load i32, ptr %v83, align 4
  %t66 = add nsw i32 %t65, 1
  store i32 %t66, ptr %v83, align 4
  br label %L24
L24:
  %t67 = load ptr, ptr @"?sr@?1???$all@UE@@@@YAHUE@@@Z@4AEAUB@@EA", align 8
  %t68 = load i32, ptr %t67, align 4
  %t69 = icmp ne i32 %t68, 20
  br i1 %t69, label %L25, label %L26
L25:
  %t70 = load i32, ptr %v83, align 4
  %t71 = add nsw i32 %t70, 1
  store i32 %t71, ptr %v83, align 4
  br label %L26
L26:
  %t72 = call ptr @"?back@@YAAEAUB@@AEAUE@@@Z"(ptr %v80)
  %t73 = load i32, ptr %t72, align 4
  %t74 = icmp ne i32 %t73, 20
  br i1 %t74, label %L27, label %L28
L27:
  %t75 = load i32, ptr %v83, align 4
  %t76 = add nsw i32 %t75, 1
  store i32 %t76, ptr %v83, align 4
  br label %L28
L28:
  %t77 = call ptr @"?cback@@YAAEBUB@@AEAUE@@@Z"(ptr %v80)
  %t78 = load i32, ptr %t77, align 4
  %t79 = load i32, ptr %v91, align 4
  %t80 = icmp ne i32 %t78, %t79
  br i1 %t80, label %L29, label %L30
L29:
  %t81 = load i32, ptr %v83, align 4
  %t82 = add nsw i32 %t81, 1
  store i32 %t82, ptr %v83, align 4
  br label %L30
L30:
  %t83 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  %t84 = call i32 @"??$ft@H@@YAHHAEAUB@@@Z"(i32 1, ptr %t83)
  %t85 = icmp ne i32 %t84, 20
  br i1 %t85, label %L31, label %L32
L31:
  %t86 = load i32, ptr %v83, align 4
  %t87 = add nsw i32 %t86, 1
  store i32 %t87, ptr %v83, align 4
  br label %L32
L32:
  %t88 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  %t89 = load i32, ptr %t88, align 4
  %t90 = icmp ne i32 %t89, 20
  br i1 %t90, label %L33, label %L34
L33:
  %t91 = load i32, ptr %v83, align 4
  %t92 = add nsw i32 %t91, 1
  store i32 %t92, ptr %v83, align 4
  br label %L34
L34:
  %t93 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  %t94 = load i32, ptr %t93, align 4
  %t95 = load i32, ptr %v91, align 4
  %t96 = icmp ne i32 %t94, %t95
  br i1 %t96, label %L35, label %L36
L35:
  %t97 = load i32, ptr %v83, align 4
  %t98 = add nsw i32 %t97, 1
  store i32 %t98, ptr %v83, align 4
  br label %L36
L36:
  br i1 true, label %L37, label %L38
L37:
  %t99 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  br label %L39
L38:
  br label %L39
L39:
  %t100 = phi ptr [ %t99, %L37 ], [ @"?sb@@3UB@@A", %L38 ]
  %t101 = load i32, ptr %t100, align 4
  %t102 = icmp ne i32 %t101, 20
  br i1 %t102, label %L40, label %L41
L40:
  %t103 = load i32, ptr %v83, align 4
  %t104 = add nsw i32 %t103, 1
  store i32 %t104, ptr %v83, align 4
  br label %L41
L41:
  %t105 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %v80)
  %t106 = load i32, ptr %t105, align 4
  %t107 = icmp ne i32 %t106, 20
  br i1 %t107, label %L42, label %L43
L42:
  %t108 = load i32, ptr %v83, align 4
  %t109 = add nsw i32 %t108, 1
  store i32 %t109, ptr %v83, align 4
  br label %L43
L43:
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v92, ptr align 4 %v80, i64 8, i1 false)
  %t110 = getelementptr inbounds i8, ptr %v92, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t110, ptr align 4 %v80, i64 8, i1 false)
  store ptr %v92, ptr %m1, align 8
  %t111 = getelementptr inbounds i8, ptr %v92, i64 16
  store ptr %t111, ptr %m2, align 8
  br label %L44
L44:
  %t112 = load ptr, ptr %m1, align 8
  %t113 = load ptr, ptr %m2, align 8
  %t114 = icmp ne ptr %t112, %t113
  br i1 %t114, label %L45, label %L47
L45:
  %t115 = load ptr, ptr %m1, align 8
  %t116 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %t115)
  store ptr %t116, ptr %v93, align 8
  %t117 = load ptr, ptr %v93, align 8
  %t118 = load i32, ptr %t117, align 4
  %t119 = icmp ne i32 %t118, 20
  br i1 %t119, label %L48, label %L49
L48:
  %t120 = load i32, ptr %v83, align 4
  %t121 = add nsw i32 %t120, 1
  store i32 %t121, ptr %v83, align 4
  br label %L49
L49:
  br label %L46
L46:
  %t122 = load ptr, ptr %m1, align 8
  %t123 = getelementptr inbounds i8, ptr %t122, i64 8
  store ptr %t123, ptr %m1, align 8
  br label %L44
L47:
  store ptr %v92, ptr %m3, align 8
  %t124 = getelementptr inbounds i8, ptr %v92, i64 16
  store ptr %t124, ptr %m4, align 8
  br label %L50
L50:
  %t125 = load ptr, ptr %m3, align 8
  %t126 = load ptr, ptr %m4, align 8
  %t127 = icmp ne ptr %t125, %t126
  br i1 %t127, label %L51, label %L53
L51:
  %t128 = load ptr, ptr %m3, align 8
  %t129 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %t128)
  store ptr %t129, ptr %v94, align 8
  %t130 = load ptr, ptr %v94, align 8
  %t131 = load i32, ptr %t130, align 4
  %t132 = load i32, ptr %v91, align 4
  %t133 = icmp ne i32 %t131, %t132
  br i1 %t133, label %L54, label %L55
L54:
  %t134 = load i32, ptr %v83, align 4
  %t135 = add nsw i32 %t134, 1
  store i32 %t135, ptr %v83, align 4
  br label %L55
L55:
  br label %L52
L52:
  %t136 = load ptr, ptr %m3, align 8
  %t137 = getelementptr inbounds i8, ptr %t136, i64 8
  store ptr %t137, ptr %m3, align 8
  br label %L50
L53:
  store ptr %v92, ptr %v95, align 8
  %t138 = load ptr, ptr %v95, align 8
  store ptr %t138, ptr %m5, align 8
  %t139 = getelementptr inbounds i8, ptr %t138, i64 16
  store ptr %t139, ptr %m6, align 8
  br label %L56
L56:
  %t140 = load ptr, ptr %m5, align 8
  %t141 = load ptr, ptr %m6, align 8
  %t142 = icmp ne ptr %t140, %t141
  br i1 %t142, label %L57, label %L59
L57:
  %t143 = load ptr, ptr %m5, align 8
  %t144 = call ptr @"??BE@@QEBAAEBUB@@XZ"(ptr %t143)
  store ptr %t144, ptr %v96, align 8
  %t145 = icmp ne i64 8, 4
  br i1 %t145, label %L60, label %L61
L60:
  %t146 = load ptr, ptr %v96, align 8
  %t147 = load i32, ptr %t146, align 4
  %t148 = icmp ne i32 %t147, 10
  br i1 %t148, label %L62, label %L63
L62:
  %t149 = load i32, ptr %v83, align 4
  %t150 = add nsw i32 %t149, 1
  store i32 %t150, ptr %v83, align 4
  br label %L63
L63:
  br label %L61
L61:
  br label %L58
L58:
  %t151 = load ptr, ptr %m5, align 8
  %t152 = getelementptr inbounds i8, ptr %t151, i64 8
  store ptr %t152, ptr %m5, align 8
  br label %L56
L59:
  %t153 = load i32, ptr %v83, align 4
  ret i32 %t153
}

$"??$all@UE@@@@YAHUE@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?BUB@@@G@@QEBAAEAUB@@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$?BUB@@@G@@QEBAAEAUB@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$?BUB@@@G@@QEBAAEAUB@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$?BUB@@@G@@QEBAAEAUB@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v104 = getelementptr inbounds i8, ptr @"?u@?1???$?BUB@@@G@@QEBAAEAUB@@XZ@4U2@A", i64 0
  %t6 = load i8, ptr %m0, align 1
  %t7 = call ptr @"??0B@@QEAA@UTag@@H@Z"(ptr %v104, i8 %t6, i32 77)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$?BUB@@@G@@QEBAAEAUB@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?u@?1???$?BUB@@@G@@QEBAAEAUB@@XZ@4U2@A"
}

$"??$?BUB@@@G@@QEBAAEAUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BG@@QEBAAEBUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?sb@@3UB@@A"
}

$"??BG@@QEBAAEBUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BUB@@@G1@@QEAAAEAUB@@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$?BUB@@@G1@@QEAAAEAUB@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$?BUB@@@G1@@QEAAAEAUB@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$?BUB@@@G1@@QEAAAEAUB@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v111 = getelementptr inbounds i8, ptr @"?u@?1???$?BUB@@@G1@@QEAAAEAUB@@XZ@4U2@A", i64 0
  %t6 = load i8, ptr %m0, align 1
  %t7 = call ptr @"??0B@@QEAA@UTag@@H@Z"(ptr %v111, i8 %t6, i32 78)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$?BUB@@@G1@@QEAAAEAUB@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?u@?1???$?BUB@@@G1@@QEAAAEAUB@@XZ@4U2@A"
}

$"??$?BUB@@@G1@@QEAAAEAUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BG1@@QEAAAEBUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?sb@@3UB@@A"
}

$"??BG1@@QEAAAEBUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BG2@@QEAAAEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?d9@@3UD@@A"
}

$"??BG2@@QEAAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BG2@@QEAAAEBUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?sb@@3UB@@A"
}

$"??BG2@@QEAAAEBUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@AEAUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v63, align 8
  %t3 = call ptr @"??BA@@QEAAAEAUD@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0M@@QEAA@AEAUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ft@H@@YAHHAEAUB@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca ptr, align 8
  store i32 %a0, ptr %v56, align 4
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$ft@H@@YAHHAEAUB@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBUA@@@B@@QEAA@AEBUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 30, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEBUA@@@B@@QEAA@AEBUA@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@AEAUE@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v65, align 8
  %t3 = call ptr @"??BE@@QEAAAEAUB@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0M@@QEAA@AEAUE@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BE@@QEBAAEBUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?sb@@3UB@@A"
}

$"??BE@@QEBAAEBUB@@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?sr@?1???$all@UA@@@@YAHUA@@@Z@4AEAUB@@EA" = comdat any

@"?sr@?1???$all@UA@@@@YAHUA@@@Z@4AEAUB@@EA" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$TSS0@?1???$all@UA@@@@YAHUA@@@Z@4HA" = comdat any

@"?$TSS0@?1???$all@UA@@@@YAHUA@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?sr@?1???$all@UE@@@@YAHUE@@@Z@4AEAUB@@EA" = comdat any

@"?sr@?1???$all@UE@@@@YAHUE@@@Z@4AEAUB@@EA" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$TSS0@?1???$all@UE@@@@YAHUE@@@Z@4HA" = comdat any

@"?$TSS0@?1???$all@UE@@@@YAHUE@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?u@?1???$?BUB@@@G@@QEBAAEAUB@@XZ@4U2@A" = comdat any

@"?u@?1???$?BUB@@@G@@QEBAAEAUB@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???$?BUB@@@G@@QEBAAEAUB@@XZ@4HA" = comdat any

@"?$TSS0@?1???$?BUB@@@G@@QEBAAEAUB@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?u@?1???$?BUB@@@G1@@QEAAAEAUB@@XZ@4U2@A" = comdat any

@"?u@?1???$?BUB@@@G1@@QEAAAEAUB@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???$?BUB@@@G1@@QEAAAEAUB@@XZ@4HA" = comdat any

@"?$TSS0@?1???$?BUB@@@G1@@QEAAAEAUB@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

