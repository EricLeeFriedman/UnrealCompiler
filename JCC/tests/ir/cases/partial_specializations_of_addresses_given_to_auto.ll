target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?f@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 10
  %t1 = add nsw i32 6, %t0
  %t2 = mul nsw i32 24, 100
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 28, 10000
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 52, 100
  %t7 = add nsw i32 41, %t6
  %t8 = mul nsw i32 %t7, 1000000
  %t9 = add nsw i32 %t5, %t8
  %t10 = add nsw i32 %t9, 2
  %t11 = mul nsw i32 1, 3
  %t12 = add nsw i32 %t10, %t11
  %t13 = mul nsw i32 2, 5
  %t14 = add nsw i32 %t12, %t13
  %t15 = mul nsw i32 1, 7
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

