target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  ret i32 1
}

define dso_local i32 @"?f1@@YAHN@Z"(double %a0) {
L0:
  %v20 = alloca double, align 8
  store double %a0, ptr %v20, align 8
  ret i32 2
}

define dso_local i32 @"?f1@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i32 3
}

define dso_local i32 @"?f2@@YAHH@Z"(i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 20
  ret i32 %t1
}

define dso_local i32 @"?use@@YAHUP@@@Z"(i32 %a0) {
L0:
  %v83 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v83, align 4
  %t0 = load i32, ptr %v83, align 4
  ret i32 %t0
}

define dso_local i32 @"?use2@@YAHAEBUR@@@Z"(ptr %a0) {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?over@@YAHUP@@@Z"(i32 %a0) {
L0:
  %v87 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v87, align 4
  %t0 = load i32, ptr %v87, align 4
  ret i32 %t0
}

define dso_local i32 @"?over@@YAHH@Z"(i32 %a0) {
L0:
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  ret i32 100
}

define dso_local i32 @"?over@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  ret i32 101
}

define dso_local i32 @"?over2@@YAHUE@@@Z"(i32 %a0) {
L0:
  %v93 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v93, align 4
  ret i32 5
}

define dso_local i32 @"?over2@@YAHUP@@@Z"(i32 %a0) {
L0:
  %v95 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v95, align 4
  ret i32 6
}

define dso_local i32 @"?over3@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v98 = alloca ptr, align 8
  store ptr %a0, ptr %v98, align 8
  %t0 = load ptr, ptr %v98, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?over3@@YAHUP@@@Z"(i32 %a0) {
L0:
  %v100 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v100, align 4
  ret i32 7
}

define dso_local void @"?ret@@YA?AUP@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %ret, ptr @"?f1@@YAHN@Z")
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [4 x i8], align 4
  %v113 = alloca [4 x i8], align 4
  %v114 = alloca [4 x i8], align 4
  %v115 = alloca [4 x i8], align 4
  %v116 = alloca ptr, align 8
  %v117 = alloca [4 x i8], align 4
  %v118 = alloca [4 x i8], align 4
  %v119 = alloca [8 x i8], align 4
  %v121 = alloca [8 x i8], align 8
  %v122 = alloca [4 x i8], align 4
  %v123 = alloca [4 x i8], align 4
  %v124 = alloca [4 x i8], align 4
  %v125 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v113, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %m0, ptr @"?f1@@YAHN@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?use@@YAHUP@@@Z"(i32 %t1)
  %t3 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %m1, ptr @"?f1@@YAHN@Z")
  %t4 = load i32, ptr %m1, align 4
  %t5 = call i32 @"?use@@YAHUP@@@Z"(i32 %t4)
  %t6 = call ptr @"??0R@@QEAA@A6AHPEBD@Z@Z"(ptr %m2, ptr @"?f1@@YAHPEBD@Z")
  %t7 = call i32 @"?use2@@YAHAEBUR@@@Z"(ptr %m2)
  %t8 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %m3, ptr @"?f1@@YAHN@Z")
  %t9 = load i32, ptr %m3, align 4
  %t10 = call i32 @"?use@@YAHUP@@@Z"(i32 %t9)
  call void @"??$?RHHHH@Sum@@QEAAXHHHH@Z"(ptr %v113, i32 %t10, i32 %t7, i32 %t5, i32 %t2)
  %t11 = call i32 @"?over3@@YAHP6AHH@Z@Z"(ptr @"?f1@@YAHH@Z")
  %t12 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %m4, ptr @"?f1@@YAHN@Z")
  %t13 = load i32, ptr %m4, align 4
  %t14 = call i32 @"?over2@@YAHUP@@@Z"(i32 %t13)
  %t15 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %m5, ptr @"?f1@@YAHN@Z")
  %t16 = load i32, ptr %m5, align 4
  %t17 = call i32 @"?over@@YAHUP@@@Z"(i32 %t16)
  call void @"??$?RHHH@Sum@@QEAAXHHH@Z"(ptr %v113, i32 %t17, i32 %t14, i32 %t11)
  %t18 = call ptr @"??0Two@@QEAA@P6AHN@ZA6AHH@Z@Z"(ptr %v114, ptr @"?f1@@YAHN@Z", ptr @"?f1@@YAHH@Z")
  %t19 = call ptr @"??0Two@@QEAA@P6AHN@ZA6AHH@Z@Z"(ptr %v115, ptr @"?f1@@YAHN@Z", ptr @"?f1@@YAHH@Z")
  %t20 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t21 = call ptr @"??0Two@@QEAA@P6AHN@ZA6AHH@Z@Z"(ptr %t20, ptr @"?f1@@YAHN@Z", ptr @"?f1@@YAHH@Z")
  store ptr %t20, ptr %v116, align 8
  %t22 = call ptr @"??0Two@@QEAA@P6AHN@ZA6AHH@Z@Z"(ptr %m6, ptr @"?f1@@YAHN@Z", ptr @"?f1@@YAHH@Z")
  %t23 = load i32, ptr %m6, align 4
  %t24 = load ptr, ptr %v116, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = load i32, ptr %v115, align 4
  %t27 = load i32, ptr %v114, align 4
  call void @"??$?RHHHH@Sum@@QEAAXHHHH@Z"(ptr %v113, i32 %t27, i32 %t26, i32 %t25, i32 %t23)
  %t28 = call ptr @"??0D@@QEAA@XZ"(ptr %v117)
  %t29 = call ptr @"??0D@@QEAA@H@Z"(ptr %v118, i32 1)
  %t30 = call ptr @"??0M@@QEAA@XZ"(ptr %v119)
  %t31 = getelementptr inbounds i8, ptr %v119, i64 4
  %t32 = load i32, ptr %t31, align 4
  %t33 = load i32, ptr %v119, align 4
  %t34 = load i32, ptr %v118, align 4
  %t35 = load i32, ptr %v117, align 4
  call void @"??$?RHHHH@Sum@@QEAAXHHHH@Z"(ptr %v113, i32 %t35, i32 %t34, i32 %t33, i32 %t32)
  %t36 = call ptr @"??0?$Fn@$$A6AHN@Z@@QEAA@A6AHN@Z@Z"(ptr %v121, ptr @"?f1@@YAHN@Z")
  %t37 = load ptr, ptr %v121, align 8
  %t38 = sitofp i32 1 to double
  %t39 = call i32 %t37(double %t38)
  call void @"??$?RH@Sum@@QEAAXH@Z"(ptr %v113, i32 %t39)
  %t40 = call ptr @"??0E@@QEAA@P6AHN@Z@Z"(ptr %v122, ptr @"?f1@@YAHN@Z")
  call void @"?ret@@YA?AUP@@XZ"(ptr sret([4 x i8]) align 4 %m7)
  %t41 = load i32, ptr %m7, align 4
  %t42 = load i32, ptr %v122, align 4
  call void @"??$?RHH@Sum@@QEAAXHH@Z"(ptr %v113, i32 %t42, i32 %t41)
  %t43 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %v123, ptr @"?s@C@@SAHN@Z")
  %t44 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %v124, ptr @"?s@C@@SAHN@Z")
  %t45 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %m9, ptr @"?f1@@YAHN@Z")
  %t46 = load i32, ptr %m9, align 4
  %t47 = call i32 @"?m@C@@QEAAHUP@@H@Z"(ptr %m8, i32 %t46, i32 3)
  %t48 = load i32, ptr %v124, align 4
  %t49 = load i32, ptr %v123, align 4
  call void @"??$?RHHH@Sum@@QEAAXHHH@Z"(ptr %v113, i32 %t49, i32 %t48, i32 %t47)
  call void @llvm.memset.p0.i64(ptr align 4 %v125, i8 0, i64 8, i1 false)
  %t50 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %v125, ptr @"?f1@@YAHN@Z")
  %t51 = getelementptr inbounds i8, ptr %v125, i64 4
  %t52 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %t51, ptr @"?f1@@YAHN@Z")
  %t53 = sext i32 1 to i64
  %t54 = mul i64 %t53, 4
  %t55 = getelementptr inbounds i8, ptr %v125, i64 %t54
  %t56 = load i32, ptr %t55, align 4
  call void @"??$?RH@Sum@@QEAAXH@Z"(ptr %v113, i32 %t56)
  %t57 = load i32, ptr %v113, align 4
  ret i32 %t57
}

define linkonce_odr dso_local ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = sitofp i32 1 to double
  %t4 = call i32 %t2(double %t3)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@@QEAA@P6AHN@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@A6AHPEBD@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = call i32 %t2(ptr @.str.0)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0R@@QEAA@A6AHPEBD@Z@Z" = comdat any

define linkonce_odr dso_local void @"??$?RHHHH@Sum@@QEAAXHHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v127 = alloca i32, align 4
  %v128 = alloca i32, align 4
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v127, align 4
  store i32 %a1, ptr %v128, align 4
  store i32 %a2, ptr %v129, align 4
  store i32 %a3, ptr %v130, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 7
  %t3 = srem i32 %t2, 100003
  %t4 = load i32, ptr %v127, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 %t5, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = srem i32 %t9, 100003
  %t11 = load i32, ptr %v128, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load ptr, ptr %this.addr, align 8
  store i32 %t12, ptr %t13, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 7
  %t17 = srem i32 %t16, 100003
  %t18 = load i32, ptr %v129, align 4
  %t19 = add nsw i32 %t17, %t18
  %t20 = load ptr, ptr %this.addr, align 8
  store i32 %t19, ptr %t20, align 4
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 7
  %t24 = srem i32 %t23, 100003
  %t25 = load i32, ptr %v130, align 4
  %t26 = add nsw i32 %t24, %t25
  %t27 = load ptr, ptr %this.addr, align 8
  store i32 %t26, ptr %t27, align 4
  ret void
}

$"??$?RHHHH@Sum@@QEAAXHHHH@Z" = comdat any

define linkonce_odr dso_local void @"??$?RHHH@Sum@@QEAAXHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v127 = alloca i32, align 4
  %v128 = alloca i32, align 4
  %v129 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v127, align 4
  store i32 %a1, ptr %v128, align 4
  store i32 %a2, ptr %v129, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 7
  %t3 = srem i32 %t2, 100003
  %t4 = load i32, ptr %v127, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 %t5, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = srem i32 %t9, 100003
  %t11 = load i32, ptr %v128, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load ptr, ptr %this.addr, align 8
  store i32 %t12, ptr %t13, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 7
  %t17 = srem i32 %t16, 100003
  %t18 = load i32, ptr %v129, align 4
  %t19 = add nsw i32 %t17, %t18
  %t20 = load ptr, ptr %this.addr, align 8
  store i32 %t19, ptr %t20, align 4
  ret void
}

$"??$?RHHH@Sum@@QEAAXHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Two@@QEAA@P6AHN@ZA6AHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v52, align 8
  %t3 = sitofp i32 1 to double
  %t4 = call i32 %t2(double %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v54, align 8
  %t7 = call i32 %t6(i32 1)
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %t1, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Two@@QEAA@P6AHN@ZA6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0R@@QEAA@A6AHPEBD@Z@Z"(ptr %t0, ptr @"?f1@@YAHPEBD@Z")
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v59, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0R@@QEAA@A6AHPEBD@Z@Z"(ptr %t0, ptr @"?f1@@YAHPEBD@Z")
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0P@@QEAA@P6AHN@Z@Z"(ptr %t1, ptr @"?f1@@YAHN@Z")
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0R@@QEAA@A6AHPEBD@Z@Z"(ptr %t3, ptr @"?f1@@YAHPEBD@Z")
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Fn@$$A6AHN@Z@@QEAA@A6AHN@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v81, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Fn@$$A6AHN@Z@@QEAA@A6AHN@Z@Z" = comdat any

define linkonce_odr dso_local void @"??$?RH@Sum@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v127 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v127, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 7
  %t3 = srem i32 %t2, 100003
  %t4 = load i32, ptr %v127, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

$"??$?RH@Sum@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@P6AHN@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = sitofp i32 1 to double
  %t4 = call i32 %t2(double %t3)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0E@@QEAA@P6AHN@Z@Z" = comdat any

define linkonce_odr dso_local void @"??$?RHH@Sum@@QEAAXHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v127 = alloca i32, align 4
  %v128 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v127, align 4
  store i32 %a1, ptr %v128, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 7
  %t3 = srem i32 %t2, 100003
  %t4 = load i32, ptr %v127, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 %t5, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = srem i32 %t9, 100003
  %t11 = load i32, ptr %v128, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load ptr, ptr %this.addr, align 8
  store i32 %t12, ptr %t13, align 4
  ret void
}

$"??$?RHH@Sum@@QEAAXHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@C@@SAHN@Z"(double %a0) comdat {
L0:
  %v107 = alloca double, align 8
  store double %a0, ptr %v107, align 8
  ret i32 41
}

$"?s@C@@SAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@C@@QEAAHUP@@H@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca [4 x i8], align 4
  %v110 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  store i32 %a1, ptr %v110, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = load i32, ptr %v110, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?m@C@@QEAAHUP@@H@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [1 x i8] c"\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

