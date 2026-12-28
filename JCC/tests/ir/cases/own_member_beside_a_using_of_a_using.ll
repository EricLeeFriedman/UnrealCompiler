target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca ptr, align 8
  store i32 5, ptr %v33, align 4
  store ptr %v33, ptr %v34, align 8
  %t0 = call i32 @"?g@B5@@QEAAHH@Z"(ptr %v33, i32 1)
  %t1 = load ptr, ptr %v34, align 8
  %t2 = call i32 @"?g@B5@@QEAAHH@Z"(ptr %t1, i32 1)
  %t3 = mul nsw i32 100, %t2
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i32 @"?s@B5@@SAHH@Z"(i32 1)
  %t6 = mul nsw i32 10000, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v33, align 4
  %t9 = mul nsw i32 100000, %t8
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?g@B5@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  ret i32 16
}

$"?g@B5@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@B5@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 7
}

$"?s@B5@@SAHH@Z" = comdat any

