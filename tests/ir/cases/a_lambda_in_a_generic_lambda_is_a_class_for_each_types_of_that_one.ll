target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?shared@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?shared@@3V<lambda_1>@0@A" = comdat any

@"?own@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v20, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 17
  %t2 = load i32, ptr %v21, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v20 = alloca i8, align 1
  store i8 %a0, ptr %v20, align 1
  %t0 = load i8, ptr %v20, align 1
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@shared@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@shared@@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v20, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 17
  %t2 = load i32, ptr %v21, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v20 = alloca double, align 8
  store double %a0, ptr %v20, align 8
  %t0 = load double, ptr %v20, align 8
  store double %t0, ptr %m0, align 8
  %t1 = call i32 @"??$call@V<lambda_2_883c47ca5639ff1f>@shared@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@shared@@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v23, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 19
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.6"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v23 = alloca i8, align 1
  store i8 %a0, ptr %v23, align 1
  %t0 = load i8, ptr %v23, align 1
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@own@?A0x74C3D617@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@own@?A0x74C3D617@@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v23, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 19
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.8"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v23 = alloca double, align 8
  store double %a0, ptr %v23, align 8
  %t0 = load double, ptr %v23, align 8
  store double %t0, ptr %m0, align 8
  %t1 = call i32 @"??$call@V<lambda_2_883c47ca5639ff1f>@own@?A0x74C3D617@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@own@?A0x74C3D617@@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v28, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = load i32, ptr @"?n@?1???R<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@QEBA@H@Z@4HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?n@?1???R<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@QEBA@H@Z@4HA", align 4
  %t3 = load i32, ptr @"?n@?1???R<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@QEBA@H@Z@4HA", align 4
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.11"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca i8, align 1
  store i8 %a0, ptr %v28, align 1
  %t0 = load i8, ptr %v28, align 1
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v28, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = load i32, ptr @"?n@?1???R<lambda_2_883c47ca5639ff1f>@?$of@H@@QEBA@H@Z@4HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?n@?1???R<lambda_2_883c47ca5639ff1f>@?$of@H@@QEBA@H@Z@4HA", align 4
  %t3 = load i32, ptr @"?n@?1???R<lambda_2_883c47ca5639ff1f>@?$of@H@@QEBA@H@Z@4HA", align 4
  %t4 = trunc i64 8 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.13"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v28 = alloca double, align 8
  store double %a0, ptr %v28, align 8
  %t0 = load double, ptr %v28, align 8
  store double %t0, ptr %m0, align 8
  %t1 = call i32 @"??$call@V<lambda_2_883c47ca5639ff1f>@?$of@H@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@?$of@H@@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v28, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = load i32, ptr @"?n@?1???R<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@QEBA@H@Z@4HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?n@?1???R<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@QEBA@H@Z@4HA", align 4
  %t3 = load i32, ptr @"?n@?1???R<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@QEBA@H@Z@4HA", align 4
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.16"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca i8, align 1
  store i8 %a0, ptr %v28, align 1
  %t0 = load i8, ptr %v28, align 1
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v49 = alloca i32, align 4
  %t0 = call i32 @"lambda.1"(ptr @"?shared@@3V<lambda_1>@0@A", i8 97)
  %t1 = call i32 @"lambda.3"(ptr @"?shared@@3V<lambda_1>@0@A", double 0x3FF0000000000000)
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.6"(ptr @"?own@@3V<lambda_1>@0?A0x74C3D617@@A", i8 97)
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"lambda.8"(ptr @"?own@@3V<lambda_1>@0?A0x74C3D617@@A", double 0x3FF0000000000000)
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v49, align 4
  %t10 = load i32, ptr %v49, align 4
  %t11 = mul nsw i32 %t10, 3
  %t12 = call i32 @"lambda.11"(ptr @"??$of@H@@3V<lambda_1>@?$of@H@@A", i8 97)
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"lambda.13"(ptr @"??$of@H@@3V<lambda_1>@?$of@H@@A", double 0x3FF0000000000000)
  %t15 = mul nsw i32 %t14, 3
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"lambda.16"(ptr @"??$of@D@@3V<lambda_1>@?$of@D@@A", i8 97)
  %t18 = mul nsw i32 %t17, 5
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"lambda.11"(ptr @"??$of@H@@3V<lambda_1>@?$of@H@@A", i8 98)
  %t21 = mul nsw i32 %t20, 7
  %t22 = add nsw i32 %t19, %t21
  store i32 %t22, ptr %v49, align 4
  %t23 = load i32, ptr %v49, align 4
  %t24 = mul nsw i32 %t23, 3
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t25 = load i8, ptr %m1, align 1
  %t26 = call i32 @"??$twice@V<lambda_1>@made@M@@@@YAHV<lambda_1>@made@M@@@Z"(i8 %t25)
  store i32 %t26, ptr %m0, align 4
  %t27 = load i32, ptr %m0, align 4
  %t28 = add nsw i32 %t24, %t27
  store i32 %t28, ptr %v49, align 4
  %t29 = load i32, ptr %v49, align 4
  %t30 = mul nsw i32 %t29, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m4, i64 1, i1 false)
  %t31 = load i8, ptr %m3, align 1
  %t32 = call i32 @"??$twice@V<lambda_0>@?1??defaulted@@YAHH@Z@@@YAHV<lambda_0>@?1??defaulted@@YAHH@Z@@Z"(i8 %t31)
  %t33 = call i32 @"?defaulted@@YAHH@Z"(i32 %t32)
  %t34 = add nsw i32 %t30, %t33
  store i32 %t34, ptr %v49, align 4
  %t35 = load i32, ptr %v49, align 4
  %t36 = mul nsw i32 %t35, 3
  %t37 = call i32 @"?written@@YAHH@Z"(i32 2)
  %t38 = add nsw i32 %t36, %t37
  %t39 = call i32 @"?written@@YAHH@Z"(i32 3)
  %t40 = add nsw i32 %t38, %t39
  ret i32 %t40
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@shared@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@shared@@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@shared@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@shared@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_883c47ca5639ff1f>@shared@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@shared@@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.4"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_883c47ca5639ff1f>@shared@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@shared@@@Z" = comdat any

define internal i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@own@?A0x74C3D617@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@own@?A0x74C3D617@@@Z"(ptr %a0) noinline {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.7"(ptr %t0, i32 1)
  ret i32 %t1
}

define internal i32 @"??$call@V<lambda_2_883c47ca5639ff1f>@own@?A0x74C3D617@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@own@?A0x74C3D617@@@Z"(ptr %a0) noinline {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.9"(ptr %t0, i32 1)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.12"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_883c47ca5639ff1f>@?$of@H@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@?$of@H@@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.14"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_883c47ca5639ff1f>@?$of@H@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@?$of@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.17"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@@Z" = comdat any

define internal i32 @"lambda.21"(ptr %closure, i32 %a0) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i32, ptr %v35, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.20"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v34 = alloca i8, align 1
  store i8 %a0, ptr %v34, align 1
  %t0 = load i8, ptr %v34, align 1
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@made@M@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@made@M@@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.23"(ptr %closure, i32 %a0) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i32, ptr %v35, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.22"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v34 = alloca double, align 8
  store double %a0, ptr %v34, align 8
  %t0 = load double, ptr %v34, align 8
  store double %t0, ptr %m0, align 8
  %t1 = call i32 @"??$call@V<lambda_2_883c47ca5639ff1f>@made@M@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@made@M@@@Z"(ptr %m0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$twice@V<lambda_1>@made@M@@@@YAHV<lambda_1>@made@M@@@Z"(i8 %a0) noinline comdat {
L0:
  %v16 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v16, align 1
  %t0 = call i32 @"lambda.20"(ptr %v16, i8 97)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.22"(ptr %v16, double 0x3FF0000000000000)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$twice@V<lambda_1>@made@M@@@@YAHV<lambda_1>@made@M@@@Z" = comdat any

define internal i32 @"lambda.25"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 5
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.24"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v37 = alloca i8, align 1
  store i8 %a0, ptr %v37, align 1
  %t0 = load i8, ptr %v37, align 1
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1_7fa3b3f2c5cfc10f>@?1??defaulted@@YAHH@Z@@@YAH$$QEAV<lambda_1_7fa3b3f2c5cfc10f>@?1??defaulted@@YAHH@Z@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.27"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 5
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.26"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca double, align 8
  store double %a0, ptr %v37, align 8
  %t0 = load double, ptr %v37, align 8
  store double %t0, ptr %m0, align 8
  %t1 = call i32 @"??$call@V<lambda_1_883c47ca5639ff1f>@?1??defaulted@@YAHH@Z@@@YAH$$QEAV<lambda_1_883c47ca5639ff1f>@?1??defaulted@@YAHH@Z@@Z"(ptr %m0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$twice@V<lambda_0>@?1??defaulted@@YAHH@Z@@@YAHV<lambda_0>@?1??defaulted@@YAHH@Z@@Z"(i8 %a0) noinline comdat {
L0:
  %v16 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v16, align 1
  %t0 = call i32 @"lambda.24"(ptr %v16, i8 97)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.26"(ptr %v16, double 0x3FF0000000000000)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$twice@V<lambda_0>@?1??defaulted@@YAHH@Z@@@YAHV<lambda_0>@?1??defaulted@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"?defaulted@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  ret i32 %t0
}

$"?defaulted@@YAHH@Z" = comdat any

define internal i32 @"lambda.30"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v40, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v45, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.31"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = load i32, ptr @"?n@?1???R<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?n@?1???R<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t3 = load i32, ptr @"?n@?1???R<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t4, 0
  ret i32 %t5
}

define internal i32 @"lambda.29"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v40 = alloca ptr, align 8
  %v43 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  store i8 %a0, ptr %v43, align 1
  %t0 = load i8, ptr %v43, align 1
  store i8 %t0, ptr %m0, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = call i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@Z"(ptr %m0)
  %t5 = call i32 @"??$call@V<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@Z"(ptr %m1)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.33"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v40, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v45, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.34"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = load i32, ptr @"?n@?1???R<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?n@?1???R<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t3 = load i32, ptr @"?n@?1???R<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t4, 0
  ret i32 %t5
}

define internal i32 @"lambda.32"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v40 = alloca ptr, align 8
  %v43 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  store double %a0, ptr %v43, align 8
  %t0 = load double, ptr %v43, align 8
  store double %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = call i32 @"??$call@V<lambda_2_883c47ca5639ff1f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??written@@YAHH@Z@@Z"(ptr %m0)
  %t5 = call i32 @"??$call@V<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@@Z"(ptr %m1)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.36"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v40, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v45, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.37"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = load i32, ptr @"?n@?1???R<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?n@?1???R<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t3 = load i32, ptr @"?n@?1???R<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = sext i32 0 to i64
  %t6 = add i64 4, %t5
  %t7 = trunc i64 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define internal i32 @"lambda.35"(ptr %closure, i8 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v40 = alloca ptr, align 8
  %v43 = alloca i8, align 1
  %v51 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  store i8 %a0, ptr %v43, align 1
  store i32 %a1, ptr %v51, align 4
  %t0 = load i8, ptr %v43, align 1
  store i8 %t0, ptr %m0, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = call i32 @"??$call@V<lambda_2_e7dfab916d584461>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_e7dfab916d584461>@?1??written@@YAHH@Z@@Z"(ptr %m0)
  %t5 = call i32 @"??$call@V<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@@Z"(ptr %m1)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.39"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v40, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v45, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.40"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = load i32, ptr @"?n@?1???R<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?n@?1???R<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t3 = load i32, ptr @"?n@?1???R<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@QEBA@H@Z@4HA", align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = sext i32 0 to i64
  %t6 = add i64 8, %t5
  %t7 = add i64 1, %t6
  %t8 = trunc i64 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define internal i32 @"lambda.38"(ptr %closure, double %a0, i8 %a1, double %a2) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v40 = alloca ptr, align 8
  %v43 = alloca double, align 8
  %v51 = alloca i8, align 1
  %v52 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  store double %a0, ptr %v43, align 8
  store i8 %a1, ptr %v51, align 1
  store double %a2, ptr %v52, align 8
  %t0 = load double, ptr %v43, align 8
  store double %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = call i32 @"??$call@V<lambda_2_acee7742aa40670b>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_acee7742aa40670b>@?1??written@@YAHH@Z@@Z"(ptr %m0)
  %t5 = call i32 @"??$call@V<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@@Z"(ptr %m1)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?written@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v40 = alloca i32, align 4
  %v42 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v42, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"lambda.29"(ptr %v42, i8 97)
  %t2 = call i32 @"lambda.32"(ptr %v42, double 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.35"(ptr %v42, i8 97, i32 2)
  %t6 = mul nsw i32 %t5, 5
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"lambda.38"(ptr %v42, double 0x3FF0000000000000, i8 99, double 0x4000000000000000)
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"?written@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@made@M@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@made@M@@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.21"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@made@M@@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@made@M@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_883c47ca5639ff1f>@made@M@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@made@M@@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.23"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_883c47ca5639ff1f>@made@M@@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@made@M@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1_7fa3b3f2c5cfc10f>@?1??defaulted@@YAHH@Z@@@YAH$$QEAV<lambda_1_7fa3b3f2c5cfc10f>@?1??defaulted@@YAHH@Z@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.25"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_1_7fa3b3f2c5cfc10f>@?1??defaulted@@YAHH@Z@@@YAH$$QEAV<lambda_1_7fa3b3f2c5cfc10f>@?1??defaulted@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1_883c47ca5639ff1f>@?1??defaulted@@YAHH@Z@@@YAH$$QEAV<lambda_1_883c47ca5639ff1f>@?1??defaulted@@YAHH@Z@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.27"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_1_883c47ca5639ff1f>@?1??defaulted@@YAHH@Z@@@YAH$$QEAV<lambda_1_883c47ca5639ff1f>@?1??defaulted@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.30"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.31"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_883c47ca5639ff1f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??written@@YAHH@Z@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.33"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_883c47ca5639ff1f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??written@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.34"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_e7dfab916d584461>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_e7dfab916d584461>@?1??written@@YAHH@Z@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.36"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_e7dfab916d584461>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_e7dfab916d584461>@?1??written@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.37"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2_acee7742aa40670b>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_acee7742aa40670b>@?1??written@@YAHH@Z@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.39"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_2_acee7742aa40670b>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_2_acee7742aa40670b>@?1??written@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@@Z"(ptr %a0) noinline comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.40"(ptr %t0, i32 1)
  ret i32 %t1
}

$"??$call@V<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@@@YAH$$QEAV<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@@Z" = comdat any

@"??$of@H@@3V<lambda_1>@?$of@H@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$of@H@@3V<lambda_1>@?$of@H@@A" = comdat any

$"?n@?1???R<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@QEBA@H@Z@4HA" = comdat any

@"?n@?1???R<lambda_2_7fa3b3f2c5cfc10f>@?$of@H@@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 400, comdat, align 4

$"?n@?1???R<lambda_2_883c47ca5639ff1f>@?$of@H@@QEBA@H@Z@4HA" = comdat any

@"?n@?1???R<lambda_2_883c47ca5639ff1f>@?$of@H@@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 400, comdat, align 4

@"??$of@D@@3V<lambda_1>@?$of@D@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$of@D@@3V<lambda_1>@?$of@D@@A" = comdat any

$"?n@?1???R<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@QEBA@H@Z@4HA" = comdat any

@"?n@?1???R<lambda_2_7fa3b3f2c5cfc10f>@?$of@D@@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 100, comdat, align 4

$"?n@?1???R<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@QEBA@H@Z@4HA" = comdat any

@"?n@?1???R<lambda_3_7fa3b3f2c5cfc10f>@?1??written@@YAHH@Z@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???R<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@QEBA@H@Z@4HA" = comdat any

@"?n@?1???R<lambda_3_883c47ca5639ff1f>@?1??written@@YAHH@Z@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???R<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@QEBA@H@Z@4HA" = comdat any

@"?n@?1???R<lambda_3_e7dfab916d584461>@?1??written@@YAHH@Z@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???R<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@QEBA@H@Z@4HA" = comdat any

@"?n@?1???R<lambda_3_acee7742aa40670b>@?1??written@@YAHH@Z@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

