target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca i16, align 2
  %v23 = alloca i64, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i8, align 1
  %t0 = trunc i32 1 to i16
  store i16 %t0, ptr %v22, align 2
  %t1 = sext i32 2 to i64
  store i64 %t1, ptr %v23, align 8
  store i32 3, ptr %v24, align 4
  %t2 = trunc i32 4 to i8
  store i8 %t2, ptr %v25, align 1
  %t3 = sext i32 1000 to i64
  %t4 = mul i64 2, %t3
  %t5 = sext i32 100 to i64
  %t6 = mul i64 8, %t5
  %t7 = add i64 %t4, %t6
  %t8 = sext i32 10 to i64
  %t9 = mul i64 4, %t8
  %t10 = add i64 %t7, %t9
  %t11 = add i64 %t10, 1
  %t12 = load i16, ptr %v22, align 2
  %t13 = sext i16 %t12 to i64
  %t14 = add i64 %t11, %t13
  %t15 = load i64, ptr %v23, align 8
  %t16 = add i64 %t14, %t15
  %t17 = load i32, ptr %v24, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = add i64 %t16, %t18
  %t20 = load i8, ptr %v25, align 1
  %t21 = sext i8 %t20 to i64
  %t22 = add i64 %t19, %t21
  %t23 = trunc i64 %t22 to i32
  ret i32 %t23
}

