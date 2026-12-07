target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %v45 = alloca i32, align 4
  %v46 = alloca [3 x i32], align 4
  %v47 = alloca i64, align 8
  store i32 5, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 12, i1 false)
  store i32 1, ptr %v46, align 4
  %t0 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v46, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t2 = sext i32 7 to i64
  store i64 %t2, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v45, align 4
  %t5 = sext i32 %t4 to i64
  store i64 %t5, ptr %t3, align 8
  %t6 = call i64 @"?mix@@YA_KAEBUU128@@@Z"(ptr %m0)
  store i64 %t6, ptr %v47, align 8
  %t7 = load i64, ptr %v47, align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = call ptr @"??0State@@QEAA@PEAXH@Z"(ptr %m1, ptr %v45, i32 30)
  %t10 = call i32 @"?set@@YAHHUState@@@Z"(i32 100, ptr %m1)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 16, i1 false)
  store ptr %v46, ptr %m2, align 8
  %t13 = getelementptr inbounds i8, ptr %m2, i64 8
  store i32 3, ptr %t13, align 4
  %t14 = call i32 @"?total@@YAHUSpan@@@Z"(ptr %m2)
  %t15 = mul nsw i32 %t14, 100000
  %t16 = add nsw i32 %t12, %t15
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 1, ptr %m3, align 4
  %t17 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t17, align 4
  %t18 = call i32 @"?use@@YAHAEBUOpts@@@Z"(ptr %m3)
  %t19 = mul nsw i32 %t18, 1000000
  %t20 = add nsw i32 %t16, %t19
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 4, ptr %m4, align 4
  %t21 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t21, align 4
  %t22 = call i32 @"?use@@YAHAEBUOpts@@@Z"(ptr %m4)
  %t23 = mul nsw i32 %t22, 3
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i64 @"?mix@@YA_KAEBUU128@@@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 3 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = load ptr, ptr %v15, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i64, ptr %t5, align 8
  %t7 = add i64 %t3, %t6
  ret i64 %t7
}

$"?mix@@YA_KAEBUU128@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0State@@QEAA@PEAXH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v22, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0State@@QEAA@PEAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?set@@YAHHUState@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca ptr, align 8
  store i32 %a0, ptr %v24, align 4
  store ptr %a1, ptr %v25, align 8
  %t0 = load i32, ptr %v24, align 4
  %t1 = load ptr, ptr %v25, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  %t5 = load ptr, ptr %v25, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

$"?set@@YAHHUState@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?total@@YAHUSpan@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v34, align 8
  store i32 0, ptr %v36, align 4
  store i32 0, ptr %v37, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v37, align 4
  %t1 = load ptr, ptr %v34, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %v34, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %v37, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v36, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v36, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v37, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v37, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v36, align 4
  ret i32 %t16
}

$"?total@@YAHUSpan@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?use@@YAHAEBUOpts@@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v42, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?use@@YAHAEBUOpts@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

