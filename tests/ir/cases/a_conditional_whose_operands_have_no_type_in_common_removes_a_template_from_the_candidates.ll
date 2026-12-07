target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$f@HH@@YAHZZ"(i32 0)
  %t1 = call i32 @"??$f@HPEAHPEBH@@YAHH@Z"(i32 0)
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 (...) @"??$g@HJ@@YAHZZ"(i32 0)
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$g@H$$CBHPEBH@@YAHH@Z"(i32 0)
  %t8 = mul nsw i32 1000, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$f@HH@@YAHZZ"(...) comdat {
L0:
  ret i32 1
}

$"??$f@HH@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@HPEAHPEBH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  ret i32 2
}

$"??$f@HPEAHPEBH@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@HJ@@YAHZZ"(...) comdat {
L0:
  ret i32 4
}

$"??$g@HJ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H$$CBHPEBH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  ret i32 8
}

$"??$g@H$$CBHPEBH@@YAHH@Z" = comdat any

