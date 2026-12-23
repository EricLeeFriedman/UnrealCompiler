target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret i32 1
}

define dso_local i32 @"?a@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v20 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v20, align 1
  ret i32 2
}

define dso_local i32 @"?b@@YAHPEBUBase@@@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i32 1
}

define dso_local i32 @"?b@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v24 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v24, align 1
  ret i32 2
}

define dso_local i32 @"?c@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  ret i32 1
}

define dso_local i32 @"?c@@YAHPEBUBase@@@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 2
}

define dso_local i32 @"?d@@YAHPEBUMid@@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 1
}

define dso_local i32 @"?d@@YAHPEAUBase@@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 2
}

define dso_local i32 @"?e@@YAHAEBQEBX@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 1
}

define dso_local i32 @"?e@@YAH$$QEA_N@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 2
}

define dso_local i32 @"?f@@YAHAEBQEBUMid@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  ret i32 1
}

define dso_local i32 @"?f@@YAH$$QEAPEAUBase@@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 2
}

define dso_local i32 @"?g@@YAHAEBUMid@@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 1
}

define dso_local i32 @"?g@@YAH$$QEAUBase@@@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 2
}

define dso_local i32 @"?h@@YAHPEDUBase@@@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  ret i32 1
}

define dso_local i32 @"?h@@YAHPEBUBase@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  ret i32 2
}

define dso_local i32 @"?i@@YAHPEDX@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  ret i32 1
}

define dso_local i32 @"?i@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  ret i32 2
}

define dso_local i32 @"?j@@YAHPEBH@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  ret i32 1
}

define dso_local i32 @"?j@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  ret i32 2
}

define dso_local i32 @"?a_int@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  %t1 = call i32 @"?a@@YAHPEBX@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?a_const@@YAHPEBH@Z"(ptr %a0) {
L0:
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = call i32 @"?a@@YAHPEBX@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?a_array@@YAHXZ"() {
L0:
  %v83 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v83, i8 0, i64 8, i1 false)
  %t0 = call i32 @"?a@@YAHPEBX@Z"(ptr %v83)
  ret i32 %t0
}

define dso_local i32 @"?a_class@@YAHAEAUToDer@@@Z"(ptr %a0) {
L0:
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = call ptr @"??BToDer@@QEBAPEAUDer@@XZ"(ptr %t0)
  %t2 = call i32 @"?a@@YAHPEBX@Z"(ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?b_der@@YAHPEAUDer@@@Z"(ptr %a0) {
L0:
  %v86 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = call i32 @"?b@@YAHPEBUBase@@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_der@@YAHPEAUDer@@@Z"(ptr %a0) {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = call i32 @"?c@@YAHPEBUBase@@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?d_der@@YAHPEAUDer@@@Z"(ptr %a0) {
L0:
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v90, align 8
  %t0 = load ptr, ptr %v90, align 8
  %t1 = call i32 @"?d@@YAHPEBUMid@@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?d_class@@YAHAEAUToDer@@@Z"(ptr %a0) {
L0:
  %v92 = alloca ptr, align 8
  store ptr %a0, ptr %v92, align 8
  %t0 = load ptr, ptr %v92, align 8
  %t1 = call ptr @"??BToDer@@QEBAPEAUDer@@XZ"(ptr %t0)
  %t2 = call i32 @"?d@@YAHPEBUMid@@@Z"(ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?e_int@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  %t0 = load ptr, ptr %v94, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"?e@@YAHAEBQEBX@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?f_der@@YAHPEAUDer@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"?f@@YAHAEBQEBUMid@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?g_der@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?g@@YAHAEBUMid@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?h_der@@YAHPEAUDer@@@Z"(ptr %a0) {
L0:
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  %t1 = call i32 @"?h@@YAHPEBUBase@@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?i_int@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v101 = alloca ptr, align 8
  store ptr %a0, ptr %v101, align 8
  %t0 = load ptr, ptr %v101, align 8
  %t1 = call i32 @"?i@@YAHPEBX@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?j_int@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = load ptr, ptr %v103, align 8
  %t1 = call i32 @"?j@@YAHPEBH@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?w_int@@YAHAEAULog@@PEAH@Z"(ptr %a0, ptr %a1) {
L0:
  %v105 = alloca ptr, align 8
  %v106 = alloca ptr, align 8
  store ptr %a0, ptr %v105, align 8
  store ptr %a1, ptr %v106, align 8
  %t0 = load ptr, ptr %v105, align 8
  %t1 = load ptr, ptr %v106, align 8
  %t2 = call i32 @"?w@Log@@QEAAHPEBX@Z"(ptr %t0, ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?w_text@@YAHAEAULog@@@Z"(ptr %a0) {
L0:
  %v108 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  %t0 = load ptr, ptr %v108, align 8
  %t1 = call i32 @"?w@Log@@QEAAHPEBD@Z"(ptr %t0, ptr @.str.0)
  ret i32 %t1
}

define dso_local i32 @"?w_bytes@@YAHAEAULog@@PEAE@Z"(ptr %a0, ptr %a1) {
L0:
  %v110 = alloca ptr, align 8
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  store ptr %a1, ptr %v111, align 8
  %t0 = load ptr, ptr %v110, align 8
  %t1 = load ptr, ptr %v111, align 8
  %t2 = call i32 @"?w@Log@@QEAAHPEBX@Z"(ptr %t0, ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?s_int@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v113 = alloca ptr, align 8
  store ptr %a0, ptr %v113, align 8
  %t0 = load ptr, ptr %v113, align 8
  %t1 = call ptr @"??0S@@QEAA@PEBX@Z"(ptr %m0, ptr %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v116 = alloca i32, align 4
  %v117 = alloca [4 x i8], align 4
  %v118 = alloca [1 x i8], align 1
  %v119 = alloca [1 x i8], align 1
  %v120 = alloca i8, align 1
  %v121 = alloca [18 x i32], align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  store i32 1, ptr %v116, align 4
  %t0 = trunc i32 0 to i8
  store i8 %t0, ptr %v120, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v121, i8 0, i64 72, i1 false)
  %t1 = call i32 @"?a_int@@YAHPEAH@Z"(ptr %v116)
  store i32 %t1, ptr %v121, align 4
  %t2 = getelementptr inbounds i8, ptr %v121, i64 4
  %t3 = call i32 @"?a_const@@YAHPEBH@Z"(ptr %v116)
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %v121, i64 8
  %t5 = call i32 @"?a_array@@YAHXZ"()
  store i32 %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v121, i64 12
  %t7 = call i32 @"?a_class@@YAHAEAUToDer@@@Z"(ptr %v118)
  store i32 %t7, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %v121, i64 16
  %t9 = call i32 @"?b_der@@YAHPEAUDer@@@Z"(ptr %v117)
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v121, i64 20
  %t11 = call i32 @"?c_der@@YAHPEAUDer@@@Z"(ptr %v117)
  store i32 %t11, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %v121, i64 24
  %t13 = call i32 @"?d_der@@YAHPEAUDer@@@Z"(ptr %v117)
  store i32 %t13, ptr %t12, align 4
  %t14 = getelementptr inbounds i8, ptr %v121, i64 28
  %t15 = call i32 @"?d_class@@YAHAEAUToDer@@@Z"(ptr %v118)
  store i32 %t15, ptr %t14, align 4
  %t16 = getelementptr inbounds i8, ptr %v121, i64 32
  %t17 = call i32 @"?e_int@@YAHPEAH@Z"(ptr %v116)
  store i32 %t17, ptr %t16, align 4
  %t18 = getelementptr inbounds i8, ptr %v121, i64 36
  %t19 = call i32 @"?f_der@@YAHPEAUDer@@@Z"(ptr %v117)
  store i32 %t19, ptr %t18, align 4
  %t20 = getelementptr inbounds i8, ptr %v121, i64 40
  %t21 = call i32 @"?g_der@@YAHXZ"()
  store i32 %t21, ptr %t20, align 4
  %t22 = getelementptr inbounds i8, ptr %v121, i64 44
  %t23 = call i32 @"?h_der@@YAHPEAUDer@@@Z"(ptr %v117)
  store i32 %t23, ptr %t22, align 4
  %t24 = getelementptr inbounds i8, ptr %v121, i64 48
  %t25 = call i32 @"?i_int@@YAHPEAH@Z"(ptr %v116)
  store i32 %t25, ptr %t24, align 4
  %t26 = getelementptr inbounds i8, ptr %v121, i64 52
  %t27 = call i32 @"?j_int@@YAHPEAH@Z"(ptr %v116)
  store i32 %t27, ptr %t26, align 4
  %t28 = getelementptr inbounds i8, ptr %v121, i64 56
  %t29 = call i32 @"?w_int@@YAHAEAULog@@PEAH@Z"(ptr %v119, ptr %v116)
  store i32 %t29, ptr %t28, align 4
  %t30 = getelementptr inbounds i8, ptr %v121, i64 60
  %t31 = call i32 @"?w_text@@YAHAEAULog@@@Z"(ptr %v119)
  store i32 %t31, ptr %t30, align 4
  %t32 = getelementptr inbounds i8, ptr %v121, i64 64
  %t33 = call i32 @"?w_bytes@@YAHAEAULog@@PEAE@Z"(ptr %v119, ptr %v120)
  store i32 %t33, ptr %t32, align 4
  %t34 = getelementptr inbounds i8, ptr %v121, i64 68
  %t35 = call i32 @"?s_int@@YAHPEAH@Z"(ptr %v116)
  store i32 %t35, ptr %t34, align 4
  store i32 0, ptr %v122, align 4
  store ptr %v121, ptr %m0, align 8
  %t36 = getelementptr inbounds i8, ptr %v121, i64 72
  store ptr %t36, ptr %m1, align 8
  br label %L1
L1:
  %t37 = load ptr, ptr %m0, align 8
  %t38 = load ptr, ptr %m1, align 8
  %t39 = icmp ne ptr %t37, %t38
  br i1 %t39, label %L2, label %L4
L2:
  %t40 = load ptr, ptr %m0, align 8
  %t41 = load i32, ptr %t40, align 4
  store i32 %t41, ptr %v123, align 4
  %t42 = load i32, ptr %v122, align 4
  %t43 = mul i32 %t42, 5
  %t44 = load i32, ptr %v123, align 4
  %t45 = add i32 %t43, %t44
  store i32 %t45, ptr %v122, align 4
  br label %L3
L3:
  %t46 = load ptr, ptr %m0, align 8
  %t47 = getelementptr inbounds i8, ptr %t46, i64 4
  store ptr %t47, ptr %m0, align 8
  br label %L1
L4:
  %t48 = load i32, ptr %v122, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

define linkonce_odr dso_local ptr @"??BToDer@@QEBAPEAUDer@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BToDer@@QEBAPEAUDer@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?w@Log@@QEAAHPEBX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  ret i32 3
}

$"?w@Log@@QEAAHPEBX@Z" = comdat any

define linkonce_odr dso_local i32 @"?w@Log@@QEAAHPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v66, align 8
  ret i32 4
}

$"?w@Log@@QEAAHPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@PEBX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@PEBX@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

