target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [12 x i8], align 4
  %v29 = alloca [12 x i8], align 4
  %v30 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0FVector3i@@QEAA@HHH@Z"(ptr %v28, i32 1, i32 2, i32 3)
  %t1 = call ptr @"??0FVector3i@@QEAA@XZ"(ptr %v29)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 12, i1 false)
  store i32 0, ptr %v30, align 4
  %t2 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 7, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v30, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load i32, ptr %v28, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = getelementptr inbounds i8, ptr %v28, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = getelementptr inbounds i8, ptr %v28, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr %v29, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v30, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??0FVector3i@@QEAA@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  store i32 %a2, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v20, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = load i32, ptr %v21, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 8
  %t8 = load i32, ptr %v22, align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0FVector3i@@QEAA@HHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FVector3i@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 0, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0FVector3i@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

