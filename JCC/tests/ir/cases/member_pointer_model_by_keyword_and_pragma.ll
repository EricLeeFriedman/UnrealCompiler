target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pf@@3P8F@@EAAXXZEQ1@" = dso_local global ptr null, align 8

@"?pe@@3P8E@@EAAXXZEQ1@" = dso_local global { ptr, i32 } zeroinitializer, align 8

@"?ph@@3P8H@@EAAXXZEQ1@" = dso_local global { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, align 8

@"?pm@@3PEQM@@HEQ1@" = dso_local global i32 4294967295, align 4

@"?pmi@@3P8MInc@@EAAHH@ZEQ1@" = dso_local global { ptr, i32 } zeroinitializer, align 8

@"?pg@@3P8G@@EAAXXZEQ1@" = dso_local global { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, align 8

@"?pgi@@3PEQGInc@@HEQ1@" = dso_local global { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, align 4

@"?pb@@3P8B@@EAAXXZEQ1@" = dso_local global ptr null, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 8, %t0
  %t2 = sext i32 100 to i64
  %t3 = mul i64 16, %t2
  %t4 = add i64 %t1, %t3
  %t5 = sext i32 10000 to i64
  %t6 = mul i64 16, %t5
  %t7 = add i64 %t4, %t6
  %t8 = sext i32 7 to i64
  %t9 = mul i64 4, %t8
  %t10 = add i64 %t7, %t9
  %t11 = sext i32 1000000 to i64
  %t12 = mul i64 16, %t11
  %t13 = add i64 %t10, %t12
  %t14 = sext i32 3 to i64
  %t15 = mul i64 24, %t14
  %t16 = add i64 %t13, %t15
  %t17 = sext i32 11 to i64
  %t18 = mul i64 12, %t17
  %t19 = add i64 %t16, %t18
  %t20 = sext i32 13 to i64
  %t21 = mul i64 8, %t20
  %t22 = add i64 %t19, %t21
  %t23 = trunc i64 %t22 to i32
  ret i32 %t23
}

