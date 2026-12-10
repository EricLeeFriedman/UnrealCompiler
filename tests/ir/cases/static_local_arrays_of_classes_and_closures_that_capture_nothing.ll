target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load atomic i32, ptr @"static.25.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.25.0.guard")
  %t4 = load atomic i32, ptr @"static.25.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v25 = getelementptr inbounds i8, ptr @"static.25.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v25, i8 0, i64 48, i1 false)
  %t6 = call ptr @"??0V@@QEAA@PEBD@Z"(ptr %v25, ptr @.str.0)
  %t7 = getelementptr inbounds i8, ptr %v25, i64 16
  %t8 = call ptr @"??0V@@QEAA@PEBD@Z"(ptr %t7, ptr @.str.1)
  %t9 = getelementptr inbounds i8, ptr %v25, i64 32
  %t10 = call ptr @"??0V@@QEAA@PEBD@Z"(ptr %t9, ptr @.str.2)
  call void @_Init_thread_footer(ptr @"static.25.0.guard")
  br label %L3
L3:
  %t11 = load atomic i32, ptr @"static.26.0.guard" unordered, align 4
  %t12 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t13 = load i32, ptr %t12, align 4
  %t14 = icmp sgt i32 %t11, %t13
  br i1 %t14, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.26.0.guard")
  %t15 = load atomic i32, ptr @"static.26.0.guard" unordered, align 4
  %t16 = icmp eq i32 %t15, -1
  br i1 %t16, label %L5, label %L6
L5:
  %v26 = getelementptr inbounds i8, ptr @"static.26.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 8, i1 false)
  %t17 = call ptr @"??0N@@QEAA@PEBD@Z"(ptr %v26, ptr @.str.3)
  %t18 = getelementptr inbounds i8, ptr %v26, i64 4
  %t19 = call ptr @"??0N@@QEAA@PEBD@Z"(ptr %t18, ptr @.str.4)
  %t20 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.26.0.guard")
  br label %L6
L6:
  %t21 = load i32, ptr %v23, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = mul i64 %t22, 16
  %t24 = getelementptr inbounds i8, ptr @"static.25.0", i64 %t23
  %t25 = getelementptr inbounds i8, ptr %t24, i64 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr @"static.26.0", i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t26, %t30
  ret i32 %t31
}

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = icmp sgt i32 %t0, 2
  ret i1 %t1
}

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = call zeroext i1 @"lambda.0"(ptr @"static.29.0", i32 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHH@Z"(i32 2)
  %t1 = call i32 @"?g@@YAHH@Z"(i32 3)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?h@@YAHH@Z"(i32 4)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.26.0", i64 4
  call void @"??1N@@QEAA@XZ"(ptr %t0)
  call void @"??1N@@QEAA@XZ"(ptr @"static.26.0")
  ret void
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %v15, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = icmp ne i8 %t10, 0
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  br label %L1
L3:
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0V@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0N@@QEAA@PEBD@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?h@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = call i32 @"lambda.1"(ptr @"?twice@?1??h@@YAHH@Z@4V<lambda_1>@?0??1@YAHH@Z@A", i32 %t0)
  ret i32 %t1
}

$"?h@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1N@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"bc\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"def\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@"static.25.0" = internal global [48 x i8] zeroinitializer, align 8

@"static.25.0.guard" = internal global i32 0, align 4

@"static.26.0" = internal global [8 x i8] zeroinitializer, align 4

@"static.26.0.guard" = internal global i32 0, align 4

@"static.29.0" = internal global [1 x i8] zeroinitializer, align 1

$"?twice@?1??h@@YAHH@Z@4V<lambda_1>@?0??1@YAHH@Z@A" = comdat any

@"?twice@?1??h@@YAHH@Z@4V<lambda_1>@?0??1@YAHH@Z@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

