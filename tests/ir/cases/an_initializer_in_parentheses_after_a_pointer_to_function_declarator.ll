target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?thrice@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr @"?thrice@@YAHH@Z", ptr %v23, align 8
  store ptr @"?twice@@YAHH@Z", ptr %v25, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = call i32 %t0(i32 5)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v25, align 8
  %t4 = call i32 %t3(i32 4)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"??$pick@H@@YAHH@Z"(i32 1)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$pick@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v16 = alloca i32, align 4
  %v20 = alloca ptr, align 8
  store i32 %a0, ptr %v16, align 4
  store ptr @"?twice@@YAHH@Z", ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %v16, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

$"??$pick@H@@YAHH@Z" = comdat any

