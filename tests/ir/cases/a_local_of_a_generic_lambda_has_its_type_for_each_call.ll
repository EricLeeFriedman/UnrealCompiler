target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.4"(ptr %closure, double %a0) {
L0:
  %v30 = alloca double, align 8
  %v31 = alloca double, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca [8 x i32], align 4
  store double %a0, ptr %v30, align 8
  %t0 = load double, ptr %v30, align 8
  store double %t0, ptr %v31, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 32, i1 false)
  %t1 = call i32 @"?v@?$A@$07@@QEBAHXZ"(ptr %v33)
  %t2 = mul nsw i32 %t1, 10
  %t3 = udiv i64 32, 4
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.5"(ptr %closure, i8 %a0) {
L0:
  %v30 = alloca i8, align 1
  %v31 = alloca i8, align 1
  %v32 = alloca i32, align 4
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i32], align 4
  store i8 %a0, ptr %v30, align 1
  %t0 = load i8, ptr %v30, align 1
  store i8 %t0, ptr %v31, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  %t1 = call i32 @"?v@?$A@$00@@QEBAHXZ"(ptr %v33)
  %t2 = mul nsw i32 %t1, 10
  %t3 = udiv i64 4, 4
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.6"(ptr %closure, i8 %a0) {
L0:
  %v18 = alloca i8, align 1
  %v19 = alloca i8, align 1
  %v20 = alloca i32, align 4
  store i8 %a0, ptr %v18, align 1
  %t0 = load i8, ptr %v18, align 1
  store i8 %t0, ptr %v19, align 1
  %t1 = trunc i64 1 to i32
  store i32 %t1, ptr %v20, align 4
  %t2 = load i32, ptr %v20, align 4
  ret i32 %t2
}

define internal i32 @"lambda.7"(ptr %closure, double %a0) {
L0:
  %v18 = alloca double, align 8
  %v19 = alloca double, align 8
  %v20 = alloca i32, align 4
  store double %a0, ptr %v18, align 8
  %t0 = load double, ptr %v18, align 8
  store double %t0, ptr %v19, align 8
  %t1 = trunc i64 8 to i32
  store i32 %t1, ptr %v20, align 4
  %t2 = load i32, ptr %v20, align 4
  %t3 = add nsw i32 100, %t2
  ret i32 %t3
}

define internal i32 @"lambda.8"(ptr %closure, i8 %a0) {
L0:
  %v22 = alloca i8, align 1
  %v23 = alloca i8, align 1
  %v24 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v22, align 1
  %t0 = load i8, ptr %v22, align 1
  store i8 %t0, ptr %v23, align 1
  %t1 = call i32 @"?v@?$A@$00@@QEBAHXZ"(ptr %v24)
  ret i32 %t1
}

define internal i32 @"lambda.9"(ptr %closure, double %a0) {
L0:
  %v22 = alloca double, align 8
  %v23 = alloca double, align 8
  %v24 = alloca [1 x i8], align 1
  store double %a0, ptr %v22, align 8
  %t0 = load double, ptr %v22, align 8
  store double %t0, ptr %v23, align 8
  %t1 = call i32 @"?v@?$A@$07@@QEBAHXZ"(ptr %v24)
  ret i32 %t1
}

define internal i32 @"lambda.10"(ptr %closure, i8 %a0) {
L0:
  %v26 = alloca i8, align 1
  %v27 = alloca i8, align 1
  %v28 = alloca [1 x i32], align 4
  store i8 %a0, ptr %v26, align 1
  %t0 = load i8, ptr %v26, align 1
  store i8 %t0, ptr %v27, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  %t1 = udiv i64 4, 4
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define internal i32 @"lambda.11"(ptr %closure, double %a0) {
L0:
  %v26 = alloca double, align 8
  %v27 = alloca double, align 8
  %v28 = alloca [8 x i32], align 4
  store double %a0, ptr %v26, align 8
  %t0 = load double, ptr %v26, align 8
  store double %t0, ptr %v27, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 32, i1 false)
  %t1 = udiv i64 32, 4
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v17 = alloca [1 x i8], align 1
  %v21 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v17, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v21, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m3, i64 1, i1 false)
  %t0 = call i32 @"lambda.4"(ptr %v29, double 0x3FF0000000000000)
  %t1 = mul nsw i32 %t0, 19
  %t2 = call i32 @"lambda.5"(ptr %v29, i8 97)
  %t3 = mul nsw i32 %t2, 23
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.6"(ptr %v17, i8 97)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"lambda.7"(ptr %v17, double 0x3FF0000000000000)
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"lambda.8"(ptr %v21, i8 97)
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"lambda.9"(ptr %v21, double 0x3FF0000000000000)
  %t14 = mul nsw i32 %t13, 11
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"lambda.10"(ptr %v25, i8 97)
  %t17 = mul nsw i32 %t16, 13
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"lambda.11"(ptr %v25, double 0x3FF0000000000000)
  %t20 = mul nsw i32 %t19, 17
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"?v@?$A@$07@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 8
}

$"?v@?$A@$07@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?v@?$A@$00@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?v@?$A@$00@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

