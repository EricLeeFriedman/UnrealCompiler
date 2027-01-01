target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 12, i1 false)
  store i32 1, ptr %v18, align 4
  %t0 = getelementptr inbounds i8, ptr %v18, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v18, i64 8
  store i32 4, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 8, i1 false)
  store i32 7, ptr %v19, align 4
  %t2 = getelementptr inbounds i8, ptr %v19, i64 4
  store i32 9, ptr %t2, align 4
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v18, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10000
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v18, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t7, %t12
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v18, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t13, %t18
  %t20 = load i32, ptr %v19, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t19, %t21
  %t23 = getelementptr inbounds i8, ptr %v19, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr @"?calls@@3HA", align 4
  %t27 = mul nsw i32 100000, %t26
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

