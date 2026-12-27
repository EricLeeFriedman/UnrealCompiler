target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [1 x i8], align 1
  %t0 = call i32 @"?after@?$X@H@@QEAAHH@Z"(ptr %v43, i32 1)
  %t1 = call i32 @"?before@?$X@H@@QEAAHH@Z"(ptr %v43, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?inside@?$X@H@@QEAAHH@Z"(ptr %v43, i32 3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr @"?value@?$X@H@@2HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define weak_odr dso_local i32 @"?after@?$X@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

$"?after@?$X@H@@QEAAHH@Z" = comdat any

define weak_odr dso_local i32 @"?before@?$X@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"?before@?$X@H@@QEAAHH@Z" = comdat any

define weak_odr dso_local i32 @"?inside@?$X@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?inside@?$X@H@@QEAAHH@Z" = comdat any

$"?value@?$X@H@@2HA" = comdat any

@"?value@?$X@H@@2HA" = weak_odr dso_local global [4 x i8] c"(\00\00\00", comdat, align 4

