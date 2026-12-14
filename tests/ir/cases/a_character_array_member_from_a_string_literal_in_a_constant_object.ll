target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3UStatus@@A" = internal global [32 x i8] c"\01\00\00\00Hi\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?b@@3UStatus@@A" = internal global [32 x i8] c"\01\00\00\00Hi\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?c@@3UStatus@@B" = internal constant [32 x i8] c"\01\00\00\00Hi\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?w@@3UW@@A" = internal global [8 x i8] c"\02\00\00\00ab\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?a@@3UStatus@@A", i64 4
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = getelementptr inbounds i8, ptr @"?b@@3UStatus@@A", i64 4
  %t5 = sext i32 1 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = sext i8 %t3 to i32
  %t11 = add nsw i32 %t10, %t9
  %t12 = getelementptr inbounds i8, ptr @"?c@@3UStatus@@B", i64 4
  %t13 = sext i32 1 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = mul nsw i32 %t16, 4
  %t18 = add nsw i32 %t11, %t17
  %t19 = getelementptr inbounds i8, ptr @"?w@@3UW@@A", i64 4
  %t20 = sext i32 1 to i64
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  %t22 = load i8, ptr %t21, align 1
  %t23 = sext i8 %t22 to i32
  %t24 = add nsw i32 %t18, %t23
  ret i32 %t24
}

@.str.0 = private unnamed_addr constant [3 x i8] c"Hi\00", align 1

