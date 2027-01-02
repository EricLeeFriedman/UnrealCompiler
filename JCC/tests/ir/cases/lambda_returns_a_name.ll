target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gi@@3HA" = dso_local global i32 5, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v28, i32 3)
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal ptr @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  ret ptr %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  %v32 = alloca [1 x i8], align 1
  store i32 4, ptr %v31, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"lambda.3"(ptr %v32, ptr %v31)
  store i32 6, ptr %t0, align 4
  %t1 = load i32, ptr %v31, align 4
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal ptr @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v36, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i16 @"lambda.9"(ptr %closure, ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i16, ptr @"?st@A@@2FA", align 2
  ret i16 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [24 x i8], align 8
  %m4 = alloca [24 x i8], align 8
  %v35 = alloca i32, align 4
  %v36 = alloca [24 x i8], align 8
  %v37 = alloca [1 x i8], align 1
  %v39 = alloca [8 x i8], align 8
  %v41 = alloca [1 x i8], align 1
  store i32 4, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 24, i1 false)
  store i32 1, ptr %v36, align 4
  %t0 = getelementptr inbounds i8, ptr %v36, i64 8
  store ptr %v35, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v36, i64 16
  store i32 9, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %m0, i64 1, i1 false)
  store ptr %v36, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v39, ptr align 8 %m1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v36, i64 24, i1 false)
  %t2 = call ptr @"lambda.7"(ptr %v37, ptr %m3)
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"lambda.8"(ptr %v39, i32 1)
  %t5 = add nsw i32 %t3, %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %v36, i64 24, i1 false)
  %t6 = call i16 @"lambda.9"(ptr %v41, ptr %m4)
  %t7 = sext i16 %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  %t12 = zext i1 true to i32
  %t13 = mul nsw i32 %t12, 200
  %t14 = add nsw i32 %t11, %t13
  %t15 = zext i1 true to i32
  %t16 = mul nsw i32 %t15, 400
  %t17 = add nsw i32 %t14, %t16
  %t18 = zext i1 true to i32
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  ret i32 7
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v45 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v45, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.11"(ptr %v45, i32 1)
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr @"?gi@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v48 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v48, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.13"(ptr %v48, i32 1)
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v53, align 4
  %t2 = load i32, ptr %v53, align 4
  ret i32 %t2
}

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v56, align 4
  %t2 = load i32, ptr %v56, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  %v54 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v51, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v54, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.16"(ptr %v51, i32 1)
  %t1 = call i32 @"lambda.17"(ptr %v54, i32 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = zext i1 true to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 %t6, 20
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 %t9, 40
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal ptr @"lambda.20"(ptr %closure, i32 %a0) {
L0:
  %v61 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v59, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load ptr, ptr %v59, align 8
  ret ptr %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v58 = alloca i32, align 4
  %v59 = alloca ptr, align 8
  %v60 = alloca [16 x i8], align 8
  %v63 = alloca [1 x i8], align 1
  store i32 3, ptr %v58, align 4
  store ptr %v58, ptr %v59, align 8
  store i8 99, ptr %m0, align 1
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load ptr, ptr %v59, align 8
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v60, ptr align 8 %m0, i64 16, i1 false)
  store i8 99, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v63, ptr align 1 %m1, i64 1, i1 false)
  %t2 = call ptr @"lambda.20"(ptr %v60, i32 1)
  store i32 5, ptr %t2, align 4
  %t3 = load i32, ptr %v58, align 4
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v78 = alloca i32, align 4
  store i32 3, ptr %v78, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = call i32 @"?go@?$S@$03H@@QEAAHXZ"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  store ptr %v78, ptr %m1, align 8
  %t1 = call i32 @"?go@?$S@$03AEAH@@QEAAHXZ"(ptr %m1)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@H@@YAHXZ"()
  %t1 = call i32 @"??$k@D@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal double @"lambda.22"(ptr %closure, i32 %a0) {
L0:
  %v93 = alloca ptr, align 8
  %v95 = alloca i32, align 4
  %v96 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v93, align 8
  store i32 %a0, ptr %v95, align 4
  %t0 = load ptr, ptr %v93, align 8
  store ptr %t0, ptr %v96, align 8
  %t1 = load ptr, ptr %v96, align 8
  store ptr %t1, ptr %v97, align 8
  %t2 = load ptr, ptr %v96, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store ptr %t3, ptr %v98, align 8
  %t4 = load ptr, ptr %v98, align 8
  %t5 = load double, ptr %t4, align 8
  ret double %t5
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v93 = alloca [16 x i8], align 8
  %v94 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v93, i8 0, i64 16, i1 false)
  store i32 1, ptr %v93, align 4
  %t0 = getelementptr inbounds i8, ptr %v93, i64 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %t0, align 8
  store ptr %v93, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v94, ptr align 8 %m0, i64 8, i1 false)
  %t2 = call double @"lambda.22"(ptr %v94, i32 1)
  %t3 = fptosi double %t2 to i32
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$fn@$02@@YA?A_TXZ"()
  %t1 = call i32 @"??$fe@H@@YA?A_TXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call double @"??$fb@H@@YA?A_TXZ"()
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 %t9, 200
  %t11 = add nsw i32 %t8, %t10
  %t12 = zext i1 true to i32
  %t13 = mul nsw i32 %t12, 400
  %t14 = add nsw i32 %t11, %t13
  %t15 = zext i1 true to i32
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t14, %t16
  %t18 = call i8 @"??$fv@$MD0GB@@@YA?A_TXZ"()
  %t19 = sext i8 %t18 to i32
  %t20 = mul nsw i32 %t19, 10000
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

define internal ptr @"lambda.25"(ptr %closure, ptr %a0) {
L0:
  %v129 = alloca ptr, align 8
  store ptr %a0, ptr %v129, align 8
  %t0 = load ptr, ptr %v129, align 8
  ret ptr %t0
}

define internal i32 @"lambda.26"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store i32 %a0, ptr %v129, align 4
  store i32 %a1, ptr %v130, align 4
  %t0 = load i32, ptr %v129, align 4
  %t1 = load i32, ptr %v130, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v120 = alloca [1 x i8], align 1
  %v122 = alloca i32, align 4
  %v123 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v120, ptr align 1 %m0, i64 1, i1 false)
  store i32 8, ptr %v122, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v123, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call ptr @"lambda.25"(ptr %v123, ptr %v122)
  store i32 9, ptr %t0, align 4
  %t1 = call i32 @"lambda.26"(ptr %v120, i32 1, i32 2)
  %t2 = load i32, ptr %v122, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v127 = alloca i32, align 4
  store i32 0, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v127, align 4
  %t4 = load i32, ptr %v127, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v127, align 4
  %t8 = load i32, ptr %v127, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v127, align 4
  %t12 = load i32, ptr %v127, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v127, align 4
  %t16 = load i32, ptr %v127, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v127, align 4
  %t20 = load i32, ptr %v127, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v127, align 4
  %t24 = load i32, ptr %v127, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v127, align 4
  %t28 = load i32, ptr %v127, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v127, align 4
  %t32 = load i32, ptr %v127, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v127, align 4
  %t36 = load i32, ptr %v127, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v127, align 4
  %t40 = load i32, ptr %v127, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v127, align 4
  %t44 = load i32, ptr %v127, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_12@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v127, align 4
  %t48 = load i32, ptr %v127, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

define internal i32 @"lambda.29"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v74, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.30"(ptr %closure, i32 %a0) {
L0:
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  ret i32 4
}

define linkonce_odr dso_local i32 @"?go@?$S@$03H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v73 = alloca [8 x i8], align 8
  %v75 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v73, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v75, ptr align 1 %m1, i64 1, i1 false)
  %t1 = call i32 @"lambda.29"(ptr %v73, i32 1)
  %t2 = call i32 @"lambda.30"(ptr %v75, i32 1)
  %t3 = add nsw i32 %t1, %t2
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 20
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"?go@?$S@$03H@@QEAAHXZ" = comdat any

define internal ptr @"lambda.33"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v74, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

define internal i32 @"lambda.34"(ptr %closure, i32 %a0) {
L0:
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  ret i32 4
}

define linkonce_odr dso_local i32 @"?go@?$S@$03AEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v73 = alloca [8 x i8], align 8
  %v75 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v73, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v75, ptr align 1 %m1, i64 1, i1 false)
  %t1 = call ptr @"lambda.33"(ptr %v73, i32 1)
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.34"(ptr %v75, i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 20
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"?go@?$S@$03AEAH@@QEAAHXZ" = comdat any

define internal i32 @"lambda.36"(ptr %closure, i32 %a0) {
L0:
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr %v86, align 4
  ret i32 %t0
}

define internal i32 @"lambda.37"(ptr %closure, i32 %a0) {
L0:
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$k@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v82 = alloca [1 x i8], align 1
  %v85 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v82, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v85, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.37"(ptr %v82, i32 4)
  %t1 = call i32 @"lambda.36"(ptr %v85, i32 5)
  %t2 = add nsw i32 %t0, %t1
  %t3 = zext i1 true to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 %t6, 20
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

$"??$k@H@@YAHXZ" = comdat any

define internal i8 @"lambda.39"(ptr %closure, i8 %a0) {
L0:
  %v86 = alloca i8, align 1
  store i8 %a0, ptr %v86, align 1
  %t0 = load i8, ptr %v86, align 1
  ret i8 %t0
}

define internal i8 @"lambda.40"(ptr %closure, i8 %a0) {
L0:
  %v84 = alloca i8, align 1
  store i8 %a0, ptr %v84, align 1
  %t0 = load i8, ptr %v84, align 1
  ret i8 %t0
}

define linkonce_odr dso_local i32 @"??$k@D@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v82 = alloca [1 x i8], align 1
  %v85 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v82, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v85, ptr align 1 %m1, i64 1, i1 false)
  %t0 = trunc i32 4 to i8
  %t1 = call i8 @"lambda.40"(ptr %v82, i8 %t0)
  %t2 = trunc i32 5 to i8
  %t3 = call i8 @"lambda.39"(ptr %v85, i8 %t2)
  %t4 = sext i8 %t1 to i32
  %t5 = sext i8 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 20
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"??$k@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$fn@$02@@YA?A_TXZ"() comdat {
L0:
  ret i32 3
}

$"??$fn@$02@@YA?A_TXZ" = comdat any

define linkonce_odr dso_local i32 @"??$fe@H@@YA?A_TXZ"() comdat {
L0:
  ret i32 7
}

$"??$fe@H@@YA?A_TXZ" = comdat any

define linkonce_odr dso_local double @"??$fb@H@@YA?A_TXZ"() comdat {
L0:
  %v108 = alloca [16 x i8], align 8
  %v109 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v108, i8 0, i64 16, i1 false)
  store i32 3, ptr %v108, align 4
  %t0 = getelementptr inbounds i8, ptr %v108, i64 8
  %t1 = sitofp i32 4 to double
  store double %t1, ptr %t0, align 8
  store ptr %v108, ptr %v109, align 8
  %t2 = getelementptr inbounds i8, ptr %v108, i64 8
  store ptr %t2, ptr %v110, align 8
  %t3 = load ptr, ptr %v110, align 8
  %t4 = load double, ptr %t3, align 8
  ret double %t4
}

$"??$fb@H@@YA?A_TXZ" = comdat any

define linkonce_odr dso_local i8 @"??$fv@$MD0GB@@@YA?A_TXZ"() comdat {
L0:
  ret i8 97
}

$"??$fv@$MD0GB@@@YA?A_TXZ" = comdat any

$"?st@A@@2FA" = comdat any

@"?st@A@@2FA" = linkonce_odr dso_local global [2 x i8] c"\04\00", comdat, align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

