target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

@"?Fn@@3UFnP@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\07\00\00\00\01\00\02\00" }>, align 8

@"?Sp@@3USparseP@@B" = internal constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @.str.2, [8 x i8] c"\09\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 16, i1 false)
  store ptr @.str.3, ptr %v27, align 8
  %t0 = getelementptr inbounds i8, ptr %v27, i64 8
  store i32 11, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v27, i64 12
  %t2 = trunc i32 5 to i16
  store i16 %t2, ptr %t1, align 2
  %t3 = getelementptr inbounds i8, ptr %v27, i64 14
  %t4 = trunc i32 6 to i16
  store i16 %t4, ptr %t3, align 2
  %t5 = getelementptr inbounds i8, ptr @"?Fn@@3UFnP@@B", i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr @"?Fn@@3UFnP@@B", i64 14
  %t8 = load i16, ptr %t7, align 2
  %t9 = sext i16 %t8 to i32
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr @"?Fn@@3UFnP@@B", align 8
  %t13 = sext i32 0 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = sext i8 71 to i32
  %t18 = icmp eq i32 %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t11, %t20
  %t22 = getelementptr inbounds i8, ptr @"?Sp@@3USparseP@@B", i64 24
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 1000
  %t25 = add nsw i32 %t21, %t24
  %t26 = getelementptr inbounds i8, ptr @"?Sp@@3USparseP@@B", i64 16
  %t27 = load ptr, ptr %t26, align 8
  %t28 = sext i32 0 to i64
  %t29 = getelementptr inbounds i8, ptr %t27, i64 %t28
  %t30 = load i8, ptr %t29, align 1
  %t31 = sext i8 %t30 to i32
  %t32 = sext i8 79 to i32
  %t33 = icmp eq i32 %t31, %t32
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 10000
  %t36 = add nsw i32 %t25, %t35
  %t37 = getelementptr inbounds i8, ptr %v27, i64 12
  %t38 = load i16, ptr %t37, align 2
  %t39 = sext i16 %t38 to i32
  %t40 = mul nsw i32 %t39, 100000
  %t41 = add nsw i32 %t36, %t40
  ret i32 %t41
}

@.str.0 = private unnamed_addr constant [4 x i8] c"Get\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"Sp\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"Own\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"L\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

