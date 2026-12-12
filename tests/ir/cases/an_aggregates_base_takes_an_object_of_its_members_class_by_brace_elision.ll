target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [8 x i8], align 4
  %v32 = alloca [8 x i8], align 4
  %v33 = alloca [12 x i8], align 4
  %v34 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v30, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v31, ptr align 4 %v30, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v32, i32 7)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %v33, i32 2)
  %t3 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v33, i64 8
  store i32 4, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %v34, i32 6)
  %t6 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 8, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v34, i64 8
  store i32 9, ptr %t7, align 4
  %t8 = load i32, ptr %v31, align 4
  %t9 = load i32, ptr %v32, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v33, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t11, %t13
  %t15 = getelementptr inbounds i8, ptr %v33, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t14, %t17
  %t19 = getelementptr inbounds i8, ptr %v33, i64 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 10000
  %t22 = add nsw i32 %t18, %t21
  %t23 = load i32, ptr %v34, align 4
  %t24 = getelementptr inbounds i8, ptr %v34, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = getelementptr inbounds i8, ptr %v34, i64 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t26, %t28
  %t30 = mul nsw i32 %t29, 100000
  %t31 = add nsw i32 %t22, %t30
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0T@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

