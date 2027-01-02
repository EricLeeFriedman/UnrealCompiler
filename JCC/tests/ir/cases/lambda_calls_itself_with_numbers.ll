target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$a@H@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  store i8 %a1, ptr %v28, align 1
  ret i32 1
}

define internal i32 @"lambda.2"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  store i8 %a1, ptr %v28, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v27, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.3"(ptr %v27, i8 %t1, i8 %t0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  store i8 %a1, ptr %v28, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v27, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.2"(ptr %v27, i8 %t1, i8 %t0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  ret i32 %t4
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v25, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.1"(ptr %v25, i8 %t1, i8 %t0)
  ret i32 %t2
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$b@H@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.7"(ptr %closure, i8 %a0, i8 %a1, i8 %a2) {
L0:
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  %v79 = alloca i8, align 1
  store i8 %a0, ptr %v43, align 1
  store i8 %a1, ptr %v44, align 1
  store i8 %a2, ptr %v79, align 1
  ret i32 1
}

define internal i32 @"lambda.6"(ptr %closure, i8 %a0, i8 %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  %v79 = alloca i8, align 1
  store i8 %a0, ptr %v43, align 1
  store i8 %a1, ptr %v44, align 1
  store i8 %a2, ptr %v79, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v43, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.7"(ptr %v43, i8 %t1, i8 %t0, i8 97)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define internal i32 @"lambda.5"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  store i8 %a1, ptr %v44, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v43, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.6"(ptr %v43, i8 %t1, i8 %t0, i8 97)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  ret i32 %t4
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v40, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v40, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.5"(ptr %v40, i8 %t1, i8 %t0)
  ret i32 %t2
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$e@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v77 = alloca i32, align 4
  store i32 0, ptr %v77, align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v77, align 4
  %t4 = load i32, ptr %v77, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v77, align 4
  %t8 = load i32, ptr %v77, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v77, align 4
  %t12 = load i32, ptr %v77, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v77, align 4
  %t16 = load i32, ptr %v77, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v77, align 4
  %t20 = load i32, ptr %v77, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v77, align 4
  %t24 = load i32, ptr %v77, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v77, align 4
  %t28 = load i32, ptr %v77, align 4
  %t29 = and i32 %t28, 2147483647
  ret i32 %t29
}

define internal i32 @"lambda.11"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v21 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  store i8 %a1, ptr %v22, align 1
  ret i32 1
}

define internal i32 @"lambda.10"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v21 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  store i8 %a1, ptr %v22, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v21, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.11"(ptr %v21, i8 %t1, i8 %t0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define internal i32 @"lambda.9"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v21 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  store i8 %a1, ptr %v22, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v21, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.10"(ptr %v21, i8 %t1, i8 %t0)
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
  %t2 = call i32 @"lambda.9"(ptr %v19, i8 %t1, i8 %t0)
  ret i32 %t2
}

$"??$a@H@@YAHXZ" = comdat any

define internal i32 @"lambda.15"(ptr %closure, i8 %a0, i8 %a1, i8 %a2) {
L0:
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  %v79 = alloca i8, align 1
  store i8 %a0, ptr %v35, align 1
  store i8 %a1, ptr %v36, align 1
  store i8 %a2, ptr %v79, align 1
  ret i32 1
}

define internal i32 @"lambda.14"(ptr %closure, i8 %a0, i8 %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  %v79 = alloca i8, align 1
  store i8 %a0, ptr %v35, align 1
  store i8 %a1, ptr %v36, align 1
  store i8 %a2, ptr %v79, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v35, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.15"(ptr %v35, i8 %t1, i8 %t0, i8 97)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define internal i32 @"lambda.13"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v35, align 1
  store i8 %a1, ptr %v36, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v35, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.14"(ptr %v35, i8 %t1, i8 %t0, i8 97)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$b@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v32, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.13"(ptr %v32, i8 %t1, i8 %t0)
  ret i32 %t2
}

$"??$b@H@@YAHXZ" = comdat any

define internal i32 @"lambda.19"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v52, align 1
  store i8 %a1, ptr %v53, align 1
  ret i32 1
}

define internal i32 @"lambda.18"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v52, align 1
  store i8 %a1, ptr %v53, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v52, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.19"(ptr %v52, i8 %t1, i8 %t0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define internal i32 @"lambda.17"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v52, align 1
  store i8 %a1, ptr %v53, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v52, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.18"(ptr %v52, i8 %t1, i8 %t0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$c@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v49, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v49, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.17"(ptr %v49, i8 %t1, i8 %t0)
  ret i32 %t2
}

$"??$c@H@@YAHXZ" = comdat any

define internal i32 @"lambda.23"(ptr %closure, i8 %a0, i8 %a1, i32 %a2) {
L0:
  %v62 = alloca [1 x i8], align 1
  %v63 = alloca [1 x i8], align 1
  %v64 = alloca i32, align 4
  store i8 %a0, ptr %v62, align 1
  store i8 %a1, ptr %v63, align 1
  store i32 %a2, ptr %v64, align 4
  ret i32 1
}

define internal i32 @"lambda.22"(ptr %closure, i8 %a0, i8 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  %v63 = alloca [1 x i8], align 1
  %v64 = alloca i32, align 4
  store i8 %a0, ptr %v62, align 1
  store i8 %a1, ptr %v63, align 1
  store i32 %a2, ptr %v64, align 4
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v62, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.23"(ptr %v62, i8 %t1, i8 %t0, i32 2)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define internal i32 @"lambda.21"(ptr %closure, i8 %a0, i8 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  %v63 = alloca [1 x i8], align 1
  %v64 = alloca i32, align 4
  store i8 %a0, ptr %v62, align 1
  store i8 %a1, ptr %v63, align 1
  store i32 %a2, ptr %v64, align 4
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v62, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.22"(ptr %v62, i8 %t1, i8 %t0, i32 2)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$d@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v59 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v59, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v59, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.21"(ptr %v59, i8 %t1, i8 %t0, i32 1)
  ret i32 %t2
}

$"??$d@H@@YAHXZ" = comdat any

define internal i32 @"lambda.27"(ptr %closure, i8 %a0, i8 %a1, i8 %a2) {
L0:
  %v72 = alloca [1 x i8], align 1
  %v73 = alloca [1 x i8], align 1
  %v79 = alloca i8, align 1
  store i8 %a0, ptr %v72, align 1
  store i8 %a1, ptr %v73, align 1
  store i8 %a2, ptr %v79, align 1
  ret i32 1
}

define internal i32 @"lambda.26"(ptr %closure, i8 %a0, i8 %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v72 = alloca [1 x i8], align 1
  %v73 = alloca [1 x i8], align 1
  %v79 = alloca i8, align 1
  store i8 %a0, ptr %v72, align 1
  store i8 %a1, ptr %v73, align 1
  store i8 %a2, ptr %v79, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v72, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.27"(ptr %v72, i8 %t1, i8 %t0, i8 97)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define internal i32 @"lambda.25"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v72 = alloca [1 x i8], align 1
  %v73 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v72, align 1
  store i8 %a1, ptr %v73, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v72, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"lambda.26"(ptr %v72, i8 %t1, i8 %t0, i8 97)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$e@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v69, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v69, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.25"(ptr %v69, i8 %t1, i8 %t0)
  ret i32 %t2
}

$"??$e@H@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

