target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a1@@YAHD@Z"(i8 %a0) {
L0:
  %v26 = alloca i8, align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = load i8, ptr %v26, align 1
  %t1 = sext i8 %t0 to i32
  switch i32 %t1, label %L3 [
    i32 97, label %L2
  ]
L2:
  ret i32 1
L3:
  ret i32 0
L1:
  unreachable
}

define dso_local i32 @"?a2@@YAHD@Z"(i8 %a0) {
L0:
  %v28 = alloca i8, align 1
  store i8 %a0, ptr %v28, align 1
  %t0 = load i8, ptr %v28, align 1
  %t1 = sext i8 %t0 to i32
  switch i32 %t1, label %L3 [
    i32 98, label %L2
  ]
L2:
  ret i32 1
L3:
  ret i32 0
L1:
  unreachable
}

define dso_local i32 @"?a3@@YAHD@Z"(i8 %a0) {
L0:
  %v30 = alloca i8, align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = load i8, ptr %v30, align 1
  %t1 = sext i8 %t0 to i32
  switch i32 %t1, label %L3 [
    i32 99, label %L2
  ]
L2:
  ret i32 1
L3:
  ret i32 0
L1:
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHD@Z"(i8 97)
  %t1 = call i32 @"?a2@@YAHD@Z"(i8 98)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?a3@@YAHD@Z"(i8 99)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$a4@D@@YAHD@Z"(i8 100)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$a4@_W@@YAH_W@Z"(i16 100)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$a4@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v33 = alloca i8, align 1
  store i8 %a0, ptr %v33, align 1
  %t0 = load i8, ptr %v33, align 1
  %t1 = sext i8 %t0 to i32
  switch i32 %t1, label %L3 [
    i32 100, label %L2
  ]
L2:
  ret i32 1
L3:
  ret i32 0
L1:
  unreachable
}

$"??$a4@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a4@_W@@YAH_W@Z"(i16 %a0) comdat {
L0:
  %v33 = alloca i16, align 2
  store i16 %a0, ptr %v33, align 2
  %t0 = load i16, ptr %v33, align 2
  %t1 = zext i16 %t0 to i32
  switch i32 %t1, label %L3 [
    i32 100, label %L2
  ]
L2:
  ret i32 1
L3:
  ret i32 0
L1:
  unreachable
}

$"??$a4@_W@@YAH_W@Z" = comdat any

