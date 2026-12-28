target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  %t0 = call ptr @"??4Empty@@QEBAAEBU0@AEBU0@@Z"(ptr %v26, ptr %v27)
  %t1 = mul nsw i32 1, 10
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??4Empty@@QEBAAEBU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??4Empty@@QEBAAEBU0@AEBU0@@Z" = comdat any

