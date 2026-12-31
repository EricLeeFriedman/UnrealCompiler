target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %t0 = call ptr @"?pos@?$it@H@@QEAAAEAHXZ"(ptr %v37)
  store i32 3, ptr %t0, align 4
  store i32 20, ptr %v38, align 4
  %t1 = call ptr @"?pos@?$it@H@@QEAAAEAHXZ"(ptr %v37)
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"?f@other@@QEAAHXZ"(ptr %v38)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"?pos@?$it@H@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?get@?$box@H@@QEAAAEAHXZ"(ptr %t0)
  ret ptr %t1
}

$"?pos@?$it@H@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@other@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?get@plain@@QEAAAEAHXZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"?f@other@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$box@H@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?get@?$box@H@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?get@plain@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?get@plain@@QEAAAEAHXZ" = comdat any

