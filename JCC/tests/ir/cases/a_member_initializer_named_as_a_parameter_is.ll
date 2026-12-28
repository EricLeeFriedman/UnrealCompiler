target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i32], align 4
  %v30 = alloca [16 x i8], align 8
  %v31 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 16, i1 false)
  store i32 1, ptr %v29, align 4
  %t0 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v29, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v29, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = call ptr @"??0?$Iter@H$02@@QEAA@PEAHH@Z"(ptr %v30, ptr %v29, i32 7)
  %t4 = call ptr @"??0Plain@@QEAA@H@Z"(ptr %v31, i32 5)
  %t5 = load ptr, ptr %v30, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v30, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = getelementptr inbounds i8, ptr %v30, i64 12
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i32, ptr %v31, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t14, %t16
  %t18 = getelementptr inbounds i8, ptr %v31, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10000
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??0?$Iter@H$02@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  store i32 %a1, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v20, align 4
  %t5 = sdiv i32 %t4, 3
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 12
  %t7 = load i32, ptr %v20, align 4
  %t8 = srem i32 %t7, 3
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$Iter@H$02@@QEAA@PEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v26, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v26, align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Plain@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

