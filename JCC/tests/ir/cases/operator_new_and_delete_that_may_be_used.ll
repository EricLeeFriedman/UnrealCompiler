target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_placed@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UPlaced@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_deleted@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UDeleted@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$quiet@UDeleted@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_hidden@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@VHidden@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$quiet@VHidden@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_both@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UBoth@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

define dso_local i32 @"?c_takes@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@VTakes@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_sized@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@USized@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_one@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$quiet@UOne@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_two@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$quiet@UTwo@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v106 = alloca i32, align 4
  store i32 0, ptr %v106, align 4
  %t0 = load i32, ptr %v106, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_placed@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v106, align 4
  %t4 = load i32, ptr %v106, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_deleted@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v106, align 4
  %t8 = load i32, ptr %v106, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_hidden@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v106, align 4
  %t12 = load i32, ptr %v106, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_both@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v106, align 4
  %t16 = load i32, ptr %v106, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_takes@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v106, align 4
  %t20 = load i32, ptr %v106, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_sized@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v106, align 4
  %t24 = load i32, ptr %v106, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_one@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v106, align 4
  %t28 = load i32, ptr %v106, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_two@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v106, align 4
  %t32 = load i32, ptr %v106, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"??$asked@UPlaced@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$asked@UPlaced@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@UDeleted@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$asked@UDeleted@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$quiet@UDeleted@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$quiet@UDeleted@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@VHidden@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$asked@VHidden@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$quiet@VHidden@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$quiet@VHidden@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@UBoth@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$asked@UBoth@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@VTakes@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$asked@VTakes@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@USized@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$asked@USized@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$quiet@UOne@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$quiet@UOne@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$quiet@UTwo@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$quiet@UTwo@@@@YAHXZ" = comdat any

