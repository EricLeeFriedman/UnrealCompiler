target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$f@HUW@@@@YAHZZ"(i32 0)
  %t1 = call i32 @"??$f@HUV@@U1@@@YAHH@Z"(i32 0)
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@HUW@@@@YAHZZ"(...) comdat {
L0:
  ret i32 1
}

$"??$f@HUW@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@HUV@@U1@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  ret i32 2
}

$"??$f@HUV@@U1@@@YAHH@Z" = comdat any

