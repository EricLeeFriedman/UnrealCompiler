target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"??8ra@@YA_NAEBUD@0@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %a0, ptr %v38, align 8
  store i32 %a1, ptr %v39, align 4
  ret i1 true
}

define dso_local i32 @"?t1@ra@@YAHXZ"() {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 4, i1 false)
  store i32 3, ptr %v76, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  store i32 3, ptr %v77, align 4
  %t0 = call zeroext i1 @"??8ra@@YA_NAEBUA@0@H@Z"(ptr %v76, i32 3)
  %t1 = call zeroext i1 @"??8ra@@YA_NAEBUA@0@H@Z"(ptr %v76, i32 3)
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 %t0 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = call zeroext i1 @"??8ra@@YA_NAEBUA@0@H@Z"(ptr %v77, i32 3)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 4, %t8
  %t10 = add nsw i32 %t6, %t9
  %t11 = call zeroext i1 @"??8ra@@YA_NAEBUA@0@H@Z"(ptr %v77, i32 3)
  %t12 = xor i1 %t11, true
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 8, %t13
  %t15 = add nsw i32 %t10, %t14
  %t16 = call zeroext i1 @"??8ra@@YA_NAEBUA@0@H@Z"(ptr %v76, i32 3)
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 16, %t17
  %t19 = add nsw i32 %t15, %t18
  %t20 = call zeroext i1 @"??8ra@@YA_NAEBUA@0@H@Z"(ptr %v76, i32 3)
  %t21 = xor i1 %t20, true
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 32, %t22
  %t24 = add nsw i32 %t19, %t23
  ret i32 %t24
}

define dso_local i32 @"?t2@ra@@YAHXZ"() {
L0:
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 4, i1 false)
  store i32 3, ptr %v79, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 4, i1 false)
  store i32 3, ptr %v80, align 4
  %t0 = call zeroext i1 @"??8B@ra@@QEBA_NH@Z"(ptr %v79, i32 3)
  %t1 = call zeroext i1 @"??8B@ra@@QEBA_NH@Z"(ptr %v79, i32 3)
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 %t0 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = call zeroext i1 @"??8B@ra@@QEBA_NH@Z"(ptr %v80, i32 3)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 4, %t8
  %t10 = add nsw i32 %t6, %t9
  %t11 = call zeroext i1 @"??8B@ra@@QEBA_NH@Z"(ptr %v80, i32 3)
  %t12 = xor i1 %t11, true
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 8, %t13
  %t15 = add nsw i32 %t10, %t14
  %t16 = call zeroext i1 @"??8B@ra@@QEBA_NH@Z"(ptr %v79, i32 3)
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 16, %t17
  %t19 = add nsw i32 %t15, %t18
  %t20 = call zeroext i1 @"??8B@ra@@QEBA_NH@Z"(ptr %v79, i32 3)
  %t21 = xor i1 %t20, true
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 32, %t22
  %t24 = add nsw i32 %t19, %t23
  ret i32 %t24
}

define dso_local i32 @"?t3@ra@@YAHXZ"() {
L0:
  %v82 = alloca [4 x i8], align 4
  %v83 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v82, i8 0, i64 4, i1 false)
  store i32 3, ptr %v82, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v83, i8 0, i64 4, i1 false)
  store i32 3, ptr %v83, align 4
  %t0 = call zeroext i1 @"??8ra@@YA_NAEBUC@0@H@Z"(ptr %v82, i32 3)
  %t1 = call zeroext i1 @"??8ra@@YA_NAEBUC@0@H@Z"(ptr %v82, i32 3)
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 %t0 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = call zeroext i1 @"??8ra@@YA_NAEBUC@0@H@Z"(ptr %v83, i32 3)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 4, %t8
  %t10 = add nsw i32 %t6, %t9
  %t11 = call zeroext i1 @"??8ra@@YA_NAEBUC@0@H@Z"(ptr %v83, i32 3)
  %t12 = xor i1 %t11, true
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 8, %t13
  %t15 = add nsw i32 %t10, %t14
  %t16 = call zeroext i1 @"??8ra@@YA_NAEBUC@0@H@Z"(ptr %v82, i32 3)
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 16, %t17
  %t19 = add nsw i32 %t15, %t18
  %t20 = call zeroext i1 @"??8ra@@YA_NAEBUC@0@H@Z"(ptr %v82, i32 3)
  %t21 = xor i1 %t20, true
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 32, %t22
  %t24 = add nsw i32 %t19, %t23
  ret i32 %t24
}

define dso_local i32 @"?t4@ra@@YAHXZ"() {
L0:
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v85, i8 0, i64 4, i1 false)
  store i32 3, ptr %v85, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v86, i8 0, i64 4, i1 false)
  store i32 3, ptr %v86, align 4
  %t0 = call zeroext i1 @"??8ra@@YA_NAEBUD@0@H@Z"(ptr %v85, i32 3)
  %t1 = call zeroext i1 @"??8ra@@YA_NAEBUD@0@H@Z"(ptr %v85, i32 3)
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 %t0 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = call zeroext i1 @"??8ra@@YA_NAEBUD@0@H@Z"(ptr %v86, i32 3)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 4, %t8
  %t10 = add nsw i32 %t6, %t9
  %t11 = call zeroext i1 @"??8ra@@YA_NAEBUD@0@H@Z"(ptr %v86, i32 3)
  %t12 = xor i1 %t11, true
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 8, %t13
  %t15 = add nsw i32 %t10, %t14
  %t16 = call zeroext i1 @"??8ra@@YA_NAEBUD@0@H@Z"(ptr %v85, i32 3)
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 16, %t17
  %t19 = add nsw i32 %t15, %t18
  %t20 = call zeroext i1 @"??8ra@@YA_NAEBUD@0@H@Z"(ptr %v85, i32 3)
  %t21 = xor i1 %t20, true
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 32, %t22
  %t24 = add nsw i32 %t19, %t23
  ret i32 %t24
}

define dso_local i32 @"?t5@ra@@YAHXZ"() {
L0:
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v88, i8 0, i64 4, i1 false)
  store i32 3, ptr %v88, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v89, i8 0, i64 4, i1 false)
  store i32 3, ptr %v89, align 4
  %t0 = call zeroext i1 @"??8ra@@YA_NAEBUE@0@H@Z"(ptr %v88, i32 3)
  %t1 = call zeroext i1 @"??8ra@@YA_NAEBUE@0@H@Z"(ptr %v88, i32 3)
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 %t0 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = call zeroext i1 @"??8ra@@YA_NAEBUE@0@H@Z"(ptr %v89, i32 3)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 4, %t8
  %t10 = add nsw i32 %t6, %t9
  %t11 = call zeroext i1 @"??8ra@@YA_NAEBUE@0@H@Z"(ptr %v89, i32 3)
  %t12 = xor i1 %t11, true
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 8, %t13
  %t15 = add nsw i32 %t10, %t14
  %t16 = call zeroext i1 @"??8ra@@YA_NAEBUE@0@H@Z"(ptr %v88, i32 3)
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 16, %t17
  %t19 = add nsw i32 %t15, %t18
  %t20 = call zeroext i1 @"??8ra@@YA_NAEBUE@0@H@Z"(ptr %v88, i32 3)
  %t21 = xor i1 %t20, true
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 32, %t22
  %t24 = add nsw i32 %t19, %t23
  ret i32 %t24
}

define dso_local i32 @"?t6@ra@@YAHXZ"() {
L0:
  %v91 = alloca [4 x i8], align 4
  %v92 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F@ra@@QEAA@H@Z"(ptr %v91, i32 3)
  %t1 = call ptr @"??0F@ra@@QEAA@H@Z"(ptr %v92, i32 3)
  %t2 = call zeroext i1 @"??8ra@@YA_NAEBUF@0@H@Z"(ptr %v91, i32 3)
  %t3 = call zeroext i1 @"??8ra@@YA_NAEBUF@0@H@Z"(ptr %v91, i32 3)
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 2, %t5
  %t7 = zext i1 %t2 to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = call zeroext i1 @"??8ra@@YA_NAEBUF@0@H@Z"(ptr %v92, i32 3)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t8, %t11
  %t13 = call zeroext i1 @"??8ra@@YA_NAEBUF@0@H@Z"(ptr %v92, i32 3)
  %t14 = xor i1 %t13, true
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  %t18 = call zeroext i1 @"??8ra@@YA_NAEBUF@0@H@Z"(ptr %v91, i32 3)
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 16, %t19
  %t21 = add nsw i32 %t17, %t20
  %t22 = call zeroext i1 @"??8ra@@YA_NAEBUF@0@H@Z"(ptr %v91, i32 3)
  %t23 = xor i1 %t22, true
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 32, %t24
  %t26 = add nsw i32 %t21, %t25
  ret i32 %t26
}

define dso_local i32 @"?t7@ra@@YAHXZ"() {
L0:
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0H@G@ra@@QEAA@H@Z"(ptr %v94, i32 3)
  %t1 = call ptr @"??$?0H@G@ra@@QEAA@H@Z"(ptr %v95, i32 3)
  %t2 = call zeroext i1 @"??8ra@@YA_NAEBUG@0@H@Z"(ptr %v94, i32 3)
  %t3 = call zeroext i1 @"??8ra@@YA_NAEBUG@0@H@Z"(ptr %v94, i32 3)
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 2, %t5
  %t7 = zext i1 %t2 to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = call zeroext i1 @"??8ra@@YA_NAEBUG@0@H@Z"(ptr %v95, i32 3)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t8, %t11
  %t13 = call zeroext i1 @"??8ra@@YA_NAEBUG@0@H@Z"(ptr %v95, i32 3)
  %t14 = xor i1 %t13, true
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  %t18 = call zeroext i1 @"??8ra@@YA_NAEBUG@0@H@Z"(ptr %v94, i32 3)
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 16, %t19
  %t21 = add nsw i32 %t17, %t20
  %t22 = call zeroext i1 @"??8ra@@YA_NAEBUG@0@H@Z"(ptr %v94, i32 3)
  %t23 = xor i1 %t22, true
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 32, %t24
  %t26 = add nsw i32 %t21, %t25
  ret i32 %t26
}

define dso_local i32 @"?t8@ra@@YAHXZ"() {
L0:
  %v97 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 3, ptr %v97, align 4
  %t0 = call i32 @"??__Mra@@YAHAEBUH@0@H@Z"(ptr %v97, i32 3)
  %t1 = icmp sgt i32 %t0, 0
  %t2 = call i32 @"??__Mra@@YAHAEBUH@0@H@Z"(ptr %v97, i32 3)
  %t3 = icmp slt i32 %t2, 0
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call i32 @"??__Mra@@YAHAEBUH@0@H@Z"(ptr %v97, i32 3)
  %t9 = icmp slt i32 %t8, 0
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = call i32 @"??__Mra@@YAHAEBUH@0@H@Z"(ptr %v97, i32 3)
  %t14 = icmp sgt i32 %t13, 0
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

define dso_local i32 @"?t7@rd@@YAHXZ"() {
L0:
  %v113 = alloca [1 x i8], align 1
  %v114 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@U2@rd@@QEAAHXZ"(ptr %v113)
  %t1 = call i32 @"?g@U2@rd@@QEAAHXZ"(ptr %v113)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?g@U1@rd@@QEBAHXZ"(ptr %v114)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?h@U1@rd@@QEAAHXZ"(ptr %v113)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?h@U2@rd@@QEBAHXZ"(ptr %v114)
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t1@ra@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 21
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t2@ra@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 21
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t3@ra@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 21
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t4@ra@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 21
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t5@ra@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 21
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t6@ra@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 21
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"?t7@ra@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 21
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"?t8@ra@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 9
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"?t7@rd@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 643501
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  ret i32 0
}

define linkonce_odr dso_local zeroext i1 @"??8ra@@YA_NAEBUA@0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  ret i1 true
}

$"??8ra@@YA_NAEBUA@0@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8B@ra@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  ret i1 true
}

$"??8B@ra@@QEBA_NH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8ra@@YA_NAEBUC@0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  ret i1 true
}

$"??8ra@@YA_NAEBUC@0@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8ra@@YA_NAEBUE@0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %a0, ptr %v45, align 8
  store i32 %a1, ptr %v46, align 4
  ret i1 true
}

$"??8ra@@YA_NAEBUE@0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F@ra@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F@ra@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8ra@@YA_NAEBUF@0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %a0, ptr %v54, align 8
  store i32 %a1, ptr %v55, align 4
  ret i1 true
}

$"??8ra@@YA_NAEBUF@0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@G@ra@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v61, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@G@ra@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8ra@@YA_NAEBUG@0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %a0, ptr %v65, align 8
  store i32 %a1, ptr %v66, align 4
  ret i1 true
}

$"??8ra@@YA_NAEBUG@0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??__Mra@@YAHAEBUH@0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v72 = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %a0, ptr %v72, align 8
  store i32 %a1, ptr %v73, align 4
  ret i32 1
}

$"??__Mra@@YAHAEBUH@0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@U2@rd@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@U2@rd@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@U2@rd@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?g@U2@rd@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@U1@rd@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?g@U1@rd@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@U1@rd@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?h@U1@rd@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@U2@rd@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?h@U2@rd@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

