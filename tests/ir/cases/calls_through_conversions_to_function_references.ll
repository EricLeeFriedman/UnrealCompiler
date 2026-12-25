target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?inc@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?dbl@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BC@@QEBAA6AHH@ZXZ"(ptr %v31)
  %t1 = call i32 %t0(i32 3)
  %t2 = call ptr @"??BRv@@QEHAAA6AHH@ZXZ"(ptr %m0)
  %t3 = call i32 %t2(i32 5)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = call ptr @"??BC@@QEBAA6AHH@ZXZ"(ptr %v32)
  %t7 = call i32 %t6(i32 10)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = call i32 @"?go@S@@QEAAHXZ"(ptr %v33)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??BC@@QEBAHXZ"(ptr %v31)
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??BC@@QEBAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?inc@@YAHH@Z"
}

$"??BC@@QEBAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BRv@@QEHAAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?dbl@@YAHH@Z"
}

$"??BRv@@QEHAAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??BC@@QEBAA6AHH@ZXZ"(ptr %t0)
  %t2 = call i32 %t1(i32 7)
  ret i32 %t2
}

$"?go@S@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BC@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"??BC@@QEBAHXZ" = comdat any

