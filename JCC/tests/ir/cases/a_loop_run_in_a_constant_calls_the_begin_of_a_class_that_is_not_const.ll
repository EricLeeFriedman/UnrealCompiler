target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?m@@3UM@@B" = internal constant [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %t0 = icmp eq i32 123, 123
  %t1 = icmp eq i32 23, 23
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = icmp eq i32 567, 567
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t5, %t8
  %t10 = icmp eq i32 146, 146
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 8
  %t13 = add nsw i32 %t9, %t12
  %t14 = icmp eq i32 123, 123
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 16
  %t17 = add nsw i32 %t13, %t16
  %t18 = icmp eq i32 23, 23
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 32
  %t21 = add nsw i32 %t17, %t20
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t22 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t23, align 4
  %t24 = call i32 @"?digits@@YAHUR@@@Z"(ptr %m0)
  %t25 = mul nsw i32 %t24, 100
  %t26 = add nsw i32 %t21, %t25
  ret i32 %t26
}

define linkonce_odr dso_local i32 @"?digits@@YAHUR@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v18 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 0, ptr %v20, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = call ptr @"?begin@R@@QEAAPEAHXZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@R@@QEAAPEAHXZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v21, align 4
  %t8 = load i32, ptr %v20, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v21, align 4
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v20, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v20, align 4
  ret i32 %t14
}

$"?digits@@YAHUR@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@R@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@R@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@R@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@R@@QEAAPEAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

