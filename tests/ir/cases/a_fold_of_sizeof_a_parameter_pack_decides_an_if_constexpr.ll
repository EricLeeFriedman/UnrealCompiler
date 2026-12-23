target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.2"(ptr %closure, i8 %a0) {
L0:
  %v29 = alloca i8, align 1
  %v25 = alloca i32, align 4
  store i8 %a0, ptr %v29, align 1
  %t0 = trunc i64 1 to i32
  %t1 = add nsw i32 0, %t0
  store i32 %t1, ptr %v25, align 4
  %t2 = load i32, ptr %v25, align 4
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure, double %a0, i8 %a1) {
L0:
  %v29 = alloca double, align 8
  %v30 = alloca i8, align 1
  %v25 = alloca i32, align 4
  store double %a0, ptr %v29, align 8
  store i8 %a1, ptr %v30, align 1
  %t0 = trunc i64 8 to i32
  %t1 = add nsw i32 0, %t0
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v25, align 4
  %t4 = load i32, ptr %v25, align 4
  %t5 = add nsw i32 100, %t4
  ret i32 %t5
}

define internal i32 @"lambda.4"(ptr %closure, i8 %a0) {
L0:
  %v29 = alloca i8, align 1
  store i8 %a0, ptr %v29, align 1
  ret i32 3
}

define internal i32 @"lambda.5"(ptr %closure, double %a0, i8 %a1) {
L0:
  %v29 = alloca double, align 8
  %v30 = alloca i8, align 1
  store double %a0, ptr %v29, align 8
  store i8 %a1, ptr %v30, align 1
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v22 = alloca [3 x i32], align 4
  %v23 = alloca [1 x i8], align 1
  %v26 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 12, i1 false)
  store i32 1, ptr %v22, align 4
  %t0 = getelementptr inbounds i8, ptr %v22, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v22, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m1, i64 1, i1 false)
  %t2 = call i32 @"lambda.2"(ptr %v23, i8 97)
  %t3 = call i32 @"lambda.3"(ptr %v23, double 0x3FF0000000000000, i8 98)
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"lambda.4"(ptr %v26, i8 97)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"lambda.5"(ptr %v26, double 0x3FF0000000000000, i8 98)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$by_value@D@@YAHD@Z"(i8 97)
  %t13 = mul nsw i32 %t12, 10000
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"??$by_value@ND@@YAHND@Z"(double 0x3FF0000000000000, i8 98)
  %t16 = mul nsw i32 %t15, 100000
  %t17 = add nsw i32 %t14, %t16
  store i8 97, ptr %m2, align 1
  %t18 = call i32 @"??$by_reference@DAEAY02H@@YAH$$QEADAEAY02H@Z"(ptr %m2, ptr %v22)
  %t19 = mul nsw i32 %t18, 1000000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??$by_value@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v29 = alloca i8, align 1
  store i8 %a0, ptr %v29, align 1
  ret i32 0
}

$"??$by_value@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_value@ND@@YAHND@Z"(double %a0, i8 %a1) comdat {
L0:
  %v29 = alloca double, align 8
  %v30 = alloca i8, align 1
  store double %a0, ptr %v29, align 8
  store i8 %a1, ptr %v30, align 1
  ret i32 1
}

$"??$by_value@ND@@YAHND@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_reference@DAEAY02H@@YAH$$QEADAEAY02H@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v20 = alloca [2 x i32], align 4
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = trunc i64 1 to i32
  %t1 = add nsw i32 0, %t0
  %t2 = trunc i64 12 to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v19, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 8, i1 false)
  %t4 = trunc i64 1 to i32
  store i32 %t4, ptr %v20, align 4
  %t5 = getelementptr inbounds i8, ptr %v20, i64 4
  %t6 = trunc i64 12 to i32
  store i32 %t6, ptr %t5, align 4
  %t7 = load i32, ptr %v19, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v20, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

$"??$by_reference@DAEAY02H@@YAH$$QEADAEAY02H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

