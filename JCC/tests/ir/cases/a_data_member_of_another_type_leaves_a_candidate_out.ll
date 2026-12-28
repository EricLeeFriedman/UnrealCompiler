target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@UX@@@@YAHPEAU?$foo@UX@@$0A@@@@Z"(ptr null)
  %t1 = call i8 (...) @"??$f@UY@@@@YADZZ"(i32 0)
  %t2 = sext i8 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@UX@@@@YAHPEAU?$foo@UX@@$0A@@@@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 3
}

$"??$f@UX@@@@YAHPEAU?$foo@UX@@$0A@@@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$f@UY@@@@YADZZ"(...) comdat {
L0:
  %t0 = trunc i32 4 to i8
  ret i8 %t0
}

$"??$f@UY@@@@YADZZ" = comdat any

