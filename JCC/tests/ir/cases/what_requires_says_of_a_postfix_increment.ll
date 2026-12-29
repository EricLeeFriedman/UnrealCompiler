target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v83 = alloca [2 x i32], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [8 x i8], align 8
  %v86 = alloca [4 x i8], align 4
  %v87 = alloca i32, align 4
  %v88 = alloca [10 x i32], align 4
  %v89 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v83, i8 0, i64 8, i1 false)
  store i32 4, ptr %v83, align 4
  %t0 = getelementptr inbounds i8, ptr %v83, i64 4
  store i32 5, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v84, i8 0, i64 4, i1 false)
  store i32 3, ptr %v84, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v85, i8 0, i64 8, i1 false)
  store ptr %v83, ptr %v85, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v86, i8 0, i64 4, i1 false)
  store i32 6, ptr %v86, align 4
  store i32 0, ptr %v87, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v88, i8 0, i64 40, i1 false)
  store i32 100, ptr %v88, align 4
  %t1 = getelementptr inbounds i8, ptr %v88, i64 4
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v88, i64 8
  store i32 1111, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v88, i64 12
  store i32 1111, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v88, i64 16
  store i32 100, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v88, i64 20
  store i32 100, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v88, i64 24
  store i32 0, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v88, i64 28
  store i32 1111, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v88, i64 32
  store i32 1111, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v88, i64 36
  store i32 0, ptr %t9, align 4
  store ptr %v88, ptr %m0, align 8
  %t10 = getelementptr inbounds i8, ptr %v88, i64 40
  store ptr %t10, ptr %m1, align 8
  br label %L1
L1:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = load ptr, ptr %m1, align 8
  %t13 = icmp ne ptr %t11, %t12
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %m0, align 8
  %t15 = load i32, ptr %t14, align 4
  store i32 %t15, ptr %v89, align 4
  %t16 = load i32, ptr %v87, align 4
  %t17 = mul nsw i32 %t16, 7
  %t18 = load i32, ptr %v89, align 4
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v87, align 4
  br label %L3
L3:
  %t20 = load ptr, ptr %m0, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  store ptr %t21, ptr %m0, align 8
  br label %L1
L4:
  %t22 = call ptr @"??BD@@QEAAAEAHXZ"(ptr %v84)
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t23, 1
  store i32 %t24, ptr %t22, align 4
  %t25 = load i32, ptr %v87, align 4
  %t26 = load i32, ptr %v84, align 4
  %t27 = add nsw i32 %t25, %t26
  %t28 = call ptr @"??BPt@@QEAAAEAPEAHXZ"(ptr %v85)
  %t29 = load ptr, ptr %t28, align 8
  %t30 = mul i64 1, 4
  %t31 = getelementptr inbounds i8, ptr %t29, i64 %t30
  store ptr %t31, ptr %t28, align 8
  %t32 = load i32, ptr %t29, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = add nsw i32 %t27, %t33
  %t35 = load ptr, ptr %v85, align 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = add nsw i32 %t34, %t37
  %t39 = call i32 @"??E@YAHAEBUFr@@H@Z"(ptr %v86, i32 0)
  %t40 = add nsw i32 %t38, %t39
  %t41 = call ptr @"??BFr@@QEAAAEAHXZ"(ptr %v86)
  %t42 = load i32, ptr %t41, align 4
  %t43 = add nsw i32 %t42, -1
  store i32 %t43, ptr %t41, align 4
  %t44 = add nsw i32 %t40, %t42
  ret i32 %t44
}

define linkonce_odr dso_local ptr @"??BD@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BD@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BPt@@QEAAAEAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BPt@@QEAAAEAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??E@YAHAEBUFr@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  store ptr %a0, ptr %v61, align 8
  store i32 %a1, ptr %v62, align 4
  ret i32 50
}

$"??E@YAHAEBUFr@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BFr@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BFr@@QEAAAEAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

