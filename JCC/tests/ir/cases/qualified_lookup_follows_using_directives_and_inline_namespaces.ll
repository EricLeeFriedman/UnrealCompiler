target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca i32, align 4
  %t0 = call i32 @"??$f@H@foo1@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$f@H@foo2@@YAHHH@Z"(i32 1, i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$f@H@foo1@@YAHH@Z"(i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$f@H@foo2@@YAHHH@Z"(i32 1, i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$g@H@bar@@YAHH@Z"(i32 1)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$g@H@in@bar@@YAHHH@Z"(i32 1, i32 1)
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v39, align 4
  %t11 = load i32, ptr %v39, align 4
  %t12 = srem i32 %t11, 11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$f@H@foo1@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  ret i32 1
}

$"??$f@H@foo1@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@foo2@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  ret i32 2
}

$"??$f@H@foo2@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@bar@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  ret i32 8
}

$"??$g@H@bar@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@in@bar@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  ret i32 4
}

$"??$g@H@in@bar@@YAHHH@Z" = comdat any

