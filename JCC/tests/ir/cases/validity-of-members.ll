target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?i@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v115 = alloca i32, align 4
  %v116 = alloca [1 x i8], align 1
  %v117 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$ask@UA@@@@YAHXZ"()
  %t1 = call i32 @"??$ask@UB@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 31
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$ask@UC@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 37
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$ask@UE@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 41
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$ask@UF@@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 43
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$ask@UG@@@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 47
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$ask@UH@@@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 53
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$ask@UM@@@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 59
  %t21 = add nsw i32 %t18, %t20
  store i32 %t21, ptr %v115, align 4
  %t22 = load i32, ptr %v115, align 4
  %t23 = mul nsw i32 %t22, 7
  %t24 = add nsw i32 %t23, 1
  %t25 = mul nsw i32 1, 2
  %t26 = add nsw i32 %t24, %t25
  %t27 = mul nsw i32 1, 4
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v115, align 4
  %t29 = load i32, ptr %v115, align 4
  %t30 = mul nsw i32 %t29, 7
  %t31 = add nsw i32 %t30, 1
  %t32 = mul nsw i32 2, 3
  %t33 = add nsw i32 %t31, %t32
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"??$ask@UA@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 0, 2
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 0, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 0, 8
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 0, 16
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$ask@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ask@UB@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 0, 2
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 0, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 0, 8
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 0, 16
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$ask@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ask@UC@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 0, 2
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 0, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 0, 8
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 0, 16
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$ask@UC@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ask@UE@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 1, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 0, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 0, 8
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 1, 16
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$ask@UE@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ask@UF@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 0, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 0, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 0, 8
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 0, 16
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$ask@UF@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ask@UG@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 0, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 1, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 0, 8
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 0, 16
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$ask@UG@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ask@UH@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 0, 2
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 0, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 0, 8
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 0, 16
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$ask@UH@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ask@UM@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 0, 2
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 0, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 0, 8
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 0, 16
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$ask@UM@@@@YAHXZ" = comdat any

