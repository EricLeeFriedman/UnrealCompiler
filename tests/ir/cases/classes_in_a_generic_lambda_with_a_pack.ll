target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v139 = alloca i32, align 4
  store i32 7, ptr %v139, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v139, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v139, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v139, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v139, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v139, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v139, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v139, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v139, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v139, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v139, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v139, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v139, align 4
  %t18 = call i32 @"?t11@n0@@YAHXZ"()
  %t19 = load i32, ptr %v139, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v139, align 4
  %t21 = call i32 @"?t12@n0@@YAHXZ"()
  %t22 = load i32, ptr %v139, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v139, align 4
  %t24 = call i32 @"?t13@n0@@YAHXZ"()
  %t25 = load i32, ptr %v139, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v139, align 4
  %t27 = call i32 @"?t14@n0@@YAHXZ"()
  %t28 = load i32, ptr %v139, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v139, align 4
  %t30 = call i32 @"?t15@n0@@YAHXZ"()
  %t31 = load i32, ptr %v139, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v139, align 4
  %t33 = call i32 @"?t16@n0@@YAHXZ"()
  %t34 = load i32, ptr %v139, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v139, align 4
  %t36 = load i32, ptr %v139, align 4
  %t37 = and i32 %t36, 2147483647
  ret i32 %t37
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0, i32 %a1) {
L0:
  %v141 = alloca i8, align 1
  %v142 = alloca i32, align 4
  store i8 %a0, ptr %v141, align 1
  store i32 %a1, ptr %v142, align 4
  ret i32 5
}

define internal i32 @"lambda.2"(ptr %closure, double %a0) {
L0:
  %v141 = alloca double, align 8
  store double %a0, ptr %v141, align 8
  ret i32 8
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v22, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v22, i8 97, i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.2"(ptr %v22, double 0x3FF8000000000000)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v135 = alloca i32, align 4
  %v136 = alloca i32, align 4
  store i32 %a0, ptr %v135, align 4
  store i32 %a1, ptr %v136, align 4
  %t0 = load i32, ptr %v135, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v136, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure, i16 %a0, float %a1) {
L0:
  %v141 = alloca i16, align 2
  %v142 = alloca float, align 4
  store i16 %a0, ptr %v141, align 2
  store float %a1, ptr %v142, align 4
  %t0 = call i32 @"?f@S@?1???$?RFM@<lambda_1>@?1??t2@?A0x74C3D617@n0@@YAHXZ@QEBA@FM@Z@SAHPEAFPEAM@Z"(ptr %v141, ptr %v142)
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %t0 = call i32 @"?f@S@?1???$?R$$V@<lambda_1>@?1??t2@?A0x74C3D617@n0@@YAHXZ@QEBA@XZ@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  %t0 = trunc i32 1 to i16
  %t1 = call i32 @"lambda.4"(ptr %v27, i16 %t0, float 0x4004000000000000)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"lambda.5"(ptr %v27)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.7"(ptr %closure, i64 %a0, i64 %a1, i32 %a2) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  %v141 = alloca [8 x i8], align 4
  %v142 = alloca i32, align 4
  store i64 %a0, ptr %v35, align 4
  store i64 %a1, ptr %v141, align 4
  store i32 %a2, ptr %v142, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v35, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v35, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 4
  %t2 = call i32 @"?g@S@?1???$?RUP@n0@@H@<lambda_1>@?1??t3@?A0x74C3D617@n0@@YAHXZ@QEBA@UP@4@0H@Z@QEAAH0@Z"(ptr %m0, i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure, i64 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v35, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v35, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 4
  %t2 = call i32 @"?g@S@?1???$?R$$V@<lambda_1>@?1??t3@?A0x74C3D617@n0@@YAHXZ@QEBA@UP@4@@Z@QEAAH0@Z"(ptr %m0, i64 %t1)
  ret i32 %t2
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %v34 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 3, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = load i64, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t2 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = load i64, ptr %m2, align 4
  %t4 = call i32 @"lambda.7"(ptr %v34, i64 %t3, i64 %t1, i32 5)
  %t5 = mul nsw i32 %t4, 100
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 5, ptr %m3, align 4
  %t6 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 6, ptr %t6, align 4
  %t7 = load i64, ptr %m3, align 4
  %t8 = call i32 @"lambda.8"(ptr %v34, i64 %t7)
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define internal i32 @"lambda.10"(ptr %closure, i8 %a0, i32 %a1) {
L0:
  %v141 = alloca i8, align 1
  %v142 = alloca i32, align 4
  %v49 = alloca [8 x i8], align 4
  store i8 %a0, ptr %v141, align 1
  store i32 %a1, ptr %v142, align 4
  %t0 = getelementptr inbounds i8, ptr %v49, i64 1
  %t1 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?g@S@?1???$?RDH@<lambda_1>@?1??t4@?A0x74C3D617@n0@@YAHXZ@QEBA@DH@Z@QEAAHXZ"(ptr %v49)
  ret i32 %t2
}

define internal i32 @"lambda.11"(ptr %closure, double %a0) {
L0:
  %v141 = alloca double, align 8
  %v49 = alloca [4 x i8], align 4
  store double %a0, ptr %v141, align 8
  store i32 3, ptr %v49, align 4
  %t0 = call i32 @"?g@S@?1???$?RN@<lambda_1>@?1??t4@?A0x74C3D617@n0@@YAHXZ@QEBA@N@Z@QEAAHXZ"(ptr %v49)
  ret i32 %t0
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v43, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.10"(ptr %v43, i8 97, i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.11"(ptr %v43, double 0x3FF8000000000000)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.13"(ptr %closure, i8 %a0, i32 %a1) {
L0:
  %v141 = alloca i8, align 1
  %v142 = alloca i32, align 4
  store i8 %a0, ptr %v141, align 1
  store i32 %a1, ptr %v142, align 4
  %t0 = trunc i64 48 to i32
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

define internal i32 @"lambda.14"(ptr %closure, double %a0) {
L0:
  %v141 = alloca double, align 8
  store double %a0, ptr %v141, align 8
  %t0 = trunc i64 40 to i32
  %t1 = add nsw i32 %t0, 9
  ret i32 %t1
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v51, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.13"(ptr %v51, i8 97, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.14"(ptr %v51, double 0x3FF8000000000000)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.16"(ptr %closure, i64 %a0) {
L0:
  %v61 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v61, align 4
  %t0 = zext i16 9 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 9 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.17"(ptr %closure, double %a0) {
L0:
  %v61 = alloca double, align 8
  store double %a0, ptr %v61, align 8
  %t0 = zext i16 9 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 9 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v60, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load i64, ptr %m1, align 4
  %t2 = call i32 @"lambda.16"(ptr %v60, i64 %t1)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = call i32 @"lambda.17"(ptr %v60, double 0x3FF8000000000000)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"?t11@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$u1@H@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define internal i32 @"?t12@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$u2@H@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define internal i32 @"?t13@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$u3@H@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define internal i32 @"?t14@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$u4@H@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define internal i32 @"?t15@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$u5@H@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define internal i32 @"?t16@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$u6@H@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?f@S@?1???$?RFM@<lambda_1>@?1??t2@?A0x74C3D617@n0@@YAHXZ@QEBA@FM@Z@SAHPEAFPEAM@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  store ptr %a0, ptr %v141, align 8
  store ptr %a1, ptr %v142, align 8
  %t0 = load ptr, ptr %v141, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = load ptr, ptr %v142, align 8
  %t5 = load float, ptr %t4, align 4
  %t6 = fptosi float %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?f@S@?1???$?RFM@<lambda_1>@?1??t2@?A0x74C3D617@n0@@YAHXZ@QEBA@FM@Z@SAHPEAFPEAM@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@S@?1???$?R$$V@<lambda_1>@?1??t2@?A0x74C3D617@n0@@YAHXZ@QEBA@XZ@SAHXZ"() comdat {
L0:
  ret i32 0
}

$"?f@S@?1???$?R$$V@<lambda_1>@?1??t2@?A0x74C3D617@n0@@YAHXZ@QEBA@XZ@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@S@?1???$?RUP@n0@@H@<lambda_1>@?1??t3@?A0x74C3D617@n0@@YAHXZ@QEBA@UP@4@0H@Z@QEAAH0@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %v40, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?g@S@?1???$?RUP@n0@@H@<lambda_1>@?1??t3@?A0x74C3D617@n0@@YAHXZ@QEBA@UP@4@0H@Z@QEAAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@S@?1???$?R$$V@<lambda_1>@?1??t3@?A0x74C3D617@n0@@YAHXZ@QEBA@UP@4@@Z@QEAAH0@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %v40, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?g@S@?1???$?R$$V@<lambda_1>@?1??t3@?A0x74C3D617@n0@@YAHXZ@QEBA@UP@4@@Z@QEAAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@S@?1???$?RDH@<lambda_1>@?1??t4@?A0x74C3D617@n0@@YAHXZ@QEBA@DH@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call i32 @"?w@?$Tag@D@n0@@SAHXZ"()
  %t3 = load i32, ptr %t1, align 4
  %t4 = add nsw i32 %t3, %t2
  %t5 = call i32 @"?w@?$Tag@H@n0@@SAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"?g@S@?1???$?RDH@<lambda_1>@?1??t4@?A0x74C3D617@n0@@YAHXZ@QEBA@DH@Z@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@S@?1???$?RN@<lambda_1>@?1??t4@?A0x74C3D617@n0@@YAHXZ@QEBA@N@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?w@?$Tag@N@n0@@SAHXZ"()
  %t2 = load i32, ptr %t0, align 4
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"?g@S@?1???$?RN@<lambda_1>@?1??t4@?A0x74C3D617@n0@@YAHXZ@QEBA@N@Z@QEAAHXZ" = comdat any

define internal i32 @"lambda.19"(ptr %closure, i1 zeroext %a0) {
L0:
  %v73 = alloca i8, align 1
  %v77 = alloca i16, align 2
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v73, align 1
  store i16 2, ptr %v77, align 2
  %t1 = load i16, ptr %v77, align 2
  %t2 = zext i16 %t1 to i32
  ret i32 %t2
}

define internal i32 @"lambda.20"(ptr %closure, i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  %v77 = alloca i16, align 2
  store i32 %a0, ptr %v73, align 4
  store i16 5, ptr %v77, align 2
  %t0 = load i16, ptr %v77, align 2
  %t1 = zext i16 %t0 to i32
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$u1@H@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v69 = alloca i32, align 4
  %v72 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v72, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.19"(ptr %v72, i1 zeroext true)
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v69, align 4
  %t3 = call i32 @"lambda.20"(ptr %v72, i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$u1@H@n0@@YAHH@Z" = comdat any

define internal i32 @"lambda.22"(ptr %closure, i1 zeroext %a0) {
L0:
  %v84 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v84, align 1
  ret i32 2
}

define internal i32 @"lambda.23"(ptr %closure, i32 %a0) {
L0:
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v84, align 4
  ret i32 5
}

define linkonce_odr dso_local i32 @"??$u2@H@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v80 = alloca i32, align 4
  %v83 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v80, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v83, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.22"(ptr %v83, i1 zeroext true)
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v80, align 4
  %t3 = call i32 @"lambda.23"(ptr %v83, i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$u2@H@n0@@YAHH@Z" = comdat any

define internal i32 @"lambda.25"(ptr %closure, i1 zeroext %a0) {
L0:
  %v94 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v94, align 1
  ret i32 2
}

define internal i32 @"lambda.26"(ptr %closure, i32 %a0) {
L0:
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  ret i32 5
}

define linkonce_odr dso_local i32 @"??$u3@H@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v90 = alloca i32, align 4
  %v93 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v90, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v93, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.25"(ptr %v93, i1 zeroext true)
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v90, align 4
  %t3 = call i32 @"lambda.26"(ptr %v93, i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$u3@H@n0@@YAHH@Z" = comdat any

define internal i32 @"lambda.28"(ptr %closure, i1 zeroext %a0) {
L0:
  %v104 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v104, align 1
  %t1 = trunc i64 8 to i32
  ret i32 %t1
}

define internal i32 @"lambda.29"(ptr %closure, i32 %a0) {
L0:
  %v104 = alloca i32, align 4
  store i32 %a0, ptr %v104, align 4
  %t0 = trunc i64 20 to i32
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$u4@H@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v100 = alloca i32, align 4
  %v103 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v100, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v103, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.28"(ptr %v103, i1 zeroext true)
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v100, align 4
  %t3 = call i32 @"lambda.29"(ptr %v103, i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$u4@H@n0@@YAHH@Z" = comdat any

define internal i32 @"lambda.31"(ptr %closure, i1 zeroext %a0) {
L0:
  %v117 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v117, align 1
  ret i32 4
}

define internal i32 @"lambda.32"(ptr %closure, i32 %a0) {
L0:
  %v117 = alloca i32, align 4
  store i32 %a0, ptr %v117, align 4
  ret i32 4
}

define linkonce_odr dso_local i32 @"??$u5@H@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v113 = alloca i32, align 4
  %v116 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v113, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v116, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.31"(ptr %v116, i1 zeroext true)
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v113, align 4
  %t3 = call i32 @"lambda.32"(ptr %v116, i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$u5@H@n0@@YAHH@Z" = comdat any

define internal i32 @"lambda.34"(ptr %closure, i1 zeroext %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v127 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v127, align 1
  %t1 = call i32 @"?f@S@?1???$?R_N@<lambda_1>@?1???$u6@H@n0@@YAHH@Z@QEBA@_N@Z@QEAAHXZ"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.35"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v127 = alloca i32, align 4
  store i32 %a0, ptr %v127, align 4
  %t0 = call i32 @"?f@S@?1???$?RH@<lambda_1>@?1???$u6@H@n0@@YAHH@Z@QEBA@H@Z@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$u6@H@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v123 = alloca i32, align 4
  %v126 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v123, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v126, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.34"(ptr %v126, i1 zeroext true)
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v123, align 4
  %t3 = call i32 @"lambda.35"(ptr %v126, i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$u6@H@n0@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?w@?$Tag@D@n0@@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"?w@?$Tag@D@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?w@?$Tag@H@n0@@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"?w@?$Tag@H@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?w@?$Tag@N@n0@@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?w@?$Tag@N@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@S@?1???$?R_N@<lambda_1>@?1???$u6@H@n0@@YAHH@Z@QEBA@_N@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?f@S@?1???$?R_N@<lambda_1>@?1???$u6@H@n0@@YAHH@Z@QEBA@_N@Z@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@S@?1???$?RH@<lambda_1>@?1???$u6@H@n0@@YAHH@Z@QEBA@H@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 8
}

$"?f@S@?1???$?RH@<lambda_1>@?1???$u6@H@n0@@YAHH@Z@QEBA@H@Z@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

