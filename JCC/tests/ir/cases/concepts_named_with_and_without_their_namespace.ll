target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?one@lib@@3HB" = comdat any

@"?one@lib@@3HB" = linkonce_odr dso_local constant i32 1, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$a@H@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$b@H@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$c@H@@YAHH@Z"(i32 1)
  %t5 = mul nsw i32 %t4, 9
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$d@H@@YAHH@Z"(i32 1)
  %t8 = mul nsw i32 %t7, 27
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$e@H@@YAHH@Z"(i32 1)
  %t11 = mul nsw i32 %t10, 81
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$f@H@@YAHH@Z"(i32 1)
  %t14 = mul nsw i32 %t13, 243
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$g@H@@YAHH@Z"(i32 1)
  %t17 = mul nsw i32 %t16, 729
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$a@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  ret i32 2
}

$"??$a@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  ret i32 2
}

$"??$b@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  ret i32 2
}

$"??$c@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$d@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  ret i32 2
}

$"??$d@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$e@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  ret i32 2
}

$"??$e@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  ret i32 2
}

$"??$f@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v101 = alloca i32, align 4
  store i32 %a0, ptr %v101, align 4
  ret i32 2
}

$"??$g@H@@YAHH@Z" = comdat any

