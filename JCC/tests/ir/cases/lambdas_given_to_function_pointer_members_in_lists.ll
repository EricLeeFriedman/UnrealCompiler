target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define internal ptr @"lambda.0"(ptr %closure, i64 %a0, ptr %a1) {
L0:
  %v31 = alloca i64, align 8
  %v32 = alloca ptr, align 8
  store i64 %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  ret ptr @"?g@@3HA"
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal ptr @"lambda.2"(ptr %closure, i64 %a0, ptr %a1) {
L0:
  %v35 = alloca i64, align 8
  %v36 = alloca ptr, align 8
  store i64 %a0, ptr %v35, align 8
  store ptr %a1, ptr %v36, align 8
  ret ptr null
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = add nsw i32 %t0, 7
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v34 = alloca [24 x i8], align 8
  %v38 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 24, i1 false)
  store ptr null, ptr %v34, align 8
  %t0 = getelementptr inbounds i8, ptr %v34, i64 8
  store ptr @"lambda.2.invoke", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v34, i64 16
  store ptr @"lambda.3.invoke", ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 8, i1 false)
  store ptr @"lambda.4.invoke", ptr %v38, align 8
  %t2 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"static.30.0", i64 16
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 2)
  %t6 = getelementptr inbounds i8, ptr %v34, i64 16
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(i32 1)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t5, %t9
  %t11 = getelementptr inbounds i8, ptr @"static.30.0", i64 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = sext i32 1 to i64
  %t14 = call ptr %t12(i64 %t13, ptr null)
  %t15 = icmp eq ptr %t14, @"?g@@3HA"
  br i1 %t15, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t16 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t17 = add nsw i32 %t10, %t16
  %t18 = load ptr, ptr %v38, align 8
  %t19 = call i32 %t18(i32 1)
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t17, %t20
  %t22 = getelementptr inbounds i8, ptr %v34, i64 8
  %t23 = load ptr, ptr %t22, align 8
  %t24 = sext i32 0 to i64
  %t25 = call ptr %t23(i64 %t24, ptr null)
  %t26 = icmp eq ptr %t25, null
  br i1 %t26, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t27 = phi i32 [ 100000, %L4 ], [ 0, %L5 ]
  %t28 = add nsw i32 %t21, %t27
  ret i32 %t28
}

define internal ptr @"lambda.0.invoke"(i64 %a0, ptr %a1) {
L0:
  %r = call ptr @"lambda.0"(ptr null, i64 %a0, ptr %a1)
  ret ptr %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

@"static.30.0" = internal global <{ [8 x i8], ptr, ptr }> <{ [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"lambda.0.invoke", ptr @"lambda.1.invoke" }>, align 8

define internal ptr @"lambda.2.invoke"(i64 %a0, ptr %a1) {
L0:
  %r = call ptr @"lambda.2"(ptr null, i64 %a0, ptr %a1)
  ret ptr %r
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

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

