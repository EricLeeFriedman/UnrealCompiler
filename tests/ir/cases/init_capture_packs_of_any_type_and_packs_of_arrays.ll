target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"??$id@N@@3HB" = dso_local constant [4 x i8] c"\02\00\00\00", align 4

@"??$id@PEBD@@3HB" = dso_local constant [4 x i8] c"\03\00\00\00", align 4

@"??$id@$$CBN@@3HB" = dso_local constant [4 x i8] c"\04\00\00\00", align 4

define dso_local i32 @"?val@@YAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  ret i32 %t0
}

define dso_local i32 @"?val@@YAHN@Z"(double %a0) {
L0:
  %v34 = alloca double, align 8
  store double %a0, ptr %v34, align 8
  %t0 = load double, ptr %v34, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?val@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?val@@YAHAEBUTold@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?nine@@YAHXZ"() {
L0:
  ret i32 9
}

define dso_local i32 @"?val@@YAHP6AHXZ@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 %t0()
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %v133 = alloca [4 x i8], align 4
  %v134 = alloca [4 x i8], align 4
  %v135 = alloca i32, align 4
  %v136 = alloca [2 x double], align 8
  %v137 = alloca [3 x i32], align 4
  %v138 = alloca [4 x i8], align 1
  %t0 = call ptr @"??0Told@@QEAA@H@Z"(ptr %v133, i32 4)
  %t1 = call ptr @"??0Told@@QEAA@H@Z"(ptr %v134, i32 6)
  store i32 3, ptr %v135, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v136, i8 0, i64 16, i1 false)
  store double 0x3FF8000000000000, ptr %v136, align 8
  %t2 = getelementptr inbounds i8, ptr %v136, i64 8
  store double 0x4004000000000000, ptr %t2, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v137, i8 0, i64 12, i1 false)
  store i32 1, ptr %v137, align 4
  %t3 = getelementptr inbounds i8, ptr %v137, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v137, i64 8
  store i32 3, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v138, ptr align 1 @.str.0, i64 4, i1 false)
  %t5 = call i32 @"??$by_name@$$V@@YAHXZ"()
  %t6 = call i32 @"??$by_name@$$BY02$$CBDUTold@@$$CBU1@H$$A6AHXZ@@YAHAEAY02$$CBDAEAUTold@@AEBU0@AEAHA6AHXZ@Z"(ptr @.str.1, ptr %v133, ptr %v134, ptr %v135, ptr @"?nine@@YAHXZ")
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t6, i32 %t5)
  %t8 = call i32 @"??$by_call@$$V@@YAHXZ"()
  %t9 = call ptr @"??0Told@@QEAA@H@Z"(ptr %m0, i32 8)
  %t10 = call i32 @"??$by_call@AEAY02$$CBDUTold@@AEAH@@YAHAEAY02$$CBD$$QEAUTold@@AEAH@Z"(ptr @.str.3, ptr %m0, ptr %v135)
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t10, i32 %t8)
  call void @"??1Told@@QEAA@XZ"(ptr %m0)
  %t12 = call i32 @"??$by_value@$$V@@YAHXZ"()
  store double 0x4004000000000000, ptr %m1, align 8
  store i32 3, ptr %m2, align 4
  %t13 = call i32 @"??$by_value@$$BY02DHN@@YAHAEAY02$$CBDAEBHAEBN@Z"(ptr @.str.5, ptr %m2, ptr %m1)
  %t14 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t13, i32 %t12)
  %t15 = call i32 @"??$inside@$$V@@YAHXZ"()
  store double 0x4004000000000000, ptr %m3, align 8
  store i32 1, ptr %m4, align 4
  %t16 = call i32 @"??$inside@H$$BY01DN@@YAHAEBHAEAY01$$CBDAEBN@Z"(ptr %m4, ptr @.str.7, ptr %m3)
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t16, i32 %t15)
  %t18 = call i32 @"??$beside@$$V@@YAHXZ"()
  %t19 = call i32 @"??$beside@$$BY01$$CBD$$A6AHXZ@@YAHAEAY01$$CBDA6AHXZ@Z"(ptr @.str.9, ptr @"?nine@@YAHXZ")
  %t20 = call i32 @"??$beside@UTold@@H@@YAHAEAUTold@@AEAH@Z"(ptr %v133, ptr %v135)
  %t21 = call i32 (ptr, ...) @"printf"(ptr @.str.10, i32 %t20, i32 %t19, i32 %t18)
  %t22 = call i32 @"??$copied@$$V@@YAHXZ"()
  %t23 = call i32 @"??$copied@HN@@YAHHN@Z"(i32 1, double 0x4004000000000000)
  %t24 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t23, i32 %t22)
  %t25 = call i32 @"??$away@$$V@@YAHXZ"()
  store double 0x4004000000000000, ptr %m5, align 8
  store i32 1, ptr %m6, align 4
  %t26 = call i32 @"??$away@H$$BY01DN@@YAHAEBHAEAY01$$CBDAEBN@Z"(ptr %m6, ptr @.str.12, ptr %m5)
  %t27 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t26, i32 %t25)
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %v137, i64 %t29
  %t31 = call i32 @"??$adjusted@$$BY03DHH@@YAHAEAY03DAEAH1@Z"(ptr %v138, ptr %v135, ptr %t30)
  %t32 = call i32 @"??$arrays@NH$01$02@@YAHAEAY01$$CBNAEAY02$$CBH@Z"(ptr %v136, ptr %v137)
  %t33 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t32, i32 %t31)
  %t34 = call i32 @"??$counted@$0A@@@YAHXZ"()
  %t35 = call i32 @"??$counted@$03@@YAHXZ"()
  %t36 = call i32 (ptr, ...) @"printf"(ptr @.str.15, i32 %t35, i32 %t34)
  store double 0x4004000000000000, ptr %m7, align 8
  store i32 1, ptr %m8, align 4
  %t37 = call i32 @"??$listed@HN$$BY01D@@YAHAEBHAEBNAEAY01$$CBD@Z"(ptr %m8, ptr %m7, ptr @.str.16)
  %t38 = call i32 (ptr, ...) @"printf"(ptr @.str.17, i32 %t37)
  call void @"??1Told@@QEAA@XZ"(ptr %v134)
  call void @"??1Told@@QEAA@XZ"(ptr %v133)
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0Told@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.18, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Told@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$by_name@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t0
}

$"??$by_name@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %v144 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c2, ptr %v142, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c3, ptr %v143, align 8
  %c4 = getelementptr inbounds i8, ptr %closure, i64 24
  store ptr %c4, ptr %v144, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"?val@@YAHPEBD@Z"(ptr %t1)
  %t3 = load ptr, ptr %v141, align 8
  %t4 = call i32 @"?val@@YAHAEBUTold@@@Z"(ptr %t3)
  %t5 = load ptr, ptr %v142, align 8
  %t6 = call i32 @"?val@@YAHAEBUTold@@@Z"(ptr %t5)
  %t7 = load ptr, ptr %v143, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = call i32 @"?val@@YAHH@Z"(i32 %t8)
  %t10 = load ptr, ptr %v144, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call i32 @"?val@@YAHP6AHXZ@Z"(ptr %t11)
  %t13 = add nsw i32 %t12, 0
  %t14 = add nsw i32 %t9, %t13
  %t15 = add nsw i32 %t6, %t14
  %t16 = add nsw i32 %t4, %t15
  %t17 = add nsw i32 %t2, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$by_name@$$BY02$$CBDUTold@@$$CBU1@H$$A6AHXZ@@YAHAEAY02$$CBDAEAUTold@@AEBU0@AEAHA6AHXZ@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3, ptr %a4) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %v144 = alloca ptr, align 8
  store ptr %a0, ptr %v140, align 8
  store ptr %a1, ptr %v141, align 8
  store ptr %a2, ptr %v142, align 8
  store ptr %a3, ptr %v143, align 8
  store ptr %a4, ptr %v144, align 8
  %t0 = load ptr, ptr %v140, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v141, align 8
  %t3 = call ptr @"??0Told@@QEAA@AEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 12
  %t5 = load ptr, ptr %v142, align 8
  %t6 = call ptr @"??0Told@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %m0, i64 16
  %t8 = load ptr, ptr %v143, align 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  %t10 = getelementptr inbounds i8, ptr %m0, i64 24
  %t11 = load ptr, ptr %v144, align 8
  store ptr %t11, ptr %t10, align 8
  %t12 = call i32 @"lambda.1"(ptr %m0)
  %t13 = getelementptr inbounds i8, ptr %m0, i64 12
  call void @"??1Told@@QEAA@XZ"(ptr %t13)
  %t14 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @"??1Told@@QEAA@XZ"(ptr %t14)
  ret i32 %t12
}

$"??$by_name@$$BY02$$CBDUTold@@$$CBU1@H$$A6AHXZ@@YAHAEAY02$$CBDAEAUTold@@AEBU0@AEAHA6AHXZ@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$by_call@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t0
}

$"??$by_call@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c2, ptr %v142, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"?val@@YAHPEBD@Z"(ptr %t1)
  %t3 = load ptr, ptr %v141, align 8
  %t4 = call i32 @"?val@@YAHAEBUTold@@@Z"(ptr %t3)
  %t5 = load ptr, ptr %v142, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 @"?val@@YAHH@Z"(i32 %t6)
  %t8 = add nsw i32 %t7, 0
  %t9 = add nsw i32 %t4, %t8
  %t10 = add nsw i32 %t2, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$by_call@AEAY02$$CBDUTold@@AEAH@@YAHAEAY02$$CBD$$QEAUTold@@AEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  store ptr %a0, ptr %v140, align 8
  store ptr %a1, ptr %v141, align 8
  store ptr %a2, ptr %v142, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = call ptr @"??$give@AEAY02$$CBD@@YAAEAY02$$CBDAEAY02$$CBD@Z"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load ptr, ptr %v141, align 8
  %t4 = call ptr @"??$give@UTold@@@@YA$$QEAUTold@@AEAU0@@Z"(ptr %t3)
  %t5 = call ptr @"??0Told@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %m0, i64 12
  %t7 = load ptr, ptr %v142, align 8
  %t8 = call ptr @"??$give@AEAH@@YAAEAHAEAH@Z"(ptr %t7)
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t6, align 4
  %t10 = call i32 @"lambda.3"(ptr %m0)
  %t11 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @"??1Told@@QEAA@XZ"(ptr %t11)
  ret i32 %t10
}

$"??$by_call@AEAY02$$CBDUTold@@AEAH@@YAHAEAY02$$CBD$$QEAUTold@@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??1Told@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.19, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Told@@QEAA@XZ" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$by_value@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t0
}

$"??$by_value@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v142, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = call i32 @"?val@@YAHN@Z"(double %t1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  %t5 = load ptr, ptr %v141, align 8
  %t6 = load double, ptr %t5, align 8
  %t7 = call i32 @"?val@@YAHN@Z"(double %t6)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t8, 2
  %t10 = load ptr, ptr %v142, align 8
  %t11 = load double, ptr %t10, align 8
  %t12 = call i32 @"?val@@YAHN@Z"(double %t11)
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t13, 2
  %t15 = add nsw i32 %t14, 0
  %t16 = add nsw i32 %t9, %t15
  %t17 = add nsw i32 %t4, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$by_value@$$BY02DHN@@YAHAEAY02$$CBDAEBHAEBN@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  store ptr %a0, ptr %v140, align 8
  store ptr %a1, ptr %v141, align 8
  store ptr %a2, ptr %v142, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = call i32 @"?val@@YAHPEBD@Z"(ptr %t0)
  %t2 = sitofp i32 %t1 to double
  %t3 = fmul double %t2, 0x3FF8000000000000
  store double %t3, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v141, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 @"?val@@YAHH@Z"(i32 %t6)
  %t8 = sitofp i32 %t7 to double
  %t9 = fmul double %t8, 0x3FF8000000000000
  store double %t9, ptr %t4, align 8
  %t10 = getelementptr inbounds i8, ptr %m0, i64 16
  %t11 = load ptr, ptr %v142, align 8
  %t12 = load double, ptr %t11, align 8
  %t13 = call i32 @"?val@@YAHN@Z"(double %t12)
  %t14 = sitofp i32 %t13 to double
  %t15 = fmul double %t14, 0x3FF8000000000000
  store double %t15, ptr %t10, align 8
  %t16 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t16
}

$"??$by_value@$$BY02DHN@@YAHAEAY02$$CBDAEBHAEBN@Z" = comdat any

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v74 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v74, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = load ptr, ptr %v74, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 0
  ret i32 %t4
}

define internal void @"lambda.6"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = load i32, ptr %v74, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define linkonce_odr dso_local i32 @"??$inside@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v72 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v72, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.6"(ptr %v72, ptr sret([4 x i8]) align 4 %m1, i32 5)
  %t0 = call i32 @"lambda.7"(ptr %m1, i32 1)
  ret i32 %t0
}

$"??$inside@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v143 = alloca ptr, align 8
  %v144 = alloca ptr, align 8
  %v145 = alloca ptr, align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v143, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v144, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v145, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 24
  store ptr %c3, ptr %v140, align 8
  %c4 = getelementptr inbounds i8, ptr %closure, i64 28
  store ptr %c4, ptr %v141, align 8
  %c5 = getelementptr inbounds i8, ptr %closure, i64 32
  store ptr %c5, ptr %v142, align 8
  %c6 = getelementptr inbounds i8, ptr %closure, i64 36
  store ptr %c6, ptr %v74, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %v143, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = call i32 @"?val@@YAHN@Z"(double %t1)
  %t3 = load ptr, ptr %v144, align 8
  %t4 = load double, ptr %t3, align 8
  %t5 = call i32 @"?val@@YAHN@Z"(double %t4)
  %t6 = load ptr, ptr %v145, align 8
  %t7 = load double, ptr %t6, align 8
  %t8 = call i32 @"?val@@YAHN@Z"(double %t7)
  %t9 = load i32, ptr %v77, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = add nsw i32 %t5, %t10
  %t12 = add nsw i32 %t2, %t11
  %t13 = load ptr, ptr %v74, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t12, %t14
  %t16 = load ptr, ptr %v140, align 8
  %t17 = load ptr, ptr %v141, align 8
  %t18 = load ptr, ptr %v142, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t19, 0
  %t21 = load i32, ptr %t17, align 4
  %t22 = add nsw i32 %t21, %t20
  %t23 = load i32, ptr %t16, align 4
  %t24 = add nsw i32 %t23, %t22
  %t25 = add nsw i32 %t15, %t24
  ret i32 %t25
}

define internal void @"lambda.8"(ptr %closure, ptr sret([40 x i8]) align 8 %ret, i32 %a0) {
L0:
  %m0 = alloca [40 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v74 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v142, align 8
  store i32 %a0, ptr %v74, align 4
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load double, ptr %t3, align 8
  store double %t4, ptr %t2, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 16
  %t6 = load ptr, ptr %v142, align 8
  %t7 = load double, ptr %t6, align 8
  store double %t7, ptr %t5, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 24
  %t9 = load ptr, ptr %v140, align 8
  %t10 = load double, ptr %t9, align 8
  %t11 = call i32 @"?val@@YAHN@Z"(double %t10)
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t8, align 4
  %t13 = getelementptr inbounds i8, ptr %m0, i64 28
  %t14 = load ptr, ptr %v141, align 8
  %t15 = load double, ptr %t14, align 8
  %t16 = call i32 @"?val@@YAHN@Z"(double %t15)
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %t13, align 4
  %t18 = getelementptr inbounds i8, ptr %m0, i64 32
  %t19 = load ptr, ptr %v142, align 8
  %t20 = load double, ptr %t19, align 8
  %t21 = call i32 @"?val@@YAHN@Z"(double %t20)
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %t18, align 4
  %t23 = getelementptr inbounds i8, ptr %m0, i64 36
  %t24 = load i32, ptr %v74, align 4
  store i32 %t24, ptr %t23, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 40, i1 false)
  ret void
}

define linkonce_odr dso_local i32 @"??$inside@H$$BY01DN@@YAHAEBHAEAY01$$CBDAEBN@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v72 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v140, align 8
  store ptr %a1, ptr %v141, align 8
  store ptr %a2, ptr %v142, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?val@@YAHH@Z"(i32 %t1)
  %t3 = sitofp i32 %t2 to double
  %t4 = fmul double %t3, 0x3FF8000000000000
  store double %t4, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load ptr, ptr %v141, align 8
  %t7 = call i32 @"?val@@YAHPEBD@Z"(ptr %t6)
  %t8 = sitofp i32 %t7 to double
  %t9 = fmul double %t8, 0x3FF8000000000000
  store double %t9, ptr %t5, align 8
  %t10 = getelementptr inbounds i8, ptr %m0, i64 16
  %t11 = load ptr, ptr %v142, align 8
  %t12 = load double, ptr %t11, align 8
  %t13 = call i32 @"?val@@YAHN@Z"(double %t12)
  %t14 = sitofp i32 %t13 to double
  %t15 = fmul double %t14, 0x3FF8000000000000
  store double %t15, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v72, ptr align 8 %m0, i64 24, i1 false)
  call void @"lambda.8"(ptr %v72, ptr sret([40 x i8]) align 8 %m1, i32 5)
  %t16 = call i32 @"lambda.9"(ptr %m1, i32 1)
  ret i32 %t16
}

$"??$inside@H$$BY01DN@@YAHAEBHAEAY01$$CBDAEBN@Z" = comdat any

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  %t0 = mul nsw i32 0, 10
  %t1 = load ptr, ptr %v140, align 8
  %t2 = load double, ptr %t1, align 8
  %t3 = call i32 @"?val@@YAHN@Z"(double %t2)
  %t4 = load ptr, ptr %v141, align 8
  %t5 = load double, ptr %t4, align 8
  %t6 = call i32 @"?val@@YAHN@Z"(double %t5)
  %t7 = add nsw i32 %t6, 0
  %t8 = add nsw i32 %t3, %t7
  %t9 = add nsw i32 %t0, %t8
  ret i32 %t9
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v140 = alloca i32, align 4
  %v141 = alloca i32, align 4
  store i32 %a0, ptr %v140, align 4
  store i32 %a1, ptr %v141, align 4
  %t0 = load i32, ptr %v140, align 4
  %t1 = sitofp i32 %t0 to double
  %t2 = fadd double %t1, 0x3FE0000000000000
  store double %t2, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v141, align 4
  %t5 = sitofp i32 %t4 to double
  %t6 = fadd double %t5, 0x3FE0000000000000
  store double %t6, ptr %t3, align 8
  %t7 = call i32 @"lambda.12"(ptr %m0)
  ret i32 %t7
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %t0 = mul nsw i32 0, 10
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.14"(ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$beside@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v82 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v82, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.11"(ptr %v82, i32 1, i32 2)
  %t1 = call i32 @"lambda.13"(ptr %v82)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$beside@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v142, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v143, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v140, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 24
  store ptr %c3, ptr %v141, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"?val@@YAHPEBD@Z"(ptr %t1)
  %t3 = load ptr, ptr %v143, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 @"?val@@YAHP6AHXZ@Z"(ptr %t4)
  %t6 = add nsw i32 %t5, 0
  %t7 = add nsw i32 %t2, %t6
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %v140, align 8
  %t10 = load double, ptr %t9, align 8
  %t11 = call i32 @"?val@@YAHN@Z"(double %t10)
  %t12 = load ptr, ptr %v141, align 8
  %t13 = load double, ptr %t12, align 8
  %t14 = call i32 @"?val@@YAHN@Z"(double %t13)
  %t15 = add nsw i32 %t14, 0
  %t16 = add nsw i32 %t11, %t15
  %t17 = add nsw i32 %t8, %t16
  ret i32 %t17
}

define internal i32 @"lambda.16"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [32 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v236 = alloca i32, align 4
  %v237 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  store i32 %a0, ptr %v236, align 4
  store i32 %a1, ptr %v237, align 4
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load ptr, ptr %t3, align 8
  store ptr %t4, ptr %t2, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 16
  %t6 = load i32, ptr %v236, align 4
  %t7 = sitofp i32 %t6 to double
  %t8 = fadd double %t7, 0x3FE0000000000000
  store double %t8, ptr %t5, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 24
  %t10 = load i32, ptr %v237, align 4
  %t11 = sitofp i32 %t10 to double
  %t12 = fadd double %t11, 0x3FE0000000000000
  store double %t12, ptr %t9, align 8
  %t13 = call i32 @"lambda.17"(ptr %m0)
  ret i32 %t13
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"?val@@YAHPEBD@Z"(ptr %t1)
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 @"?val@@YAHP6AHXZ@Z"(ptr %t4)
  %t6 = add nsw i32 %t5, 0
  %t7 = add nsw i32 %t2, %t6
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t8, 0
  ret i32 %t9
}

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load ptr, ptr %t3, align 8
  store ptr %t4, ptr %t2, align 8
  %t5 = call i32 @"lambda.19"(ptr %m0)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$beside@$$BY01$$CBD$$A6AHXZ@@YAHAEAY01$$CBDA6AHXZ@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v82 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v140, align 8
  store ptr %a1, ptr %v141, align 8
  %t0 = load ptr, ptr %v140, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v141, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v82, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call i32 @"lambda.16"(ptr %v82, i32 1, i32 2)
  %t4 = call i32 @"lambda.18"(ptr %v82)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$beside@$$BY01$$CBD$$A6AHXZ@@YAHAEAY01$$CBDA6AHXZ@Z" = comdat any

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v142, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v143, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v140, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c3, ptr %v141, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = call i32 @"?val@@YAHAEBUTold@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v143, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?val@@YAHH@Z"(i32 %t3)
  %t5 = add nsw i32 %t4, 0
  %t6 = add nsw i32 %t1, %t5
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v140, align 8
  %t9 = load double, ptr %t8, align 8
  %t10 = call i32 @"?val@@YAHN@Z"(double %t9)
  %t11 = load ptr, ptr %v141, align 8
  %t12 = load double, ptr %t11, align 8
  %t13 = call i32 @"?val@@YAHN@Z"(double %t12)
  %t14 = add nsw i32 %t13, 0
  %t15 = add nsw i32 %t10, %t14
  %t16 = add nsw i32 %t7, %t15
  ret i32 %t16
}

define internal i32 @"lambda.21"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v236 = alloca i32, align 4
  %v237 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v141, align 8
  store i32 %a0, ptr %v236, align 4
  store i32 %a1, ptr %v237, align 4
  %t0 = load ptr, ptr %v140, align 8
  %t1 = call ptr @"??0Told@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load i32, ptr %v236, align 4
  %t7 = sitofp i32 %t6 to double
  %t8 = fadd double %t7, 0x3FE0000000000000
  store double %t8, ptr %t5, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 16
  %t10 = load i32, ptr %v237, align 4
  %t11 = sitofp i32 %t10 to double
  %t12 = fadd double %t11, 0x3FE0000000000000
  store double %t12, ptr %t9, align 8
  %t13 = call i32 @"lambda.22"(ptr %m0)
  call void @"??1Told@@QEAA@XZ"(ptr %m0)
  ret i32 %t13
}

define internal i32 @"lambda.24"(ptr %closure) {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v141, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = call i32 @"?val@@YAHAEBUTold@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v141, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?val@@YAHH@Z"(i32 %t3)
  %t5 = add nsw i32 %t4, 0
  %t6 = add nsw i32 %t1, %t5
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 0
  ret i32 %t8
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v141, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = call ptr @"??0Told@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = call i32 @"lambda.24"(ptr %m0)
  call void @"??1Told@@QEAA@XZ"(ptr %m0)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$beside@UTold@@H@@YAHAEAUTold@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v82 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v140, align 8
  store ptr %a1, ptr %v141, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = call ptr @"??0Told@@QEAA@AEAU0@@Z"(ptr %v82, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v82, i64 4
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = call i32 @"lambda.21"(ptr %v82, i32 1, i32 2)
  %t6 = call i32 @"lambda.23"(ptr %v82)
  %t7 = add nsw i32 %t5, %t6
  call void @"??1Told@@QEAA@XZ"(ptr %v82)
  ret i32 %t7
}

$"??$beside@UTold@@H@@YAHAEAUTold@@AEAH@Z" = comdat any

define internal i32 @"lambda.26"(ptr %closure) {
L0:
  %t0 = mul nsw i32 7, 100
  %t1 = mul nsw i32 9, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define internal i32 @"lambda.25"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v98 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v98, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v99, align 8
  %t0 = call i32 @"lambda.26"(ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$copied@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v95 = alloca i32, align 4
  %v96 = alloca [16 x i8], align 8
  store i32 3, ptr %v95, align 4
  store ptr %v95, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %v95, align 4
  store i32 %t1, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v96, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call i32 @"lambda.25"(ptr %v96)
  ret i32 %t2
}

$"??$copied@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.28"(ptr %closure) {
L0:
  %t0 = add nsw i32 7, 7
  %t1 = add nsw i32 7, %t0
  %t2 = mul nsw i32 %t1, 100
  %t3 = mul nsw i32 9, 10
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

define internal i32 @"lambda.27"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v141, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v98, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 24
  store ptr %c3, ptr %v99, align 8
  %t0 = call i32 @"lambda.28"(ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$copied@HN@@YAHHN@Z"(i32 %a0, double %a1) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %v140 = alloca i32, align 4
  %v141 = alloca double, align 8
  %v95 = alloca i32, align 4
  %v96 = alloca [32 x i8], align 8
  store i32 %a0, ptr %v140, align 4
  store double %a1, ptr %v141, align 8
  store i32 3, ptr %v95, align 4
  store ptr %v140, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v141, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v95, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 24
  %t3 = load i32, ptr %v95, align 4
  store i32 %t3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v96, ptr align 8 %m0, i64 32, i1 false)
  %t4 = call i32 @"lambda.27"(ptr %v96)
  ret i32 %t4
}

$"??$copied@HN@@YAHHN@Z" = comdat any

define internal i32 @"lambda.31"(ptr %closure, i32 %a0) {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v107 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v141, align 8
  store i32 %a0, ptr %v107, align 4
  %t0 = load i32, ptr %v107, align 4
  %t1 = load ptr, ptr %v140, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = load ptr, ptr %v141, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t6, 0
  %t8 = add nsw i32 %t3, %t7
  %t9 = add nsw i32 %t0, %t8
  ret i32 %t9
}

define internal void @"lambda.30"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v140 = alloca i32, align 4
  %v141 = alloca i32, align 4
  store i32 %a0, ptr %v140, align 4
  store i32 %a1, ptr %v141, align 4
  %t0 = load i32, ptr %v140, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v141, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

define internal i32 @"lambda.33"(ptr %closure, i32 %a0) {
L0:
  %v107 = alloca i32, align 4
  store i32 %a0, ptr %v107, align 4
  %t0 = load i32, ptr %v107, align 4
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

define internal i8 @"lambda.32"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define linkonce_odr dso_local i32 @"??$away@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v104, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.30"(ptr %v104, ptr sret([8 x i8]) align 4 %m1, i32 5, i32 6)
  %t0 = call i32 @"lambda.31"(ptr %m1, i32 1)
  %t1 = call i8 @"lambda.32"(ptr %v104)
  store i8 %t1, ptr %m2, align 1
  %t2 = call i32 @"lambda.33"(ptr %m2, i32 2)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$away@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.36"(ptr %closure, i32 %a0) {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %v144 = alloca ptr, align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v107 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v142, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v143, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v144, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 24
  store ptr %c3, ptr %v140, align 8
  %c4 = getelementptr inbounds i8, ptr %closure, i64 28
  store ptr %c4, ptr %v141, align 8
  store i32 %a0, ptr %v107, align 4
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = call i32 @"?val@@YAHN@Z"(double %t1)
  %t3 = load ptr, ptr %v143, align 8
  %t4 = load double, ptr %t3, align 8
  %t5 = call i32 @"?val@@YAHN@Z"(double %t4)
  %t6 = load ptr, ptr %v144, align 8
  %t7 = load double, ptr %t6, align 8
  %t8 = call i32 @"?val@@YAHN@Z"(double %t7)
  %t9 = load i32, ptr %v107, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = add nsw i32 %t5, %t10
  %t12 = add nsw i32 %t2, %t11
  %t13 = load ptr, ptr %v140, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 2
  %t16 = load ptr, ptr %v141, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = add nsw i32 %t18, 0
  %t20 = add nsw i32 %t15, %t19
  %t21 = add nsw i32 %t12, %t20
  ret i32 %t21
}

define internal void @"lambda.35"(ptr %closure, ptr sret([32 x i8]) align 8 %ret, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [32 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v236 = alloca i32, align 4
  %v237 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v142, align 8
  store i32 %a0, ptr %v236, align 4
  store i32 %a1, ptr %v237, align 4
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load double, ptr %t3, align 8
  store double %t4, ptr %t2, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 16
  %t6 = load ptr, ptr %v142, align 8
  %t7 = load double, ptr %t6, align 8
  store double %t7, ptr %t5, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 24
  %t9 = load i32, ptr %v236, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %m0, i64 28
  %t11 = load i32, ptr %v237, align 4
  store i32 %t11, ptr %t10, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 32, i1 false)
  ret void
}

define internal i32 @"lambda.38"(ptr %closure, i32 %a0) {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v107 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v142, align 8
  store i32 %a0, ptr %v107, align 4
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = call i32 @"?val@@YAHN@Z"(double %t1)
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load double, ptr %t3, align 8
  %t5 = call i32 @"?val@@YAHN@Z"(double %t4)
  %t6 = load ptr, ptr %v142, align 8
  %t7 = load double, ptr %t6, align 8
  %t8 = call i32 @"?val@@YAHN@Z"(double %t7)
  %t9 = load i32, ptr %v107, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = add nsw i32 %t5, %t10
  %t12 = add nsw i32 %t2, %t11
  %t13 = add nsw i32 %t12, 0
  ret i32 %t13
}

define internal void @"lambda.37"(ptr %closure, ptr sret([24 x i8]) align 8 %ret) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v140, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v141, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v142, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load double, ptr %t3, align 8
  store double %t4, ptr %t2, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 16
  %t6 = load ptr, ptr %v142, align 8
  %t7 = load double, ptr %t6, align 8
  store double %t7, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 24, i1 false)
  ret void
}

define linkonce_odr dso_local i32 @"??$away@H$$BY01DN@@YAHAEBHAEAY01$$CBDAEBN@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v104 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v140, align 8
  store ptr %a1, ptr %v141, align 8
  store ptr %a2, ptr %v142, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?val@@YAHH@Z"(i32 %t1)
  %t3 = sitofp i32 %t2 to double
  %t4 = fmul double %t3, 0x3FF8000000000000
  store double %t4, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load ptr, ptr %v141, align 8
  %t7 = call i32 @"?val@@YAHPEBD@Z"(ptr %t6)
  %t8 = sitofp i32 %t7 to double
  %t9 = fmul double %t8, 0x3FF8000000000000
  store double %t9, ptr %t5, align 8
  %t10 = getelementptr inbounds i8, ptr %m0, i64 16
  %t11 = load ptr, ptr %v142, align 8
  %t12 = load double, ptr %t11, align 8
  %t13 = call i32 @"?val@@YAHN@Z"(double %t12)
  %t14 = sitofp i32 %t13 to double
  %t15 = fmul double %t14, 0x3FF8000000000000
  store double %t15, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v104, ptr align 8 %m0, i64 24, i1 false)
  call void @"lambda.35"(ptr %v104, ptr sret([32 x i8]) align 8 %m1, i32 5, i32 6)
  %t16 = call i32 @"lambda.36"(ptr %m1, i32 1)
  call void @"lambda.37"(ptr %v104, ptr sret([24 x i8]) align 8 %m2)
  %t17 = call i32 @"lambda.38"(ptr %m2, i32 2)
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

$"??$away@H$$BY01DN@@YAHAEBHAEAY01$$CBDAEBN@Z" = comdat any

define internal i32 @"lambda.40"(ptr %closure, ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca i32, align 4
  %v142 = alloca i32, align 4
  store ptr %a0, ptr %v140, align 8
  store i32 %a1, ptr %v141, align 4
  store i32 %a2, ptr %v142, align 4
  %t0 = trunc i64 8 to i32
  %t1 = load ptr, ptr %v140, align 8
  %t2 = call i32 @"?val@@YAHPEBD@Z"(ptr %t1)
  %t3 = mul nsw i32 %t0, %t2
  %t4 = trunc i64 4 to i32
  %t5 = load i32, ptr %v141, align 4
  %t6 = call i32 @"?val@@YAHH@Z"(i32 %t5)
  %t7 = mul nsw i32 %t4, %t6
  %t8 = trunc i64 4 to i32
  %t9 = load i32, ptr %v142, align 4
  %t10 = call i32 @"?val@@YAHH@Z"(i32 %t9)
  %t11 = mul nsw i32 %t8, %t10
  %t12 = add nsw i32 %t11, 0
  %t13 = add nsw i32 %t7, %t12
  %t14 = add nsw i32 %t3, %t13
  ret i32 %t14
}

define internal i32 @"lambda.42"(ptr %closure, ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca i32, align 4
  %v142 = alloca i32, align 4
  store ptr %a0, ptr %v140, align 8
  store i32 %a1, ptr %v141, align 4
  store i32 %a2, ptr %v142, align 4
  %t0 = load ptr, ptr %v140, align 8
  %t1 = call i32 @"?val@@YAHPEBD@Z"(ptr %t0)
  %t2 = load i32, ptr %v141, align 4
  %t3 = call i32 @"?val@@YAHH@Z"(i32 %t2)
  %t4 = load i32, ptr %v142, align 4
  %t5 = call i32 @"?val@@YAHH@Z"(i32 %t4)
  %t6 = add nsw i32 %t5, 0
  %t7 = add nsw i32 %t3, %t6
  %t8 = add nsw i32 %t1, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$adjusted@$$BY03DHH@@YAHAEAY03DAEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v118 = alloca ptr, align 8
  store ptr %a0, ptr %v140, align 8
  store ptr %a1, ptr %v141, align 8
  store ptr %a2, ptr %v142, align 8
  store ptr @"lambda.40.invoke", ptr %v118, align 8
  %t0 = load ptr, ptr %v118, align 8
  %t1 = load ptr, ptr %v142, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v141, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v140, align 8
  %t6 = call i32 %t0(ptr %t5, i32 %t4, i32 %t2)
  %t7 = load ptr, ptr %v142, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %v141, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr %v140, align 8
  %t12 = call i32 @"lambda.42"(ptr %m1, ptr %t11, i32 %t10, i32 %t8)
  %t13 = add nsw i32 %t6, %t12
  ret i32 %t13
}

$"??$adjusted@$$BY03DHH@@YAHAEAY03DAEAH1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$arrays@NH$01$02@@YAHAEAY01$$CBNAEAY02$$CBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  store ptr %a0, ptr %v140, align 8
  store ptr %a1, ptr %v141, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = sub nsw i32 2, 1
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load double, ptr %t4, align 8
  %t6 = call i32 @"?val@@YAHN@Z"(double %t5)
  %t7 = mul nsw i32 %t6, 2
  %t8 = load ptr, ptr %v141, align 8
  %t9 = sub nsw i32 3, 1
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = call i32 @"?val@@YAHH@Z"(i32 %t13)
  %t15 = mul nsw i32 %t14, 3
  %t16 = add nsw i32 %t15, 0
  %t17 = add nsw i32 %t7, %t16
  ret i32 %t17
}

$"??$arrays@NH$01$02@@YAHAEAY01$$CBNAEAY02$$CBH@Z" = comdat any

define internal i32 @"lambda.44"(ptr %closure, i8 %a0) {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [1 x i32], align 4
  store i8 %a0, ptr %v125, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v126, i8 0, i64 4, i1 false)
  store i32 7, ptr %v126, align 4
  %t0 = mul i64 0, 4
  %t1 = getelementptr inbounds i8, ptr %v126, i64 %t0
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$counted@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.44"(ptr %m0, i8 %t0)
  ret i32 %t1
}

$"??$counted@$0A@@@YAHXZ" = comdat any

define internal i32 @"lambda.46"(ptr %closure, i8 %a0) {
L0:
  %v125 = alloca [1 x i8], align 1
  %v126 = alloca [5 x i32], align 4
  store i8 %a0, ptr %v125, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v126, i8 0, i64 20, i1 false)
  store i32 0, ptr %v126, align 4
  %t0 = getelementptr inbounds i8, ptr %v126, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v126, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v126, i64 12
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v126, i64 16
  store i32 7, ptr %t3, align 4
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v126, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = trunc i64 4 to i32
  %t9 = mul nsw i32 %t7, %t8
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v126, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = trunc i64 4 to i32
  %t15 = mul nsw i32 %t13, %t14
  %t16 = sext i32 2 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v126, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = trunc i64 4 to i32
  %t21 = mul nsw i32 %t19, %t20
  %t22 = sext i32 3 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %v126, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = trunc i64 4 to i32
  %t27 = mul nsw i32 %t25, %t26
  %t28 = mul i64 4, 4
  %t29 = getelementptr inbounds i8, ptr %v126, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t27, %t30
  %t32 = add nsw i32 %t21, %t31
  %t33 = add nsw i32 %t15, %t32
  %t34 = add nsw i32 %t9, %t33
  ret i32 %t34
}

define linkonce_odr dso_local i32 @"??$counted@$03@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.46"(ptr %m0, i8 %t0)
  ret i32 %t1
}

$"??$counted@$03@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$listed@HN$$BY01D@@YAHAEBHAEBNAEAY01$$CBD@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v140 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v131 = alloca [4 x i32], align 4
  store ptr %a0, ptr %v140, align 8
  store ptr %a1, ptr %v141, align 8
  store ptr %a2, ptr %v142, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v131, i8 0, i64 16, i1 false)
  store i32 0, ptr %v131, align 4
  %t0 = getelementptr inbounds i8, ptr %v131, i64 4
  %t1 = load ptr, ptr %v140, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?val@@YAHH@Z"(i32 %t2)
  %t4 = call ptr @"??0Told@@QEAA@H@Z"(ptr %m0, i32 %t3)
  %t5 = call i32 @"?val@@YAHAEBUTold@@@Z"(ptr %m0)
  store i32 %t5, ptr %t0, align 4
  %t6 = getelementptr inbounds i8, ptr %v131, i64 8
  %t7 = load ptr, ptr %v141, align 8
  %t8 = load double, ptr %t7, align 8
  %t9 = call i32 @"?val@@YAHN@Z"(double %t8)
  %t10 = call ptr @"??0Told@@QEAA@H@Z"(ptr %m1, i32 %t9)
  %t11 = call i32 @"?val@@YAHAEBUTold@@@Z"(ptr %m1)
  store i32 %t11, ptr %t6, align 4
  %t12 = getelementptr inbounds i8, ptr %v131, i64 12
  %t13 = load ptr, ptr %v142, align 8
  %t14 = call i32 @"?val@@YAHPEBD@Z"(ptr %t13)
  %t15 = call ptr @"??0Told@@QEAA@H@Z"(ptr %m2, i32 %t14)
  %t16 = call i32 @"?val@@YAHAEBUTold@@@Z"(ptr %m2)
  store i32 %t16, ptr %t12, align 4
  call void @"??1Told@@QEAA@XZ"(ptr %m2)
  call void @"??1Told@@QEAA@XZ"(ptr %m1)
  call void @"??1Told@@QEAA@XZ"(ptr %m0)
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.20)
  %t18 = mul i64 3, 4
  %t19 = getelementptr inbounds i8, ptr %v131, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  ret i32 %t20
}

$"??$listed@HN$$BY01D@@YAHAEBHAEBNAEAY01$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Told@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 200
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.21, i32 %t6)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Told@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Told@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.22, i32 %t6)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Told@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$give@AEAY02$$CBD@@YAAEAY02$$CBDAEAY02$$CBD@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  ret ptr %t0
}

$"??$give@AEAY02$$CBD@@YAAEAY02$$CBDAEAY02$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$give@UTold@@@@YA$$QEAUTold@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  ret ptr %t0
}

$"??$give@UTold@@@@YA$$QEAUTold@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$give@AEAH@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  ret ptr %t0
}

$"??$give@AEAH@@YAAEAHAEAH@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"yq\00", align 1

@.str.2 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"yq\00", align 1

@.str.4 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.5 = private unnamed_addr constant [3 x i8] c"yq\00", align 1

@.str.6 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.8 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.9 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.10 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.11 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.12 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.13 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.14 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.15 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.16 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.17 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.18 = private unnamed_addr constant [5 x i8] c"m%d \00", align 1

@.str.19 = private unnamed_addr constant [5 x i8] c"e%d \00", align 1

@.str.20 = private unnamed_addr constant [3 x i8] c"| \00", align 1

@.str.21 = private unnamed_addr constant [5 x i8] c"n%d \00", align 1

@.str.22 = private unnamed_addr constant [5 x i8] c"c%d \00", align 1

define internal i32 @"lambda.40.invoke"(ptr %a0, i32 %a1, i32 %a2) {
L0:
  %r = call i32 @"lambda.40"(ptr null, ptr %a0, i32 %a1, i32 %a2)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

