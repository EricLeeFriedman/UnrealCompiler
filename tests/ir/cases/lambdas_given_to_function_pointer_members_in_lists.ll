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
  %v34 = alloca [24 x i8], align 8
  %v38 = alloca [16 x i8], align 8
  %t0 = load atomic i32, ptr @"static.30.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.30.0.guard")
  %t4 = load atomic i32, ptr @"static.30.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v30 = getelementptr inbounds i8, ptr @"static.30.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 24, i1 false)
  store ptr null, ptr %v30, align 8
  %t6 = getelementptr inbounds i8, ptr %v30, i64 8
  store ptr @"lambda.0.invoke", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v30, i64 16
  store ptr @"lambda.1.invoke", ptr %t7, align 8
  call void @_Init_thread_footer(ptr @"static.30.0.guard")
  br label %L3
L3:
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 24, i1 false)
  store ptr null, ptr %v34, align 8
  %t8 = getelementptr inbounds i8, ptr %v34, i64 8
  store ptr @"lambda.2.invoke", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %v34, i64 16
  store ptr @"lambda.3.invoke", ptr %t9, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 8, i1 false)
  store ptr @"lambda.4.invoke", ptr %v38, align 8
  %t10 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 1, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr @"static.30.0", i64 16
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(i32 2)
  %t14 = getelementptr inbounds i8, ptr %v34, i64 16
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call i32 %t15(i32 1)
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t13, %t17
  %t19 = getelementptr inbounds i8, ptr @"static.30.0", i64 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = sext i32 1 to i64
  %t22 = call ptr %t20(i64 %t21, ptr null)
  %t23 = icmp eq ptr %t22, @"?g@@3HA"
  br i1 %t23, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t24 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t25 = add nsw i32 %t18, %t24
  %t26 = load ptr, ptr %v38, align 8
  %t27 = call i32 %t26(i32 1)
  %t28 = mul nsw i32 %t27, 1000
  %t29 = add nsw i32 %t25, %t28
  %t30 = getelementptr inbounds i8, ptr %v34, i64 8
  %t31 = load ptr, ptr %t30, align 8
  %t32 = sext i32 0 to i64
  %t33 = call ptr %t31(i64 %t32, ptr null)
  %t34 = icmp eq ptr %t33, null
  br i1 %t34, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t35 = phi i32 [ 100000, %L7 ], [ 0, %L8 ]
  %t36 = add nsw i32 %t29, %t35
  ret i32 %t36
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

define internal ptr @"lambda.0.invoke"(i64 %a0, ptr %a1) {
L0:
  %r = call ptr @"lambda.0"(ptr null, i64 %a0, ptr %a1)
  ret ptr %r
}

@"static.30.0" = internal global [24 x i8] zeroinitializer, align 8

@"static.30.0.guard" = internal global i32 0, align 4

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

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

