target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?tl@@3HA" = dso_local thread_local global i32 40, align 4

@"?arr@@3PAHA" = internal thread_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?tp@@3UP@@A" = dso_local thread_local global [8 x i8] c"\04\00\00\00\05\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?tl@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?tl@@3HA", align 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = getelementptr inbounds i8, ptr @"?tp@@3UP@@A", i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 2
  store i32 %t9, ptr %t7, align 4
  %t10 = load i32, ptr @"?tl@@3HA", align 4
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t10, %t14
  %t16 = load i32, ptr @"?tp@@3UP@@A", align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t15, %t17
  %t19 = getelementptr inbounds i8, ptr @"?tp@@3UP@@A", i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

