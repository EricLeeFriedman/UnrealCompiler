target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c_member@$$BY02H@@YAHXZ"()
  %t1 = call i32 @"??$c_member@AEAY02$$CBH@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$c_member@PEQc_b@@H@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$c_add_one@PEQc_b@@H@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$c_add_one@$$BY02H@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$c_add_self@$$BY02H@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$c_add_self@PEAH@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 1000000
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$c_add_self@H@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 10000000
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$c_member@$$BY02H@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$c_member@$$BY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_member@AEAY02$$CBH@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$c_member@AEAY02$$CBH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_member@PEQc_b@@H@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$c_member@PEQc_b@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_add_one@PEQc_b@@H@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$c_add_one@PEQc_b@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_add_one@$$BY02H@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c_add_one@$$BY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_add_self@$$BY02H@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$c_add_self@$$BY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_add_self@PEAH@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$c_add_self@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_add_self@H@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c_add_self@H@@YAHXZ" = comdat any

