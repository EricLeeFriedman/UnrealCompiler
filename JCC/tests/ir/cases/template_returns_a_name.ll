target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gg@@3HA" = dso_local global i32 4, align 4

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$fn@$02@@YA?A_TXZ"()
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$fe@H@@YA?A_TXZ"()
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call double @"??$fb@H@@YA?A_TXZ"()
  %t1 = fptosi double %t0 to i32
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call i8 @"??$fs@D@@YA?A_TD@Z"(i8 97)
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10000
  %t3 = sext i8 %t0 to i32
  %t4 = add nsw i32 %t3, %t2
  ret i32 %t4
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i8 @"??$fv@$MD0GB@@@YA?A_TXZ"()
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10000
  %t3 = sext i8 %t0 to i32
  %t4 = add nsw i32 %t3, %t2
  ret i32 %t4
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$fq@$2UQ@@H03@@@YA?A_TXZ"()
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call ptr @"??$fr@$1?gg@@3HA@@YA?A_TXZ"()
  store i32 9, ptr %t0, align 4
  %t1 = load i32, ptr @"?gg@@3HA", align 4
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?fl@@YA@XZ"() {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr @"static.61.0", ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  store ptr %t0, ptr %v63, align 8
  %t1 = load ptr, ptr %v62, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store ptr %t2, ptr %v64, align 8
  %t3 = load ptr, ptr %v62, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store ptr %t4, ptr %v65, align 8
  %t5 = load ptr, ptr %v64, align 8
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"?fl@@YA@XZ"()
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?fo@@YA@XZ"() {
L0:
  %v68 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v68, i8 0, i64 16, i1 false)
  store i32 5, ptr %v68, align 4
  %t0 = getelementptr inbounds i8, ptr %v68, i64 8
  %t1 = sitofp i32 6 to double
  store double %t1, ptr %t0, align 8
  %t2 = load i32, ptr %v68, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %t0 = call i32 @"?fo@@YA@XZ"()
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca i32, align 4
  store i32 0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v71, align 4
  %t4 = load i32, ptr %v71, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v71, align 4
  %t8 = load i32, ptr %v71, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v71, align 4
  %t12 = load i32, ptr %v71, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v71, align 4
  %t16 = load i32, ptr %v71, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v71, align 4
  %t20 = load i32, ptr %v71, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v71, align 4
  %t24 = load i32, ptr %v71, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v71, align 4
  %t28 = load i32, ptr %v71, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v71, align 4
  %t32 = load i32, ptr %v71, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v71, align 4
  %t36 = load i32, ptr %v71, align 4
  %t37 = and i32 %t36, 2147483647
  ret i32 %t37
}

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
  %v35 = alloca [16 x i8], align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 16, i1 false)
  store i32 3, ptr %v35, align 4
  %t0 = getelementptr inbounds i8, ptr %v35, i64 8
  %t1 = sitofp i32 4 to double
  store double %t1, ptr %t0, align 8
  store ptr %v35, ptr %v36, align 8
  %t2 = getelementptr inbounds i8, ptr %v35, i64 8
  store ptr %t2, ptr %v37, align 8
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load double, ptr %t3, align 8
  ret double %t4
}

$"??$fb@H@@YA?A_TXZ" = comdat any

define linkonce_odr dso_local i8 @"??$fs@D@@YA?A_TD@Z"(i8 %a0) comdat {
L0:
  %v39 = alloca i8, align 1
  store i8 %a0, ptr %v39, align 1
  %t0 = load i8, ptr %v39, align 1
  ret i8 %t0
}

$"??$fs@D@@YA?A_TD@Z" = comdat any

define linkonce_odr dso_local i8 @"??$fv@$MD0GB@@@YA?A_TXZ"() comdat {
L0:
  ret i8 97
}

$"??$fv@$MD0GB@@@YA?A_TXZ" = comdat any

define linkonce_odr dso_local i32 @"??$fq@$2UQ@@H03@@@YA?A_TXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"??__N2UQ@@H03@@", i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$fq@$2UQ@@H03@@@YA?A_TXZ" = comdat any

define linkonce_odr dso_local ptr @"??$fr@$1?gg@@3HA@@YA?A_TXZ"() comdat {
L0:
  ret ptr @"?gg@@3HA"
}

$"??$fr@$1?gg@@3HA@@YA?A_TXZ" = comdat any

@"static.61.0" = internal global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

$"??__N2UQ@@H03@@" = comdat any

@"??__N2UQ@@H03@@" = linkonce_odr dso_local constant [4 x i8] c"\04\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

