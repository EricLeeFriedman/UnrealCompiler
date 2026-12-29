target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?make@@YA?AUText@@XZ"() {
L0:
  %m0 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @.str.0, i64 3, i1 false)
  %t0 = load i32, ptr %m0, align 1
  ret i32 %t0
}

define dso_local i32 @"?one@@YAHAEBUOne@@@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load ptr, ptr %v23, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = sext i32 0 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = mul nsw i32 2, %t9
  %t11 = sext i8 %t3 to i32
  %t12 = add nsw i32 %t11, %t10
  ret i32 %t12
}

define dso_local i32 @"?two@@YAHUTwo@@@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load ptr, ptr %v25, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = sext i32 1 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = mul nsw i32 3, %t9
  %t11 = sext i8 %t3 to i32
  %t12 = add nsw i32 %t11, %t10
  %t13 = load ptr, ptr %v25, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = load i16, ptr %t14, align 2
  %t16 = sext i16 %t15 to i32
  %t17 = mul nsw i32 5, %t16
  %t18 = add nsw i32 %t12, %t17
  %t19 = load ptr, ptr %v25, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 16
  %t21 = load ptr, ptr %t20, align 8
  %t22 = sext i32 0 to i64
  %t23 = getelementptr inbounds i8, ptr %t21, i64 %t22
  %t24 = load i8, ptr %t23, align 1
  %t25 = sext i8 %t24 to i32
  %t26 = mul nsw i32 7, %t25
  %t27 = add nsw i32 %t18, %t26
  ret i32 %t27
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 1
  %m1 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 8, i1 false)
  %t0 = call i32 @"?make@@YA?AUText@@XZ"()
  store i32 %t0, ptr %m0, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.1, i64 2, i1 false)
  %t2 = call i32 @"?one@@YAHAEBUOne@@@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  %t3 = call i32 @"?make@@YA?AUText@@XZ"()
  store i32 %t3, ptr %m1, align 1
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t4, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %t4, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t4, ptr align 1 @.str.2, i64 3, i1 false)
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  %t6 = trunc i32 51 to i16
  store i16 %t6, ptr %t5, align 2
  %t7 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr @.str.3, ptr %t7, align 8
  %t8 = call i32 @"?two@@YAHUTwo@@@Z"(ptr %m1)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t2, %t9
  ret i32 %t10
}

@.str.0 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"bc\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"l\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

