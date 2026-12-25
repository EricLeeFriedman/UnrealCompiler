target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v63 = alloca [12 x i8], align 4
  %v64 = alloca [12 x i8], align 4
  %v66 = alloca ptr, align 8
  %v67 = alloca [8 x i8], align 4
  %v68 = alloca [8 x i8], align 4
  %v69 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 12, i1 false)
  store i32 3, ptr %v64, align 4
  %t0 = getelementptr inbounds i8, ptr %v64, i64 8
  store i32 4, ptr %t0, align 4
  store ptr @"??4D@@QEAAAEAU0@AEBU0@@Z", ptr %v66, align 8
  %t1 = load ptr, ptr %v66, align 8
  %t2 = call ptr %t1(ptr %v63, ptr %v64)
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 8, i1 false)
  store i32 5, ptr %v67, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 8, i1 false)
  %t3 = load i32, ptr %v67, align 4
  store i32 %t3, ptr %m0, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = getelementptr inbounds i8, ptr %v67, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = load i64, ptr %m0, align 4
  %t8 = call ptr @"??4B@@QEAAAEAU0@U0@@Z"(ptr %v68, i64 %t7)
  %t9 = load i32, ptr %v63, align 4
  %t10 = mul nsw i32 %t9, 100000
  %t11 = getelementptr inbounds i8, ptr %v63, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10000
  %t14 = add nsw i32 %t10, %t13
  %t15 = getelementptr inbounds i8, ptr %v68, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t14, %t17
  %t19 = call i32 @"??BD@@QEBAHXZ"(ptr %v63)
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v69, align 4
  %t21 = zext i1 true to i32
  %t22 = mul nsw i32 %t21, 100
  %t23 = zext i1 true to i32
  %t24 = mul nsw i32 %t23, 200
  %t25 = add nsw i32 %t22, %t24
  %t26 = zext i1 false to i32
  %t27 = mul nsw i32 %t26, 400
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr %v69, align 4
  %t30 = add nsw i32 %t29, %t28
  store i32 %t30, ptr %v69, align 4
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 %t31, 1000000
  %t33 = zext i1 false to i32
  %t34 = mul nsw i32 %t33, 2000000
  %t35 = add nsw i32 %t32, %t34
  %t36 = zext i1 true to i32
  %t37 = mul nsw i32 %t36, 4000000
  %t38 = add nsw i32 %t35, %t37
  %t39 = load i32, ptr %v69, align 4
  %t40 = add nsw i32 %t39, %t38
  store i32 %t40, ptr %v69, align 4
  %t41 = zext i1 false to i32
  %t42 = mul nsw i32 %t41, 8000000
  %t43 = zext i1 false to i32
  %t44 = mul nsw i32 %t43, 16000000
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 %t46, 32000000
  %t48 = add nsw i32 %t45, %t47
  %t49 = load i32, ptr %v69, align 4
  %t50 = add nsw i32 %t49, %t48
  store i32 %t50, ptr %v69, align 4
  %t51 = zext i1 true to i32
  %t52 = mul nsw i32 %t51, 64000000
  %t53 = zext i1 false to i32
  %t54 = mul nsw i32 %t53, 128000000
  %t55 = add nsw i32 %t52, %t54
  %t56 = load i32, ptr %v69, align 4
  %t57 = add nsw i32 %t56, %t55
  store i32 %t57, ptr %v69, align 4
  %t58 = load i32, ptr %v69, align 4
  ret i32 %t58
}

define linkonce_odr dso_local ptr @"??4B@@QEAAAEAU0@U0@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %v15, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4B@@QEAAAEAU0@U0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BD@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??BB@@QEBAHXZ"(ptr %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??BD@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BB@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??BB@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??4D@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i64, ptr %m0, align 4
  %t5 = call ptr @"??4B@@QEAAAEAU0@U0@@Z"(ptr %this, i64 %t4)
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  %t7 = getelementptr inbounds i8, ptr %other, i64 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  ret ptr %this
}

$"??4D@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

