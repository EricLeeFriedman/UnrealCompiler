target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [3 x i8], align 1
  %v40 = alloca [12 x i8], align 4
  %v41 = alloca [12 x i8], align 4
  %v42 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v39, i8 0, i64 3, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v39, i8 0, i64 2, i1 false)
  store i8 97, ptr %v39, align 1
  %t0 = getelementptr inbounds i8, ptr %v39, i64 1
  store i8 98, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %v39, i64 2
  store i8 99, ptr %t1, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 8, i1 false)
  store i32 1, ptr %v40, align 4
  %t2 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 3, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 3, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 8, i1 false)
  store i32 4, ptr %v42, align 4
  %t5 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v42, i64 8
  store i8 100, ptr %t6, align 1
  %t7 = sext i32 100 to i64
  %t8 = mul i64 3, %t7
  %t9 = add i64 %t8, 12
  %t10 = sext i32 10000 to i64
  %t11 = mul i64 12, %t10
  %t12 = add i64 %t9, %t11
  %t13 = trunc i64 %t12 to i32
  %t14 = load i8, ptr %v39, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = add nsw i32 %t13, %t15
  %t17 = getelementptr inbounds i8, ptr %v40, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 7
  %t20 = add nsw i32 %t16, %t19
  %t21 = load i32, ptr %v41, align 4
  %t22 = add nsw i32 %t20, %t21
  %t23 = getelementptr inbounds i8, ptr %v41, i64 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t22, %t24
  %t26 = getelementptr inbounds i8, ptr %v42, i64 4
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

