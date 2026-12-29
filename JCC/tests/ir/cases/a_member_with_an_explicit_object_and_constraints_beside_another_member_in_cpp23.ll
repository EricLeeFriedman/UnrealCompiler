target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?xs@?$S@H@@SAH_VU1@@Z"(i8 %t0)
  %t2 = call i32 @"?st@?$S@H@@SAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?ix@?$S@H@@QEAAHXZ"(ptr %v36)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?xi@?$S@H@@QEAAHXZ"(ptr %v36)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?xi_ref@?$S@H@@SAH_V$$QEAU1@@Z"(ptr %v36)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"?xs@?$S@H@@SAH_VU1@@Z"(i8 %a0) comdat {
L0:
  %v17 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v17, align 1
  ret i32 10
}

$"?xs@?$S@H@@SAH_VU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?st@?$S@H@@SAHXZ"() comdat {
L0:
  ret i32 20
}

$"?st@?$S@H@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?ix@?$S@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?ix@?$S@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?xi@?$S@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?xi@?$S@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?xi_ref@?$S@H@@SAH_V$$QEAU1@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 10
}

$"?xi_ref@?$S@H@@SAH_V$$QEAU1@@Z" = comdat any

