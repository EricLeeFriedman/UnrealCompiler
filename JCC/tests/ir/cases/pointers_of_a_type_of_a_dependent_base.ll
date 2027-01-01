target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$D@H@@QEAAHH@Z"(ptr %v28, i32 3)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?f@?$D@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  store ptr %v21, ptr %v23, align 8
  store ptr %v21, ptr %v24, align 8
  store ptr %v21, ptr %v25, align 8
  store ptr %v21, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  store i32 9, ptr %t0, align 4
  %t1 = load ptr, ptr %v23, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v24, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v25, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

$"?f@?$D@H@@QEAAHH@Z" = comdat any

