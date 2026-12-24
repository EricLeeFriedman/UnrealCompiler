target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plain@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local double @"?plain@@YANNN@Z"(double %a0, double %a1) {
L0:
  %v13 = alloca double, align 8
  %v14 = alloca double, align 8
  store double %a0, ptr %v13, align 8
  store double %a1, ptr %v14, align 8
  %t0 = sitofp i32 0 to double
  ret double %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [8 x i8], align 8
  %v45 = alloca [16 x i8], align 4
  %v46 = alloca [24 x i8], align 4
  %t0 = call ptr @"??0U@@QEAA@P6AHH@Z@Z"(ptr %v43, ptr @"?plain@@YAHH@Z")
  %t1 = call ptr @"??0U@@QEAA@P6AHH@Z@Z"(ptr %v44, ptr @"?plain@@YAHH@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 12, i1 false)
  store i32 1, ptr %v45, align 4
  %t2 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v45, i64 12
  store i32 9, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 16, i1 false)
  store i32 1, ptr %v46, align 4
  %t5 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v46, i64 8
  store i32 3, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v46, i64 12
  store i32 4, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v46, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  store i32 5, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 6, ptr %t9, align 4
  %t10 = load ptr, ptr %v43, align 8
  %t11 = call i32 %t10(i32 1)
  %t12 = load ptr, ptr %v44, align 8
  %t13 = call i32 %t12(i32 2)
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t11, %t14
  %t16 = trunc i64 16 to i32
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t15, %t17
  %t19 = getelementptr inbounds i8, ptr %v45, i64 12
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 10000
  %t22 = add nsw i32 %t18, %t21
  %t23 = sext i32 3 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v46, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add nsw i32 %t22, %t27
  %t29 = getelementptr inbounds i8, ptr %v46, i64 16
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 1000000
  %t35 = add nsw i32 %t28, %t34
  %t36 = trunc i64 24 to i32
  %t37 = mul nsw i32 %t36, 10000000
  %t38 = add nsw i32 %t35, %t37
  ret i32 %t38
}

define linkonce_odr dso_local ptr @"??0U@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0U@@QEAA@P6AHH@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

