target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3USV@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?g@@3USV@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr @"static.38.0", i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 32
  %t8 = getelementptr inbounds i8, ptr @"static.39.1", i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t5, %t11
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 32
  %t15 = getelementptr inbounds i8, ptr @"static.39.1", i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 16
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t12, %t19
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 32
  %t23 = getelementptr inbounds i8, ptr @"static.39.1", i64 %t22
  %t24 = getelementptr inbounds i8, ptr %t23, i64 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 100000
  %t27 = add nsw i32 %t20, %t26
  %t28 = mul nsw i32 1710, 1000000
  %t29 = add nsw i32 %t27, %t28
  %t30 = load i32, ptr @"static.40.2", align 4
  %t31 = add nsw i32 %t29, %t30
  ret i32 %t31
}

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.1 = private unnamed_addr constant [7 x i8] c"sixsix\00", align 1

@.str.2 = private unnamed_addr constant [41 x i8] c"a9993e364706816aba3e25717850c26c9cd0d89d\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.4 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"q\00", align 1

@"static.38.0" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\06\00\00\00\00\00\00\00" }>, align 8

@"static.39.1" = internal constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.2, [8 x i8] c"(\00\00\00\00\00\00\00", ptr @.str.3, [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @.str.4, [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @.str.5, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 16

@"static.40.2" = internal constant i32 3, align 4

