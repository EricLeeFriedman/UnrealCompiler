target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v36, align 4
  %t2 = load i32, ptr %v36, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %v36, align 4
  %t4 = load i32, ptr %v36, align 4
  %t5 = add nsw i32 %t4, 4
  store i32 %t5, ptr %v36, align 4
  %t6 = call i32 @"?written_later@@YAHH@Z"(i32 8)
  store i32 %t6, ptr %v37, align 4
  %t7 = load i32, ptr %v36, align 4
  %t8 = add nsw i32 %t7, 8
  store i32 %t8, ptr %v36, align 4
  %t9 = load i32, ptr %v36, align 4
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?written_later@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  %v34 = alloca i64, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = sext i32 %t0 to i64
  store i64 %t1, ptr %v34, align 8
  %t2 = load i64, ptr %v34, align 8
  %t3 = sext i32 1 to i64
  %t4 = sub nsw i64 %t2, %t3
  store i64 %t4, ptr %v34, align 8
  %t5 = load i64, ptr %v34, align 8
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

$"?written_later@@YAHH@Z" = comdat any

