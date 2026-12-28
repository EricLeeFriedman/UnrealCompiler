target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca [8 x i8], align 8
  %v25 = alloca i8, align 1
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store i32 5, ptr %v22, align 4
  store ptr @"??BA@@QEBAHXZ", ptr %v23, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 8, i1 false)
  store ptr @"??BA@@QEBAHXZ", ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = icmp eq ptr @"??BA@@QEBAHXZ", %t0
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v25, align 1
  %t3 = load i8, ptr %v25, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  %t5 = load ptr, ptr %v23, align 8
  br label %L3
L3:
  %t6 = phi ptr [ @"??BA@@QEBAHXZ", %L1 ], [ %t5, %L2 ]
  store ptr %t6, ptr %v26, align 8
  store ptr @"??BA@@QEAAAEAHXZ", ptr %v27, align 8
  %t7 = load ptr, ptr %v27, align 8
  %t8 = call ptr %t7(ptr %v22)
  store i32 9, ptr %t8, align 4
  %t9 = load ptr, ptr %v23, align 8
  %t10 = call i32 %t9(ptr %v22)
  %t11 = load ptr, ptr %v24, align 8
  %t12 = call i32 %t11(ptr %v22)
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr %v26, align 8
  %t16 = call i32 %t15(ptr %v22)
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t14, %t17
  %t19 = load i8, ptr %v25, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = add nsw i32 %t18, %t22
  %t24 = icmp eq ptr null, null
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 2000000
  %t27 = add nsw i32 %t23, %t26
  %t28 = load ptr, ptr %v23, align 8
  %t29 = icmp eq ptr null, %t28
  %t30 = zext i1 %t29 to i32
  %t31 = mul nsw i32 %t30, 4000000
  %t32 = add nsw i32 %t27, %t31
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"??BA@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??BA@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BA@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BA@@QEAAAEAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

