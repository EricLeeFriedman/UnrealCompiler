target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v26 = alloca [4 x i32], align 4
  %v27 = alloca [8 x i8], align 8
  %v28 = alloca [8 x i8], align 8
  %v29 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 16, i1 false)
  store i32 1, ptr %v26, align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v26, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v26, i64 12
  store i32 4, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v28, i8 0, i64 8, i1 false)
  store i32 0, ptr %v29, align 4
  %t3 = call ptr @"??4It@@QEAAAEAU0@PEAH@Z"(ptr %v27, ptr %v26)
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v26, i64 %t5
  %t7 = call ptr @"??4It@@QEAAAEAU0@PEAH@Z"(ptr %v28, ptr %t6)
  br label %L1
L1:
  %t8 = load ptr, ptr %v28, align 8
  %t9 = sext i32 4 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v26, i64 %t10
  %t12 = icmp ult ptr %t8, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %v27, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = load ptr, ptr %v28, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  %t18 = load i32, ptr %v29, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v29, align 4
  br label %L3
L3:
  %t20 = load ptr, ptr %v28, align 8
  %t21 = mul i64 1, 4
  %t22 = getelementptr inbounds i8, ptr %t20, i64 %t21
  store ptr %t22, ptr %v28, align 8
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t23 = load i32, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 2, ptr %m2, align 4
  %t24 = load i32, ptr %m2, align 4
  %t25 = call i32 @"??Q@YA?AUSeq@@U0@UTag@@@Z"(i32 %t23, i32 %t24)
  store i32 %t25, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m3, i64 4, i1 false)
  %t26 = load i32, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 3, ptr %m4, align 4
  %t27 = load i32, ptr %m4, align 4
  %t28 = call i32 @"??Q@YA?AUSeq@@U0@UTag@@@Z"(i32 %t26, i32 %t27)
  store i32 %t28, ptr %m5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v30, ptr align 4 %m5, i64 4, i1 false)
  %t29 = load i32, ptr %v29, align 4
  %t30 = mul nsw i32 %t29, 1000
  %t31 = load i32, ptr %v30, align 4
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??4It@@QEAAAEAU0@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4It@@QEAAAEAU0@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??Q@YA?AUSeq@@U0@UTag@@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v22, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v23, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %m0, align 4
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

$"??Q@YA?AUSeq@@U0@UTag@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

