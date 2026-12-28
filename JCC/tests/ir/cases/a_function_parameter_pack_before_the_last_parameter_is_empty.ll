target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$fk@F$$V@@YAHH@Z"(i32 3)
  %t1 = call i32 @"??$fk@D$$V@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$fk@F$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = sext i32 100 to i64
  %t1 = mul i64 2, %t0
  %t2 = sext i32 10 to i64
  %t3 = mul i64 0, %t2
  %t4 = add i64 %t1, %t3
  %t5 = load i32, ptr %v14, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  ret i32 %t8
}

$"??$fk@F$$V@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fk@D$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = sext i32 100 to i64
  %t1 = mul i64 1, %t0
  %t2 = sext i32 10 to i64
  %t3 = mul i64 0, %t2
  %t4 = add i64 %t1, %t3
  %t5 = load i32, ptr %v14, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  ret i32 %t8
}

$"??$fk@D$$V@@YAHH@Z" = comdat any

