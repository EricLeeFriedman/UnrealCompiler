target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v88 = alloca i32, align 4
  store i32 0, ptr %v88, align 4
  %t0 = load i32, ptr %v88, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"??$bits@UPlain@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = srem i32 %t3, 100003
  store i32 %t4, ptr %v88, align 4
  %t5 = load i32, ptr %v88, align 4
  %t6 = mul nsw i32 %t5, 31
  %t7 = call i32 @"??$bits@UConst@@@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = srem i32 %t8, 100003
  store i32 %t9, ptr %v88, align 4
  %t10 = load i32, ptr %v88, align 4
  %t11 = mul nsw i32 %t10, 31
  %t12 = call i32 @"??$bits@UConstBoth@@@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  %t14 = srem i32 %t13, 100003
  store i32 %t14, ptr %v88, align 4
  %t15 = load i32, ptr %v88, align 4
  %t16 = mul nsw i32 %t15, 31
  %t17 = call i32 @"??$bits@UMut@@@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  %t19 = srem i32 %t18, 100003
  store i32 %t19, ptr %v88, align 4
  %t20 = load i32, ptr %v88, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"??$bits@UMutAssigns@@@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  %t24 = srem i32 %t23, 100003
  store i32 %t24, ptr %v88, align 4
  %t25 = load i32, ptr %v88, align 4
  %t26 = mul nsw i32 %t25, 31
  %t27 = call i32 @"??$bits@UArray@@@@YAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  %t29 = srem i32 %t28, 100003
  store i32 %t29, ptr %v88, align 4
  %t30 = load i32, ptr %v88, align 4
  %t31 = mul nsw i32 %t30, 31
  %t32 = call i32 @"??$bits@UConstArray@@@@YAHXZ"()
  %t33 = add nsw i32 %t31, %t32
  %t34 = srem i32 %t33, 100003
  store i32 %t34, ptr %v88, align 4
  %t35 = load i32, ptr %v88, align 4
  %t36 = mul nsw i32 %t35, 31
  %t37 = call i32 @"??$bits@URef@@@@YAHXZ"()
  %t38 = add nsw i32 %t36, %t37
  %t39 = srem i32 %t38, 100003
  store i32 %t39, ptr %v88, align 4
  %t40 = load i32, ptr %v88, align 4
  %t41 = mul nsw i32 %t40, 31
  %t42 = call i32 @"??$bits@URefPlain@@@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  %t44 = srem i32 %t43, 100003
  store i32 %t44, ptr %v88, align 4
  %t45 = load i32, ptr %v88, align 4
  %t46 = mul nsw i32 %t45, 31
  %t47 = call i32 @"??$bits@UConstAssigns@@@@YAHXZ"()
  %t48 = add nsw i32 %t46, %t47
  %t49 = srem i32 %t48, 100003
  store i32 %t49, ptr %v88, align 4
  %t50 = load i32, ptr %v88, align 4
  %t51 = mul nsw i32 %t50, 31
  %t52 = zext i1 false to i32
  %t53 = add nsw i32 %t51, %t52
  %t54 = zext i1 false to i32
  %t55 = mul nsw i32 2, %t54
  %t56 = add nsw i32 %t53, %t55
  %t57 = srem i32 %t56, 100003
  store i32 %t57, ptr %v88, align 4
  %t58 = load i32, ptr %v88, align 4
  %t59 = mul nsw i32 %t58, 31
  %t60 = call i32 @"??$bits@UOuter@@@@YAHXZ"()
  %t61 = add nsw i32 %t59, %t60
  %t62 = srem i32 %t61, 100003
  store i32 %t62, ptr %v88, align 4
  %t63 = load i32, ptr %v88, align 4
  %t64 = mul nsw i32 %t63, 31
  %t65 = call i32 @"??$bits@UMixed@@@@YAHXZ"()
  %t66 = add nsw i32 %t64, %t65
  %t67 = srem i32 %t66, 100003
  store i32 %t67, ptr %v88, align 4
  %t68 = load i32, ptr %v88, align 4
  ret i32 %t68
}

define linkonce_odr dso_local i32 @"??$bits@UPlain@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UPlain@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UConst@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UConst@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UConstBoth@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UConstBoth@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UMut@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UMut@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UMutAssigns@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UMutAssigns@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UArray@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UArray@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UConstArray@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UConstArray@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@URef@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@URef@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@URefPlain@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@URefPlain@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UConstAssigns@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UConstAssigns@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UOuter@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UOuter@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@UMixed@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$bits@UMixed@@@@YAHXZ" = comdat any

