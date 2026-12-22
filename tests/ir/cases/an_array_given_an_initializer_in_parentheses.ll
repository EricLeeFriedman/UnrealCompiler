target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v21 = alloca [3 x i32], align 4
  %v22 = alloca [2 x [8 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 12, i1 false)
  store i32 1, ptr %v21, align 4
  %t0 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 3, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = load i64, ptr %m0, align 4
  %t3 = call ptr @"??0holder@@QEAA@Upair_of@@@Z"(ptr %v22, i64 %t2)
  %t4 = getelementptr inbounds i8, ptr %v22, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 5, ptr %m1, align 4
  %t5 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 6, ptr %t5, align 4
  %t6 = load i64, ptr %m1, align 4
  %t7 = call ptr @"??0holder@@QEAA@Upair_of@@@Z"(ptr %t4, i64 %t6)
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v21, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v21, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t11, %t16
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v21, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 100
  %t23 = add nsw i32 %t17, %t22
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %v22, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 1000
  %t29 = add nsw i32 %t23, %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 8
  %t32 = getelementptr inbounds i8, ptr %v22, i64 %t31
  %t33 = getelementptr inbounds i8, ptr %t32, i64 4
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 10000
  %t36 = add nsw i32 %t29, %t35
  ret i32 %t36
}

define linkonce_odr dso_local ptr @"??0holder@@QEAA@Upair_of@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v18, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0holder@@QEAA@Upair_of@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

