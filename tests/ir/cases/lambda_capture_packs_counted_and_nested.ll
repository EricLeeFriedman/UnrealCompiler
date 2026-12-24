target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$n@$$V@@YAHXZ"()
  %t1 = call i32 @"??$n@HH@@YAHHH@Z"(i32 1, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$nest@HH@@YAHHH@Z"(i32 3, i32 4)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$nest2@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$sz@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  store i32 2, ptr %m0, align 4
  store i32 1, ptr %m1, align 4
  %t13 = call i32 @"??$szr@HH@@YAH$$QEAH0@Z"(ptr %m1, ptr %m0)
  %t14 = mul nsw i32 %t13, 1000000
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$by_ref@HH@@YAHHH@Z"(i32 1, i32 2)
  %t17 = mul nsw i32 %t16, 3
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$copies@HH@@YAHHH@Z"(i32 3, i32 4)
  %t20 = mul nsw i32 %t19, 7
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"??$copies@$$V@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  ret i32 %t23
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = trunc i64 0 to i32
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$n@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v40, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v40)
  ret i32 %t0
}

$"??$n@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v62, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v63, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$n@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v40 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v62, align 4
  store i32 %a1, ptr %v63, align 4
  %t0 = load i32, ptr %v62, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v63, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v40, ptr align 4 %m0, i64 8, i1 false)
  %t3 = call i32 @"lambda.1"(ptr %v40)
  ret i32 %t3
}

$"??$n@HH@@YAHHH@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v62, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v63, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v63, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = trunc i64 2 to i32
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v48 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v62, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v63, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v63, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %m0, i64 8, i1 false)
  %t5 = call i32 @"lambda.3"(ptr %v48)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$nest@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v46 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v62, align 4
  store i32 %a1, ptr %v63, align 4
  %t0 = load i32, ptr %v62, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v63, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v46, ptr align 4 %m0, i64 8, i1 false)
  %t3 = call i32 @"lambda.2"(ptr %v46)
  ret i32 %t3
}

$"??$nest@HH@@YAHHH@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v62, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v63, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v64, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v63, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v64, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v58 = alloca [24 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v62, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v63, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v64, align 8
  %t0 = load ptr, ptr %v62, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v63, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load ptr, ptr %v64, align 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v58, ptr align 8 %m0, i64 24, i1 false)
  %t5 = call i32 @"lambda.6"(ptr %v58)
  ret i32 %t5
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v56 = alloca [12 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v62, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v63, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v64, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v63, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load ptr, ptr %v64, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v56, ptr align 4 %m0, i64 12, i1 false)
  %t8 = call i32 @"lambda.5"(ptr %v56)
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$nest2@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v54 = alloca [12 x i8], align 4
  store i32 %a0, ptr %v62, align 4
  store i32 %a1, ptr %v63, align 4
  store i32 %a2, ptr %v64, align 4
  %t0 = load i32, ptr %v62, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v63, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v64, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v54, ptr align 4 %m0, i64 12, i1 false)
  %t5 = call i32 @"lambda.4"(ptr %v54)
  ret i32 %t5
}

$"??$nest2@HHH@@YAHHHH@Z" = comdat any

define internal void @"lambda.7"(ptr %closure) {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v62, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v63, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v64, align 8
  ret void
}

define linkonce_odr dso_local i32 @"??$sz@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v15 = alloca [12 x i8], align 4
  store i32 %a0, ptr %v62, align 4
  store i32 %a1, ptr %v63, align 4
  store i32 %a2, ptr %v64, align 4
  %t0 = load i32, ptr %v62, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v63, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v64, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v15, ptr align 4 %m0, i64 12, i1 false)
  %t5 = trunc i64 12 to i32
  ret i32 %t5
}

$"??$sz@HHH@@YAHHHH@Z" = comdat any

define internal void @"lambda.8"(ptr %closure) {
L0:
  %v21 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v21, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v62, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v63, align 8
  ret void
}

define linkonce_odr dso_local i32 @"??$szr@HH@@YAH$$QEAH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v62, align 8
  store ptr %a1, ptr %v63, align 8
  store i32 1, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v62, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load ptr, ptr %v63, align 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v22, ptr align 8 %m0, i64 24, i1 false)
  %t5 = trunc i64 24 to i32
  ret i32 %t5
}

$"??$szr@HH@@YAH$$QEAH0@Z" = comdat any

define internal void @"lambda.9"(ptr %closure) {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v62, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v63, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v63, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$by_ref@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v28 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v62, align 4
  store i32 %a1, ptr %v63, align 4
  store ptr %v62, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v63, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v28, ptr align 8 %m0, i64 16, i1 false)
  call void @"lambda.9"(ptr %v28)
  %t1 = load i32, ptr %v62, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load i32, ptr %v63, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$by_ref@HH@@YAHHH@Z" = comdat any

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v62, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v63, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v63, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$copies@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v34 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v62, align 4
  store i32 %a1, ptr %v63, align 4
  %t0 = load i32, ptr %v62, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v63, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %m0, i64 8, i1 false)
  store i32 0, ptr %v62, align 4
  store i32 0, ptr %v63, align 4
  %t3 = call i32 @"lambda.10"(ptr %v34)
  ret i32 %t3
}

$"??$copies@HH@@YAHHH@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$copies@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.11"(ptr %v34)
  ret i32 %t0
}

$"??$copies@$$V@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

