target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 2, %t0
  %t2 = sext i32 10 to i64
  %t3 = mul i64 2, %t2
  %t4 = add i64 %t1, %t3
  %t5 = sext i32 100 to i64
  %t6 = mul i64 2, %t5
  %t7 = add i64 %t4, %t6
  %t8 = sext i32 1000 to i64
  %t9 = mul i64 1, %t8
  %t10 = add i64 %t7, %t9
  %t11 = sext i32 10000 to i64
  %t12 = mul i64 1, %t11
  %t13 = add i64 %t10, %t12
  %t14 = sext i32 100000 to i64
  %t15 = mul i64 1, %t14
  %t16 = add i64 %t13, %t15
  %t17 = trunc i64 %t16 to i32
  ret i32 %t17
}

