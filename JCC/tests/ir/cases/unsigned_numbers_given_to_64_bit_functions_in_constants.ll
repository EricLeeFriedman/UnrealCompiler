target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 16 to i64
  %t1 = lshr i64 8388608, %t0
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 32, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 32, 10
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 64
  %t8 = sext i32 28 to i64
  %t9 = ashr i64 4294967295, %t8
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  %t12 = sext i32 32 to i64
  %t13 = lshr i64 549755813888, %t12
  %t14 = trunc i64 %t13 to i32
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

