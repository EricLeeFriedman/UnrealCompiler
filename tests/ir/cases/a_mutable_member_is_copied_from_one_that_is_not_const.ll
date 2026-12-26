target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v25)
  %t1 = call ptr @"??0A@@QEAA@XZ"(ptr %v26)
  %t2 = call ptr @"??0N@@QEAA@AEAU0@@Z"(ptr %v27, ptr %v25)
  %t3 = call ptr @"??0N@@QEAA@AEAU0@@Z"(ptr %v28, ptr %v26)
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 8
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 %t6, 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 %t9, 2
  %t11 = add nsw i32 %t8, %t10
  %t12 = zext i1 true to i32
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v29, align 4
  %t14 = load i32, ptr %v29, align 4
  %t15 = mul nsw i32 %t14, 10000
  %t16 = load i32, ptr %v27, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v28, align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0N@@QEAA@H@Z"(ptr %t1, i32 1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0N@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@H@Z" = comdat any

