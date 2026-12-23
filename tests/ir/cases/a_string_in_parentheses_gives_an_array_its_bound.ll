target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?f@@YAHXZ"()
  store i32 %t0, ptr @"?known@@3HB", align 4
  ret void
}

@"?known@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [3 x i8], align 1
  %v24 = alloca [3 x i8], align 1
  %v25 = alloca [1 x ptr], align 8
  %v26 = alloca [3 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 @.str.0, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v24, ptr align 1 @.str.1, i64 3, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v25, i8 0, i64 8, i1 false)
  store ptr @.str.2, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 @.str.3, i64 3, i1 false)
  %t0 = call i32 @"?f@@YAHXZ"()
  %t1 = call i32 @"?f@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = sext i32 10 to i64
  %t4 = mul i64 3, %t3
  %t5 = sext i32 100 to i64
  %t6 = mul i64 3, %t5
  %t7 = add i64 %t4, %t6
  %t8 = add i64 %t7, 8
  %t9 = add i64 %t8, 3
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t2, %t10
  %t12 = sext i32 1 to i64
  %t13 = getelementptr inbounds i8, ptr %v23, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = add nsw i32 %t11, %t15
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr %v25, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = sext i32 1 to i64
  %t22 = getelementptr inbounds i8, ptr %t20, i64 %t21
  %t23 = load i8, ptr %t22, align 1
  %t24 = sext i8 %t23 to i32
  %t25 = add nsw i32 %t16, %t24
  ret i32 %t25
}

define linkonce_odr dso_local i32 @"?f@@YAHXZ"() comdat {
L0:
  %v16 = alloca [3 x i8], align 1
  %v17 = alloca [3 x i8], align 1
  %v18 = alloca [5 x i8], align 1
  %v19 = alloca [3 x i8], align 1
  %v20 = alloca [4 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v16, ptr align 1 @.str.4, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v17, ptr align 1 @.str.5, i64 3, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v18, i8 0, i64 5, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v18, ptr align 1 @.str.6, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v19, ptr align 1 @.str.7, i64 3, i1 false)
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr %v19, i64 %t0
  store i8 122, ptr %t1, align 1
  %t2 = call ptr @"??0M@@QEAA@XZ"(ptr %v20)
  %t3 = trunc i64 3 to i32
  %t4 = mul nsw i32 %t3, 100000
  %t5 = sext i32 1 to i64
  %t6 = getelementptr inbounds i8, ptr %v17, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t4, %t9
  %t11 = sext i32 1 to i64
  %t12 = getelementptr inbounds i8, ptr %v20, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = add nsw i32 %t10, %t14
  %t16 = sext i32 4 to i64
  %t17 = getelementptr inbounds i8, ptr %v18, i64 %t16
  %t18 = load i8, ptr %t17, align 1
  %t19 = sext i8 %t18 to i32
  %t20 = add nsw i32 %t15, %t19
  %t21 = sext i32 0 to i64
  %t22 = getelementptr inbounds i8, ptr %v19, i64 %t21
  %t23 = load i8, ptr %t22, align 1
  %t24 = sext i8 %t23 to i32
  %t25 = mul nsw i32 %t24, 1000000
  %t26 = add nsw i32 %t20, %t25
  %t27 = sext i32 1 to i64
  %t28 = getelementptr inbounds i8, ptr %v19, i64 %t27
  %t29 = load i8, ptr %t28, align 1
  %t30 = sext i8 %t29 to i32
  %t31 = mul nsw i32 %t30, 100
  %t32 = add nsw i32 %t26, %t31
  ret i32 %t32
}

$"?f@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.8, i64 3, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [3 x i8] c"pq\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"pq\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"pq\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"pq\00", align 1

@.str.5 = private unnamed_addr constant [3 x i8] c"pq\00", align 1

@.str.6 = private unnamed_addr constant [3 x i8] c"pq\00", align 1

@.str.7 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.8 = private unnamed_addr constant [3 x i8] c"pq\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

