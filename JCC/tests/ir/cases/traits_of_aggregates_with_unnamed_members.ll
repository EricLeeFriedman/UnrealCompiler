target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v72 = alloca i32, align 4
  %v73 = alloca [12 x i8], align 4
  %t0 = mul nsw i32 0, 3
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 1, 5
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 1, 7
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v72, align 4
  %t6 = load i32, ptr %v72, align 4
  %t7 = mul nsw i32 %t6, 3
  %t8 = mul nsw i32 0, 11
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 0, 13
  %t11 = add nsw i32 %t9, %t10
  %t12 = mul nsw i32 7, 17
  %t13 = add nsw i32 %t11, %t12
  %t14 = mul nsw i32 0, 19
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v72, align 4
  %t16 = load i32, ptr %v72, align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = add nsw i32 %t17, 7
  %t19 = mul nsw i32 0, 3
  %t20 = add nsw i32 %t18, %t19
  %t21 = mul nsw i32 7, 5
  %t22 = add nsw i32 %t20, %t21
  %t23 = mul nsw i32 0, 7
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v72, align 4
  %t25 = load i32, ptr %v72, align 4
  %t26 = mul nsw i32 %t25, 3
  %t27 = add nsw i32 %t26, 0
  %t28 = mul nsw i32 7, 3
  %t29 = add nsw i32 %t27, %t28
  %t30 = mul nsw i32 7, 5
  %t31 = add nsw i32 %t29, %t30
  %t32 = mul nsw i32 0, 7
  %t33 = add nsw i32 %t31, %t32
  %t34 = mul nsw i32 7, 11
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 12, i1 false)
  store i32 5, ptr %v73, align 4
  %t36 = load i32, ptr %v72, align 4
  %t37 = load i32, ptr %v73, align 4
  %t38 = add nsw i32 %t36, %t37
  %t39 = getelementptr inbounds i8, ptr %v73, i64 8
  %t40 = load atomic volatile i32, ptr %t39 acquire, align 4
  %t41 = add nsw i32 %t38, %t40
  ret i32 %t41
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

