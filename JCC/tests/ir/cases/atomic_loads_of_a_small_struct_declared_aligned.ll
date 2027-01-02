target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?m@@3UPair@@A" = dso_local global [8 x i8] c"\01\00\00\00\02\00\00\00", align 8

@"?h@@3UHolder@@A" = dso_local global [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\04\00\00\00", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [8 x i8], align 4
  %v23 = alloca [8 x i8], align 4
  %v24 = alloca [8 x i8], align 4
  %t0 = load atomic i64, ptr @"?m@@3UPair@@A" seq_cst, align 8
  store i64 %t0, ptr %v22, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 8, i1 false)
  store i32 5, ptr %v23, align 4
  %t1 = getelementptr inbounds i8, ptr %v23, i64 4
  store i32 6, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?h@@3UHolder@@A", i64 8
  %t3 = load i64, ptr %v23, align 8
  store atomic i64 %t3, ptr %t2 seq_cst, align 8
  %t4 = load i64, ptr %v23, align 8
  %t5 = atomicrmw xchg ptr @"?m@@3UPair@@A", i64 %t4 seq_cst, align 8
  store i64 %t5, ptr %v24, align 8
  %t6 = load i32, ptr %v22, align 4
  %t7 = mul nsw i32 %t6, 1000
  %t8 = getelementptr inbounds i8, ptr %v22, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr @"?h@@3UHolder@@A", i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t11, %t14
  %t16 = getelementptr inbounds i8, ptr %v24, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  %t19 = getelementptr inbounds i8, ptr @"?m@@3UPair@@A", i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

