target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v61 = alloca i32, align 4
  store i32 0, ptr %v61, align 4
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 0
  %t2 = load i32, ptr %v61, align 4
  %t3 = or i32 %t2, %t1
  store i32 %t3, ptr %v61, align 4
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 1
  %t6 = load i32, ptr %v61, align 4
  %t7 = or i32 %t6, %t5
  store i32 %t7, ptr %v61, align 4
  %t8 = zext i1 false to i32
  %t9 = shl i32 %t8, 2
  %t10 = load i32, ptr %v61, align 4
  %t11 = or i32 %t10, %t9
  store i32 %t11, ptr %v61, align 4
  %t12 = zext i1 true to i32
  %t13 = shl i32 %t12, 3
  %t14 = load i32, ptr %v61, align 4
  %t15 = or i32 %t14, %t13
  store i32 %t15, ptr %v61, align 4
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 4
  %t18 = load i32, ptr %v61, align 4
  %t19 = or i32 %t18, %t17
  store i32 %t19, ptr %v61, align 4
  %t20 = zext i1 true to i32
  %t21 = shl i32 %t20, 5
  %t22 = load i32, ptr %v61, align 4
  %t23 = or i32 %t22, %t21
  store i32 %t23, ptr %v61, align 4
  %t24 = zext i1 false to i32
  %t25 = shl i32 %t24, 6
  %t26 = load i32, ptr %v61, align 4
  %t27 = or i32 %t26, %t25
  store i32 %t27, ptr %v61, align 4
  %t28 = zext i1 true to i32
  %t29 = shl i32 %t28, 7
  %t30 = load i32, ptr %v61, align 4
  %t31 = or i32 %t30, %t29
  store i32 %t31, ptr %v61, align 4
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 8
  %t34 = load i32, ptr %v61, align 4
  %t35 = or i32 %t34, %t33
  store i32 %t35, ptr %v61, align 4
  %t36 = zext i1 false to i32
  %t37 = shl i32 %t36, 9
  %t38 = load i32, ptr %v61, align 4
  %t39 = or i32 %t38, %t37
  store i32 %t39, ptr %v61, align 4
  %t40 = zext i1 true to i32
  %t41 = shl i32 %t40, 10
  %t42 = load i32, ptr %v61, align 4
  %t43 = or i32 %t42, %t41
  store i32 %t43, ptr %v61, align 4
  %t44 = zext i1 false to i32
  %t45 = shl i32 %t44, 11
  %t46 = load i32, ptr %v61, align 4
  %t47 = or i32 %t46, %t45
  store i32 %t47, ptr %v61, align 4
  %t48 = zext i1 false to i32
  %t49 = shl i32 %t48, 12
  %t50 = load i32, ptr %v61, align 4
  %t51 = or i32 %t50, %t49
  store i32 %t51, ptr %v61, align 4
  %t52 = zext i1 true to i32
  %t53 = shl i32 %t52, 13
  %t54 = load i32, ptr %v61, align 4
  %t55 = or i32 %t54, %t53
  store i32 %t55, ptr %v61, align 4
  %t56 = zext i1 false to i32
  %t57 = shl i32 %t56, 14
  %t58 = load i32, ptr %v61, align 4
  %t59 = or i32 %t58, %t57
  store i32 %t59, ptr %v61, align 4
  %t60 = load i32, ptr %v61, align 4
  %t61 = call i32 @"??$pick@UDeleted@@@@YAHXZ"()
  %t62 = mul nsw i32 %t61, 100000
  %t63 = add nsw i32 %t60, %t62
  %t64 = call i32 @"??$pick@UFine@@@@YAHXZ"()
  %t65 = mul nsw i32 %t64, 1000000
  %t66 = add nsw i32 %t63, %t65
  ret i32 %t66
}

define linkonce_odr dso_local i32 @"??$pick@UDeleted@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$pick@UDeleted@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@UFine@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$pick@UFine@@@@YAHXZ" = comdat any

