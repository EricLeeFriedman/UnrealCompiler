target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v119 = alloca i32, align 4
  %v120 = alloca i32, align 4
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  %v124 = alloca i32, align 4
  %v125 = alloca i32, align 4
  %v126 = alloca i32, align 4
  %v127 = alloca i32, align 4
  %v128 = alloca i32, align 4
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  %v131 = alloca i32, align 4
  %v132 = alloca i32, align 4
  %v133 = alloca i32, align 4
  store i32 7, ptr %v119, align 4
  store i32 1203, ptr %v120, align 4
  %t0 = load i32, ptr %v119, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v120, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v119, align 4
  store i32 1203, ptr %v121, align 4
  %t4 = load i32, ptr %v119, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr %v121, align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v119, align 4
  store i32 123, ptr %v122, align 4
  %t8 = load i32, ptr %v119, align 4
  %t9 = mul i32 %t8, 31
  %t10 = load i32, ptr %v122, align 4
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v119, align 4
  store i32 123, ptr %v123, align 4
  %t12 = load i32, ptr %v119, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr %v123, align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v119, align 4
  store i32 123, ptr %v124, align 4
  %t16 = load i32, ptr %v119, align 4
  %t17 = mul i32 %t16, 31
  %t18 = load i32, ptr %v124, align 4
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v119, align 4
  store i32 123, ptr %v125, align 4
  %t20 = load i32, ptr %v119, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr %v125, align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v119, align 4
  store i32 123, ptr %v126, align 4
  %t24 = load i32, ptr %v119, align 4
  %t25 = mul i32 %t24, 31
  %t26 = load i32, ptr %v126, align 4
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v119, align 4
  store i32 1002, ptr %v127, align 4
  %t28 = load i32, ptr %v119, align 4
  %t29 = mul i32 %t28, 31
  %t30 = load i32, ptr %v127, align 4
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v119, align 4
  store i32 22, ptr %v128, align 4
  %t32 = load i32, ptr %v119, align 4
  %t33 = mul i32 %t32, 31
  %t34 = load i32, ptr %v128, align 4
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v119, align 4
  store i32 123, ptr %v129, align 4
  %t36 = load i32, ptr %v119, align 4
  %t37 = mul i32 %t36, 31
  %t38 = load i32, ptr %v129, align 4
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v119, align 4
  store i32 124, ptr %v130, align 4
  %t40 = load i32, ptr %v119, align 4
  %t41 = mul i32 %t40, 31
  %t42 = load i32, ptr %v130, align 4
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v119, align 4
  store i32 4123, ptr %v131, align 4
  %t44 = load i32, ptr %v119, align 4
  %t45 = mul i32 %t44, 31
  %t46 = load i32, ptr %v131, align 4
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v119, align 4
  store i32 123, ptr %v132, align 4
  %t48 = load i32, ptr %v119, align 4
  %t49 = mul i32 %t48, 31
  %t50 = load i32, ptr %v132, align 4
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v119, align 4
  store i32 102, ptr %v133, align 4
  %t52 = load i32, ptr %v119, align 4
  %t53 = mul i32 %t52, 31
  %t54 = load i32, ptr %v133, align 4
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v119, align 4
  %t56 = load i32, ptr %v119, align 4
  %t57 = urem i32 %t56, 100000007
  ret i32 %t57
}

