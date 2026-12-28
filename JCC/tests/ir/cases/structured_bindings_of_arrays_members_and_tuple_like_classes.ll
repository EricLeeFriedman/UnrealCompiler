target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?arr@@YAHAEAY02H@Z"(ptr %a0) {
L0:
  %v78 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %v84 = alloca [3 x i32], align 4
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  store ptr %t0, ptr %v80, align 8
  %t1 = load ptr, ptr %v80, align 8
  store ptr %t1, ptr %v81, align 8
  %t2 = load ptr, ptr %v80, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store ptr %t3, ptr %v82, align 8
  %t4 = load ptr, ptr %v80, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store ptr %t5, ptr %v83, align 8
  %t6 = load ptr, ptr %v81, align 8
  store i32 5, ptr %t6, align 4
  %t7 = load ptr, ptr %v78, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v84, ptr align 4 %t7, i64 12, i1 false)
  store ptr %v84, ptr %v85, align 8
  %t8 = getelementptr inbounds i8, ptr %v84, i64 4
  store ptr %t8, ptr %v86, align 8
  %t9 = getelementptr inbounds i8, ptr %v84, i64 8
  store ptr %t9, ptr %v87, align 8
  %t10 = load ptr, ptr %v85, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load ptr, ptr %v86, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v87, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  %t18 = load ptr, ptr %v82, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  %t21 = load ptr, ptr %v83, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  ret i32 %t23
}

define dso_local i32 @"?mem@@YAHUP@@@Z"(ptr %a0) {
L0:
  %v88 = alloca ptr, align 8
  %v90 = alloca [16 x i8], align 8
  %v91 = alloca ptr, align 8
  %v92 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v90, ptr align 8 %t0, i64 16, i1 false)
  store ptr %v90, ptr %v91, align 8
  %t1 = getelementptr inbounds i8, ptr %v90, i64 8
  store ptr %t1, ptr %v92, align 8
  %t2 = load ptr, ptr %v88, align 8
  store ptr %t2, ptr %v93, align 8
  %t3 = load ptr, ptr %v93, align 8
  store ptr %t3, ptr %v94, align 8
  %t4 = load ptr, ptr %v93, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store ptr %t5, ptr %v95, align 8
  %t6 = load ptr, ptr %v91, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v92, align 8
  %t9 = load double, ptr %t8, align 8
  %t10 = fptosi double %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr %v94, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v95, align 8
  %t16 = load double, ptr %t15, align 8
  %t17 = fptosi double %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define dso_local i32 @"?tup@@YAHAEAUT2@@@Z"(ptr %a0) {
L0:
  %v96 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  store ptr %t0, ptr %v98, align 8
  %t1 = load ptr, ptr %v98, align 8
  %t2 = call ptr @"??$get@$0A@@@YAAEA_PAEAUT2@@@Z"(ptr %t1)
  store ptr %t2, ptr %v99, align 8
  %t3 = load ptr, ptr %v98, align 8
  %t4 = call ptr @"??$get@$00@@YAAEA_PAEAUT2@@@Z"(ptr %t3)
  store ptr %t4, ptr %v100, align 8
  %t5 = load ptr, ptr %v99, align 8
  store i32 3, ptr %t5, align 4
  %t6 = load ptr, ptr %v96, align 8
  store ptr %t6, ptr %v101, align 8
  %t7 = load ptr, ptr %v101, align 8
  %t8 = call ptr @"??$get@$0A@@@YAAEB_PAEBUT2@@@Z"(ptr %t7)
  store ptr %t8, ptr %v102, align 8
  %t9 = load ptr, ptr %v101, align 8
  %t10 = call ptr @"??$get@$00@@YAAEB_PAEBUT2@@@Z"(ptr %t9)
  store ptr %t10, ptr %v103, align 8
  %t11 = load ptr, ptr %v99, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr %v100, align 8
  %t14 = load double, ptr %t13, align 8
  %t15 = fptosi double %t14 to i32
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr %v102, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  %t20 = load ptr, ptr %v103, align 8
  %t21 = load double, ptr %t20, align 8
  %t22 = fptosi double %t21 to i32
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

define dso_local i32 @"?loop@@YAHPEAUP@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v104 = alloca ptr, align 8
  %v105 = alloca i32, align 4
  %v107 = alloca i32, align 4
  %v108 = alloca [2 x [16 x i8]], align 8
  %v109 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  %v111 = alloca ptr, align 8
  %v112 = alloca [16 x i8], align 8
  %v113 = alloca ptr, align 8
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v104, align 8
  store i32 %a1, ptr %v105, align 4
  store i32 0, ptr %v107, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v108, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v108, i8 0, i64 16, i1 false)
  store i32 1, ptr %v108, align 4
  %t0 = getelementptr inbounds i8, ptr %v108, i64 8
  store double 0x4000000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v108, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store double 0x4010000000000000, ptr %t2, align 8
  store ptr %v108, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %v108, i64 32
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr %v109, align 8
  %t8 = load ptr, ptr %v109, align 8
  store ptr %t8, ptr %v110, align 8
  %t9 = load ptr, ptr %v109, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store ptr %t10, ptr %v111, align 8
  %t11 = load ptr, ptr %v110, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %t11, align 4
  %t14 = load ptr, ptr %v110, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = load i32, ptr %v107, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v107, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 16
  store ptr %t19, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v108, ptr %m2, align 8
  %t20 = getelementptr inbounds i8, ptr %v108, i64 32
  store ptr %t20, ptr %m3, align 8
  br label %L5
L5:
  %t21 = load ptr, ptr %m2, align 8
  %t22 = load ptr, ptr %m3, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L6, label %L8
L6:
  %t24 = load ptr, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v112, ptr align 8 %t24, i64 16, i1 false)
  store ptr %v112, ptr %v113, align 8
  %t25 = getelementptr inbounds i8, ptr %v112, i64 8
  store ptr %t25, ptr %v114, align 8
  %t26 = load ptr, ptr %v114, align 8
  %t27 = load double, ptr %t26, align 8
  %t28 = fptosi double %t27 to i32
  %t29 = load i32, ptr %v107, align 4
  %t30 = add nsw i32 %t29, %t28
  store i32 %t30, ptr %v107, align 4
  br label %L7
L7:
  %t31 = load ptr, ptr %m2, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 16
  store ptr %t32, ptr %m2, align 8
  br label %L5
L8:
  %t33 = load i32, ptr %v107, align 4
  ret i32 %t33
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v116 = alloca [3 x i32], align 4
  %v117 = alloca [16 x i8], align 8
  %v118 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v116, i8 0, i64 12, i1 false)
  store i32 1, ptr %v116, align 4
  %t0 = getelementptr inbounds i8, ptr %v116, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v116, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v117, i8 0, i64 16, i1 false)
  store i32 2, ptr %v117, align 4
  %t2 = getelementptr inbounds i8, ptr %v117, i64 8
  store double 0x400C000000000000, ptr %t2, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v118, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v118, i8 0, i64 16, i1 false)
  store i32 4, ptr %v118, align 4
  %t3 = getelementptr inbounds i8, ptr %v118, i64 8
  store double 0x4016000000000000, ptr %t3, align 8
  %t4 = call i32 @"?arr@@YAHAEAY02H@Z"(ptr %v116)
  %t5 = mul nsw i32 %t4, 1000000
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v117, i64 16, i1 false)
  %t6 = call i32 @"?mem@@YAHUP@@@Z"(ptr %m0)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?tup@@YAHAEAUT2@@@Z"(ptr %v118)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?loop@@YAHPEAUP@@H@Z"(ptr null, i32 0)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??$get@$0A@@@YAAEA_PAEAUT2@@@Z"(ptr %a0) comdat {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  %t1 = call ptr @"?of@?$Pick@$0A@@@SAAEAHAEAUP@@@Z"(ptr %t0)
  ret ptr %t1
}

$"??$get@$0A@@@YAAEA_PAEAUT2@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00@@YAAEA_PAEAUT2@@@Z"(ptr %a0) comdat {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  %t1 = call ptr @"?of@?$Pick@$00@@SAAEANAEAUP@@@Z"(ptr %t0)
  ret ptr %t1
}

$"??$get@$00@@YAAEA_PAEAUT2@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@@@YAAEB_PAEBUT2@@@Z"(ptr %a0) comdat {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = call ptr @"?of@?$Pick@$0A@@@SAAEBHAEBUP@@@Z"(ptr %t0)
  ret ptr %t1
}

$"??$get@$0A@@@YAAEB_PAEBUT2@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00@@YAAEB_PAEBUT2@@@Z"(ptr %a0) comdat {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = call ptr @"?of@?$Pick@$00@@SAAEBNAEBUP@@@Z"(ptr %t0)
  ret ptr %t1
}

$"??$get@$00@@YAAEB_PAEBUT2@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?of@?$Pick@$0A@@@SAAEAHAEAUP@@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  ret ptr %t0
}

$"?of@?$Pick@$0A@@@SAAEAHAEAUP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?of@?$Pick@$00@@SAAEANAEAUP@@@Z"(ptr %a0) comdat {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"?of@?$Pick@$00@@SAAEANAEAUP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?of@?$Pick@$0A@@@SAAEBHAEBUP@@@Z"(ptr %a0) comdat {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  ret ptr %t0
}

$"?of@?$Pick@$0A@@@SAAEBHAEBUP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?of@?$Pick@$00@@SAAEBNAEBUP@@@Z"(ptr %a0) comdat {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"?of@?$Pick@$00@@SAAEBNAEBUP@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

