target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?i@@3HA" = dso_local global i32 0, align 4

@"?w@@3UW@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?m@@3UM@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$a@H@@YAHXZ"()
  %t1 = call i32 @"??$a@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$a@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$a@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$a@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$a@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$b@H@@YAHXZ"()
  %t1 = call i32 @"??$b@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$b@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$b@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$b@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$b@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@H@@YAHXZ"()
  %t1 = call i32 @"??$c@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$c@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$c@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$c@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$c@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$e@H@@YAHXZ"()
  %t1 = call i32 @"??$e@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$e@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$e@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$e@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$e@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@@YAHXZ"()
  %t1 = call i32 @"??$f@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$f@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$f@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$f@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$f@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@H@@YAHXZ"()
  %t1 = call i32 @"??$g@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$g@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$g@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$g@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$g@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$h@H@@YAHXZ"()
  %t1 = call i32 @"??$h@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$h@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$h@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$h@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$h@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$j@H@@YAHXZ"()
  %t1 = call i32 @"??$j@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$j@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$j@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$j@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$j@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@H@@YAHXZ"()
  %t1 = call i32 @"??$k@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$k@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$k@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$k@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$k@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$l@H@@YAHXZ"()
  %t1 = call i32 @"??$l@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$l@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$l@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$l@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$l@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$n@H@@YAHXZ"()
  %t1 = call i32 @"??$n@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$n@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$n@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$n@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$n@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$o@H@@YAHXZ"()
  %t1 = call i32 @"??$o@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$o@UW@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$o@UM@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$o@PEAD@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$o@F@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v122 = alloca i32, align 4
  store i32 0, ptr %v122, align 4
  %t0 = load i32, ptr %v122, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v122, align 4
  %t4 = load i32, ptr %v122, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v122, align 4
  %t8 = load i32, ptr %v122, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v122, align 4
  %t12 = load i32, ptr %v122, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v122, align 4
  %t16 = load i32, ptr %v122, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v122, align 4
  %t20 = load i32, ptr %v122, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v122, align 4
  %t24 = load i32, ptr %v122, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v122, align 4
  %t28 = load i32, ptr %v122, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v122, align 4
  %t32 = load i32, ptr %v122, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v122, align 4
  %t36 = load i32, ptr %v122, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v122, align 4
  %t40 = load i32, ptr %v122, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v122, align 4
  %t44 = load i32, ptr %v122, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_12@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v122, align 4
  %t48 = load i32, ptr %v122, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

define linkonce_odr dso_local i32 @"??$a@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$a@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$a@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$a@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$a@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$a@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$a@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$b@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$b@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$b@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$b@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$b@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$b@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$c@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$c@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$c@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$c@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$c@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$c@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$e@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$e@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$e@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$e@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$g@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$g@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$h@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$h@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$h@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$h@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$h@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$h@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$j@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$j@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$j@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$j@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$j@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$j@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$j@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$j@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$j@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$j@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$j@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$j@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$k@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$k@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$k@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$k@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$k@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$k@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$l@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$l@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$l@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$l@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$l@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$l@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$l@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$l@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$l@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$l@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$l@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$l@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$n@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$n@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$n@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$n@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$n@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$n@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$n@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$n@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$n@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$n@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$n@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$n@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$o@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$o@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$o@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$o@UM@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$o@PEAD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@F@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$o@F@@YAHXZ" = comdat any

