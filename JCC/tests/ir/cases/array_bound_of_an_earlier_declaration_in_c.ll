target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"z" = dso_local global [4 x i32] [i32 1, i32 2, i32 0, i32 0], align 16

@"x" = dso_local global [10 x i32] [i32 3, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0], align 16

define dso_local i32 @"run"() {
L0:
  %t0 = add i64 16, 40
  %t1 = trunc i64 %t0 to i32
  %t2 = mul nsw i32 %t1, 100
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"z", i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t2, %t7
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"z", i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t8, %t12
  %t14 = sext i32 3 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr @"z", i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t13, %t17
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr @"x", i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t18, %t22
  %t24 = sext i32 9 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr @"x", i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t23, %t27
  ret i32 %t28
}

