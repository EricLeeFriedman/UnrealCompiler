target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3QBUP@@B" = internal constant <{ ptr, [8 x i8], ptr, [24 x i8] }> <{ ptr @"?F@@YAHXZ", [8 x i8] c"\10\00\00\00\00\00\00\00", ptr @"?F@@YAHXZ", [24 x i8] c"\18\00\00\00\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 16

define dso_local i32 @"?F@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?arr@@3QBUP@@B", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100000
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr @"?arr@@3QBUP@@B", i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t5, %t11
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 16
  %t15 = getelementptr inbounds i8, ptr @"?arr@@3QBUP@@B", i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t12, %t18
  %t20 = add nsw i32 %t19, 24
  %t21 = trunc i64 0 to i32
  %t22 = add nsw i32 %t20, %t21
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 16
  %t25 = getelementptr inbounds i8, ptr @"?arr@@3QBUP@@B", i64 %t24
  %t26 = load ptr, ptr %t25, align 8
  %t27 = call i32 %t26()
  %t28 = add nsw i32 %t22, %t27
  ret i32 %t28
}

