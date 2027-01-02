target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"??M@YA_NUOrd@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  store i32 %a1, ptr %v26, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp slt i32 %t0, 0
  ret i1 %t1
}

define dso_local zeroext i1 @"??O@YA_NUOrd@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = icmp sgt i32 %t0, 0
  ret i1 %t1
}

define dso_local i32 @"??__M@YAHAEBUD@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  store ptr %a1, ptr %v65, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v65, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local zeroext i1 @"??M@YA_NAEBUG@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  store ptr %a1, ptr %v87, align 8
  ret i1 true
}

define dso_local i32 @"??__M@YAHAEAUG@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v89 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  store ptr %a1, ptr %v90, align 8
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v90, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?u_0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@UA@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@UB@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@UC@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@UD@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@UE@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@UF@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@UG@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_7@@YAHXZ"() {
L0:
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v108, i8 0, i64 4, i1 false)
  store i32 2, ptr %v108, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v109, i8 0, i64 4, i1 false)
  store i32 1, ptr %v109, align 4
  %t0 = call i32 @"??__MA@@QEBAHAEBU0@@Z"(ptr %v108, ptr %v109)
  %t1 = icmp slt i32 %t0, 0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?u_8@@YAHXZ"() {
L0:
  %v111 = alloca [4 x i8], align 4
  %v112 = alloca [4 x i8], align 4
  %v113 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v111, i8 0, i64 4, i1 false)
  store i32 2, ptr %v111, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v112, i8 0, i64 4, i1 false)
  store i32 1, ptr %v112, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v113, i8 0, i64 4, i1 false)
  store i32 2, ptr %v113, align 4
  %t0 = call i32 @"??__MB@@QEBAHAEBU0@@Z"(ptr %v111, ptr %v112)
  %t1 = icmp slt i32 %t0, 0
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = call zeroext i1 @"??MB@@QEAA_NAEBU0@@Z"(ptr %v113, ptr %v112)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?u_9@@YAHXZ"() {
L0:
  %v115 = alloca [4 x i8], align 4
  %v116 = alloca [4 x i8], align 4
  %v117 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v115, i8 0, i64 4, i1 false)
  store i32 2, ptr %v115, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v116, i8 0, i64 4, i1 false)
  store i32 1, ptr %v116, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v117, i8 0, i64 4, i1 false)
  store i32 1, ptr %v117, align 4
  %t0 = call i32 @"??__M@YAHAEAUG@@0@Z"(ptr %v115, ptr %v116)
  %t1 = icmp slt i32 %t0, 0
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = call zeroext i1 @"??M@YA_NAEBUG@@0@Z"(ptr %v115, ptr %v117)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?u_11@@YAHXZ"() {
L0:
  %v119 = alloca [4 x i8], align 4
  %v120 = alloca [4 x i8], align 4
  %v121 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v119, i8 0, i64 4, i1 false)
  store i32 2, ptr %v119, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v120, i8 0, i64 4, i1 false)
  store i32 1, ptr %v120, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v121, i8 0, i64 4, i1 false)
  store i32 1, ptr %v121, align 4
  %t0 = call zeroext i1 @"??$?MAEAUF@@@F@@QEBA_NAEAU0@@Z"(ptr %v119, ptr %v120)
  %t1 = zext i1 %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  %t3 = call i32 @"??__MF@@QEBAHAEBU0@@Z"(ptr %v121, ptr %v121)
  %t4 = icmp slt i32 %t3, 0
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"??__MF@@QEBAHAEBU0@@Z"(ptr %v119, ptr %v121)
  %t8 = icmp slt i32 %t7, 0
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 4, %t9
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

define dso_local i32 @"?u_12@@YAHXZ"() {
L0:
  %v123 = alloca [4 x i8], align 4
  %v124 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v123, i8 0, i64 4, i1 false)
  store i32 1, ptr %v123, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v124, i8 0, i64 4, i1 false)
  store i32 2, ptr %v124, align 4
  %t0 = call i32 @"??__M@YAHAEBUD@@0@Z"(ptr %v123, ptr %v124)
  %t1 = icmp sgt i32 %t0, 0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v126 = alloca i32, align 4
  store i32 0, ptr %v126, align 4
  %t0 = load i32, ptr %v126, align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?u_0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = srem i32 %t3, 100003
  store i32 %t4, ptr %v126, align 4
  %t5 = load i32, ptr %v126, align 4
  %t6 = mul nsw i32 %t5, 7
  %t7 = call i32 @"?u_1@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = srem i32 %t8, 100003
  store i32 %t9, ptr %v126, align 4
  %t10 = load i32, ptr %v126, align 4
  %t11 = mul nsw i32 %t10, 7
  %t12 = call i32 @"?u_2@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  %t14 = srem i32 %t13, 100003
  store i32 %t14, ptr %v126, align 4
  %t15 = load i32, ptr %v126, align 4
  %t16 = mul nsw i32 %t15, 7
  %t17 = call i32 @"?u_3@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  %t19 = srem i32 %t18, 100003
  store i32 %t19, ptr %v126, align 4
  %t20 = load i32, ptr %v126, align 4
  %t21 = mul nsw i32 %t20, 7
  %t22 = call i32 @"?u_4@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  %t24 = srem i32 %t23, 100003
  store i32 %t24, ptr %v126, align 4
  %t25 = load i32, ptr %v126, align 4
  %t26 = mul nsw i32 %t25, 7
  %t27 = call i32 @"?u_5@@YAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  %t29 = srem i32 %t28, 100003
  store i32 %t29, ptr %v126, align 4
  %t30 = load i32, ptr %v126, align 4
  %t31 = mul nsw i32 %t30, 7
  %t32 = call i32 @"?u_6@@YAHXZ"()
  %t33 = add nsw i32 %t31, %t32
  %t34 = srem i32 %t33, 100003
  store i32 %t34, ptr %v126, align 4
  %t35 = load i32, ptr %v126, align 4
  %t36 = mul nsw i32 %t35, 7
  %t37 = call i32 @"?u_7@@YAHXZ"()
  %t38 = add nsw i32 %t36, %t37
  %t39 = srem i32 %t38, 100003
  store i32 %t39, ptr %v126, align 4
  %t40 = load i32, ptr %v126, align 4
  %t41 = mul nsw i32 %t40, 7
  %t42 = call i32 @"?u_8@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  %t44 = srem i32 %t43, 100003
  store i32 %t44, ptr %v126, align 4
  %t45 = load i32, ptr %v126, align 4
  %t46 = mul nsw i32 %t45, 7
  %t47 = call i32 @"?u_9@@YAHXZ"()
  %t48 = add nsw i32 %t46, %t47
  %t49 = srem i32 %t48, 100003
  store i32 %t49, ptr %v126, align 4
  %t50 = load i32, ptr %v126, align 4
  %t51 = mul nsw i32 %t50, 7
  %t52 = call i32 @"?u_11@@YAHXZ"()
  %t53 = add nsw i32 %t51, %t52
  %t54 = srem i32 %t53, 100003
  store i32 %t54, ptr %v126, align 4
  %t55 = load i32, ptr %v126, align 4
  %t56 = mul nsw i32 %t55, 7
  %t57 = call i32 @"?u_12@@YAHXZ"()
  %t58 = add nsw i32 %t56, %t57
  %t59 = srem i32 %t58, 100003
  store i32 %t59, ptr %v126, align 4
  %t60 = load i32, ptr %v126, align 4
  ret i32 %t60
}

define linkonce_odr dso_local i32 @"??$all@UA@@@@YAHXZ"() comdat {
L0:
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  store i32 1, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  store i32 2, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 3, ptr %v97, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 1, ptr %v98, align 4
  store i32 0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = call i32 @"??__MA@@QEBAHAEBU0@@Z"(ptr %v96, ptr %v95)
  %t3 = icmp slt i32 %t2, 0
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v99, align 4
  %t6 = load i32, ptr %v99, align 4
  %t7 = mul nsw i32 %t6, 2
  %t8 = call i32 @"??__MA@@QEBAHAEBU0@@Z"(ptr %v97, ptr %v98)
  %t9 = icmp slt i32 %t8, 0
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  store i32 %t11, ptr %v99, align 4
  %t12 = load i32, ptr %v99, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = call i32 @"??__MA@@QEBAHAEBU0@@Z"(ptr %v98, ptr %v96)
  %t15 = icmp sgt i32 %t14, 0
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v99, align 4
  %t18 = load i32, ptr %v99, align 4
  %t19 = mul nsw i32 %t18, 2
  %t20 = call i32 @"??__MA@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v96)
  %t21 = icmp sgt i32 %t20, 0
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t19, %t22
  store i32 %t23, ptr %v99, align 4
  %t24 = load i32, ptr %v99, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = call i32 @"??__MA@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v96)
  %t27 = icmp sge i32 %t26, 0
  %t28 = zext i1 %t27 to i32
  %t29 = add nsw i32 %t25, %t28
  store i32 %t29, ptr %v99, align 4
  %t30 = load i32, ptr %v99, align 4
  %t31 = mul nsw i32 %t30, 2
  %t32 = call i32 @"??__MA@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v98)
  %t33 = icmp sge i32 %t32, 0
  %t34 = zext i1 %t33 to i32
  %t35 = add nsw i32 %t31, %t34
  store i32 %t35, ptr %v99, align 4
  %t36 = load i32, ptr %v99, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = call i32 @"??__MA@@QEBAHAEBU0@@Z"(ptr %v96, ptr %v98)
  %t39 = icmp sle i32 %t38, 0
  %t40 = zext i1 %t39 to i32
  %t41 = add nsw i32 %t37, %t40
  store i32 %t41, ptr %v99, align 4
  %t42 = load i32, ptr %v99, align 4
  %t43 = mul nsw i32 %t42, 2
  %t44 = call i32 @"??__MA@@QEBAHAEBU0@@Z"(ptr %v96, ptr %v98)
  %t45 = icmp slt i32 %t44, 0
  %t46 = zext i1 %t45 to i32
  %t47 = add nsw i32 %t43, %t46
  store i32 %t47, ptr %v99, align 4
  %t48 = load i32, ptr %v99, align 4
  ret i32 %t48
}

$"??$all@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@UB@@@@YAHXZ"() comdat {
L0:
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  store i32 1, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  store i32 2, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 3, ptr %v97, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 1, ptr %v98, align 4
  store i32 0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = call zeroext i1 @"??MB@@QEAA_NAEBU0@@Z"(ptr %v96, ptr %v95)
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v99, align 4
  %t5 = load i32, ptr %v99, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = call i32 @"??__MB@@QEBAHAEBU0@@Z"(ptr %v97, ptr %v98)
  %t8 = icmp slt i32 %t7, 0
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr %v99, align 4
  %t11 = load i32, ptr %v99, align 4
  %t12 = mul nsw i32 %t11, 2
  %t13 = call i32 @"??__MB@@QEBAHAEBU0@@Z"(ptr %v98, ptr %v96)
  %t14 = icmp sgt i32 %t13, 0
  %t15 = zext i1 %t14 to i32
  %t16 = add nsw i32 %t12, %t15
  store i32 %t16, ptr %v99, align 4
  %t17 = load i32, ptr %v99, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = call i32 @"??__MB@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v96)
  %t20 = icmp sgt i32 %t19, 0
  %t21 = zext i1 %t20 to i32
  %t22 = add nsw i32 %t18, %t21
  store i32 %t22, ptr %v99, align 4
  %t23 = load i32, ptr %v99, align 4
  %t24 = mul nsw i32 %t23, 2
  %t25 = call i32 @"??__MB@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v96)
  %t26 = icmp sge i32 %t25, 0
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t24, %t27
  store i32 %t28, ptr %v99, align 4
  %t29 = load i32, ptr %v99, align 4
  %t30 = mul nsw i32 %t29, 2
  %t31 = call i32 @"??__MB@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v98)
  %t32 = icmp sge i32 %t31, 0
  %t33 = zext i1 %t32 to i32
  %t34 = add nsw i32 %t30, %t33
  store i32 %t34, ptr %v99, align 4
  %t35 = load i32, ptr %v99, align 4
  %t36 = mul nsw i32 %t35, 2
  %t37 = call i32 @"??__MB@@QEBAHAEBU0@@Z"(ptr %v96, ptr %v98)
  %t38 = icmp sle i32 %t37, 0
  %t39 = zext i1 %t38 to i32
  %t40 = add nsw i32 %t36, %t39
  store i32 %t40, ptr %v99, align 4
  %t41 = load i32, ptr %v99, align 4
  %t42 = mul nsw i32 %t41, 2
  %t43 = call zeroext i1 @"??MB@@QEAA_NAEBU0@@Z"(ptr %v96, ptr %v98)
  %t44 = zext i1 %t43 to i32
  %t45 = add nsw i32 %t42, %t44
  store i32 %t45, ptr %v99, align 4
  %t46 = load i32, ptr %v99, align 4
  ret i32 %t46
}

$"??$all@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@UC@@@@YAHXZ"() comdat {
L0:
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  store i32 1, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  store i32 2, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 3, ptr %v97, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 1, ptr %v98, align 4
  store i32 0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = call zeroext i1 @"??MC@@QEBA_NAEBU0@@Z"(ptr %v96, ptr %v95)
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v99, align 4
  %t5 = load i32, ptr %v99, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = call zeroext i1 @"??MC@@QEBA_NAEBU0@@Z"(ptr %v97, ptr %v98)
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v99, align 4
  %t10 = load i32, ptr %v99, align 4
  %t11 = mul nsw i32 %t10, 2
  %t12 = call i32 @"??$?__MUC@@@C@@QEBAHAEBU0@@Z"(ptr %v98, ptr %v96)
  %t13 = icmp sgt i32 %t12, 0
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t11, %t14
  store i32 %t15, ptr %v99, align 4
  %t16 = load i32, ptr %v99, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = call i32 @"??$?__MUC@@@C@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v96)
  %t19 = icmp sgt i32 %t18, 0
  %t20 = zext i1 %t19 to i32
  %t21 = add nsw i32 %t17, %t20
  store i32 %t21, ptr %v99, align 4
  %t22 = load i32, ptr %v99, align 4
  %t23 = mul nsw i32 %t22, 2
  %t24 = call i32 @"??$?__MUC@@@C@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v96)
  %t25 = icmp sge i32 %t24, 0
  %t26 = zext i1 %t25 to i32
  %t27 = add nsw i32 %t23, %t26
  store i32 %t27, ptr %v99, align 4
  %t28 = load i32, ptr %v99, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = call i32 @"??$?__MUC@@@C@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v98)
  %t31 = icmp sge i32 %t30, 0
  %t32 = zext i1 %t31 to i32
  %t33 = add nsw i32 %t29, %t32
  store i32 %t33, ptr %v99, align 4
  %t34 = load i32, ptr %v99, align 4
  %t35 = mul nsw i32 %t34, 2
  %t36 = call i32 @"??$?__MUC@@@C@@QEBAHAEBU0@@Z"(ptr %v96, ptr %v98)
  %t37 = icmp sle i32 %t36, 0
  %t38 = zext i1 %t37 to i32
  %t39 = add nsw i32 %t35, %t38
  store i32 %t39, ptr %v99, align 4
  %t40 = load i32, ptr %v99, align 4
  %t41 = mul nsw i32 %t40, 2
  %t42 = call zeroext i1 @"??MC@@QEBA_NAEBU0@@Z"(ptr %v96, ptr %v98)
  %t43 = zext i1 %t42 to i32
  %t44 = add nsw i32 %t41, %t43
  store i32 %t44, ptr %v99, align 4
  %t45 = load i32, ptr %v99, align 4
  ret i32 %t45
}

$"??$all@UC@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@UD@@@@YAHXZ"() comdat {
L0:
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  store i32 1, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  store i32 2, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 3, ptr %v97, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 1, ptr %v98, align 4
  store i32 0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = call i32 @"??__M@YAHAEBUD@@0@Z"(ptr %v96, ptr %v95)
  %t3 = icmp slt i32 %t2, 0
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v99, align 4
  %t6 = load i32, ptr %v99, align 4
  %t7 = mul nsw i32 %t6, 2
  %t8 = call i32 @"??__M@YAHAEBUD@@0@Z"(ptr %v97, ptr %v98)
  %t9 = icmp slt i32 %t8, 0
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  store i32 %t11, ptr %v99, align 4
  %t12 = load i32, ptr %v99, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = call i32 @"??__M@YAHAEBUD@@0@Z"(ptr %v98, ptr %v96)
  %t15 = icmp sgt i32 %t14, 0
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v99, align 4
  %t18 = load i32, ptr %v99, align 4
  %t19 = mul nsw i32 %t18, 2
  %t20 = call i32 @"??__M@YAHAEBUD@@0@Z"(ptr %v95, ptr %v96)
  %t21 = icmp sgt i32 %t20, 0
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t19, %t22
  store i32 %t23, ptr %v99, align 4
  %t24 = load i32, ptr %v99, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = call i32 @"??__M@YAHAEBUD@@0@Z"(ptr %v95, ptr %v96)
  %t27 = icmp sge i32 %t26, 0
  %t28 = zext i1 %t27 to i32
  %t29 = add nsw i32 %t25, %t28
  store i32 %t29, ptr %v99, align 4
  %t30 = load i32, ptr %v99, align 4
  %t31 = mul nsw i32 %t30, 2
  %t32 = call i32 @"??__M@YAHAEBUD@@0@Z"(ptr %v95, ptr %v98)
  %t33 = icmp sge i32 %t32, 0
  %t34 = zext i1 %t33 to i32
  %t35 = add nsw i32 %t31, %t34
  store i32 %t35, ptr %v99, align 4
  %t36 = load i32, ptr %v99, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = call i32 @"??__M@YAHAEBUD@@0@Z"(ptr %v96, ptr %v98)
  %t39 = icmp sle i32 %t38, 0
  %t40 = zext i1 %t39 to i32
  %t41 = add nsw i32 %t37, %t40
  store i32 %t41, ptr %v99, align 4
  %t42 = load i32, ptr %v99, align 4
  %t43 = mul nsw i32 %t42, 2
  %t44 = call i32 @"??__M@YAHAEBUD@@0@Z"(ptr %v96, ptr %v98)
  %t45 = icmp slt i32 %t44, 0
  %t46 = zext i1 %t45 to i32
  %t47 = add nsw i32 %t43, %t46
  store i32 %t47, ptr %v99, align 4
  %t48 = load i32, ptr %v99, align 4
  ret i32 %t48
}

$"??$all@UD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@UE@@@@YAHXZ"() comdat {
L0:
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  store i32 1, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  store i32 2, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 3, ptr %v97, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 1, ptr %v98, align 4
  store i32 0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = call i32 @"??__ME@@QEAAHAEBU0@@Z"(ptr %v96, ptr %v98)
  %t3 = icmp slt i32 %t2, 0
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v99, align 4
  %t6 = load i32, ptr %v99, align 4
  %t7 = mul nsw i32 %t6, 2
  %t8 = call i32 @"??__ME@@QEAAHAEBU0@@Z"(ptr %v95, ptr %v98)
  %t9 = icmp sge i32 %t8, 0
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  store i32 %t11, ptr %v99, align 4
  %t12 = load i32, ptr %v99, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = call i32 @"??__ME@@QEAAHAEBU0@@Z"(ptr %v96, ptr %v98)
  %t15 = icmp sle i32 %t14, 0
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v99, align 4
  %t18 = load i32, ptr %v99, align 4
  %t19 = mul nsw i32 %t18, 2
  %t20 = call i32 @"??__ME@@QEAAHAEBU0@@Z"(ptr %v96, ptr %v98)
  %t21 = icmp slt i32 %t20, 0
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t19, %t22
  store i32 %t23, ptr %v99, align 4
  %t24 = load i32, ptr %v99, align 4
  ret i32 %t24
}

$"??$all@UE@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@UF@@@@YAHXZ"() comdat {
L0:
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  store i32 1, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  store i32 2, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 3, ptr %v97, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 1, ptr %v98, align 4
  store i32 0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = call zeroext i1 @"??$?MAEAUF@@@F@@QEBA_NAEAU0@@Z"(ptr %v96, ptr %v95)
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v99, align 4
  %t5 = load i32, ptr %v99, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = call i32 @"??__MF@@QEBAHAEBU0@@Z"(ptr %v97, ptr %v98)
  %t8 = icmp slt i32 %t7, 0
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr %v99, align 4
  %t11 = load i32, ptr %v99, align 4
  %t12 = mul nsw i32 %t11, 2
  %t13 = call i32 @"??__MF@@QEBAHAEBU0@@Z"(ptr %v98, ptr %v96)
  %t14 = icmp sgt i32 %t13, 0
  %t15 = zext i1 %t14 to i32
  %t16 = add nsw i32 %t12, %t15
  store i32 %t16, ptr %v99, align 4
  %t17 = load i32, ptr %v99, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = call i32 @"??__MF@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v96)
  %t20 = icmp sgt i32 %t19, 0
  %t21 = zext i1 %t20 to i32
  %t22 = add nsw i32 %t18, %t21
  store i32 %t22, ptr %v99, align 4
  %t23 = load i32, ptr %v99, align 4
  %t24 = mul nsw i32 %t23, 2
  %t25 = call i32 @"??__MF@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v96)
  %t26 = icmp sge i32 %t25, 0
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t24, %t27
  store i32 %t28, ptr %v99, align 4
  %t29 = load i32, ptr %v99, align 4
  %t30 = mul nsw i32 %t29, 2
  %t31 = call i32 @"??__MF@@QEBAHAEBU0@@Z"(ptr %v95, ptr %v98)
  %t32 = icmp sge i32 %t31, 0
  %t33 = zext i1 %t32 to i32
  %t34 = add nsw i32 %t30, %t33
  store i32 %t34, ptr %v99, align 4
  %t35 = load i32, ptr %v99, align 4
  %t36 = mul nsw i32 %t35, 2
  %t37 = call i32 @"??__MF@@QEBAHAEBU0@@Z"(ptr %v96, ptr %v98)
  %t38 = icmp sle i32 %t37, 0
  %t39 = zext i1 %t38 to i32
  %t40 = add nsw i32 %t36, %t39
  store i32 %t40, ptr %v99, align 4
  %t41 = load i32, ptr %v99, align 4
  %t42 = mul nsw i32 %t41, 2
  %t43 = call i32 @"??__MF@@QEBAHAEBU0@@Z"(ptr %v96, ptr %v98)
  %t44 = icmp slt i32 %t43, 0
  %t45 = zext i1 %t44 to i32
  %t46 = add nsw i32 %t42, %t45
  store i32 %t46, ptr %v99, align 4
  %t47 = load i32, ptr %v99, align 4
  ret i32 %t47
}

$"??$all@UF@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@UG@@@@YAHXZ"() comdat {
L0:
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  store i32 1, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  store i32 2, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 3, ptr %v97, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 1, ptr %v98, align 4
  store i32 0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = call i32 @"??__M@YAHAEAUG@@0@Z"(ptr %v96, ptr %v95)
  %t3 = icmp slt i32 %t2, 0
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v99, align 4
  %t6 = load i32, ptr %v99, align 4
  %t7 = mul nsw i32 %t6, 2
  %t8 = call zeroext i1 @"??M@YA_NAEBUG@@0@Z"(ptr %v97, ptr %v98)
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v99, align 4
  %t11 = load i32, ptr %v99, align 4
  %t12 = mul nsw i32 %t11, 2
  %t13 = call i32 @"??__M@YAHAEAUG@@0@Z"(ptr %v95, ptr %v96)
  %t14 = icmp sgt i32 %t13, 0
  %t15 = zext i1 %t14 to i32
  %t16 = add nsw i32 %t12, %t15
  store i32 %t16, ptr %v99, align 4
  %t17 = load i32, ptr %v99, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = call i32 @"??__M@YAHAEAUG@@0@Z"(ptr %v95, ptr %v96)
  %t20 = icmp sge i32 %t19, 0
  %t21 = zext i1 %t20 to i32
  %t22 = add nsw i32 %t18, %t21
  store i32 %t22, ptr %v99, align 4
  %t23 = load i32, ptr %v99, align 4
  %t24 = mul nsw i32 %t23, 2
  %t25 = call zeroext i1 @"??M@YA_NAEBUG@@0@Z"(ptr %v96, ptr %v98)
  %t26 = zext i1 %t25 to i32
  %t27 = add nsw i32 %t24, %t26
  store i32 %t27, ptr %v99, align 4
  %t28 = load i32, ptr %v99, align 4
  ret i32 %t28
}

$"??$all@UG@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??__MA@@QEBAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t1, %t3
  ret i32 %t4
}

$"??__MA@@QEBAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??__MB@@QEBAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v45, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t1, %t3
  ret i32 %t4
}

$"??__MB@@QEBAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??MB@@QEAA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  ret i1 true
}

$"??MB@@QEAA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?MAEAUF@@@F@@QEBA_NAEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  ret i1 true
}

$"??$?MAEAUF@@@F@@QEBA_NAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??__MF@@QEBAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v81, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t1, %t3
  ret i32 %t4
}

$"??__MF@@QEBAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??MC@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  ret i1 true
}

$"??MC@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?__MUC@@@C@@QEBAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$?__MUC@@@C@@QEBAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??__ME@@QEAAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v72, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t1, %t3
  ret i32 %t4
}

$"??__ME@@QEAAHAEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

