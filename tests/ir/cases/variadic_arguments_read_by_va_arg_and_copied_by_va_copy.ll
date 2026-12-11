target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?read_all@@YAHHZZ"(i32 %a0, ...) {
L0:
  %v19 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca double, align 8
  %v25 = alloca [16 x i8], align 8
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  call void @llvm.va_start.p0(ptr %v21)
  call void @llvm.va_copy.p0(ptr %v22, ptr %v21)
  %t0 = load ptr, ptr %v21, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr %t1, ptr %v21, align 8
  %t2 = load i32, ptr %t0, align 4
  store i32 %t2, ptr %v23, align 4
  %t3 = load ptr, ptr %v21, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store ptr %t4, ptr %v21, align 8
  %t5 = load double, ptr %t3, align 8
  store double %t5, ptr %v24, align 8
  %t6 = load ptr, ptr %v21, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store ptr %t7, ptr %v21, align 8
  %t8 = load ptr, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v25, ptr align 8 %t8, i64 16, i1 false)
  %t9 = load ptr, ptr %v21, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store ptr %t10, ptr %v21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %t9, i64 4, i1 false)
  %t11 = load ptr, ptr %v21, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  store ptr %t12, ptr %v21, align 8
  %t13 = load ptr, ptr %t11, align 8
  store ptr %t13, ptr %v27, align 8
  %t14 = load ptr, ptr %v22, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  store ptr %t15, ptr %v22, align 8
  %t16 = load i32, ptr %t14, align 4
  store i32 %t16, ptr %v28, align 4
  call void @llvm.va_end.p0(ptr %v22)
  call void @llvm.va_end.p0(ptr %v21)
  %t17 = load i32, ptr %v23, align 4
  %t18 = load double, ptr %v24, align 8
  %t19 = fptosi double %t18 to i32
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t17, %t20
  %t22 = getelementptr inbounds i8, ptr %v25, i64 8
  %t23 = load i64, ptr %t22, align 8
  %t24 = trunc i64 %t23 to i32
  %t25 = mul nsw i32 %t24, 100
  %t26 = add nsw i32 %t21, %t25
  %t27 = load i32, ptr %v26, align 4
  %t28 = mul nsw i32 %t27, 1000
  %t29 = add nsw i32 %t26, %t28
  %t30 = load ptr, ptr %v27, align 8
  %t31 = sext i32 0 to i64
  %t32 = getelementptr inbounds i8, ptr %t30, i64 %t31
  %t33 = load i8, ptr %t32, align 1
  %t34 = sext i8 %t33 to i32
  %t35 = sext i8 107 to i32
  %t36 = icmp eq i32 %t34, %t35
  br i1 %t36, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t37 = phi i32 [ 10000, %L1 ], [ 0, %L2 ]
  %t38 = add nsw i32 %t29, %t37
  %t39 = load i32, ptr %v28, align 4
  %t40 = mul nsw i32 %t39, 100000
  %t41 = add nsw i32 %t38, %t40
  %t42 = load i32, ptr %v19, align 4
  %t43 = mul nsw i32 %t42, 0
  %t44 = add nsw i32 %t41, %t43
  ret i32 %t44
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v30 = alloca [16 x i8], align 8
  %v31 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 16, i1 false)
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v30, align 8
  %t1 = getelementptr inbounds i8, ptr %v30, i64 8
  %t2 = sext i32 3 to i64
  store i64 %t2, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 4, ptr %v31, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v30, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v31, i64 4, i1 false)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 (i32, ...) @"?read_all@@YAHHZZ"(i32 5, i32 1, double 0x4000000000000000, ptr %m0, i32 %t3, ptr @.str.0)
  ret i32 %t4
}

declare void @llvm.va_start.p0(ptr)

declare void @llvm.va_copy.p0(ptr, ptr)

declare void @llvm.va_end.p0(ptr)

@.str.0 = private unnamed_addr constant [2 x i8] c"k\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

