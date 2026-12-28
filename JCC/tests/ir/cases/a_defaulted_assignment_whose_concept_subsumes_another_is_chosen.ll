target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [8 x i8], align 4
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 8, i1 false)
  store i32 1, ptr %v36, align 4
  %t0 = getelementptr inbounds i8, ptr %v36, i64 4
  store i32 1, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 8, i1 false)
  store i32 2, ptr %v37, align 4
  %t1 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr %v37, align 4
  store i32 %t2, ptr %v36, align 4
  %t3 = getelementptr inbounds i8, ptr %v36, i64 4
  %t4 = getelementptr inbounds i8, ptr %v37, i64 4
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 4, i1 false)
  store i32 1, ptr %v38, align 4
  %t6 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 1, ptr %t6, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 2, ptr %v39, align 4
  %t7 = getelementptr inbounds i8, ptr %v39, i64 4
  store i32 2, ptr %t7, align 4
  %t8 = call ptr @"??4?$Box@UOdd@@@@QEAAAEAU0@AEBU0@@Z"(ptr %v38, ptr %v39)
  %t9 = getelementptr inbounds i8, ptr %v36, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10000
  %t12 = getelementptr inbounds i8, ptr %v38, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t11, %t14
  %t16 = load i32, ptr %v38, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = mul nsw i32 1, 10
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??4?$Box@UOdd@@@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??4Odd@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t0)
  %t3 = load ptr, ptr %v23, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 100
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 %t6, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??4?$Box@UOdd@@@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Odd@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Odd@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

