target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v72 = alloca [1 x i8], align 1
  %t0 = call i32 @"?go@?$Multi@$$A6AXH@ZUPol@@@@QEBAHH@Z"(ptr %v72, i32 7)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?go@?$Multi@$$A6AXH@ZUPol@@@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v74, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v74, align 4
  %t2 = call i32 @"??$cast@U?$IInst@$$A6AXH@ZUPol@@@@H@?$Base@UPol@@@@QEBAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?go@?$Multi@$$A6AXH@ZUPol@@@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cast@U?$IInst@$$A6AXH@ZUPol@@@@H@?$Base@UPol@@@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v74, align 4
  %t0 = trunc i64 16 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$cast@U?$IInst@$$A6AXH@ZUPol@@@@H@?$Base@UPol@@@@QEBAHH@Z" = comdat any

