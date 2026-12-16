target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca i8, align 1
  %v29 = alloca i16, align 2
  %v30 = alloca i8, align 1
  %v31 = alloca i8, align 1
  %v32 = alloca i32, align 4
  %v33 = alloca i64, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i64, align 8
  %t0 = trunc i32 3 to i8
  store i8 %t0, ptr %v28, align 1
  %t1 = trunc i32 5 to i16
  store i16 %t1, ptr %v29, align 2
  %t2 = sub nsw i32 0, 2
  %t3 = trunc i32 %t2 to i8
  store i8 %t3, ptr %v30, align 1
  %t4 = trunc i32 6 to i8
  store i8 %t4, ptr %v31, align 1
  %t5 = sub nsw i32 0, 7
  store i32 %t5, ptr %v32, align 4
  %t6 = sext i32 11 to i64
  store i64 %t6, ptr %v33, align 8
  store i32 100003, ptr %v34, align 4
  store i32 4000000000, ptr %v35, align 4
  %t7 = load i32, ptr %v34, align 4
  %t8 = load i32, ptr %v34, align 4
  %t9 = load i64, ptr %v33, align 8
  %t10 = call i64 @"??$wide@HH_J@@YA_JHH_J@Z"(i32 %t7, i32 %t8, i64 %t9)
  store i64 %t10, ptr %v36, align 8
  %t11 = load i8, ptr %v28, align 1
  %t12 = load i16, ptr %v29, align 2
  %t13 = load i8, ptr %v30, align 1
  %t14 = call i32 @"??$product@CFC@@YAHCFC@Z"(i8 %t11, i16 %t12, i8 %t13)
  %t15 = load i8, ptr %v28, align 1
  %t16 = load i16, ptr %v29, align 2
  %t17 = call i32 @"??$product@CF@@YAHCF@Z"(i8 %t15, i16 %t16)
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t14, %t18
  %t20 = load i8, ptr %v31, align 1
  %t21 = load i8, ptr %v28, align 1
  %t22 = call i32 @"??$mask@EC@@YAHEC@Z"(i8 %t20, i8 %t21)
  %t23 = mul nsw i32 %t22, 10000
  %t24 = add nsw i32 %t19, %t23
  %t25 = load i32, ptr %v32, align 4
  %t26 = load i8, ptr %v28, align 1
  %t27 = load i64, ptr %v33, align 8
  %t28 = call i32 @"??$product@JC_J@@YAHJC_J@Z"(i32 %t25, i8 %t26, i64 %t27)
  %t29 = mul nsw i32 %t28, 1000000
  %t30 = add nsw i32 %t24, %t29
  %t31 = load i64, ptr %v36, align 8
  %t32 = sext i32 1000 to i64
  %t33 = srem i64 %t31, %t32
  %t34 = trunc i64 %t33 to i32
  %t35 = add nsw i32 %t30, %t34
  %t36 = load i32, ptr %v35, align 4
  %t37 = load i32, ptr %v35, align 4
  %t38 = load i8, ptr %v28, align 1
  %t39 = call i32 @"??$count@IIC@@YAIIIC@Z"(i32 %t36, i32 %t37, i8 %t38)
  %t40 = urem i32 %t39, 1000
  %t41 = add nsw i32 %t35, %t40
  ret i32 %t41
}

define linkonce_odr dso_local i64 @"??$wide@HH_J@@YA_JHH_J@Z"(i32 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i64, align 8
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  store i64 %a2, ptr %v40, align 8
  %t0 = load i32, ptr %v38, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul nsw i64 1, %t1
  %t3 = load i32, ptr %v39, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul nsw i64 %t2, %t4
  %t6 = load i64, ptr %v40, align 8
  %t7 = mul nsw i64 %t5, %t6
  ret i64 %t7
}

$"??$wide@HH_J@@YA_JHH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$product@CFC@@YAHCFC@Z"(i8 %a0, i16 %a1, i8 %a2) comdat {
L0:
  %v38 = alloca i8, align 1
  %v39 = alloca i16, align 2
  %v40 = alloca i8, align 1
  store i8 %a0, ptr %v38, align 1
  store i16 %a1, ptr %v39, align 2
  store i8 %a2, ptr %v40, align 1
  %t0 = load i8, ptr %v38, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = mul nsw i32 1, %t1
  %t3 = load i16, ptr %v39, align 2
  %t4 = sext i16 %t3 to i32
  %t5 = mul nsw i32 %t2, %t4
  %t6 = load i8, ptr %v40, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = mul nsw i32 %t5, %t7
  ret i32 %t8
}

$"??$product@CFC@@YAHCFC@Z" = comdat any

define linkonce_odr dso_local i32 @"??$product@CF@@YAHCF@Z"(i8 %a0, i16 %a1) comdat {
L0:
  %v38 = alloca i8, align 1
  %v39 = alloca i16, align 2
  store i8 %a0, ptr %v38, align 1
  store i16 %a1, ptr %v39, align 2
  %t0 = load i8, ptr %v38, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = mul nsw i32 1, %t1
  %t3 = load i16, ptr %v39, align 2
  %t4 = sext i16 %t3 to i32
  %t5 = mul nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$product@CF@@YAHCF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mask@EC@@YAHEC@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v38 = alloca i8, align 1
  %v39 = alloca i8, align 1
  store i8 %a0, ptr %v38, align 1
  store i8 %a1, ptr %v39, align 1
  %t0 = load i8, ptr %v38, align 1
  %t1 = zext i8 %t0 to i32
  %t2 = or i32 0, %t1
  %t3 = load i8, ptr %v39, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = or i32 %t2, %t4
  ret i32 %t5
}

$"??$mask@EC@@YAHEC@Z" = comdat any

define linkonce_odr dso_local i32 @"??$product@JC_J@@YAHJC_J@Z"(i32 %a0, i8 %a1, i64 %a2) comdat {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i8, align 1
  %v40 = alloca i64, align 8
  store i32 %a0, ptr %v38, align 4
  store i8 %a1, ptr %v39, align 1
  store i64 %a2, ptr %v40, align 8
  %t0 = load i32, ptr %v38, align 4
  %t1 = sext i32 1 to i64
  %t2 = sext i32 %t0 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load i8, ptr %v39, align 1
  %t5 = sext i8 %t4 to i64
  %t6 = mul nsw i64 %t3, %t5
  %t7 = load i64, ptr %v40, align 8
  %t8 = mul nsw i64 %t6, %t7
  %t9 = trunc i64 %t8 to i32
  ret i32 %t9
}

$"??$product@JC_J@@YAHJC_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@IIC@@YAIIIC@Z"(i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i8, align 1
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  store i8 %a2, ptr %v40, align 1
  %t0 = load i32, ptr %v38, align 4
  %t1 = add i32 0, %t0
  %t2 = load i32, ptr %v39, align 4
  %t3 = add i32 %t1, %t2
  %t4 = load i8, ptr %v40, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = add i32 %t3, %t5
  ret i32 %t6
}

$"??$count@IIC@@YAIIIC@Z" = comdat any

