target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?D@N@@3U?$Delegate@$$A6AHH@Z@@A" = dso_local global <{ ptr }> <{ ptr @"?twice@@YAHH@Z" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Execute@?$Delegate@$$A6AHH@Z@@QEBAHH@Z"(ptr @"?D@N@@3U?$Delegate@$$A6AHH@Z@@A", i32 21)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?twice@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Execute@?$Delegate@$$A6AHH@Z@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v16, align 4
  %t3 = call i32 %t1(i32 %t2)
  ret i32 %t3
}

$"?Execute@?$Delegate@$$A6AHH@Z@@QEBAHH@Z" = comdat any

