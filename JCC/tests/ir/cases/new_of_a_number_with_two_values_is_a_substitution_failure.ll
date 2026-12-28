target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$f@H@@YAHZZ"(i32 0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$f@Utwo@@@@YAHPEAPEAUtwo@@@Z"(ptr null)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$f@H@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@Utwo@@@@YAHPEAPEAUtwo@@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  ret i32 1
}

$"??$f@Utwo@@@@YAHPEAPEAUtwo@@@Z" = comdat any

