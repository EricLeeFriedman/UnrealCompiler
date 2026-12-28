target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"lambda.0"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  ret void
}

@"?begin@@3P6AXAEBUS@@H@ZEA" = dso_local global <{ ptr }> <{ ptr @"lambda.0.invoke" }>, align 8

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

@"?twice@@3P6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"lambda.1.invoke" }>, align 8

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = mul nsw i32 3, %t0
  ret i32 %t1
}

@"?thrice@@3P6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"lambda.2.invoke" }>, align 8

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = mul nsw i32 4, %t0
  ret i32 %t1
}

@"?four@@3P6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"lambda.3.invoke" }>, align 8

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = sub nsw i32 %t0, 1
  ret i32 %t1
}

@"?table@@3PAP6AHH@ZA" = dso_local global <{ ptr, ptr, [8 x i8] }> <{ ptr @"lambda.4.invoke", ptr @"lambda.5.invoke", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 16

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?twice@@3P6AHH@ZEA", align 8
  %t1 = call i32 %t0(i32 4)
  %t2 = mul nsw i32 %t1, 100
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr @"?table@@3PAP6AHH@ZA", i64 %t4
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(i32 5)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t2, %t8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr @"?table@@3PAP6AHH@ZA", i64 %t11
  %t13 = load ptr, ptr %t12, align 8
  %t14 = icmp eq ptr %t13, null
  br i1 %t14, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t15 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t16 = add nsw i32 %t9, %t15
  ret i32 %t16
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = mul nsw i32 7, %t0
  ret i32 %t1
}

define dso_local i32 @"?local@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load ptr, ptr @"static.46.0", align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = mul nsw i32 5, %t0
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = mul nsw i32 6, %t0
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v49 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr @"?begin@@3P6AXAEBUS@@H@ZEA", align 8
  call void %t0(ptr %v49, i32 1)
  %t1 = load i32, ptr @"?early@@3HA", align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr @"?twice@@3P6AHH@ZEA", align 8
  %t4 = call i32 %t3(i32 1)
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr @"?thrice@@3P6AHH@ZEA", align 8
  %t7 = call i32 %t6(i32 1)
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr @"?four@@3P6AHH@ZEA", align 8
  %t10 = call i32 %t9(i32 1)
  %t11 = add nsw i32 %t8, %t10
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr @"?table@@3PAP6AHH@ZA", i64 %t13
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call i32 %t15(i32 1)
  %t17 = add nsw i32 %t11, %t16
  %t18 = icmp eq ptr @"lambda.7.invoke", null
  br i1 %t18, label %L1, label %L2
L1:
  br label %L3
L2:
  %t19 = call i32 @"lambda.7.invoke"(i32 1)
  br label %L3
L3:
  %t20 = phi i32 [ 100, %L1 ], [ %t19, %L2 ]
  %t21 = add nsw i32 %t17, %t20
  %t22 = call i32 @"lambda.8.invoke"(i32 1)
  %t23 = add nsw i32 %t21, %t22
  %t24 = call i32 @"?local@@YAHXZ"()
  %t25 = add nsw i32 %t23, %t24
  ret i32 %t25
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

define internal void @"lambda.0.invoke"(ptr %a0, i32 %a1) {
L0:
  call void @"lambda.0"(ptr null, ptr %a0, i32 %a1)
  ret void
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.3.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.4.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.4"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.5.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.5"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.6.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.6"(ptr null, i32 %a0)
  ret i32 %r
}

@"static.46.0" = internal global <{ ptr }> <{ ptr @"lambda.6.invoke" }>, align 8

define internal i32 @"lambda.7.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.7"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.8.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.8"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

