target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v117 = alloca [1 x i8], align 1
  %v120 = alloca [4 x i8], align 4
  %v121 = alloca [1 x i8], align 1
  %v122 = alloca [1 x i8], align 1
  %v123 = alloca i64, align 8
  %t0 = sext i32 1000003 to i64
  %t1 = srem i64 7821146893359, %t0
  %t2 = call i64 @"?numbers@@YA_JXZ"()
  %t3 = sext i32 1009 to i64
  %t4 = srem i64 %t2, %t3
  %t5 = add nsw i64 %t1, %t4
  store i64 %t5, ptr %v123, align 8
  %t6 = load i64, ptr %v123, align 8
  %t7 = sext i32 3 to i64
  %t8 = mul nsw i64 %t6, %t7
  %t9 = add nsw i64 %t8, 1764
  %t10 = call i32 @"?rows@@YAHXZ"()
  %t11 = sext i32 %t10 to i64
  %t12 = add nsw i64 %t9, %t11
  store i64 %t12, ptr %v123, align 8
  %t13 = load i64, ptr %v123, align 8
  %t14 = sext i32 3 to i64
  %t15 = mul nsw i64 %t13, %t14
  %t16 = sext i32 1000003 to i64
  %t17 = srem i64 103010410030122, %t16
  %t18 = add nsw i64 %t15, %t17
  %t19 = call i64 @"?moves@@YA_JXZ"()
  %t20 = sext i32 1009 to i64
  %t21 = srem i64 %t19, %t20
  %t22 = add nsw i64 %t18, %t21
  store i64 %t22, ptr %v123, align 8
  %t23 = load i64, ptr %v123, align 8
  %t24 = sext i32 3 to i64
  %t25 = mul nsw i64 %t23, %t24
  %t26 = add nsw i64 %t25, 1811
  %t27 = call i32 @"?lambdas@@YAHXZ"()
  %t28 = sext i32 %t27 to i64
  %t29 = add nsw i64 %t26, %t28
  %t30 = add nsw i64 %t29, 55
  store i64 %t30, ptr %v123, align 8
  %t31 = load i64, ptr %v123, align 8
  %t32 = sext i32 3 to i64
  %t33 = mul nsw i64 %t31, %t32
  %t34 = add nsw i64 %t33, 1018
  store i64 %t34, ptr %v123, align 8
  %t35 = load i64, ptr %v123, align 8
  %t36 = sext i32 100000007 to i64
  %t37 = srem i64 %t35, %t36
  %t38 = trunc i64 %t37 to i32
  ret i32 %t38
}

define linkonce_odr dso_local i64 @"?numbers@@YA_JXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v93 = alloca [4 x i8], align 4
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca i32, align 4
  %v96 = alloca ptr, align 8
  %v97 = alloca i64, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v93, i8 0, i64 4, i1 false)
  store i32 3, ptr %v93, align 4
  %t0 = call ptr @"?set@Number@@SAAEAU1@_VAEAU1@H@Z"(ptr %v93, i32 4)
  %t1 = call ptr @"?set@Number@@SAAEAU1@_VAEAU1@H@Z"(ptr %t0, i32 5)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  %t4 = call ptr @"??YNumber@@SAAEAU0@_VAEAU0@H@Z"(ptr %v93, i32 1)
  %t5 = call i32 @"??ENumber@@SA?AU0@_VAEAU0@H@Z"(ptr %v93, i32 0)
  store i32 %t5, ptr %v94, align 4
  store i32 0, ptr %v95, align 4
  call void @"?count@Number@@SAX_VAEAU1@AEAH@Z"(ptr %v93, ptr %v95)
  store ptr %v93, ptr %v96, align 8
  %t6 = load ptr, ptr %v96, align 8
  call void @"?count@Number@@SAX_VAEAU1@AEAH@Z"(ptr %t6, ptr %v95)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v93, i64 4, i1 false)
  %t7 = load i32, ptr %m0, align 4
  %t8 = call i32 @"?get@Number@@SAH_VU1@@Z"(i32 %t7)
  %t9 = sext i32 %t8 to i64
  store i64 %t9, ptr %v97, align 8
  %t10 = load i64, ptr %v97, align 8
  %t11 = sext i32 20 to i64
  %t12 = mul nsw i64 %t10, %t11
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v94, i64 4, i1 false)
  %t13 = load i32, ptr %m1, align 4
  %t14 = call i32 @"?spend@Number@@SAH_VU1@@Z"(i32 %t13)
  %t15 = sext i32 %t14 to i64
  %t16 = add nsw i64 %t12, %t15
  store i64 %t16, ptr %v97, align 8
  %t17 = load i64, ptr %v97, align 8
  %t18 = sext i32 20 to i64
  %t19 = mul nsw i64 %t17, %t18
  %t20 = load i32, ptr %v94, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = add nsw i64 %t19, %t21
  store i64 %t22, ptr %v97, align 8
  %t23 = load i64, ptr %v97, align 8
  %t24 = sext i32 100 to i64
  %t25 = mul nsw i64 %t23, %t24
  %t26 = load i32, ptr %v95, align 4
  %t27 = sext i32 %t26 to i64
  %t28 = add nsw i64 %t25, %t27
  store i64 %t28, ptr %v97, align 8
  %t29 = load i64, ptr %v97, align 8
  %t30 = sext i32 20 to i64
  %t31 = mul nsw i64 %t29, %t30
  %t32 = call i32 @"?plus@Number@@SAH_VAEBU1@HH@Z"(ptr %v93, i32 1, i32 2)
  %t33 = sext i32 %t32 to i64
  %t34 = add nsw i64 %t31, %t33
  store i64 %t34, ptr %v97, align 8
  %t35 = load i64, ptr %v97, align 8
  %t36 = sext i32 20 to i64
  %t37 = mul nsw i64 %t35, %t36
  %t38 = load ptr, ptr %v96, align 8
  %t39 = call i32 @"?plus@Number@@SAH_VAEBU1@HH@Z"(ptr %t38, i32 1, i32 1)
  %t40 = sext i32 %t39 to i64
  %t41 = add nsw i64 %t37, %t40
  store i64 %t41, ptr %v97, align 8
  %t42 = load i64, ptr %v97, align 8
  %t43 = sext i32 100 to i64
  %t44 = mul nsw i64 %t42, %t43
  %t45 = call i32 @"??RNumber@@SAH_VAEBU0@H@Z"(ptr %v93, i32 3)
  %t46 = sext i32 %t45 to i64
  %t47 = add nsw i64 %t44, %t46
  store i64 %t47, ptr %v97, align 8
  %t48 = load i64, ptr %v97, align 8
  %t49 = sext i32 20 to i64
  %t50 = mul nsw i64 %t48, %t49
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v93, i64 4, i1 false)
  %t51 = load i32, ptr %m2, align 4
  %t52 = call i32 @"??ANumber@@SAH_VU0@H@Z"(i32 %t51, i32 4)
  %t53 = sext i32 %t52 to i64
  %t54 = add nsw i64 %t50, %t53
  store i64 %t54, ptr %v97, align 8
  %t55 = load i64, ptr %v97, align 8
  %t56 = sext i32 20 to i64
  %t57 = mul nsw i64 %t55, %t56
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v94, i64 4, i1 false)
  %t58 = load i32, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v93, i64 4, i1 false)
  %t59 = load i32, ptr %m4, align 4
  %t60 = call i32 @"??HNumber@@SA?AU0@_VU0@0@Z"(i32 %t59, i32 %t58)
  store i32 %t60, ptr %m5, align 4
  %t61 = load i32, ptr %m5, align 4
  %t62 = sext i32 %t61 to i64
  %t63 = add nsw i64 %t57, %t62
  ret i64 %t63
}

$"?numbers@@YA_JXZ" = comdat any

define linkonce_odr dso_local i32 @"?rows@@YAHXZ"() comdat {
L0:
  %v99 = alloca [16 x i8], align 4
  %v100 = alloca [16 x i8], align 4
  %v101 = alloca i32, align 4
  %v102 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v99, i8 0, i64 16, i1 false)
  store i32 1, ptr %v99, align 4
  %t0 = getelementptr inbounds i8, ptr %v99, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v99, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v99, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = call ptr @"??$?AAEAURow@@@Row@@SA$$QEA_P_VAEAU0@H@Z"(ptr %v99, i32 1)
  store i32 7, ptr %t3, align 4
  %t4 = call ptr @"??$at@$01URow@@@Row@@SAAEA_P_VAEAU0@@Z"(ptr %v99)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 3
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v100, ptr align 4 %v99, i64 16, i1 false)
  store i32 0, ptr %v101, align 4
  store i32 0, ptr %v102, align 4
  br label %L1
L1:
  %t7 = load i32, ptr %v102, align 4
  %t8 = icmp slt i32 %t7, 4
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load i32, ptr %v101, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v102, align 4
  %t12 = call ptr @"??$?AAEBURow@@@Row@@SA$$QEA_P_VAEBU0@H@Z"(ptr %v100, i32 %t11)
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v101, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v102, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v102, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v101, align 4
  ret i32 %t17
}

$"?rows@@YAHXZ" = comdat any

define linkonce_odr dso_local i64 @"?moves@@YA_JXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v104 = alloca i32, align 4
  %v105 = alloca [16 x i8], align 8
  %v106 = alloca i64, align 8
  store i32 0, ptr %v104, align 4
  %t0 = call ptr @"??0Moved@@QEAA@HPEAH@Z"(ptr %v105, i32 1, ptr %v104)
  %t1 = call ptr @"??0Moved@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v105)
  %t2 = call i32 @"?value@Moved@@SAH_VU1@H@Z"(ptr %m0, i32 2)
  %t3 = sext i32 %t2 to i64
  store i64 %t3, ptr %v106, align 8
  %t4 = load i64, ptr %v106, align 8
  %t5 = sext i32 10000 to i64
  %t6 = mul nsw i64 %t4, %t5
  %t7 = call ptr @"??0Moved@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v105)
  %t8 = call i32 @"?value@Moved@@SAH_VU1@H@Z"(ptr %m1, i32 3)
  %t9 = sext i32 %t8 to i64
  %t10 = add nsw i64 %t6, %t9
  store i64 %t10, ptr %v106, align 8
  %t11 = load i64, ptr %v106, align 8
  %t12 = sext i32 10000 to i64
  %t13 = mul nsw i64 %t11, %t12
  %t14 = call ptr @"??0Moved@@QEAA@$$QEAU0@@Z"(ptr %m2, ptr %v105)
  %t15 = call i32 @"?value@Moved@@SAH_VU1@H@Z"(ptr %m2, i32 2)
  %t16 = sext i32 %t15 to i64
  %t17 = add nsw i64 %t13, %t16
  store i64 %t17, ptr %v106, align 8
  %t18 = load i64, ptr %v106, align 8
  %t19 = sext i32 10 to i64
  %t20 = mul nsw i64 %t18, %t19
  %t21 = load i32, ptr %v105, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = add nsw i64 %t20, %t22
  store i64 %t23, ptr %v106, align 8
  %t24 = load i64, ptr %v106, align 8
  %t25 = sext i32 100 to i64
  %t26 = mul nsw i64 %t24, %t25
  %t27 = call ptr @"??0Moved@@QEAA@HPEAH@Z"(ptr %m3, i32 5, ptr %v104)
  %t28 = call i32 @"?value@Moved@@SAH_VU1@H@Z"(ptr %m3, i32 7)
  %t29 = sext i32 %t28 to i64
  %t30 = add nsw i64 %t26, %t29
  store i64 %t30, ptr %v106, align 8
  %t31 = load i64, ptr %v106, align 8
  %t32 = sext i32 10 to i64
  %t33 = mul nsw i64 %t31, %t32
  %t34 = load i32, ptr %v104, align 4
  %t35 = sext i32 %t34 to i64
  %t36 = add nsw i64 %t33, %t35
  ret i64 %t36
}

$"?moves@@YA_JXZ" = comdat any

define internal i32 @"lambda.3"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v108 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  %v111 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v108, align 8
  store ptr %a0, ptr %v110, align 8
  store i32 %a1, ptr %v111, align 4
  %t0 = load ptr, ptr %v108, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %v111, align 4
  %t4 = icmp sle i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v108, align 8
  %t6 = load i32, ptr %t5, align 4
  br label %L3
L2:
  %t7 = load ptr, ptr %v110, align 8
  %t8 = load i32, ptr %v111, align 4
  %t9 = sub nsw i32 %t8, 1
  %t10 = call i32 @"lambda.3"(ptr %t7, ptr %t7, i32 %t9)
  %t11 = load i32, ptr %v111, align 4
  %t12 = add nsw i32 %t10, %t11
  br label %L3
L3:
  %t13 = phi i32 [ %t6, %L1 ], [ %t12, %L2 ]
  ret i32 %t13
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v108 = alloca ptr, align 8
  %v113 = alloca [4 x i8], align 4
  %v114 = alloca i32, align 4
  %v115 = alloca i32, align 4
  store i32 %a0, ptr %v113, align 4
  %c0 = getelementptr inbounds i8, ptr %v113, i64 0
  store ptr %c0, ptr %v108, align 8
  store i32 %a0, ptr %v113, align 4
  store i32 %a1, ptr %v114, align 4
  store i32 %a2, ptr %v115, align 4
  %t0 = load i32, ptr %v114, align 4
  %t1 = load i32, ptr %v115, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v108, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?lambdas@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v108 = alloca i32, align 4
  %v109 = alloca [8 x i8], align 8
  %v112 = alloca [4 x i8], align 4
  store i32 3, ptr %v108, align 4
  store ptr %v108, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v109, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i32, ptr %v108, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v112, ptr align 4 %m1, i64 4, i1 false)
  %t1 = call i32 @"lambda.3"(ptr %v109, ptr %v109, i32 4)
  %t2 = mul nsw i32 %t1, 100
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v112, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  %t4 = call i32 @"lambda.4"(ptr %v112, i32 %t3, i32 2, i32 4)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"?lambdas@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?set@Number@@SAAEAU1@_VAEAU1@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %a0, ptr %v25, align 8
  store i32 %a1, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = load ptr, ptr %v25, align 8
  store i32 %t0, ptr %t1, align 4
  %t2 = load ptr, ptr %v25, align 8
  ret ptr %t2
}

$"?set@Number@@SAAEAU1@_VAEAU1@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??YNumber@@SAAEAU0@_VAEAU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v44, align 8
  store i32 %a1, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = load ptr, ptr %v44, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v44, align 8
  ret ptr %t4
}

$"??YNumber@@SAAEAU0@_VAEAU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??ENumber@@SA?AU0@_VAEAU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v50 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v47, align 8
  store i32 %a1, ptr %v48, align 4
  %t0 = load ptr, ptr %v47, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v50, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load ptr, ptr %v47, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v50, i64 4, i1 false)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

$"??ENumber@@SA?AU0@_VAEAU0@H@Z" = comdat any

define linkonce_odr dso_local void @"?count@Number@@SAX_VAEAU1@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = load ptr, ptr %v31, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"?count@Number@@SAX_VAEAU1@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Number@@SAH_VU1@@Z"(i32 %a0) comdat {
L0:
  %v19 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  ret i32 %t0
}

$"?get@Number@@SAH_VU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?spend@Number@@SAH_VU1@@Z"(i32 %a0) comdat {
L0:
  %v28 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = mul nsw i32 %t0, 3
  store i32 %t1, ptr %v28, align 4
  %t2 = load i32, ptr %v28, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v28, align 4
  ret i32 %t2
}

$"?spend@Number@@SAH_VU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?plus@Number@@SAH_VAEBU1@HH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  store i32 %a2, ptr %v23, align 4
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v22, align 4
  %t3 = load i32, ptr %v23, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?plus@Number@@SAH_VAEBU1@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RNumber@@SAH_VAEBU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v36, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??RNumber@@SAH_VAEBU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??ANumber@@SAH_VU0@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = load i32, ptr %v39, align 4
  %t2 = sub nsw i32 %t0, %t1
  ret i32 %t2
}

$"??ANumber@@SAH_VU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??HNumber@@SA?AU0@_VU0@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v41, align 4
  %t1 = load i32, ptr %v42, align 4
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??HNumber@@SA?AU0@_VU0@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?AAEAURow@@@Row@@SA$$QEA_P_VAEAU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  store ptr %a0, ptr %v55, align 8
  store i32 %a1, ptr %v56, align 4
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %v56, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??$?AAEAURow@@@Row@@SA$$QEA_P_VAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$at@$01URow@@@Row@@SAAEA_P_VAEAU0@@Z"(ptr %a0) comdat {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$at@$01URow@@@Row@@SAAEA_P_VAEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?AAEBURow@@@Row@@SA$$QEA_P_VAEBU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  store ptr %a0, ptr %v55, align 8
  store i32 %a1, ptr %v56, align 4
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %v56, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??$?AAEBURow@@@Row@@SA$$QEA_P_VAEBU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@HPEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca i32, align 4
  %v83 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v82, align 4
  store ptr %a1, ptr %v83, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v82, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v83, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Moved@@QEAA@HPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v85, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load ptr, ptr %v85, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load ptr, ptr %t7, align 8
  store ptr %t8, ptr %t5, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %t11, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0Moved@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?value@Moved@@SAH_VU1@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v89 = alloca ptr, align 8
  %v90 = alloca i32, align 4
  store ptr %a0, ptr %v89, align 8
  store i32 %a1, ptr %v90, align 4
  %t0 = load i32, ptr %v90, align 4
  %t1 = load ptr, ptr %v89, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %t1, align 4
  ret i32 %t4
}

$"?value@Moved@@SAH_VU1@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v87, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1000
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load ptr, ptr %v87, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load ptr, ptr %t7, align 8
  store ptr %t8, ptr %t5, align 8
  %t9 = load ptr, ptr %v87, align 8
  store i32 0, ptr %t9, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Moved@@QEAA@$$QEAU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

