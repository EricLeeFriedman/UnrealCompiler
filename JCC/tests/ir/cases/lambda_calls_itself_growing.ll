target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$a@H@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0, i8 %a1, i32 %a2, double %a3, double %a4) {
L0:
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  %v56 = alloca double, align 8
  %v57 = alloca double, align 8
  store i8 %a0, ptr %v30, align 1
  store i8 %a1, ptr %v31, align 1
  store i32 %a2, ptr %v55, align 4
  store double %a3, ptr %v56, align 8
  store double %a4, ptr %v57, align 8
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure, i8 %a0, i8 %a1, i32 %a2, double %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  %v56 = alloca double, align 8
  store i8 %a0, ptr %v30, align 1
  store i8 %a1, ptr %v31, align 1
  store i32 %a2, ptr %v55, align 4
  store double %a3, ptr %v56, align 8
  %t0 = load double, ptr %v56, align 8
  %t1 = load i32, ptr %v55, align 4
  %t2 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v30, i64 1, i1 false)
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"lambda.3"(ptr %v30, i8 %t3, i8 %t2, i32 %t1, double %t0, double 0x3FF0000000000000)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 1
  ret i32 %t6
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0, i8 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  store i8 %a0, ptr %v30, align 1
  store i8 %a1, ptr %v31, align 1
  store i32 %a2, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v30, i64 1, i1 false)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i32 @"lambda.2"(ptr %v30, i8 %t2, i8 %t1, i32 %t0, double 0x3FF0000000000000)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 2
  ret i32 %t5
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v27, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.1"(ptr %v27, i8 %t1, i8 %t0, i32 7)
  ret i32 %t2
}

define internal i32 @"lambda.7"(ptr %closure, i8 %a0, i8 %a1, i32 %a2, double %a3) {
L0:
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  %v56 = alloca double, align 8
  store i8 %a0, ptr %v37, align 1
  store i8 %a1, ptr %v38, align 1
  store i32 %a2, ptr %v55, align 4
  store double %a3, ptr %v56, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure, i8 %a0, i8 %a1, i32 %a2, double %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  %v56 = alloca double, align 8
  store i8 %a0, ptr %v37, align 1
  store i8 %a1, ptr %v38, align 1
  store i32 %a2, ptr %v55, align 4
  store double %a3, ptr %v56, align 8
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v37, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.7"(ptr %v37, i8 %t1, i8 %t0, i32 1, double 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define internal i32 @"lambda.5"(ptr %closure, i8 %a0, i8 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  store i8 %a0, ptr %v37, align 1
  store i8 %a1, ptr %v38, align 1
  store i32 %a2, ptr %v55, align 4
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v37, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.6"(ptr %v37, i8 %t1, i8 %t0, i32 1, double 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  ret i32 %t4
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v34, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.5"(ptr %v34, i8 %t1, i8 %t0, i32 7)
  ret i32 %t2
}

define internal i32 @"lambda.11"(ptr %closure, i8 %a0, i8 %a1, i32 %a2, double %a3, double %a4) {
L0:
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  %v56 = alloca double, align 8
  %v57 = alloca double, align 8
  store i8 %a0, ptr %v42, align 1
  store i8 %a1, ptr %v43, align 1
  store i32 %a2, ptr %v55, align 4
  store double %a3, ptr %v56, align 8
  store double %a4, ptr %v57, align 8
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

define internal i32 @"lambda.10"(ptr %closure, i8 %a0, i8 %a1, i32 %a2, double %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  %v56 = alloca double, align 8
  store i8 %a0, ptr %v42, align 1
  store i8 %a1, ptr %v43, align 1
  store i32 %a2, ptr %v55, align 4
  store double %a3, ptr %v56, align 8
  %t0 = load double, ptr %v56, align 8
  %t1 = load i32, ptr %v55, align 4
  %t2 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v42, i64 1, i1 false)
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"lambda.11"(ptr %v42, i8 %t3, i8 %t2, i32 %t1, double %t0, double 0x3FF0000000000000)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 1
  ret i32 %t6
}

define internal i32 @"lambda.9"(ptr %closure, i8 %a0, i8 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  store i8 %a0, ptr %v42, align 1
  store i8 %a1, ptr %v43, align 1
  store i32 %a2, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v42, i64 1, i1 false)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i32 @"lambda.10"(ptr %v42, i8 %t2, i8 %t1, i32 %t0, double 0x3FF0000000000000)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 2
  ret i32 %t5
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v41, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.9"(ptr %v41, i8 %t1, i8 %t0, i32 7)
  ret i32 %t2
}

define internal i32 @"lambda.15"(ptr %closure, i8 %a0, i8 %a1, i8 %a2) {
L0:
  %v49 = alloca [1 x i8], align 1
  %v50 = alloca [1 x i8], align 1
  %v55 = alloca i8, align 1
  store i8 %a0, ptr %v49, align 1
  store i8 %a1, ptr %v50, align 1
  store i8 %a2, ptr %v55, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define internal i32 @"lambda.14"(ptr %closure, i8 %a0, i8 %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  %v50 = alloca [1 x i8], align 1
  %v55 = alloca i8, align 1
  store i8 %a0, ptr %v49, align 1
  store i8 %a1, ptr %v50, align 1
  store i8 %a2, ptr %v55, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v49, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.15"(ptr %v49, i8 %t1, i8 %t0, i8 97)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define internal i32 @"lambda.13"(ptr %closure, i8 %a0, i8 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  %v50 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  store i8 %a0, ptr %v49, align 1
  store i8 %a1, ptr %v50, align 1
  store i32 %a2, ptr %v55, align 4
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v49, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.14"(ptr %v49, i8 %t1, i8 %t0, i8 97)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  ret i32 %t4
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v46 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v46, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v46, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.13"(ptr %v46, i8 %t1, i8 %t0, i32 7)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca i32, align 4
  store i32 0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v53, align 4
  %t4 = load i32, ptr %v53, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v53, align 4
  %t8 = load i32, ptr %v53, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v53, align 4
  %t12 = load i32, ptr %v53, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v53, align 4
  %t16 = load i32, ptr %v53, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v53, align 4
  %t20 = load i32, ptr %v53, align 4
  %t21 = and i32 %t20, 2147483647
  ret i32 %t21
}

define internal i32 @"lambda.19"(ptr %closure, i8 %a0, i8 %a1, i8 %a2, i8 %a3, double %a4) {
L0:
  %v22 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  %v55 = alloca i8, align 1
  %v56 = alloca i8, align 1
  %v57 = alloca double, align 8
  store i8 %a0, ptr %v22, align 1
  store i8 %a1, ptr %v23, align 1
  store i8 %a2, ptr %v55, align 1
  store i8 %a3, ptr %v56, align 1
  store double %a4, ptr %v57, align 8
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

define internal i32 @"lambda.18"(ptr %closure, i8 %a0, i8 %a1, i8 %a2, double %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  %v55 = alloca i8, align 1
  %v56 = alloca double, align 8
  store i8 %a0, ptr %v22, align 1
  store i8 %a1, ptr %v23, align 1
  store i8 %a2, ptr %v55, align 1
  store double %a3, ptr %v56, align 8
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v22, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.19"(ptr %v22, i8 %t1, i8 %t0, i8 97, i8 97, double 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define internal i32 @"lambda.17"(ptr %closure, i8 %a0, i8 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  store i8 %a0, ptr %v22, align 1
  store i8 %a1, ptr %v23, align 1
  store i32 %a2, ptr %v55, align 4
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v22, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.18"(ptr %v22, i8 %t1, i8 %t0, i8 97, double 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$a@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v19, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v19, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.17"(ptr %v19, i8 %t1, i8 %t0, i32 7)
  ret i32 %t2
}

$"??$a@H@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

