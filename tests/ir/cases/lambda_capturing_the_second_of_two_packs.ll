target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c_f@H@?$S@HH@@SAHHHH@Z"(i32 1, i32 2, i32 3)
  %t1 = call i32 @"??$c_f@HH@?$S@$$V@@SAHHH@Z"(i32 4, i32 5)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$c_f@$$V@?$S@H@@SAHH@Z"(i32 6)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$c_f@$$V@?$S@$$V@@SAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = trunc i64 1 to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v25, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v26, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v27, align 8
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store i32 %a2, ptr %v123, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v26, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v27, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 0, %t8
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t6, %t10
  %t12 = load i32, ptr %v121, align 4
  %t13 = add nsw i32 0, %t12
  %t14 = load i32, ptr %v122, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr %v123, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = add nsw i32 %t11, %t17
  %t19 = trunc i64 2 to i32
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$c_f@H@?$S@HH@@SAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v121 = alloca i32, align 4
  %v20 = alloca [12 x i8], align 4
  %v22 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v25, align 4
  store i32 %a1, ptr %v26, align 4
  store i32 %a2, ptr %v121, align 4
  %t0 = load i32, ptr %v25, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v26, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v121, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v20, ptr align 4 %m0, i64 12, i1 false)
  store ptr %v121, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v22, ptr align 8 %m1, i64 8, i1 false)
  %t5 = load i32, ptr %v121, align 4
  %t6 = load i32, ptr %v26, align 4
  %t7 = load i32, ptr %v25, align 4
  %t8 = call i32 @"lambda.2"(ptr %v20, i32 %t7, i32 %t6, i32 %t5)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = call i32 @"lambda.1"(ptr %v22)
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

$"??$c_f@H@?$S@HH@@SAHHHH@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v26, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = trunc i64 2 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v25, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v26, align 8
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  %t0 = mul nsw i32 0, 100
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 0, %t2
  %t4 = load ptr, ptr %v26, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t0, %t7
  %t9 = load i32, ptr %v121, align 4
  %t10 = add nsw i32 0, %t9
  %t11 = load i32, ptr %v122, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = add nsw i32 %t8, %t12
  %t14 = trunc i64 0 to i32
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$c_f@HH@?$S@$$V@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v20 = alloca [8 x i8], align 4
  %v22 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v25, align 4
  store i32 %a1, ptr %v26, align 4
  %t0 = load i32, ptr %v25, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v26, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v20, ptr align 4 %m0, i64 8, i1 false)
  store ptr %v25, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v26, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v22, ptr align 8 %m1, i64 16, i1 false)
  %t4 = load i32, ptr %v26, align 4
  %t5 = load i32, ptr %v25, align 4
  %t6 = call i32 @"lambda.5"(ptr %v20, i32 %t5, i32 %t4)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = call i32 @"lambda.4"(ptr %v22)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$c_f@HH@?$S@$$V@@SAHHH@Z" = comdat any

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %t0 = trunc i64 0 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = add nsw i32 0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v25 = alloca ptr, align 8
  %v121 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v25, align 8
  store i32 %a0, ptr %v121, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = mul nsw i32 %t2, 100
  %t4 = mul nsw i32 0, 10
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v121, align 4
  %t7 = add nsw i32 0, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = trunc i64 1 to i32
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$c_f@$$V@?$S@H@@SAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v20 = alloca [4 x i8], align 4
  %v22 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v20, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v22, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i32, ptr %v25, align 4
  %t2 = call i32 @"lambda.8"(ptr %v20, i32 %t1)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = call i32 @"lambda.7"(ptr %v22)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$c_f@$$V@?$S@H@@SAHH@Z" = comdat any

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %t0 = trunc i64 0 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = add nsw i32 0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %t0 = mul nsw i32 0, 100
  %t1 = mul nsw i32 0, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 0
  %t4 = trunc i64 0 to i32
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$c_f@$$V@?$S@$$V@@SAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v20, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v22, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.11"(ptr %v20)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.10"(ptr %v22)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$c_f@$$V@?$S@$$V@@SAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

