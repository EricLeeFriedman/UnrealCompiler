target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i64, align 8
  %t0 = call i32 @"??$advance_to@HH@@YAHHH@Z"(i32 3, i32 10)
  store i32 %t0, ptr %v29, align 4
  %t1 = call i64 @"??$advance_to@_J_J@@YA_J_J0@Z"(i64 5, i64 7)
  store i64 %t1, ptr %v30, align 8
  %t2 = load i32, ptr %v29, align 4
  %t3 = load i64, ptr %v30, align 8
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$advance_to@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v24, align 4
  %t1 = load i32, ptr %v25, align 4
  %t2 = icmp ne i32 %t0, %t1
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v24, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v24, align 4
  br label %L1
L3:
  %t5 = load i32, ptr %v24, align 4
  ret i32 %t5
}

$"??$advance_to@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$advance_to@_J_J@@YA_J_J0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v24 = alloca i64, align 8
  %v25 = alloca i64, align 8
  store i64 %a0, ptr %v24, align 8
  store i64 %a1, ptr %v25, align 8
  br label %L1
L1:
  %t0 = load i64, ptr %v24, align 8
  %t1 = load i64, ptr %v25, align 8
  %t2 = icmp ne i64 %t0, %t1
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i64, ptr %v24, align 8
  %t4 = add nsw i64 %t3, 1
  store i64 %t4, ptr %v24, align 8
  br label %L1
L3:
  %t5 = load i64, ptr %v24, align 8
  ret i64 %t5
}

$"??$advance_to@_J_J@@YA_J_J0@Z" = comdat any

