target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3US@@A" = dso_local global [12 x i8] c"\01\00\00\00\00\00\00\00\03\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 12, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v18, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v18, i64 8
  store i32 5, ptr %t1, align 4
  %t2 = load i32, ptr @"?a@@3US@@A", align 4
  %t3 = getelementptr inbounds i8, ptr @"?a@@3US@@A", i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = getelementptr inbounds i8, ptr @"?a@@3US@@A", i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v18, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  %t14 = getelementptr inbounds i8, ptr %v18, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t13, %t16
  %t18 = getelementptr inbounds i8, ptr %v18, i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100000
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

