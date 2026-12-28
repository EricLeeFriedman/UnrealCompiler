target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [8 x i8], align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 41, ptr %v28, align 4
  store i32 3, ptr %v29, align 4
  %t0 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 4, ptr %t0, align 4
  store ptr %v29, ptr %v30, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 -0
  store ptr %t2, ptr %v31, align 8
  %t3 = call ptr @"??0Wrap@@QEAA@AEBUIn@@@Z"(ptr %m0, ptr %v28)
  %t4 = call i32 @"?get@@YAHPEBUWrap@@@Z"(ptr %m0)
  %t5 = call ptr @"??0Wrap@@QEAA@AEBUIn@@@Z"(ptr %m1, ptr %v28)
  %t6 = load i32, ptr %m1, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %v31, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t8, %t12
  %t14 = load ptr, ptr %v30, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100000
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0Wrap@@QEAA@AEBUIn@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Wrap@@QEAA@AEBUIn@@@Z" = comdat any

define internal i32 @"?get@@YAHPEBUWrap@@@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

