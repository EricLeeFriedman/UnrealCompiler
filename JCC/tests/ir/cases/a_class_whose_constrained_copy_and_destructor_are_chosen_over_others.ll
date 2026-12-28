target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca i32, align 4
  %t0 = call ptr @"??0?$Holder@H@@QEAA@H@Z"(ptr %v32, i32 3)
  %t1 = load i32, ptr %v32, align 4
  store i32 %t1, ptr %v33, align 4
  %t2 = mul nsw i32 1, 1000
  %t3 = mul nsw i32 1, 10
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v34, align 4
  %t5 = load i32, ptr %v34, align 4
  %t6 = load i32, ptr %v33, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$Holder@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Holder@H@@QEAA@H@Z" = comdat any

