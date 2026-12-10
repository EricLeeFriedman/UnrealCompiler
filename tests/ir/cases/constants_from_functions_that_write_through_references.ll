target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul i32 1, 100
  %t1 = add i32 17, %t0
  %t2 = mul i32 15, 1000
  %t3 = add i32 %t1, %t2
  %t4 = mul i32 40, 100000
  %t5 = add i32 %t3, %t4
  %t6 = mul i32 7, 10000000
  %t7 = add i32 %t5, %t6
  %t8 = add i32 %t7, 201
  ret i32 %t8
}

