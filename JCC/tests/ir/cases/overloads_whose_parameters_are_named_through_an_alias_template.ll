target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store i32 0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr %v30, align 4
  %t2 = load i32, ptr %v30, align 4
  %t3 = add nsw i32 %t2, 20
  store i32 %t3, ptr %v30, align 4
  store i32 3, ptr %v34, align 4
  %t4 = load i32, ptr %v30, align 4
  %t5 = call i32 @"??$use@H@@YAHAEAH@Z"(ptr %v34)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$use@$$A6AHH@Z@@YAHA6AHH@Z@Z"(ptr @"?f@@YAHH@Z")
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$use@H@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  ret i32 1
}

$"??$use@H@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use@$$A6AHH@Z@@YAHA6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  ret i32 1
}

$"??$use@$$A6AHH@Z@@YAHA6AHH@Z@Z" = comdat any

