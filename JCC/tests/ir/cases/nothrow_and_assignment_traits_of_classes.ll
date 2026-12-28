target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$bit@$00@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 4)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 8)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$bit@$00@@YAHH@Z"(i32 16)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$bit@$00@@YAHH@Z"(i32 32)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 64)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$bit@$0A@@@YAHH@Z"(i32 128)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"??$bit@$00@@YAHH@Z"(i32 256)
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"??$bit@$00@@YAHH@Z"(i32 512)
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$bit@$00@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  ret i32 %t0
}

$"??$bit@$00@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bit@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  ret i32 0
}

$"??$bit@$0A@@@YAHH@Z" = comdat any

