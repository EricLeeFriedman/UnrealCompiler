target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?call@?$S@H@n0@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?call@?$S@H@n1@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?call@?$S@H@n2@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?call@?$S@H@n3@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?call@?$S@H@n4@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?call@?$S@H@n5@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?call@?$S@H@n6@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?call@S@n7@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?call@?$S@H@n8@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"??$call@H@S@n9@@QEBAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t2 = call i32 @"??$call2@H@S@n9@@QEAAHXZ"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"??$call@H@S@n10@@QEBAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 100
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t2 = call i32 @"??$call3@H@S@n10@@QEBAHXZ"(ptr %m1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t5 = call i32 @"??$call4@H@S@n10@@QEBAHXZ"(ptr %m2)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v119 = alloca i32, align 4
  store i32 7, ptr %v119, align 4
  %t0 = load i32, ptr %v119, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v119, align 4
  %t4 = load i32, ptr %v119, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v119, align 4
  %t8 = load i32, ptr %v119, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v119, align 4
  %t12 = load i32, ptr %v119, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v119, align 4
  %t16 = load i32, ptr %v119, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v119, align 4
  %t20 = load i32, ptr %v119, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v119, align 4
  %t24 = load i32, ptr %v119, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v119, align 4
  %t28 = load i32, ptr %v119, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v119, align 4
  %t32 = load i32, ptr %v119, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v119, align 4
  %t36 = load i32, ptr %v119, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v119, align 4
  %t40 = load i32, ptr %v119, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v119, align 4
  %t44 = load i32, ptr %v119, align 4
  ret i32 %t44
}

define linkonce_odr dso_local i32 @"?call@?$S@H@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"?call@?$S@H@n0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@?$S@H@n1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"?call@?$S@H@n1@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@?$S@H@n2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"?call@?$S@H@n2@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@?$S@H@n3@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"?call@?$S@H@n3@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@?$S@H@n4@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"?call@?$S@H@n4@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@?$S@H@n5@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"?call@?$S@H@n5@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@?$S@H@n6@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"?call@?$S@H@n6@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@S@n7@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 1, %t2
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = sext i32 %t5 to i64
  %t7 = add i64 %t3, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 1000
  %t10 = sext i32 %t9 to i64
  %t11 = add i64 %t7, %t10
  %t12 = trunc i64 %t11 to i32
  ret i32 %t12
}

$"?call@S@n7@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@?$S@H@n8@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"?call@?$S@H@n8@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@H@S@n9@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$call@H@S@n9@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call2@H@S@n9@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 4
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$call2@H@S@n9@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@H@S@n10@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??$call@H@S@n10@@QEBAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$call3@H@S@n10@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v116 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v116, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %v116)
  ret i32 %t1
}

$"??$call3@H@S@n10@@QEBAHXZ" = comdat any

define internal zeroext i1 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

define internal zeroext i1 @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

define linkonce_odr dso_local i32 @"??$call4@H@S@n10@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  %t1 = call zeroext i1 @"lambda.1"(ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t2, i64 4, i1 false)
  %t3 = call zeroext i1 @"lambda.2"(ptr %m1)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

$"??$call4@H@S@n10@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

