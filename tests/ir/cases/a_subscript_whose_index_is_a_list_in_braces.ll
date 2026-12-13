target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v31 = alloca [32 x i8], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 32, i1 false)
  store i32 1, ptr %v32, align 4
  store i32 2, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v32, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = call ptr @"??AM@@QEAAAEAH$$QEAUK@@@Z"(ptr %v31, ptr %m0)
  store i32 5, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = load i64, ptr %m1, align 4
  %t6 = call ptr @"??AN@@QEAAAEAHUP@@@Z"(ptr %v34, i64 %t5)
  store i32 7, ptr %t6, align 4
  %t7 = sext i32 5 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v31, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 3 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v34, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t10, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??AM@@QEAAAEAH$$QEAUK@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = load ptr, ptr %v19, align 8
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t6, %t11
  %t13 = add nsw i32 %t12, 1
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t15
  ret ptr %t16
}

$"??AM@@QEAAAEAH$$QEAUK@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??AN@@QEAAAEAHUP@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v28, align 4
  %t2 = getelementptr inbounds i8, ptr %v28, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 %t6
  ret ptr %t7
}

$"??AN@@QEAAAEAHUP@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

