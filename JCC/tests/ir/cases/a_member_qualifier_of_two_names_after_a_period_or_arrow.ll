target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?of@@YAHAEAU?$iter@H@@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call ptr @"?get@?$mixin@H@@QEAAAEAHXZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v26, align 8
  %t4 = call ptr @"?get@?$mixin@H@@QEAAAEAHXZ"(ptr %t3)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  store i32 0, ptr %v29, align 4
  %t0 = call ptr @"?pos@?$iter@H@@QEAAAEAHXZ"(ptr %v29)
  store i32 4, ptr %t0, align 4
  %t1 = call i32 @"?held@?$iter@H@@QEAAHXZ"(ptr %v29)
  %t2 = call i32 @"?again@?$iter@H@@QEAAHXZ"(ptr %v29)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?of@@YAHAEAU?$iter@H@@@Z"(ptr %v29)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"?get@?$mixin@H@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?get@?$mixin@H@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?pos@?$iter@H@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?get@?$mixin@H@@QEAAAEAHXZ"(ptr %t0)
  ret ptr %t1
}

$"?pos@?$iter@H@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?held@?$iter@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?held@?$iter@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?again@?$iter@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?get@?$mixin@H@@QEAAAEAHXZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?again@?$iter@H@@QEAAHXZ" = comdat any

