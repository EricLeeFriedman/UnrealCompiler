target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?two@@YAHUP@@0@Z"(i64 %a0, i64 %a1) {
L0:
  %v61 = alloca [8 x i8], align 4
  %v62 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v61, align 4
  store i64 %a1, ptr %v62, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v62, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = getelementptr inbounds i8, ptr %v62, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.4"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v108, align 1
  store i8 %a1, ptr %v109, align 1
  %t0 = mul nsw i32 2, 5
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 2 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.5"(ptr %closure, i8 %a0) {
L0:
  %v108 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v108, align 1
  %t0 = mul nsw i32 3, 10
  %t1 = trunc i64 1 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0, ptr %a1, ptr %a2) {
L0:
  %v95 = alloca i32, align 4
  %v108 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store i32 %a0, ptr %v95, align 4
  store ptr %a1, ptr %v108, align 8
  store ptr %a2, ptr %v109, align 8
  %t0 = load ptr, ptr %v108, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v109, align 8
  %t4 = load double, ptr %t3, align 8
  %t5 = sitofp i32 4 to double
  %t6 = fadd double %t4, %t5
  store double %t6, ptr %t3, align 8
  %t7 = load i32, ptr %v95, align 4
  %t8 = load ptr, ptr %v108, align 8
  %t9 = load ptr, ptr %v109, align 8
  %t10 = load i32, ptr %t8, align 4
  %t11 = load double, ptr %t9, align 8
  %t12 = sitofp i32 %t10 to double
  %t13 = fadd double %t12, %t11
  %t14 = add i64 4, 8
  %t15 = uitofp i64 %t14 to double
  %t16 = fadd double %t13, %t15
  %t17 = fptosi double %t16 to i32
  %t18 = add nsw i32 %t7, %t17
  ret i32 %t18
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v95 = alloca i32, align 4
  %v108 = alloca ptr, align 8
  store i32 %a0, ptr %v95, align 4
  store ptr %a1, ptr %v108, align 8
  %t0 = load ptr, ptr %v108, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 4 to double
  %t3 = fadd double %t1, %t2
  store double %t3, ptr %t0, align 8
  %t4 = load i32, ptr %v95, align 4
  %t5 = load ptr, ptr %v108, align 8
  %t6 = load double, ptr %t5, align 8
  %t7 = uitofp i64 8 to double
  %t8 = fadd double %t6, %t7
  %t9 = fptosi double %t8 to i32
  %t10 = add nsw i32 %t4, %t9
  ret i32 %t10
}

define internal i32 @"lambda.8"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v108 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  store ptr %a1, ptr %v109, align 8
  %t0 = load ptr, ptr %v108, align 8
  %t1 = sub nsw i32 1, 1
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load ptr, ptr %v109, align 8
  %t6 = sub nsw i32 2, 1
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i32, ptr %t4, align 4
  %t11 = load i32, ptr %t9, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 1, 2
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define internal i32 @"lambda.9"(ptr %closure, ptr %a0) {
L0:
  %v108 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  %t0 = load ptr, ptr %v108, align 8
  %t1 = sub nsw i32 3, 1
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t6, 3
  ret i32 %t7
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v102 = alloca i32, align 4
  %v103 = alloca ptr, align 8
  store i32 %a0, ptr %v102, align 4
  store ptr %a1, ptr %v103, align 8
  %t0 = load i32, ptr %v102, align 4
  %t1 = load ptr, ptr %v103, align 8
  %t2 = call i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %t1)
  %t3 = mul i64 %t2, 8
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [3 x i8], align 1
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [24 x i8], align 8
  %m14 = alloca [16 x i8], align 8
  %m15 = alloca [2 x i8], align 1
  %m16 = alloca [16 x i8], align 8
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [1 x i8], align 1
  %m19 = alloca [1 x i8], align 1
  %m20 = alloca [1 x i8], align 1
  %m21 = alloca [8 x i8], align 4
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [12 x i8], align 4
  %m24 = alloca [16 x i8], align 8
  %m25 = alloca [16 x i8], align 8
  %v89 = alloca [1 x i8], align 1
  %v92 = alloca [1 x i8], align 1
  %v97 = alloca [1 x i8], align 1
  %v100 = alloca [1 x i8], align 1
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca [8 x i8], align 8
  %v106 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v89, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v92, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v97, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v100, ptr align 1 %m3, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v104, i8 0, i64 4, i1 false)
  store i32 1, ptr %v104, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v105, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 2 to double
  store double %t0, ptr %v105, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 12, i1 false)
  store i32 1, ptr %m4, align 4
  %t1 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m4, i64 8
  store i32 3, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  store i32 1, ptr %m5, align 4
  %t3 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 4, i1 false)
  store i32 1, ptr %m6, align 4
  %t4 = call i32 @"??$lengths@$00$01$02@@YAH$$QEAY00H$$QEAY01H$$QEAY02H@Z"(ptr %m6, ptr %m5, ptr %m4)
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 8, i1 false)
  store i32 3, ptr %m7, align 4
  %t5 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 4, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 8, i1 false)
  store i32 1, ptr %m8, align 4
  %t6 = getelementptr inbounds i8, ptr %m8, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = call i32 @"??$agree@H$01@@YAHAEAY01$$CBH0@Z"(ptr %m8, ptr %m7)
  %t8 = add nsw i32 %t4, %t7
  call void @llvm.memset.p0.i64(ptr align 1 %m9, i8 0, i64 3, i1 false)
  store i8 97, ptr %m9, align 1
  %t9 = getelementptr inbounds i8, ptr %m9, i64 1
  store i8 98, ptr %t9, align 1
  %t10 = getelementptr inbounds i8, ptr %m9, i64 2
  store i8 99, ptr %t10, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %m10, i8 0, i64 16, i1 false)
  store double 0x4004000000000000, ptr %m10, align 8
  %t11 = getelementptr inbounds i8, ptr %m10, i64 8
  store double 0x400C000000000000, ptr %t11, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 4, i1 false)
  store i32 1, ptr %m11, align 4
  %t12 = call i32 @"??$both@HND$$Z$00$01$02@@YAHAEAY00$$CBHAEAY01$$CBNAEAY02$$CBD@Z"(ptr %m11, ptr %m10, ptr %m9)
  %t13 = add nsw i32 %t8, %t12
  store i32 %t13, ptr %v106, align 4
  store double 0x3FF0000000000000, ptr %m13, align 8
  %t14 = getelementptr inbounds i8, ptr %m13, i64 8
  store double 0x4000000000000000, ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %m13, i64 16
  store double 0x4008000000000000, ptr %t15, align 8
  store ptr %m13, ptr %m12, align 8
  %t16 = getelementptr inbounds i8, ptr %m12, i64 8
  %t17 = getelementptr inbounds i8, ptr %m13, i64 24
  store ptr %t17, ptr %t16, align 8
  store i8 97, ptr %m15, align 1
  %t18 = getelementptr inbounds i8, ptr %m15, i64 1
  store i8 98, ptr %t18, align 1
  store ptr %m15, ptr %m14, align 8
  %t19 = getelementptr inbounds i8, ptr %m14, i64 8
  %t20 = getelementptr inbounds i8, ptr %m15, i64 2
  store ptr %t20, ptr %t19, align 8
  store i32 1, ptr %m17, align 4
  store ptr %m17, ptr %m16, align 8
  %t21 = getelementptr inbounds i8, ptr %m16, i64 8
  %t22 = getelementptr inbounds i8, ptr %m17, i64 4
  store ptr %t22, ptr %t21, align 8
  %t23 = call i32 @"??$listed@HDN@@YAHV?$initializer_list@H@std@@V?$initializer_list@D@1@V?$initializer_list@N@1@@Z"(ptr %m16, ptr %m14, ptr %m12)
  %t24 = call i32 @"??$each@HH@@YAHHH@Z"(i32 1, i32 2)
  %t25 = add nsw i32 %t23, %t24
  %t26 = load i32, ptr %v106, align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr %v106, align 4
  %t28 = load i8, ptr %m18, align 1
  %t29 = load i8, ptr %m19, align 1
  %t30 = call i32 @"lambda.4"(ptr %v89, i8 %t29, i8 %t28)
  %t31 = load i8, ptr %m20, align 1
  %t32 = call i32 @"lambda.5"(ptr %v89, i8 %t31)
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"lambda.6"(ptr %v92, i32 1, ptr %v104, ptr %v105)
  %t35 = add nsw i32 %t33, %t34
  %t36 = call i32 @"lambda.7"(ptr %v92, i32 2, ptr %v105)
  %t37 = add nsw i32 %t35, %t36
  %t38 = load i32, ptr %v106, align 4
  %t39 = add nsw i32 %t38, %t37
  store i32 %t39, ptr %v106, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m21, i8 0, i64 8, i1 false)
  store i32 1, ptr %m21, align 4
  %t40 = getelementptr inbounds i8, ptr %m21, i64 4
  store i32 2, ptr %t40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m22, i8 0, i64 4, i1 false)
  store i32 4, ptr %m22, align 4
  %t41 = call i32 @"lambda.8"(ptr %v97, ptr %m22, ptr %m21)
  call void @llvm.memset.p0.i64(ptr align 4 %m23, i8 0, i64 12, i1 false)
  store i32 7, ptr %m23, align 4
  %t42 = getelementptr inbounds i8, ptr %m23, i64 4
  store i32 8, ptr %t42, align 4
  %t43 = getelementptr inbounds i8, ptr %m23, i64 8
  store i32 9, ptr %t43, align 4
  %t44 = call i32 @"lambda.9"(ptr %v97, ptr %m23)
  %t45 = add nsw i32 %t41, %t44
  store double 0x3FF8000000000000, ptr %m25, align 8
  %t46 = getelementptr inbounds i8, ptr %m25, i64 8
  store double 0x4004000000000000, ptr %t46, align 8
  store ptr %m25, ptr %m24, align 8
  %t47 = getelementptr inbounds i8, ptr %m24, i64 8
  %t48 = getelementptr inbounds i8, ptr %m25, i64 16
  store ptr %t48, ptr %t47, align 8
  %t49 = call i32 @"lambda.10"(ptr %v100, i32 1, ptr %m24)
  %t50 = add nsw i32 %t45, %t49
  %t51 = load i32, ptr %v106, align 4
  %t52 = add nsw i32 %t51, %t50
  store i32 %t52, ptr %v106, align 4
  %t53 = load i32, ptr %v106, align 4
  %t54 = mul nsw i32 %t53, 1024
  %t55 = call i32 @"??$taken@H@@YAHXZ"()
  %t56 = add nsw i32 %t54, %t55
  ret i32 %t56
}

define linkonce_odr dso_local i32 @"??$lengths@$00$01$02@@YAH$$QEAY00H$$QEAY01H$$QEAY02H@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v108 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  store ptr %a1, ptr %v109, align 8
  store ptr %a2, ptr %v110, align 8
  %t0 = mul nsw i32 2, 3
  %t1 = mul nsw i32 1, %t0
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v108, align 8
  %t4 = sub nsw i32 1, 1
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load ptr, ptr %v109, align 8
  %t9 = sub nsw i32 2, 1
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load ptr, ptr %v110, align 8
  %t14 = sub nsw i32 3, 1
  %t15 = sext i32 %t14 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t13, i64 %t16
  %t18 = load i32, ptr %t12, align 4
  %t19 = load i32, ptr %t17, align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = load i32, ptr %t7, align 4
  %t22 = add nsw i32 %t21, %t20
  %t23 = add nsw i32 %t2, %t22
  ret i32 %t23
}

$"??$lengths@$00$01$02@@YAH$$QEAY00H$$QEAY01H$$QEAY02H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$agree@H$01@@YAHAEAY01$$CBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  store ptr %a1, ptr %v49, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = load ptr, ptr %v48, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v49, align 8
  %t7 = sub nsw i32 2, 1
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t5, %t11
  %t13 = add nsw i32 %t0, %t12
  ret i32 %t13
}

$"??$agree@H$01@@YAHAEAY01$$CBH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@HND$$Z$00$01$02@@YAHAEAY00$$CBHAEAY01$$CBNAEAY02$$CBD@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v108 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  store ptr %a1, ptr %v109, align 8
  store ptr %a2, ptr %v110, align 8
  %t0 = add i64 8, 1
  %t1 = add i64 4, %t0
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 2, 3
  %t5 = add nsw i32 1, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$both@HND$$Z$00$01$02@@YAHAEAY00$$CBHAEAY01$$CBNAEAY02$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$listed@HDN@@YAHV?$initializer_list@H@std@@V?$initializer_list@D@1@V?$initializer_list@N@1@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v108 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  store ptr %a1, ptr %v109, align 8
  store ptr %a2, ptr %v110, align 8
  %t0 = load ptr, ptr %v108, align 8
  %t1 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t0)
  %t2 = load ptr, ptr %v109, align 8
  %t3 = call i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %t2)
  %t4 = load ptr, ptr %v110, align 8
  %t5 = call i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %t4)
  %t6 = mul i64 %t3, %t5
  %t7 = mul i64 %t1, %t6
  %t8 = sext i32 100 to i64
  %t9 = mul i64 %t7, %t8
  %t10 = add i64 1, 8
  %t11 = add i64 4, %t10
  %t12 = add i64 %t9, %t11
  %t13 = trunc i64 %t12 to i32
  ret i32 %t13
}

$"??$listed@HDN@@YAHV?$initializer_list@H@std@@V?$initializer_list@D@1@V?$initializer_list@N@1@@Z" = comdat any

define internal i32 @"lambda.12"(ptr %closure, i32 %a0, i64 %a1, i64 %a2) {
L0:
  %v69 = alloca i32, align 4
  %v70 = alloca [8 x i8], align 4
  %v71 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  store i64 %a1, ptr %v70, align 4
  store i64 %a2, ptr %v71, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = load i32, ptr %v70, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load i32, ptr %v71, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$each@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [8 x i8], align 4
  %v108 = alloca i32, align 4
  %v109 = alloca i32, align 4
  %v68 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v108, align 4
  store i32 %a1, ptr %v109, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v109, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = load i64, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t3 = load i32, ptr %v108, align 4
  store i32 %t3, ptr %m1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = load i64, ptr %m1, align 4
  %t6 = call ptr @"??0Two@@QEAA@UP@@0@Z"(ptr %v68, i64 %t5, i64 %t2)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  %t7 = load i32, ptr %v109, align 4
  store i32 %t7, ptr %m2, align 4
  %t8 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 1, ptr %t8, align 4
  %t9 = load i64, ptr %m2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  %t10 = load i32, ptr %v108, align 4
  store i32 %t10, ptr %m3, align 4
  %t11 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 1, ptr %t11, align 4
  %t12 = load i64, ptr %m3, align 4
  %t13 = call i32 @"?two@@YAHUP@@0@Z"(i64 %t12, i64 %t9)
  %t14 = load i32, ptr %v68, align 4
  %t15 = add nsw i32 %t13, %t14
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  %t16 = load i32, ptr %v109, align 4
  store i32 %t16, ptr %m4, align 4
  %t17 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t17, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  %t18 = load i32, ptr %v108, align 4
  store i32 %t18, ptr %m5, align 4
  %t19 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t19, align 4
  %t20 = call i32 @"??$lengths@$01$01@@YAH$$QEAY01H0@Z"(ptr %m5, ptr %m4)
  %t21 = add nsw i32 %t15, %t20
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 8, i1 false)
  %t22 = load i32, ptr %v109, align 4
  store i32 %t22, ptr %m7, align 4
  %t23 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 1, ptr %t23, align 4
  %t24 = load i64, ptr %m7, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 8, i1 false)
  %t25 = load i32, ptr %v108, align 4
  store i32 %t25, ptr %m8, align 4
  %t26 = getelementptr inbounds i8, ptr %m8, i64 4
  store i32 1, ptr %t26, align 4
  %t27 = load i64, ptr %m8, align 4
  %t28 = call i32 @"lambda.12"(ptr %m6, i32 100, i64 %t27, i64 %t24)
  %t29 = add nsw i32 %t21, %t28
  ret i32 %t29
}

$"??$each@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@N@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i32 @"??$taken@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v84 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v84, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

$"??$taken@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  ret i64 %t7
}

$"?size@?$initializer_list@D@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Two@@QEAA@UP@@0@Z"(ptr %this, i64 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [8 x i8], align 4
  %v30 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v29, align 4
  store i64 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v29, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v30, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Two@@QEAA@UP@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lengths@$01$01@@YAH$$QEAY01H0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v108 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  store ptr %a1, ptr %v109, align 8
  %t0 = mul nsw i32 2, 2
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v108, align 8
  %t3 = sub nsw i32 2, 1
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load ptr, ptr %v109, align 8
  %t8 = sub nsw i32 2, 1
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = load i32, ptr %t6, align 4
  %t13 = load i32, ptr %t11, align 4
  %t14 = add nsw i32 %t12, %t13
  %t15 = add nsw i32 %t1, %t14
  ret i32 %t15
}

$"??$lengths@$01$01@@YAH$$QEAY01H0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

