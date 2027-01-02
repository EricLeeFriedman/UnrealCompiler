target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  store i32 4, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = call i32 (...) @"??$g@UP@@@@YAHZZ"(i32 0)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$g@UP@@@@YAHZZ"(...) comdat {
L0:
  ret i32 5
}

$"??$g@UP@@@@YAHZZ" = comdat any

