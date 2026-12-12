target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$HasEq@UUClass@@U?$TSub@H@@@@YAHZZ"(i32 0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$HasEq@UUClass@@U?$TSub@H@@@@YAHZZ"(...) comdat {
L0:
  ret i32 1
}

$"??$HasEq@UUClass@@U?$TSub@H@@@@YAHZZ" = comdat any

