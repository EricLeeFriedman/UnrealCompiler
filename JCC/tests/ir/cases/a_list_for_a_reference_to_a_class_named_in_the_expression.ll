target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"?of@@YAHAEBUPair@@@Z"(ptr %m0)
  store i32 %t1, ptr %v32, align 4
  call void @"??1Pair@@QEAA@XZ"(ptr %m0)
  %t2 = load i32, ptr %v32, align 4
  %t3 = mul nsw i32 %t2, 7
  %t4 = load i32, ptr @"?ended@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 3, ptr %m1, align 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 4, ptr %t6, align 4
  store ptr %m1, ptr %v33, align 8
  %t7 = load i32, ptr %v32, align 4
  %t8 = mul nsw i32 %t7, 7
  %t9 = load i32, ptr @"?ended@@3HA", align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load ptr, ptr %v33, align 8
  %t12 = call i32 @"?of@@YAHAEBUPair@@@Z"(ptr %t11)
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v32, align 4
  call void @"??1Pair@@QEAA@XZ"(ptr %m1)
  %t14 = load i32, ptr %v32, align 4
  %t15 = mul nsw i32 %t14, 7
  %t16 = load i32, ptr @"?ended@@3HA", align 4
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v32, align 4
  %t18 = load i32, ptr %v32, align 4
  %t19 = mul nsw i32 %t18, 7
  %t20 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %m2, i32 5, i32 6)
  %t21 = load i32, ptr %m2, align 4
  %t22 = add nsw i32 %t19, %t21
  %t23 = call ptr @"??0Made@@QEAA@H@Z"(ptr %m3, i32 7)
  %t24 = load i32, ptr %m3, align 4
  %t25 = add nsw i32 %t22, %t24
  store i32 %t25, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  store i32 8, ptr %v34, align 4
  %t26 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 9, ptr %t26, align 4
  %t27 = load i32, ptr %v32, align 4
  %t28 = mul nsw i32 %t27, 7
  %t29 = icmp eq ptr %v34, %v34
  %t30 = zext i1 %t29 to i32
  %t31 = add nsw i32 %t28, %t30
  store i32 %t31, ptr %v32, align 4
  %t32 = load i32, ptr %v32, align 4
  %t33 = mul nsw i32 %t32, 7
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 1, ptr %m4, align 4
  %t34 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t34, align 4
  %t35 = getelementptr inbounds i8, ptr %m4, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t35, i8 0, i64 8, i1 false)
  store i32 3, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %t35, i64 4
  store i32 4, ptr %t36, align 4
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 8
  %t39 = getelementptr inbounds i8, ptr %m4, i64 %t38
  %t40 = call i32 @"?of@@YAHAEBUPair@@@Z"(ptr %t39)
  %t41 = add nsw i32 %t33, %t40
  store i32 %t41, ptr %v32, align 4
  %t42 = getelementptr inbounds i8, ptr %m4, i64 8
  call void @"??1Pair@@QEAA@XZ"(ptr %t42)
  call void @"??1Pair@@QEAA@XZ"(ptr %m4)
  %t43 = load i32, ptr %v32, align 4
  %t44 = mul nsw i32 %t43, 7
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  %t45 = call i32 @"?of@@YAHAEBUPair@@@Z"(ptr %m5)
  %t46 = add nsw i32 %t44, %t45
  store i32 %t46, ptr %v32, align 4
  call void @"??1Pair@@QEAA@XZ"(ptr %m5)
  %t47 = load i32, ptr %v32, align 4
  %t48 = mul nsw i32 %t47, 7
  %t49 = load i32, ptr @"?ended@@3HA", align 4
  %t50 = add nsw i32 %t48, %t49
  call void @"??1Pair@@QEAA@XZ"(ptr %v34)
  ret i32 %t50
}

define internal i32 @"?of@@YAHAEBUPair@@@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v29, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local void @"??1Pair@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Pair@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  %t3 = load i32, ptr %v21, align 4
  %t4 = mul nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Made@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Made@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

