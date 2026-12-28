target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?one@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?two@n@@YAHH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$call@$MP6AHH@Z1?one@@YAHH@Z@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$call_pointer@$MP6AHH@Z1?one@@YAHH@Z@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$call_reference@$MP6AHH@Z1?one@@YAHH@Z@@YAHH@Z"(i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$call@$MP6AHH@Z1?two@n@@YAHH@Z@@YAHH@Z"(i32 1)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?two@n@@YAHH@Z"(i32 5)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$call@$MP6AHH@Z1?one@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = call i32 @"?one@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$call@$MP6AHH@Z1?one@@YAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call_pointer@$MP6AHH@Z1?one@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = call i32 @"?one@@YAHH@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 10
  ret i32 %t2
}

$"??$call_pointer@$MP6AHH@Z1?one@@YAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call_reference@$MP6AHH@Z1?one@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = call i32 @"?one@@YAHH@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 100
  ret i32 %t2
}

$"??$call_reference@$MP6AHH@Z1?one@@YAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@$MP6AHH@Z1?two@n@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = call i32 @"?two@n@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$call@$MP6AHH@Z1?two@n@@YAHH@Z@@YAHH@Z" = comdat any

