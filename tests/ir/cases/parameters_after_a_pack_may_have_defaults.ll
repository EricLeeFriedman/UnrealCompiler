target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f2@$$V@@YAHHH@Z"(i32 1, i32 10)
  %t1 = call i32 @"??$f2@$$V@@YAHHH@Z"(i32 1, i32 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$f3@$$V@@YAHHH@Z"(i32 1, i32 100)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$f3@$$V@@YAHHH@Z"(i32 5, i32 100)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$f3@$$V@@YAHHH@Z"(i32 5, i32 6)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$f2@$$V@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v12 = alloca i32, align 4
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  store i32 %a1, ptr %v14, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = load i32, ptr %v14, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 0 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$f2@$$V@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@$$V@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v18 = alloca i32, align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v20, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = load i32, ptr %v20, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 0 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$f3@$$V@@YAHHH@Z" = comdat any

