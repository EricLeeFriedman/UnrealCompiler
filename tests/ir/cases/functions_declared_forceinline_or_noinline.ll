target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Cold@S@@QEAAHH@Z"(ptr %this, i32 %a0) noinline {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?A@@YAHH@Z"(i32 %a0) noinline {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = sub nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?B@@YAHH@Z"(i32 %a0) noinline {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = sub nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?E@@YAHH@Z"(i32 %a0) noinline {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = sub nsw i32 %t0, 4
  ret i32 %t1
}

define dso_local i32 @"?D@@YAHH@Z"(i32 %a0) noinline "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sse4.1" {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [1 x i8], align 1
  %t0 = call i32 @"?Cold@S@@QEAAHH@Z"(ptr %v32, i32 1)
  %t1 = call i32 @"?Hot@S@@QEAAHH@Z"(ptr %v32, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?A@@YAHH@Z"(i32 3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?B@@YAHH@Z"(i32 4)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?C@@YAHH@Z"(i32 5)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?D@@YAHH@Z"(i32 1)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"?E@@YAHH@Z"(i32 5)
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"?Hot@S@@QEAAHH@Z"(ptr %this, i32 %a0) alwaysinline comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?Hot@S@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?C@@YAHH@Z"(i32 %a0) alwaysinline comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = sub nsw i32 %t0, 3
  ret i32 %t1
}

$"?C@@YAHH@Z" = comdat any

