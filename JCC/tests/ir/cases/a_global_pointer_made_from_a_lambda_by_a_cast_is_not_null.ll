target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  store ptr @"lambda.0.invoke", ptr @"?s@@3P6AHH@ZEA", align 8
  ret void
}

@"?s@@3P6AHH@ZEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [1 x i8], align 1
  store ptr @"lambda.1.invoke", ptr @"?t@@3P6AHH@ZEA", align 8
  ret void
}

@"?t@@3P6AHH@ZEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [1 x i8], align 1
  store ptr @"lambda.2.invoke", ptr @"?u@@3P6AHH@ZEA", align 8
  ret void
}

@"?u@@3P6AHH@ZEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = add nsw i32 %t0, 4
  ret i32 %t1
}

@"?v@@3P6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"lambda.3.invoke" }>, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = load ptr, ptr @"?s@@3P6AHH@ZEA", align 8
  store ptr %t0, ptr @"?w@@3P6AHH@ZEA", align 8
  ret void
}

@"?w@@3P6AHH@ZEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = add nsw i32 %t0, 6
  ret i32 %t1
}

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 @"?arr@@3PAP6AHH@ZA", i8 0, i64 8, i1 false)
  store ptr @"lambda.4.invoke", ptr @"?arr@@3PAP6AHH@ZA", align 8
  ret void
}

@"?arr@@3PAP6AHH@ZA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = add nsw i32 %t0, 7
  ret i32 %t1
}

@"?tt@@3UT@@B" = internal constant <{ ptr }> <{ ptr @"lambda.5.invoke" }>, align 8

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  ret i32 %t0
}

define dso_local i32 @"?run_a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v29 = alloca ptr, align 8
  store ptr @"lambda.6.invoke", ptr %v29, align 8
  %t0 = load ptr, ptr @"?s@@3P6AHH@ZEA", align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr @"?t@@3P6AHH@ZEA", align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr @"?u@@3P6AHH@ZEA", align 8
  %t7 = call i32 %t6(i32 1)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr @"?v@@3P6AHH@ZEA", align 8
  %t11 = call i32 %t10(i32 1)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr @"?w@@3P6AHH@ZEA", align 8
  %t15 = call i32 %t14(i32 1)
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t13, %t16
  %t18 = load ptr, ptr @"?x@@3Q6AHH@ZEA", align 8
  %t19 = call i32 %t18(i32 1)
  %t20 = add nsw i32 %t17, %t19
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr @"?arr@@3PAP6AHH@ZA", i64 %t22
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call i32 %t24(i32 1)
  %t26 = add nsw i32 %t20, %t25
  %t27 = load ptr, ptr %v29, align 8
  %t28 = call i32 %t27(i32 2)
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = add nsw i32 %t0, 9
  ret i32 %t1
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?run_c@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v49 = alloca ptr, align 8
  store ptr @"lambda.8.invoke", ptr %v49, align 8
  %t0 = call i32 @"lambda.9.invoke"(i32 1)
  %t1 = call i32 @"lambda.10.invoke"(i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.11.invoke"(i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load ptr, ptr @"?tt@@3UT@@B", align 8
  %t8 = call i32 %t7(i32 1)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v49, align 8
  %t12 = call i32 %t11(i32 1)
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run_a@@YAHXZ"()
  %t1 = call i32 @"?run_c@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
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

define internal i32 @"lambda.7.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.7"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

define internal void @"global.init.5"() {
L0:
  %m0 = alloca [1 x i8], align 1
  store ptr @"lambda.7.invoke", ptr @"?x@@3Q6AHH@ZEA", align 8
  ret void
}

@"?x@@3Q6AHH@ZEA" = internal global [8 x i8] zeroinitializer, align 8

define internal i32 @"lambda.8.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.8"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.9.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.9"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.10.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.10"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.11.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.11"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

