target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  store i32 7, ptr %v28, align 4
  %t0 = call ptr @"??$make@PEAH$$V@@YAPEAHPEAX@Z"(ptr %v28)
  store ptr %t0, ptr %v29, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 35 to i64
  %t4 = call i32 @"??$number@H$$V@@YAH_J@Z"(i64 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??$make@PEAH$$V@@YAPEAHPEAX@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  ret ptr %t0
}

$"??$make@PEAH$$V@@YAPEAHPEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"??$number@H$$V@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v23 = alloca i64, align 8
  store i64 %a0, ptr %v23, align 8
  %t0 = load i64, ptr %v23, align 8
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??$number@H$$V@@YAH_J@Z" = comdat any

