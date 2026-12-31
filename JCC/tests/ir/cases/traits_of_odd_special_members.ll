target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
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
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 32, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 64, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define internal ptr @"lambda.0"(ptr %closure) {
L0:
  %v133 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  ret ptr %t0
}

define internal ptr @"lambda.1"(ptr %closure) {
L0:
  %v133 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v133 = alloca i32, align 4
  %v134 = alloca i32, align 4
  %v135 = alloca [8 x i8], align 8
  %v136 = alloca [4 x i8], align 4
  store i32 0, ptr %v133, align 4
  store i32 0, ptr %v134, align 4
  store ptr %v133, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v135, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 8, %t0
  %t2 = load i32, ptr %v134, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v134, align 4
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 16, %t4
  %t6 = load i32, ptr %v134, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v134, align 4
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 32, %t8
  %t10 = load i32, ptr %v134, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v134, align 4
  %t12 = zext i1 true to i32
  %t13 = mul nsw i32 64, %t12
  %t14 = load i32, ptr %v134, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v134, align 4
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 128, %t16
  %t18 = load i32, ptr %v134, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v134, align 4
  %t20 = load i32, ptr %v133, align 4
  store i32 %t20, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v136, ptr align 4 %m1, i64 4, i1 false)
  %t21 = zext i1 true to i32
  %t22 = mul nsw i32 512, %t21
  %t23 = load i32, ptr %v134, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v134, align 4
  %t25 = load i32, ptr %v134, align 4
  ret i32 %t25
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v199 = alloca i32, align 4
  store i32 7, ptr %v199, align 4
  %t0 = load i32, ptr %v199, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v199, align 4
  %t4 = load i32, ptr %v199, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v199, align 4
  %t8 = load i32, ptr %v199, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v199, align 4
  %t12 = load i32, ptr %v199, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v199, align 4
  %t16 = load i32, ptr %v199, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v199, align 4
  %t20 = load i32, ptr %v199, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v199, align 4
  %t24 = load i32, ptr %v199, align 4
  ret i32 %t24
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

