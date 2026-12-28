target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"??__N2UPt@@H05F00@@", align 4
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"??__N2UPt@@H02F00@@", align 4
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %t0 = trunc i64 0 to i32
  ret i32 %t0
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v41, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 10
  %t5 = trunc i64 0 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 0
  ret i32 %t7
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %t0 = mul nsw i32 0, 10
  %t1 = trunc i64 0 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 0
  ret i32 %t3
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  store i32 %a2, ptr %v42, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v41, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v42, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 %t5, 10
  %t7 = trunc i64 0 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = add nsw i32 %t8, 0
  ret i32 %t9
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  %t0 = mul nsw i32 0, 100
  %t1 = load i32, ptr %v40, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load i32, ptr %v41, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t0, %t4
  %t6 = trunc i64 2 to i32
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  store i32 %a2, ptr %v42, align 4
  %t0 = add nsw i32 0, 4
  %t1 = add nsw i32 %t0, 5
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr %v40, align 4
  %t4 = add nsw i32 0, %t3
  %t5 = load i32, ptr %v41, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr %v42, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = add nsw i32 %t2, %t8
  %t10 = trunc i64 3 to i32
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %t0 = add nsw i32 0, 4
  %t1 = add nsw i32 %t0, 5
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t2, 0
  %t4 = trunc i64 0 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.15"(ptr %closure, ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load ptr, ptr %v38, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 0
  %t10 = load i32, ptr %t3, align 4
  %t11 = add nsw i32 %t10, %t9
  %t12 = mul nsw i32 %t11, 100
  %t13 = trunc i64 8 to i32
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v26 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v36 = alloca [2 x i32], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.4"(ptr %v23)
  %t1 = call i32 @"lambda.5"(ptr %v23)
  %t2 = mul nsw i32 %t1, 7
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m1, i64 1, i1 false)
  %t4 = call i32 @"lambda.6"(ptr %v26)
  %t5 = mul nsw i32 %t4, 11
  %t6 = call i32 @"lambda.7"(ptr %v26)
  %t7 = mul nsw i32 %t6, 13
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v25, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m2, i64 1, i1 false)
  %t11 = call i32 @"lambda.8"(ptr %v28, i32 1, i32 2)
  %t12 = mul nsw i32 %t11, 17
  %t13 = call i32 @"lambda.9"(ptr %v28)
  %t14 = mul nsw i32 %t13, 19
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"lambda.10"(ptr %v28, i32 1, i32 2, i32 3)
  %t17 = mul nsw i32 %t16, 23
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v25, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m3, i64 1, i1 false)
  %t21 = call i32 @"lambda.11"(ptr %v32, i32 1, i32 2)
  %t22 = mul nsw i32 %t21, 29
  %t23 = call i32 @"lambda.12"(ptr %v32, i32 1, i32 2, i32 3)
  %t24 = mul nsw i32 %t23, 31
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"lambda.13"(ptr %v32)
  %t27 = mul nsw i32 %t26, 37
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr %v25, align 4
  %t30 = add nsw i32 %t29, %t28
  store i32 %t30, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 8, i1 false)
  store i32 1, ptr %v36, align 4
  %t31 = getelementptr inbounds i8, ptr %v36, i64 4
  store i32 2, ptr %t31, align 4
  %t32 = call i32 @"lambda.15"(ptr %m4, ptr %v36)
  %t33 = mul nsw i32 %t32, 41
  %t34 = load i32, ptr %v25, align 4
  %t35 = add nsw i32 %t34, %t33
  store i32 %t35, ptr %v25, align 4
  %t36 = load i32, ptr %v25, align 4
  %t37 = call i32 @"?f@?$W@_J@@QEAAHXZ"(ptr %m5)
  %t38 = mul nsw i32 %t37, 43
  %t39 = add nsw i32 %t36, %t38
  ret i32 %t39
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"??__N2UPt@@H05F00@@", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr @"??__N2UPt@@H05F00@@", i64 4
  %t3 = load i16, ptr %t2, align 2
  %t4 = sext i16 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  %t6 = trunc i64 8 to i32
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?f@?$W@_J@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.17"(ptr %m0)
  ret i32 %t0
}

$"?f@?$W@_J@@QEAAHXZ" = comdat any

$"??__N2UPt@@H05F00@@" = comdat any

@"??__N2UPt@@H05F00@@" = linkonce_odr dso_local constant [8 x i8] c"\06\00\00\00\01\00\00\00", comdat, align 4

$"??__N2UPt@@H02F00@@" = comdat any

@"??__N2UPt@@H02F00@@" = linkonce_odr dso_local constant [8 x i8] c"\03\00\00\00\01\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

