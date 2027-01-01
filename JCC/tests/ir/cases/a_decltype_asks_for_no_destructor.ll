target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = icmp eq i32 18, 18
  %t1 = icmp eq i32 11, 11
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 2, %t2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = icmp eq i32 88, 88
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 4, %t7
  %t9 = add nsw i32 %t5, %t8
  %t10 = icmp eq i32 88, 88
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 8, %t11
  %t13 = add nsw i32 %t9, %t12
  %t14 = icmp eq i32 18, 18
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 16, %t15
  %t17 = add nsw i32 %t13, %t16
  %t18 = icmp eq i32 11, 11
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 32, %t19
  %t21 = add nsw i32 %t17, %t20
  %t22 = trunc i64 1 to i32
  %t23 = trunc i64 8 to i32
  %t24 = add nsw i32 %t22, %t23
  %t25 = mul nsw i32 64, %t24
  %t26 = add nsw i32 %t21, %t25
  ret i32 %t26
}

