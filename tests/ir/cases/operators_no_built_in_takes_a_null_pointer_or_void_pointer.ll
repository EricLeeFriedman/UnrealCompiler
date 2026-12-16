target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca i32, align 4
  %t0 = call ptr @"??0view@@QEAA@PEBDH@Z"(ptr %v52, ptr null, i32 3)
  %t1 = load i32, ptr %v52, align 4
  store i32 %t1, ptr %v53, align 4
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 false to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = zext i1 false to i32
  %t7 = mul nsw i32 %t6, 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 false to i32
  %t10 = mul nsw i32 %t9, 8
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v53, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v53, align 4
  %t14 = zext i1 false to i32
  %t15 = mul nsw i32 %t14, 16
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 32
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v53, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v53, align 4
  %t21 = zext i1 true to i32
  %t22 = mul nsw i32 %t21, 5
  %t23 = zext i1 true to i32
  %t24 = mul nsw i32 %t23, 6
  %t25 = add nsw i32 %t22, %t24
  %t26 = zext i1 true to i32
  %t27 = mul nsw i32 %t26, 7
  %t28 = add nsw i32 %t25, %t27
  %t29 = zext i1 true to i32
  %t30 = mul nsw i32 %t29, 10
  %t31 = add nsw i32 %t28, %t30
  %t32 = load i32, ptr %v53, align 4
  %t33 = add nsw i32 %t32, %t31
  store i32 %t33, ptr %v53, align 4
  %t34 = load i32, ptr %v53, align 4
  ret i32 %t34
}

define linkonce_odr dso_local ptr @"??0view@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v41, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0view@@QEAA@PEBDH@Z" = comdat any

