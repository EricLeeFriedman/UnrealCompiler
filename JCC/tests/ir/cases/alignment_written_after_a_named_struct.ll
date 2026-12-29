target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 10000 to i64
  %t1 = mul i64 16, %t0
  %t2 = sext i32 100 to i64
  %t3 = mul i64 32, %t2
  %t4 = add i64 %t1, %t3
  %t5 = add i64 %t4, 1
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

