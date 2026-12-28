target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca [24 x i8], align 8
  %v33 = alloca [24 x i8], align 8
  store ptr @.str.0, ptr %v31, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 24, i1 false)
  store i8 1, ptr %v32, align 1
  %t0 = getelementptr inbounds i8, ptr %v32, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 8, i1 false)
  %t1 = load ptr, ptr %v31, align 8
  %t2 = sext i32 1 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 24, i1 false)
  store i8 2, ptr %v33, align 1
  %t4 = getelementptr inbounds i8, ptr %v33, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 16, i1 false)
  %t5 = load ptr, ptr %v31, align 8
  store ptr %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 3, ptr %t6, align 4
  %t7 = load i8, ptr %v32, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = getelementptr inbounds i8, ptr %v32, i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = sext i32 0 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = sext i8 101 to i32
  %t16 = icmp eq i32 %t14, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t8, %t18
  %t20 = getelementptr inbounds i8, ptr %v33, i64 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 100
  %t24 = add nsw i32 %t19, %t23
  ret i32 %t24
}

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

