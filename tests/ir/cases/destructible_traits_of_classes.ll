target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$score@UPlain@@@@YAHXZ"()
  %t1 = call i32 @"??$score@UOwned@@@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$score@UGone@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$score@VHidden@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$score@VGuarded@@@@YAHXZ"()
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$score@UFromGuarded@@@@YAHXZ"()
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$score@UHoldsHidden@@@@YAHXZ"()
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$score@UHolder@@@@YAHXZ"()
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$score@UPlain@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$score@UPlain@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$score@UOwned@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$score@UOwned@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$score@UGone@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$score@UGone@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$score@VHidden@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$score@VHidden@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$score@VGuarded@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$score@VGuarded@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$score@UFromGuarded@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$score@UFromGuarded@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$score@UHoldsHidden@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$score@UHoldsHidden@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$score@UHolder@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$score@UHolder@@@@YAHXZ" = comdat any

