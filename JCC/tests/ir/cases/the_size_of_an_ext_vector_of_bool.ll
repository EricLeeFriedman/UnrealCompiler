target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 1, %t0
  %t2 = add i64 1, %t1
  %t3 = sext i32 100 to i64
  %t4 = mul i64 2, %t3
  %t5 = add i64 %t2, %t4
  %t6 = sext i32 1000 to i64
  %t7 = mul i64 8, %t6
  %t8 = add i64 %t5, %t7
  %t9 = sext i32 10000 to i64
  %t10 = mul i64 8, %t9
  %t11 = add i64 %t8, %t10
  %t12 = sext i32 100000 to i64
  %t13 = mul i64 16, %t12
  %t14 = add i64 %t11, %t13
  %t15 = getelementptr inbounds i8, ptr null, i64 8
  %t16 = ptrtoint ptr %t15 to i64
  %t17 = sext i32 10000000 to i64
  %t18 = mul i64 %t16, %t17
  %t19 = add i64 %t14, %t18
  %t20 = trunc i64 %t19 to i32
  ret i32 %t20
}

