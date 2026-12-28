target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = mul nsw i32 %t25, 512
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 %t28, 1024
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 true to i32
  %t32 = mul nsw i32 %t31, 2048
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 %t34, 4096
  %t36 = add nsw i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = mul nsw i32 %t37, 8192
  %t39 = add nsw i32 %t36, %t38
  %t40 = zext i1 true to i32
  %t41 = mul nsw i32 %t40, 16384
  %t42 = add nsw i32 %t39, %t41
  %t43 = zext i1 false to i32
  %t44 = mul nsw i32 %t43, 32768
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 %t46, 65536
  %t48 = add nsw i32 %t45, %t47
  ret i32 %t48
}

