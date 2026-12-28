target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 7, ptr %m0, align 4
  store ptr %m0, ptr %v16, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 7, ptr %m1, align 4
  store ptr %m1, ptr %v17, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 7, ptr %m2, align 4
  store ptr %m2, ptr %v18, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v17, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %v18, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = load ptr, ptr %v18, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr %v17, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t16, %t19
  ret i32 %t20
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

