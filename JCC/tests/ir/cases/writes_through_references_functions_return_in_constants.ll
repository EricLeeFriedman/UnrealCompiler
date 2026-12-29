target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cs@@3US@@B" = internal constant [8 x i8] c"\03\00\00\00\05\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 3 to i64
  %t1 = mul i64 1735, %t0
  %t2 = add i64 1947, %t1
  %t3 = sext i32 5 to i64
  %t4 = mul i64 1947, %t3
  %t5 = add i64 %t2, %t4
  %t6 = sext i32 7 to i64
  %t7 = mul i64 1437, %t6
  %t8 = add i64 %t5, %t7
  %t9 = add i64 %t8, 63
  %t10 = sext i32 11 to i64
  %t11 = mul i64 63, %t10
  %t12 = add i64 %t9, %t11
  %t13 = sext i32 13 to i64
  %t14 = mul i64 63, %t13
  %t15 = add i64 %t12, %t14
  %t16 = sext i32 17 to i64
  %t17 = mul i64 63, %t16
  %t18 = add i64 %t15, %t17
  %t19 = sext i32 19 to i64
  %t20 = mul i64 63, %t19
  %t21 = add i64 %t18, %t20
  %t22 = trunc i64 %t21 to i32
  ret i32 %t22
}

