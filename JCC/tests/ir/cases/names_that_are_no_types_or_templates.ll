target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %v135 = alloca [8 x i32], align 4
  %v136 = alloca i32, align 4
  %v137 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v135, ptr align 4 @.const.0, i64 32, i1 false)
  store i32 0, ptr %v136, align 4
  store ptr %v135, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %v135, i64 32
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v137, align 4
  %t6 = load i32, ptr %v136, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = load i32, ptr %v137, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v136, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v136, align 4
  %t13 = srem i32 %t12, 100003
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 4, ptr %m2, align 4
  %t14 = load i32, ptr %m2, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 5, 10
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

@.const.0 = private unnamed_addr constant [32 x i8] c"\11\02\00\00\02\00\00\00\C4\01\00\00\00\01\00\00\84\01\00\00\00\00\00\00\EC\01\00\00\EC\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

