target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$B@H@@QEAAHH@Z"(ptr %v27, i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?f@?$A@H@@QEAAHN@Z"(ptr %v27, double 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f@?$A@H@@QEAAHH@Z"(ptr %v27, i32 1)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?f@?$B@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  ret i32 3
}

$"?f@?$B@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$A@H@@QEAAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v17, align 8
  ret i32 2
}

$"?f@?$A@H@@QEAAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$A@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  ret i32 1
}

$"?f@?$A@H@@QEAAHH@Z" = comdat any

