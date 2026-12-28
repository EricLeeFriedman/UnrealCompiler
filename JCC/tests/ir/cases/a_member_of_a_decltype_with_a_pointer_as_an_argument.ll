target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca [32 x i8], align 8
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca [24 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 4, i1 false)
  store i32 6, ptr %v38, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr %v36, i64 %t1
  store ptr %v38, ptr %t2, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v37, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %v38, i64 4, i1 false)
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %v36, i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v37, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t10, %t14
  %t16 = mul nsw i32 8, 100
  %t17 = add nsw i32 %t15, %t16
  %t18 = mul nsw i32 4, 1000
  %t19 = add nsw i32 %t17, %t18
  %t20 = mul nsw i32 4, 10000
  %t21 = add nsw i32 %t19, %t20
  %t22 = sext i32 100000 to i64
  %t23 = mul i64 24, %t22
  %t24 = sext i32 %t21 to i64
  %t25 = add i64 %t24, %t23
  %t26 = trunc i64 %t25 to i32
  ret i32 %t26
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

