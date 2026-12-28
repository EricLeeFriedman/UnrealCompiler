target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %v12 = alloca i32, align 4
  %t0 = sext i32 1 to i64
  %t1 = mul i64 1, %t0
  %t2 = sext i32 10 to i64
  %t3 = mul i64 2, %t2
  %t4 = add i64 %t1, %t3
  %t5 = sext i32 100 to i64
  %t6 = mul i64 8, %t5
  %t7 = add i64 %t4, %t6
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %v12, align 4
  %t9 = load i32, ptr %v12, align 4
  %t10 = add nsw i32 %t9, 100
  store i32 %t10, ptr %v12, align 4
  %t11 = load i32, ptr %v12, align 4
  %t12 = add nsw i32 %t11, 1000
  store i32 %t12, ptr %v12, align 4
  %t13 = load i32, ptr %v12, align 4
  ret i32 %t13
}

