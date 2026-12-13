target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 0, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 0, 8
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 1, 16
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 0, 32
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 1, 64
  %t11 = add nsw i32 %t9, %t10
  %t12 = mul nsw i32 0, 128
  %t13 = add nsw i32 %t11, %t12
  %t14 = mul nsw i32 0, 256
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 1, 512
  %t17 = add nsw i32 %t15, %t16
  %t18 = mul nsw i32 1, 1024
  %t19 = add nsw i32 %t17, %t18
  %t20 = mul nsw i32 1, 2048
  %t21 = add nsw i32 %t19, %t20
  %t22 = mul nsw i32 0, 4096
  %t23 = add nsw i32 %t21, %t22
  %t24 = mul nsw i32 1, 8192
  %t25 = add nsw i32 %t23, %t24
  %t26 = mul nsw i32 1, 16384
  %t27 = add nsw i32 %t25, %t26
  %t28 = mul nsw i32 0, 32768
  %t29 = add nsw i32 %t27, %t28
  %t30 = mul nsw i32 1, 65536
  %t31 = add nsw i32 %t29, %t30
  %t32 = mul nsw i32 1, 131072
  %t33 = add nsw i32 %t31, %t32
  %t34 = mul nsw i32 0, 262144
  %t35 = add nsw i32 %t33, %t34
  ret i32 %t35
}

