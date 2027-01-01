target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?told@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [1 x i8], align 1
  %v38 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@Z@@QEAAA6AXH@ZXZ"(ptr %v36)
  store ptr %t0, ptr %v38, align 8
  %t1 = call ptr @"??$?BM@Z@@QEAAA6AXM@ZXZ"(ptr %v36)
  store ptr %t1, ptr %v40, align 8
  %t2 = load ptr, ptr %v38, align 8
  call void %t2(i32 3)
  %t3 = load ptr, ptr %v40, align 8
  call void %t3(float 0x3FF8000000000000)
  %t4 = load i32, ptr @"?told@@3HA", align 4
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??$?BH@Z@@QEAAA6AXH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"?of@Z@@SAA6AXH@ZPEAH@Z"(ptr null)
  ret ptr %t0
}

$"??$?BH@Z@@QEAAA6AXH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BM@Z@@QEAAA6AXM@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"?of@Z@@SAA6AXM@ZPEAM@Z"(ptr null)
  ret ptr %t0
}

$"??$?BM@Z@@QEAAA6AXM@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"?of@Z@@SAA6AXH@ZPEAH@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  ret ptr @"?add_int@@YAXH@Z"
}

$"?of@Z@@SAA6AXH@ZPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?of@Z@@SAA6AXM@ZPEAM@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret ptr @"?add_float@@YAXM@Z"
}

$"?of@Z@@SAA6AXM@ZPEAM@Z" = comdat any

define internal void @"?add_int@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = load i32, ptr @"?told@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?told@@3HA", align 4
  ret void
}

define internal void @"?add_float@@YAXM@Z"(float %a0) {
L0:
  %v14 = alloca float, align 4
  store float %a0, ptr %v14, align 4
  %t0 = load float, ptr %v14, align 4
  %t1 = sitofp i32 10 to float
  %t2 = fmul float %t0, %t1
  %t3 = fptosi float %t2 to i32
  %t4 = load i32, ptr @"?told@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?told@@3HA", align 4
  ret void
}

