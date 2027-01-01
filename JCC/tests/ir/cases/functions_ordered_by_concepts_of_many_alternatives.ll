target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@D@@YAHD@Z"(i8 97)
  %t1 = call i32 @"??$g@H@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$g@D@@YAHD@Z"(i8 97)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$h@H@@YAHH@Z"(i32 1)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$f@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v46 = alloca i8, align 1
  store i8 %a0, ptr %v46, align 1
  ret i32 3
}

$"??$f@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  ret i32 10
}

$"??$g@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v58 = alloca i8, align 1
  store i8 %a0, ptr %v58, align 1
  ret i32 20
}

$"??$g@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  ret i32 40
}

$"??$h@H@@YAHH@Z" = comdat any

