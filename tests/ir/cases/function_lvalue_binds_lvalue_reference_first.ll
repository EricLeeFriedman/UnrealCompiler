target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?which@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?pick@@YAHA6AHXZ@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  ret i32 1
}

define dso_local i32 @"?pick@@YAH$$Q6AHXZ@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i32 2
}

define dso_local i32 @"?g@@YAHA6AHXZ@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca ptr, align 8
  %t0 = call ptr @"??$fwd@A6AHXZ@@YAA6AHXZA6AHXZ@Z"(ptr @"?f@@YAHXZ")
  store ptr %t0, ptr %v37, align 8
  %t1 = call i32 @"?pick@@YAHA6AHXZ@Z"(ptr @"?f@@YAHXZ")
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v37, align 8
  %t4 = call i32 %t3()
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v37, align 8
  %t7 = call i32 @"?g@@YAHA6AHXZ@Z"(ptr %t6)
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??$fwd@A6AHXZ@@YAA6AHXZA6AHXZ@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$fwd@A6AHXZ@@YAA6AHXZA6AHXZ@Z" = comdat any

