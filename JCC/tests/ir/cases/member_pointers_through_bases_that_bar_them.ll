target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v181 = alloca i32, align 4
  %t0 = call i32 @"??$both@UPublic@@@@YAHXZ"()
  %t1 = call i32 @"??$both@UPrivate@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 7
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$both@UVirtual@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 11
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$both@UTwice@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 13
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v181, align 4
  %t10 = load i32, ptr %v181, align 4
  %t11 = mul nsw i32 %t10, 31
  %t12 = call i32 @"??$holders@UPublic@@@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"??$holders@UPrivate@@@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 3
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"??$holders@UVirtual@@@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 5
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v181, align 4
  %t20 = load i32, ptr %v181, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"??$inside@UInside@@@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v181, align 4
  %t24 = load i32, ptr %v181, align 4
  %t25 = mul nsw i32 %t24, 31
  %t26 = call i32 @"??$names@UFunction@@@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  %t28 = call i32 @"??$names@UEnumerator@@@@YAHXZ"()
  %t29 = mul nsw i32 %t28, 2
  %t30 = add nsw i32 %t27, %t29
  %t31 = call i32 @"??$names@UAlias@@@@YAHXZ"()
  %t32 = mul nsw i32 %t31, 3
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"??$names@UNested@@@@YAHXZ"()
  %t35 = mul nsw i32 %t34, 5
  %t36 = add nsw i32 %t33, %t35
  %t37 = call i32 @"??$names@UData@@@@YAHXZ"()
  %t38 = mul nsw i32 %t37, 7
  %t39 = add nsw i32 %t36, %t38
  %t40 = call i32 @"??$names@UNothing@@@@YAHXZ"()
  %t41 = mul nsw i32 %t40, 11
  %t42 = add nsw i32 %t39, %t41
  ret i32 %t42
}

define linkonce_odr dso_local i32 @"??$both@UPublic@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$asked@P8Public@@EAAXXZP8Base@@EAAXXZ@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$asked@PEQPublic@@HPEQBase@@H@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 5
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$both@UPublic@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@UPrivate@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$asked@P8Private@@EAAXXZP8Base@@EAAXXZ@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$asked@PEQPrivate@@HPEQBase@@H@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 5
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$both@UPrivate@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@UVirtual@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$asked@P8Virtual@@EAAXXZP8Base@@EAAXXZ@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$asked@PEQVirtual@@HPEQBase@@H@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 5
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$both@UVirtual@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@UTwice@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$asked@P8Twice@@EAAXXZP8Base@@EAAXXZ@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$asked@PEQTwice@@HPEQBase@@H@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 5
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$both@UTwice@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$holders@UPublic@@@@YAHXZ"() comdat {
L0:
  %v100 = alloca i32, align 4
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  store i32 %t9, ptr %v100, align 4
  %t10 = load i32, ptr %v100, align 4
  %t11 = add nsw i32 %t10, 16
  store i32 %t11, ptr %v100, align 4
  %t12 = load i32, ptr %v100, align 4
  %t13 = add nsw i32 %t12, 32
  store i32 %t13, ptr %v100, align 4
  %t14 = load i32, ptr %v100, align 4
  %t15 = add nsw i32 %t14, 64
  store i32 %t15, ptr %v100, align 4
  %t16 = load i32, ptr %v100, align 4
  %t17 = call i32 @"??$asked@PEAUBase@@PEAUPublic@@@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 128
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

$"??$holders@UPublic@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$holders@UPrivate@@@@YAHXZ"() comdat {
L0:
  %v100 = alloca i32, align 4
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  store i32 %t9, ptr %v100, align 4
  %t10 = load i32, ptr %v100, align 4
  %t11 = call i32 @"??$asked@PEAUBase@@PEAUPrivate@@@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 128
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$holders@UPrivate@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$holders@UVirtual@@@@YAHXZ"() comdat {
L0:
  %v100 = alloca i32, align 4
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  store i32 %t9, ptr %v100, align 4
  %t10 = load i32, ptr %v100, align 4
  %t11 = call i32 @"??$asked@PEAUBase@@PEAUVirtual@@@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 128
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$holders@UVirtual@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$inside@UInside@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$inside@UInside@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$names@UFunction@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 4
  %t1 = add nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$names@UFunction@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$names@UEnumerator@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 1, 4
  %t1 = add nsw i32 1, %t0
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$names@UEnumerator@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$names@UAlias@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 1, 4
  %t1 = add nsw i32 1, %t0
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$names@UAlias@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$names@UNested@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 1, 4
  %t1 = add nsw i32 1, %t0
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$names@UNested@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$names@UData@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 1, 4
  %t1 = add nsw i32 1, %t0
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$names@UData@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$names@UNothing@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 1, 4
  %t1 = add nsw i32 1, %t0
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$names@UNothing@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@P8Public@@EAAXXZP8Base@@EAAXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@P8Public@@EAAXXZP8Base@@EAAXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@PEQPublic@@HPEQBase@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@PEQPublic@@HPEQBase@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@P8Private@@EAAXXZP8Base@@EAAXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@P8Private@@EAAXXZP8Base@@EAAXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@PEQPrivate@@HPEQBase@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@PEQPrivate@@HPEQBase@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@P8Virtual@@EAAXXZP8Base@@EAAXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@P8Virtual@@EAAXXZP8Base@@EAAXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@PEQVirtual@@HPEQBase@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@PEQVirtual@@HPEQBase@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@P8Twice@@EAAXXZP8Base@@EAAXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@P8Twice@@EAAXXZP8Base@@EAAXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@PEQTwice@@HPEQBase@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@PEQTwice@@HPEQBase@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@PEAUBase@@PEAUPublic@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@PEAUBase@@PEAUPublic@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@PEAUBase@@PEAUPrivate@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@PEAUBase@@PEAUPrivate@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@PEAUBase@@PEAUVirtual@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  ret i32 %t27
}

$"??$asked@PEAUBase@@PEAUVirtual@@@@YAHXZ" = comdat any

