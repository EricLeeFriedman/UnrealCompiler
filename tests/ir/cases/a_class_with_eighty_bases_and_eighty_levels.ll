target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 1000, %t0
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 71, %t2
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 2000, %t4
  %t6 = sext i32 %t5 to i64
  %t7 = add i64 %t3, %t6
  %t8 = add i64 %t7, 320
  %t9 = trunc i64 %t8 to i32
  ret i32 %t9
}

