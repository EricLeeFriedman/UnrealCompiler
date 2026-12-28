target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c1@_K@n0@@YAHXZ"()
  %t1 = call i32 @"??$c2@_K@n0@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$c3@_K@n0@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$c4@_K@n0@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 100
  %t8 = call i32 @"??$c1@_K@n1@@YAHXZ"()
  %t9 = call i32 @"??$c2@_K@n1@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$c3@_K@n1@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$c4@_K@n1@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"??$c5@_K@n1@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t7, %t17
  %t19 = call i32 @"??$c3@_K@n2@@YAHXZ"()
  %t20 = call i32 @"??$c4@_K@n2@@YAHXZ"()
  %t21 = add nsw i32 %t19, %t20
  %t22 = call i32 @"??$c5@_K@n2@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  %t24 = add nsw i32 %t18, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$c1@_K@n0@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c1@_K@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@_K@n0@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c2@_K@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@_K@n0@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c3@_K@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@_K@n0@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c4@_K@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c1@_K@n1@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c1@_K@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@_K@n1@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c2@_K@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@_K@n1@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c3@_K@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@_K@n1@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c4@_K@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c5@_K@n1@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c5@_K@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@_K@n2@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c3@_K@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@_K@n2@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c4@_K@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c5@_K@n2@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c5@_K@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@$00@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$b@$00@@YAHXZ" = comdat any

