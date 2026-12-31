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
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v67, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 4
  %t4 = call ptr @"??4B@@QEAAAEAU0@U0@@Z"(ptr %v68, i64 %t3)
  %t5 = load i32, ptr %v63, align 4
  %t6 = mul nsw i32 %t5, 100000
  %t7 = getelementptr inbounds i8, ptr %v63, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t6, %t9
  %t11 = getelementptr inbounds i8, ptr %v68, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t10, %t13
  %t15 = call i32 @"??BD@@QEBAHXZ"(ptr %v63)
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v69, align 4
  %t17 = zext i1 true to i32
  %t18 = mul nsw i32 %t17, 100
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 200
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 400
  %t24 = add nsw i32 %t21, %t23
  %t25 = load i32, ptr %v69, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v69, align 4
  %t27 = zext i1 false to i32
  %t28 = mul nsw i32 %t27, 1000000
  %t29 = zext i1 false to i32
  %t30 = mul nsw i32 %t29, 2000000
  %t31 = add nsw i32 %t28, %t30
  %t32 = zext i1 true to i32
  %t33 = mul nsw i32 %t32, 4000000
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr %v69, align 4
  %t36 = add nsw i32 %t35, %t34
  store i32 %t36, ptr %v69, align 4
  %t37 = zext i1 false to i32
  %t38 = mul nsw i32 %t37, 8000000
  %t39 = zext i1 false to i32
  %t40 = mul nsw i32 %t39, 16000000
  %t41 = add nsw i32 %t38, %t40
  %t42 = zext i1 false to i32
  %t43 = mul nsw i32 %t42, 32000000
  %t44 = add nsw i32 %t41, %t43
  %t45 = load i32, ptr %v69, align 4
  %t46 = add nsw i32 %t45, %t44
  store i32 %t46, ptr %v69, align 4
  %t47 = zext i1 true to i32
  %t48 = mul nsw i32 %t47, 64000000
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 %t49, 128000000
  %t51 = add nsw i32 %t48, %t50
  %t52 = load i32, ptr %v69, align 4
  %t53 = add nsw i32 %t52, %t51
  store i32 %t53, ptr %v69, align 4
  %t54 = load i32, ptr %v69, align 4
  ret i32 %t54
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
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %other, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 4
  %t1 = call ptr @"??4B@@QEAAAEAU0@U0@@Z"(ptr %this, i64 %t0)
  %t2 = getelementptr inbounds i8, ptr %this, i64 8
  %t3 = getelementptr inbounds i8, ptr %other, i64 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  ret ptr %this
}

$"??4D@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

