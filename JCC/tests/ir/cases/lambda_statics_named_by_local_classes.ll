target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h2@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?h2@@3V<lambda_1>@0@A" = comdat any

@"?h4@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?h4@@3V<lambda_1>@0@A" = comdat any

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"lambda.0"(ptr @"?h2@@3V<lambda_1>@0@A", i32 1)
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"?bump@L@?1???R<lambda_1>@h2@@QEBA@H@Z@QEBAHXZ"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v20 = alloca i8, align 1
  store i8 %a0, ptr %v20, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call i32 @"lambda.2"(ptr @"?h4@@3V<lambda_1>@0@A", i32 1)
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"?bump@L@?1???$?RH@<lambda_1>@h4@@QEBA@H@Z@QEBAHXZ"(ptr %m0)
  %t2 = call i32 @"lambda.3"(ptr @"?h4@@3V<lambda_1>@0@A", i8 99)
  store i32 %t2, ptr %m1, align 4
  %t3 = call i32 @"?bump@L@?1???$?RD@<lambda_1>@h4@@QEBA@D@Z@QEBAHXZ"(ptr %m1)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca i32, align 4
  store i32 0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_2@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v58, align 4
  %t4 = load i32, ptr %v58, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_4@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v58, align 4
  %t8 = load i32, ptr %v58, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_5@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v58, align 4
  %t12 = load i32, ptr %v58, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_6@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v58, align 4
  %t16 = load i32, ptr %v58, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_9@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v58, align 4
  %t20 = load i32, ptr %v58, align 4
  %t21 = and i32 %t20, 2147483647
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"?bump@L@?1???R<lambda_1>@h2@@QEBA@H@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sv@?1???R<lambda_1>@h2@@QEBA@H@Z@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sv@?1???R<lambda_1>@h2@@QEBA@H@Z@4HA", align 4
  %t4 = load i32, ptr @"?sv@?1???R<lambda_1>@h2@@QEBA@H@Z@4HA", align 4
  ret i32 %t4
}

$"?bump@L@?1???R<lambda_1>@h2@@QEBA@H@Z@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bump@L@?1???$?RH@<lambda_1>@h4@@QEBA@H@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sv@?1???$?RH@<lambda_1>@h4@@QEBA@H@Z@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sv@?1???$?RH@<lambda_1>@h4@@QEBA@H@Z@4HA", align 4
  %t4 = load i32, ptr @"?sv@?1???$?RH@<lambda_1>@h4@@QEBA@H@Z@4HA", align 4
  ret i32 %t4
}

$"?bump@L@?1???$?RH@<lambda_1>@h4@@QEBA@H@Z@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bump@L@?1???$?RD@<lambda_1>@h4@@QEBA@D@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sv@?1???$?RD@<lambda_1>@h4@@QEBA@D@Z@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sv@?1???$?RD@<lambda_1>@h4@@QEBA@D@Z@4HA", align 4
  %t4 = load i32, ptr @"?sv@?1???$?RD@<lambda_1>@h4@@QEBA@D@Z@4HA", align 4
  ret i32 %t4
}

$"?bump@L@?1???$?RD@<lambda_1>@h4@@QEBA@D@Z@QEBAHXZ" = comdat any

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i8 @"??$f5@H@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$f5@H@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local i8 @"??$f6@H@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$f6@H@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local i8 @"??$f9@H@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$f9@H@@YA?A_PXZ" = comdat any

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f9@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f9@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?bump@L@?1???R<lambda_1>@?1???$f5@H@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sv@?1???R<lambda_1>@?1???$f5@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sv@?1???R<lambda_1>@?1???$f5@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  %t4 = load i32, ptr @"?sv@?1???R<lambda_1>@?1???$f5@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  ret i32 %t4
}

$"?bump@L@?1???R<lambda_1>@?1???$f5@H@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ" = comdat any

define internal i32 @"lambda.9"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca i8, align 1
  store i8 %a0, ptr %v30, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i8 @"??$f5@D@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$f5@D@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local i32 @"?bump@L@?1???$?RH@<lambda_1>@?1???$f6@H@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f6@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f6@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  %t4 = load i32, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f6@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  ret i32 %t4
}

$"?bump@L@?1???$?RH@<lambda_1>@?1???$f6@H@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ" = comdat any

define linkonce_odr dso_local i8 @"??$f6@D@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$f6@D@@YA?A_PXZ" = comdat any

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f9@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f9@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  %t4 = load i32, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f9@H@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?bump@L@?1???$?RH@<lambda_1>@?1???$f9@H@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.11"(ptr %m0)
  ret i32 %t1
}

$"?bump@L@?1???$?RH@<lambda_1>@?1???$f9@H@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ" = comdat any

define linkonce_odr dso_local i8 @"??$f9@D@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$f9@D@@YA?A_PXZ" = comdat any

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %t0 = call i8 @"??$f5@H@@YA?A_PXZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"lambda.4"(ptr %m0, i32 1)
  store i32 %t1, ptr %m1, align 4
  %t2 = call i32 @"?bump@L@?1???R<lambda_1>@?1???$f5@H@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ"(ptr %m1)
  %t3 = call i8 @"??$f5@D@@YA?A_PXZ"()
  store i8 %t3, ptr %m2, align 1
  %t4 = trunc i32 2 to i8
  %t5 = call i32 @"lambda.9"(ptr %m2, i8 %t4)
  store i32 %t5, ptr %m3, align 4
  %t6 = call i32 @"?bump@L@?1???R<lambda_1>@?1???$f5@D@@YA?A_PXZ@QEBA@D@Z@QEBAHXZ"(ptr %m3)
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define internal i32 @"lambda.14"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v40 = alloca i8, align 1
  store i8 %a0, ptr %v40, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %t0 = call i8 @"??$f6@H@@YA?A_PXZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"lambda.7"(ptr %m0, i32 1)
  store i32 %t1, ptr %m1, align 4
  %t2 = call i32 @"?bump@L@?1???$?RH@<lambda_1>@?1???$f6@H@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ"(ptr %m1)
  %t3 = call i8 @"??$f6@D@@YA?A_PXZ"()
  store i8 %t3, ptr %m2, align 1
  %t4 = call i32 @"lambda.13"(ptr %m2, i32 2)
  store i32 %t4, ptr %m3, align 4
  %t5 = call i32 @"?bump@L@?1???$?RH@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ"(ptr %m3)
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i8 @"??$f6@D@@YA?A_PXZ"()
  store i8 %t7, ptr %m4, align 1
  %t8 = call i32 @"lambda.14"(ptr %m4, i8 99)
  store i32 %t8, ptr %m5, align 4
  %t9 = call i32 @"?bump@L@?1???$?RD@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@D@Z@QEBAHXZ"(ptr %m5)
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define internal i32 @"lambda.15"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v50 = alloca i8, align 1
  store i8 %a0, ptr %v50, align 1
  %t0 = load i8, ptr @"?sv@?1???$?RD@<lambda_1>@?1???$f9@D@@YA?A_PXZ@QEBA@D@Z@4DA", align 1
  %t1 = sext i8 %t0 to i32
  %t2 = add nsw i32 %t1, 2
  %t3 = trunc i32 %t2 to i8
  store i8 %t3, ptr @"?sv@?1???$?RD@<lambda_1>@?1???$f9@D@@YA?A_PXZ@QEBA@D@Z@4DA", align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %t0 = call i8 @"??$f9@H@@YA?A_PXZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"lambda.8"(ptr %m0, i32 1)
  store i32 %t1, ptr %m1, align 4
  %t2 = call i32 @"?bump@L@?1???$?RH@<lambda_1>@?1???$f9@H@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ"(ptr %m1)
  %t3 = call i8 @"??$f9@D@@YA?A_PXZ"()
  store i8 %t3, ptr %m2, align 1
  %t4 = call i32 @"lambda.15"(ptr %m2, i8 99)
  store i32 %t4, ptr %m3, align 4
  %t5 = call i32 @"?bump@L@?1???$?RD@<lambda_1>@?1???$f9@D@@YA?A_PXZ@QEBA@D@Z@QEBAHXZ"(ptr %m3)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?bump@L@?1???R<lambda_1>@?1???$f5@D@@YA?A_PXZ@QEBA@D@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sv@?1???R<lambda_1>@?1???$f5@D@@YA?A_PXZ@QEBA@D@Z@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sv@?1???R<lambda_1>@?1???$f5@D@@YA?A_PXZ@QEBA@D@Z@4HA", align 4
  %t4 = load i32, ptr @"?sv@?1???R<lambda_1>@?1???$f5@D@@YA?A_PXZ@QEBA@D@Z@4HA", align 4
  ret i32 %t4
}

$"?bump@L@?1???R<lambda_1>@?1???$f5@D@@YA?A_PXZ@QEBA@D@Z@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bump@L@?1???$?RH@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  %t4 = load i32, ptr @"?sv@?1???$?RH@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@H@Z@4HA", align 4
  ret i32 %t4
}

$"?bump@L@?1???$?RH@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@H@Z@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bump@L@?1???$?RD@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@D@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?sv@?1???$?RD@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@D@Z@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sv@?1???$?RD@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@D@Z@4HA", align 4
  %t4 = load i32, ptr @"?sv@?1???$?RD@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@D@Z@4HA", align 4
  ret i32 %t4
}

$"?bump@L@?1???$?RD@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@D@Z@QEBAHXZ" = comdat any

define internal i8 @"lambda.16"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i8, ptr @"?sv@?1???$?RD@<lambda_1>@?1???$f9@D@@YA?A_PXZ@QEBA@D@Z@4DA", align 1
  %t3 = sext i8 %t2 to i32
  %t4 = add nsw i32 %t3, %t1
  %t5 = trunc i32 %t4 to i8
  store i8 %t5, ptr @"?sv@?1???$?RD@<lambda_1>@?1???$f9@D@@YA?A_PXZ@QEBA@D@Z@4DA", align 1
  %t6 = load i8, ptr @"?sv@?1???$?RD@<lambda_1>@?1???$f9@D@@YA?A_PXZ@QEBA@D@Z@4DA", align 1
  ret i8 %t6
}

define linkonce_odr dso_local i32 @"?bump@L@?1???$?RD@<lambda_1>@?1???$f9@D@@YA?A_PXZ@QEBA@D@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i8 @"lambda.16"(ptr %m0)
  %t2 = sext i8 %t1 to i32
  ret i32 %t2
}

$"?bump@L@?1???$?RD@<lambda_1>@?1???$f9@D@@YA?A_PXZ@QEBA@D@Z@QEBAHXZ" = comdat any

$"?sv@?1???R<lambda_1>@h2@@QEBA@H@Z@4HA" = comdat any

@"?sv@?1???R<lambda_1>@h2@@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?sv@?1???$?RH@<lambda_1>@h4@@QEBA@H@Z@4HA" = comdat any

@"?sv@?1???$?RH@<lambda_1>@h4@@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?sv@?1???$?RD@<lambda_1>@h4@@QEBA@D@Z@4HA" = comdat any

@"?sv@?1???$?RD@<lambda_1>@h4@@QEBA@D@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?sv@?1???R<lambda_1>@?1???$f5@H@@YA?A_PXZ@QEBA@H@Z@4HA" = comdat any

@"?sv@?1???R<lambda_1>@?1???$f5@H@@YA?A_PXZ@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?sv@?1???$?RH@<lambda_1>@?1???$f6@H@@YA?A_PXZ@QEBA@H@Z@4HA" = comdat any

@"?sv@?1???$?RH@<lambda_1>@?1???$f6@H@@YA?A_PXZ@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?sv@?1???$?RH@<lambda_1>@?1???$f9@H@@YA?A_PXZ@QEBA@H@Z@4HA" = comdat any

@"?sv@?1???$?RH@<lambda_1>@?1???$f9@H@@YA?A_PXZ@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?sv@?1???R<lambda_1>@?1???$f5@D@@YA?A_PXZ@QEBA@D@Z@4HA" = comdat any

@"?sv@?1???R<lambda_1>@?1???$f5@D@@YA?A_PXZ@QEBA@D@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?sv@?1???$?RH@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@H@Z@4HA" = comdat any

@"?sv@?1???$?RH@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?sv@?1???$?RD@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@D@Z@4HA" = comdat any

@"?sv@?1???$?RD@<lambda_1>@?1???$f6@D@@YA?A_PXZ@QEBA@D@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?sv@?1???$?RD@<lambda_1>@?1???$f9@D@@YA?A_PXZ@QEBA@D@Z@4DA" = comdat any

@"?sv@?1???$?RD@<lambda_1>@?1???$f9@D@@YA?A_PXZ@QEBA@D@Z@4DA" = linkonce_odr dso_local global i8 3, comdat, align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

