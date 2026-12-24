target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 1000
  %t1 = mul nsw i32 1, 100
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$t1@$$T@@YA?AW4is@@$$T@Z"(ptr null)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = add nsw i32 %t5, 2
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$t1@$$T@@YA?AW4is@@$$T@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i32 1
}

$"??$t1@$$T@@YA?AW4is@@$$T@Z" = comdat any

