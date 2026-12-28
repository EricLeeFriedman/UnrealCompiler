target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_foo@c_x@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  ret i32 1
}

define dso_local i32 @"?c_foo@@YAHM@Z"(float %a0) {
L0:
  %v14 = alloca float, align 4
  store float %a0, ptr %v14, align 4
  ret i32 2
}

define dso_local i32 @"?c_take@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 %t0(i32 0)
  ret i32 %t1
}

define dso_local ptr @"?c_get@@YAP6AHM@ZXZ"() {
L0:
  ret ptr @"?c_foo@@YAHM@Z"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr @"?c_foo@c_x@@YAHH@Z", ptr %v28, align 8
  store ptr @"??$c_foo@H@@YAHPEAH@Z", ptr %v30, align 8
  store i32 0, ptr %v31, align 4
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call i32 %t0(i32 0)
  %t2 = call ptr @"?c_get@@YAP6AHM@ZXZ"()
  %t3 = sitofp i32 0 to float
  %t4 = call i32 %t2(float %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  %t7 = load ptr, ptr %v30, align 8
  %t8 = call i32 %t7(ptr %v31)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = call i32 @"?c_take@@YAHP6AHH@Z@Z"(ptr @"?c_foo@c_x@@YAHH@Z")
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?c_foo@c_x@@YAHH@Z"(i32 1)
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$c_foo@H@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 5
}

$"??$c_foo@H@@YAHPEAH@Z" = comdat any

