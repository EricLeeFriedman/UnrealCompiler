target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?three@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %t0 = call i32 @"?three@@YAHXZ"()
  store i32 %t0, ptr %v24, align 4
  %t1 = load i32, ptr %v24, align 4
  %t2 = mul nsw i32 %t1, 10
  store i32 %t2, ptr %v25, align 4
  %t3 = load i32, ptr %v25, align 4
  %t4 = call i32 @"??$twice@H@@YAHH@Z"(i32 %t3)
  store i32 %t4, ptr %v26, align 4
  %t5 = load i32, ptr %v24, align 4
  %t6 = load i32, ptr %v25, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v26, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$twice@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v19 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = load i32, ptr %v19, align 4
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v22, align 4
  %t3 = load i32, ptr %v22, align 4
  ret i32 %t3
}

$"??$twice@H@@YAHH@Z" = comdat any

