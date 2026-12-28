target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca i32, align 4
  %v35 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0V@@QEAA@HH@Z"(ptr %v32, i32 3, i32 1)
  %t1 = call ptr @"??0V@@QEAA@H@Z"(ptr %v33, i32 4)
  store i32 5, ptr %v34, align 4
  %t2 = call ptr @"??0V@@QEAA@HH@Z"(ptr %v35, i32 3, i32 1)
  %t3 = load i32, ptr %v32, align 4
  %t4 = mul nsw i32 %t3, 10000
  %t5 = load i32, ptr %v33, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v34, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr %v35, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  store i32 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v26, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v27, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0V@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v29, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0V@@QEAA@H@Z" = comdat any

