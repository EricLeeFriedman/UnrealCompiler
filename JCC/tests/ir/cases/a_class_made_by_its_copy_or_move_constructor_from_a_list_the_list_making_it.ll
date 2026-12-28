target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca double, align 8
  %v24 = alloca [24 x i8], align 8
  %v25 = alloca [40 x i8], align 8
  %v26 = alloca [40 x i8], align 8
  store i32 4, ptr %v22, align 4
  store double 0x4004000000000000, ptr %v23, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 24, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v24, align 8
  %t1 = getelementptr inbounds i8, ptr %v24, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v24, i64 16
  %t4 = sitofp i32 3 to double
  store double %t4, ptr %t3, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v25, i8 0, i64 40, i1 false)
  %t5 = load i32, ptr %v22, align 4
  store i32 %t5, ptr %v25, align 4
  %t6 = getelementptr inbounds i8, ptr %v25, i64 8
  %t7 = load double, ptr %v23, align 8
  store double %t7, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %v25, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t8, ptr align 8 %v24, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 40, i1 false)
  %t9 = load i32, ptr %v22, align 4
  store i32 %t9, ptr %v26, align 4
  %t10 = getelementptr inbounds i8, ptr %v26, i64 8
  %t11 = load double, ptr %v23, align 8
  store double %t11, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %v26, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t12, ptr align 8 %v24, i64 24, i1 false)
  %t13 = load i32, ptr %v25, align 4
  %t14 = getelementptr inbounds i8, ptr %v25, i64 8
  %t15 = load double, ptr %t14, align 8
  %t16 = sitofp i32 2 to double
  %t17 = fmul double %t15, %t16
  %t18 = fptosi double %t17 to i32
  %t19 = add nsw i32 %t13, %t18
  %t20 = getelementptr inbounds i8, ptr %v25, i64 16
  %t21 = getelementptr inbounds i8, ptr %t20, i64 16
  %t22 = load double, ptr %t21, align 8
  %t23 = fptosi double %t22 to i32
  %t24 = add nsw i32 %t19, %t23
  %t25 = load i32, ptr %v26, align 4
  %t26 = add nsw i32 %t24, %t25
  ret i32 %t26
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

