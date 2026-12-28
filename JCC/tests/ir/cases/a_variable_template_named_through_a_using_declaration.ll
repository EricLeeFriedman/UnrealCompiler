target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  %t0 = call i32 @"??$f@H@@YAKXZ"()
  %t1 = call i32 @"??$g@D@@YAKXZ"()
  %t2 = add i32 %t0, %t1
  %t3 = add i32 %t2, 2
  %t4 = add i32 %t3, 9
  store i32 %t4, ptr %v32, align 4
  %t5 = load i32, ptr %v32, align 4
  %t6 = add i32 %t5, 100
  store i32 %t6, ptr %v32, align 4
  %t7 = load i32, ptr %v32, align 4
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$f@H@@YAKXZ"() comdat {
L0:
  ret i32 4
}

$"??$f@H@@YAKXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@D@@YAKXZ"() comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 2, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  ret i32 %t0
}

$"??$g@D@@YAKXZ" = comdat any

