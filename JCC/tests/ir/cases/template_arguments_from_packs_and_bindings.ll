target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i8 %a0, double %a1, i32 %a2) {
L0:
  %v64 = alloca i8, align 1
  %v65 = alloca double, align 8
  %v66 = alloca i32, align 4
  store i8 %a0, ptr %v64, align 1
  store double %a1, ptr %v65, align 8
  store i32 %a2, ptr %v66, align 4
  ret i32 13
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v62 = alloca i8, align 1
  store i8 %a0, ptr %v62, align 1
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v51 = alloca [16 x i8], align 8
  %v52 = alloca [16 x i8], align 8
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca [2 x i32], align 4
  %v56 = alloca [2 x i32], align 4
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca [1 x i8], align 1
  %v60 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v51, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v52, ptr align 8 %v51, i64 16, i1 false)
  store ptr %v52, ptr %v53, align 8
  %t0 = getelementptr inbounds i8, ptr %v52, i64 8
  store ptr %t0, ptr %v54, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 8, i1 false)
  store i32 1, ptr %v55, align 4
  %t1 = getelementptr inbounds i8, ptr %v55, i64 4
  store i32 2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v56, ptr align 4 %v55, i64 8, i1 false)
  store ptr %v56, ptr %v57, align 8
  %t2 = getelementptr inbounds i8, ptr %v56, i64 4
  store ptr %t2, ptr %v58, align 8
  %t3 = call i32 @"?value@?$Told@$07@@SAHXZ"()
  %t4 = call i32 @"?value@?$Told@$03@@SAHXZ"()
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?value@?$Told@$07@@SAHXZ"()
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v60, align 4
  %t10 = call i32 @"?value@?$Told@$02@@SAHXZ"()
  %t11 = call i32 @"?value@?$Told@$03@@SAHXZ"()
  %t12 = mul nsw i32 %t11, 7
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?value@?$Told@$05@@SAHXZ"()
  %t15 = mul nsw i32 %t14, 11
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?value@?$Told@$04@@SAHXZ"()
  %t18 = mul nsw i32 %t17, 13
  %t19 = add nsw i32 %t16, %t18
  %t20 = load i32, ptr %v60, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v60, align 4
  %t22 = call i32 @"lambda.1"(ptr %m0, i8 99, double 0x4000000000000000, i32 1)
  %t23 = mul nsw i32 %t22, 17
  %t24 = call i32 @"lambda.3"(ptr %m1, i8 99)
  %t25 = mul nsw i32 %t24, 19
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr %v60, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v60, align 4
  %t29 = load i32, ptr %v60, align 4
  %t30 = call i32 @"??$all@DNH@@YAHDNH@Z"(i8 99, double 0x4000000000000000, i32 1)
  %t31 = add nsw i32 %t29, %t30
  %t32 = call i32 @"??$all@HN@@YAHHN@Z"(i32 1, double 0x4000000000000000)
  %t33 = mul nsw i32 %t32, 3
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"??$nested@DN@@YAHHDN@Z"(i32 1, i8 99, double 0x4000000000000000)
  %t36 = add nsw i32 %t34, %t35
  ret i32 %t36
}

define linkonce_odr dso_local i32 @"?value@?$Told@$07@@SAHXZ"() comdat {
L0:
  ret i32 8
}

$"?value@?$Told@$07@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$03@@SAHXZ"() comdat {
L0:
  ret i32 4
}

$"?value@?$Told@$03@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$02@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?value@?$Told@$02@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$05@@SAHXZ"() comdat {
L0:
  ret i32 6
}

$"?value@?$Told@$05@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$04@@SAHXZ"() comdat {
L0:
  ret i32 5
}

$"?value@?$Told@$04@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@DNH@@YAHDNH@Z"(i8 %a0, double %a1, i32 %a2) comdat {
L0:
  %v64 = alloca i8, align 1
  %v65 = alloca double, align 8
  %v66 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i8 %a0, ptr %v64, align 1
  store double %a1, ptr %v65, align 8
  store i32 %a2, ptr %v66, align 4
  %t0 = call i32 @"??$size_of@D@@YAHAEBD@Z"(ptr %v64)
  %t1 = call i32 @"??$size_of@N@@YAHAEBN@Z"(ptr %v65)
  %t2 = call i32 @"??$size_of@H@@YAHAEBH@Z"(ptr %v66)
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 %t0, %t3
  store i32 %t4, ptr %v42, align 4
  %t5 = mul nsw i32 13, 100
  %t6 = call i32 @"?value@?$Told@$00@@SAHXZ"()
  %t7 = call i32 @"?value@?$Told@$07@@SAHXZ"()
  %t8 = call i32 @"?value@?$Told@$03@@SAHXZ"()
  %t9 = mul nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t6, %t9
  %t11 = add nsw i32 %t5, %t10
  %t12 = mul nsw i32 26, 1000
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

$"??$all@DNH@@YAHDNH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@HN@@YAHHN@Z"(i32 %a0, double %a1) comdat {
L0:
  %v64 = alloca i32, align 4
  %v65 = alloca double, align 8
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  store double %a1, ptr %v65, align 8
  %t0 = call i32 @"??$size_of@H@@YAHAEBH@Z"(ptr %v64)
  %t1 = call i32 @"??$size_of@N@@YAHAEBN@Z"(ptr %v65)
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v42, align 4
  %t3 = load i32, ptr %v42, align 4
  ret i32 %t3
L1:
  %t4 = mul nsw i32 12, 100
  %t5 = call i32 @"?value@?$Told@$03@@SAHXZ"()
  %t6 = call i32 @"?value@?$Told@$07@@SAHXZ"()
  %t7 = mul nsw i32 %t5, %t6
  %t8 = add nsw i32 %t4, %t7
  %t9 = mul nsw i32 24, 1000
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

$"??$all@HN@@YAHHN@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure, i32 %a0, i8 %a1) {
L0:
  %v64 = alloca i32, align 4
  %v65 = alloca i8, align 1
  store i32 %a0, ptr %v64, align 4
  store i8 %a1, ptr %v65, align 1
  %t0 = mul nsw i32 9, 10
  %t1 = add nsw i32 %t0, 9
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure, double %a0) {
L0:
  %v64 = alloca double, align 8
  store double %a0, ptr %v64, align 8
  %t0 = mul nsw i32 9, 10
  %t1 = add nsw i32 %t0, 12
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$nested@DN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca i32, align 4
  %v64 = alloca i8, align 1
  %v65 = alloca double, align 8
  %v48 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v44, align 4
  store i8 %a1, ptr %v64, align 1
  store double %a2, ptr %v65, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v48, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.5"(ptr %v48, i32 1, i8 99)
  %t1 = call i32 @"lambda.6"(ptr %v48, double 0x4000000000000000)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$nested@DN@@YAHHDN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@D@@YAHAEBD@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$size_of@D@@YAHAEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@N@@YAHAEBN@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$size_of@N@@YAHAEBN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$size_of@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$00@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?value@?$Told@$00@@SAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

