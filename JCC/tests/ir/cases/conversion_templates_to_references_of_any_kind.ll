target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3PAHA" = dso_local global [3 x i32] [i32 4, i32 5, i32 6], align 4

define dso_local i32 @"?use@@YAHU?$X@X@@@Z"(i32 %a0) {
L0:
  %v31 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  call void @"??$?BX@Y@@QEHAA?AU?$X@X@@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"?use@@YAHU?$X@X@@@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?BX@Y@@QEGBAAEBU?$X@X@@XZ"(ptr %v39)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?use@@YAHU?$X@X@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?BX@Y@@QEGBAAEBU?$X@X@@XZ"(ptr %v41)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?use@@YAHU?$X@X@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?BH@Y@@QEGBAAEBU?$X@H@@XZ"(ptr %v43)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 %t0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @"??$?BH@Y@@QEHAA?AU?$X@H@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %v45)
  %t1 = call ptr @"??$?BD@Y@@QEGBAAEBU?$X@D@@XZ"(ptr %v43)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  call void @"??$?BD@Y@@QEHAA?AU?$X@D@@XZ"(ptr %m2, ptr sret([4 x i8]) align 4 %m1)
  store ptr %m1, ptr %v47, align 8
  %t2 = load i32, ptr %v44, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr %v45, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load ptr, ptr %v46, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v47, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define dso_local i32 @"?fi@@YAHH@Z"(i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  ret i32 %t0
}

define dso_local float @"?ff@@YAMM@Z"(float %a0) {
L0:
  %v50 = alloca float, align 4
  store float %a0, ptr %v50, align 4
  %t0 = load float, ptr %v50, align 4
  ret float %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v71 = alloca [1 x i8], align 1
  %v73 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@Z@@QEAAA6AHH@ZXZ"(ptr %v71)
  store ptr %t0, ptr %v73, align 8
  %t1 = load ptr, ptr %v73, align 8
  %t2 = call i32 %t1(i32 7)
  ret i32 %t2
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %v75 = alloca [1 x i8], align 1
  %v76 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@Z@@QEAAAEAY0A@HXZ"(ptr %v75)
  store ptr %t0, ptr %v76, align 8
  %t1 = load ptr, ptr %v76, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %v78 = alloca [1 x i8], align 1
  %v80 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@Z@@QEAAA6AHH@ZXZ"(ptr %v78)
  store ptr %t0, ptr %v80, align 8
  %t1 = load ptr, ptr %v80, align 8
  %t2 = call i32 %t1(i32 8)
  ret i32 %t2
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@Z@@QEAAAEAY0A@HXZ"(ptr %v82)
  store ptr %t0, ptr %v83, align 8
  %t1 = load ptr, ptr %v83, align 8
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?take@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?take2@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  %t1 = call i32 %t0(i32 3)
  ret i32 %t1
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %v90 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?BH@Z@@QEAAAEAY0A@HXZ"(ptr %v90)
  %t1 = call i32 @"?take@@YAHPEAH@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??$?BH@Z@@QEAAA6AHH@ZXZ"(ptr %v90)
  %t4 = call i32 @"?take2@@YAHP6AHH@Z@Z"(ptr %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca ptr, align 8
  %v105 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH$01@N@@QEAAAEAY01HXZ"(ptr %v103)
  store ptr %t0, ptr %v104, align 8
  %t1 = call ptr @"??$?B$$CBD$02@N@@QEAAAEAY02$$CBDXZ"(ptr %v103)
  store ptr %t1, ptr %v105, align 8
  %t2 = load ptr, ptr %v104, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v105, align 8
  %t9 = sext i32 1 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add nsw i32 %t7, %t12
  ret i32 %t13
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %v123 = alloca [4 x i8], align 4
  %v124 = alloca [4 x i8], align 4
  %v125 = alloca i32, align 4
  %v126 = alloca i32, align 4
  store i32 5, ptr %v123, align 4
  store i32 5, ptr %v124, align 4
  %t0 = call ptr @"??$?BH@G@@QEAAAEAHXZ"(ptr %v123)
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v125, align 4
  %t2 = call ptr @"??$?BH@G@@QEBAAEBHXZ"(ptr %v124)
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v126, align 4
  %t4 = load i32, ptr %v125, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v126, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %v128 = alloca [4 x i8], align 4
  %v129 = alloca ptr, align 8
  %v130 = alloca ptr, align 8
  store i32 5, ptr %v128, align 4
  %t0 = call ptr @"??$?BH@G@@QEAAAEAHXZ"(ptr %v128)
  store ptr %t0, ptr %v129, align 8
  %t1 = call ptr @"??$?B$$CBH@G@@QEAAAEBHXZ"(ptr %v128)
  store ptr %t1, ptr %v130, align 8
  %t2 = load ptr, ptr %v129, align 8
  store i32 7, ptr %t2, align 4
  %t3 = load i32, ptr %v128, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v130, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v132 = alloca i32, align 4
  store i32 0, ptr %v132, align 4
  %t0 = load i32, ptr %v132, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v132, align 4
  %t4 = load i32, ptr %v132, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v132, align 4
  %t8 = load i32, ptr %v132, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v132, align 4
  %t12 = load i32, ptr %v132, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v132, align 4
  %t16 = load i32, ptr %v132, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v132, align 4
  %t20 = load i32, ptr %v132, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v132, align 4
  %t24 = load i32, ptr %v132, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v132, align 4
  %t28 = load i32, ptr %v132, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v132, align 4
  %t32 = load i32, ptr %v132, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v132, align 4
  %t36 = load i32, ptr %v132, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v132, align 4
  %t40 = load i32, ptr %v132, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v132, align 4
  %t44 = load i32, ptr %v132, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_12@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v132, align 4
  %t48 = load i32, ptr %v132, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

define linkonce_odr dso_local void @"??$?BX@Y@@QEHAA?AU?$X@X@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 1, ptr %ret, align 4
  ret void
}

$"??$?BX@Y@@QEHAA?AU?$X@X@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BX@Y@@QEGBAAEBU?$X@X@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?x@?1???$?BX@Y@@QEGBAAEBU?$X@X@@XZ@4U2@A"
}

$"??$?BX@Y@@QEGBAAEBU?$X@X@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@Y@@QEGBAAEBU?$X@H@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?x@?1???$?BH@Y@@QEGBAAEBU?$X@H@@XZ@4U2@A"
}

$"??$?BH@Y@@QEGBAAEBU?$X@H@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BH@Y@@QEHAA?AU?$X@H@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 1, ptr %ret, align 4
  ret void
}

$"??$?BH@Y@@QEHAA?AU?$X@H@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BD@Y@@QEGBAAEBU?$X@D@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?x@?1???$?BD@Y@@QEGBAAEBU?$X@D@@XZ@4U2@A"
}

$"??$?BD@Y@@QEGBAAEBU?$X@D@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BD@Y@@QEHAA?AU?$X@D@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 1, ptr %ret, align 4
  ret void
}

$"??$?BD@Y@@QEHAA?AU?$X@D@@XZ" = comdat any

define dso_local ptr @"??$?BH@Z@@QEAAA6AHH@ZXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fi@@YAHH@Z"
}

define dso_local ptr @"??$?BH@Z@@QEAAAEAY0A@HXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

define linkonce_odr dso_local ptr @"??$?BH$01@N@@QEAAAEAY01HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?a@?1???$?BH$01@N@@QEAAAEAY01HXZ@4PAHA"
}

$"??$?BH$01@N@@QEAAAEAY01HXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?B$$CBD$02@N@@QEAAAEAY02$$CBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?a@?1???$?B$$CBD$02@N@@QEAAAEAY02$$CBDXZ@4QBDB"
}

$"??$?B$$CBD$02@N@@QEAAAEAY02$$CBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@G@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$?BH@G@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@G@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?t@?1???$?BH@G@@QEBAAEBHXZ@4HB"
}

$"??$?BH@G@@QEBAAEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?B$$CBH@G@@QEAAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$?B$$CBH@G@@QEAAAEBHXZ" = comdat any

$"?x@?1???$?BX@Y@@QEGBAAEBU?$X@X@@XZ@4U2@A" = comdat any

@"?x@?1???$?BX@Y@@QEGBAAEBU?$X@X@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"?x@?1???$?BH@Y@@QEGBAAEBU?$X@H@@XZ@4U2@A" = comdat any

@"?x@?1???$?BH@Y@@QEGBAAEBU?$X@H@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"?x@?1???$?BD@Y@@QEGBAAEBU?$X@D@@XZ@4U2@A" = comdat any

@"?x@?1???$?BD@Y@@QEGBAAEBU?$X@D@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"?a@?1???$?BH$01@N@@QEAAAEAY01HXZ@4PAHA" = comdat any

@"?a@?1???$?BH$01@N@@QEAAAEAY01HXZ@4PAHA" = linkonce_odr dso_local global [8 x i8] c"\02\00\00\00\09\00\00\00", comdat, align 4

$"?a@?1???$?B$$CBD$02@N@@QEAAAEAY02$$CBDXZ@4QBDB" = comdat any

@"?a@?1???$?B$$CBD$02@N@@QEAAAEAY02$$CBDXZ@4QBDB" = linkonce_odr dso_local constant [3 x i8] c"\03\09\00", comdat, align 1

$"?t@?1???$?BH@G@@QEBAAEBHXZ@4HB" = comdat any

@"?t@?1???$?BH@G@@QEBAAEBHXZ@4HB" = linkonce_odr dso_local constant i32 3, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

