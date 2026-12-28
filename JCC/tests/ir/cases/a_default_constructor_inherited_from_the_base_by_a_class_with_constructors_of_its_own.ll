target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [8 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [8 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Base@@QEAA@XZ"(ptr %v41)
  store i32 1, ptr %v42, align 4
  %t1 = getelementptr inbounds i8, ptr %v42, i64 4
  %t2 = call ptr @"??0Base@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??0Base@@QEAA@H@Z"(ptr %v43, i32 3)
  %t4 = call ptr @"??0Base@@QEAA@XZ"(ptr %v44)
  %t5 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 5, ptr %t5, align 4
  %t6 = call ptr @"??0Defaulted@@QEAA@H@Z"(ptr %v45, i32 4)
  %t7 = load i32, ptr %v41, align 4
  %t8 = getelementptr inbounds i8, ptr %v42, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  %t12 = load i32, ptr %v43, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v44, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t14, %t16
  %t18 = getelementptr inbounds i8, ptr %v44, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10000
  %t21 = add nsw i32 %t17, %t20
  %t22 = load i32, ptr %v45, align 4
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Base@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Defaulted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Defaulted@@QEAA@H@Z" = comdat any

