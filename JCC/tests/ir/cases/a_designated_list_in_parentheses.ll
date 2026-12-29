target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?first@@YAHTU@@@Z"(i64 %a0) {
L0:
  %v22 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v22, align 8
  %t0 = load i32, ptr %v22, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v25 = alloca [8 x i8], align 8
  %v26 = alloca [8 x i8], align 8
  %v27 = alloca [8 x i8], align 8
  %v28 = alloca [8 x i8], align 4
  %v29 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v25, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 4, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 3 to double
  store double %t0, ptr %v26, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  store i32 5, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 1, ptr %v28, align 4
  %t1 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 5, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 7, ptr %v29, align 4
  %t2 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 6, ptr %t2, align 4
  %t3 = load i32, ptr %v25, align 4
  %t4 = load double, ptr %v26, align 8
  %t5 = fptosi double %t4 to i32
  %t6 = mul nsw i32 10, %t5
  %t7 = add nsw i32 %t3, %t6
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t8 = load i64, ptr %m0, align 8
  %t9 = call i32 @"?first@@YAHTU@@@Z"(i64 %t8)
  %t10 = mul nsw i32 100, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = load i32, ptr %v27, align 4
  %t13 = mul nsw i32 1000, %t12
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v28, align 4
  %t16 = getelementptr inbounds i8, ptr %v28, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  %t19 = mul nsw i32 10000, %t18
  %t20 = add nsw i32 %t14, %t19
  %t21 = load i32, ptr %v29, align 4
  %t22 = getelementptr inbounds i8, ptr %v29, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  %t25 = mul nsw i32 100000, %t24
  %t26 = add nsw i32 %t20, %t25
  ret i32 %t26
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

