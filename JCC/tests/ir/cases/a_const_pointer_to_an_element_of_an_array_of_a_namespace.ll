target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3QBHB" = dso_local constant [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?plain@@3PAHA" = dso_local global [5 x i32] [i32 9, i32 8, i32 7, i32 6, i32 5], align 16

@"?b@@3QEBHEB" = internal constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?a@@3QBHB", i64 4) }>, align 8

@"?c@@3QEAHEA" = internal constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?plain@@3PAHA", i64 12) }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?a@@3QBHB", i64 %t1
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = sext i32 3 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr @"?plain@@3PAHA", i64 %t9
  %t11 = sub nsw i32 0, 1
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t10, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t7, %t16
  %t18 = sext i32 3 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr @"?plain@@3PAHA", i64 %t19
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t17, %t24
  ret i32 %t25
}

