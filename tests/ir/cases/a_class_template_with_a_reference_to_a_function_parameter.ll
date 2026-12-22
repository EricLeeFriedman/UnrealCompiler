target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?note@@YAXPEAH@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?seen@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?seen@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  store i32 5, ptr %v31, align 4
  call void @"??$fire@H$1?note@@YAXPEAH@Z@@YAXAEAU?$Hook@H$1?note@@YAXPEAH@Z@@PEAH@Z"(ptr %v30, ptr %v31)
  call void @"?call@?$Hook@H$1?note@@YAXPEAH@Z@@QEAAXPEAH@Z"(ptr %v30, ptr %v31)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$fire@H$1?note@@YAXPEAH@Z@@YAXAEAU?$Hook@H$1?note@@YAXPEAH@Z@@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %v26, align 8
  call void @"?call@?$Hook@H$1?note@@YAXPEAH@Z@@QEAAXPEAH@Z"(ptr %t0, ptr %t1)
  ret void
}

$"??$fire@H$1?note@@YAXPEAH@Z@@YAXAEAU?$Hook@H$1?note@@YAXPEAH@Z@@PEAH@Z" = comdat any

define linkonce_odr dso_local void @"?call@?$Hook@H$1?note@@YAXPEAH@Z@@QEAAXPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  call void @"?note@@YAXPEAH@Z"(ptr %t0)
  ret void
}

$"?call@?$Hook@H$1?note@@YAXPEAH@Z@@QEAAXPEAH@Z" = comdat any

