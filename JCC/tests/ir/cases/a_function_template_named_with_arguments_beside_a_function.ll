target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca ptr, align 8
  store ptr @"??$G@N@@YAHH@Z", ptr %v22, align 8
  %t0 = call i32 @"??$Call@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr @"??$G@F@@YAHH@Z")
  %t1 = mul nsw i32 %t0, 100
  %t2 = load ptr, ptr %v22, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$G@N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = trunc i64 8 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$G@N@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$G@F@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = trunc i64 2 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$G@F@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Call@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = call i32 %t0(i32 5)
  ret i32 %t1
}

$"??$Call@P6AHH@Z@@YAHP6AHH@Z@Z" = comdat any

