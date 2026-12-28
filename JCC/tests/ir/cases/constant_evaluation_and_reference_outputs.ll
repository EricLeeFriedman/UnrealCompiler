target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c0@_K@n0@@YAHXZ"()
  %t1 = call i32 @"??$c1@_K@n0@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$c2@_K@n0@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 %t4, 100
  %t6 = call i32 @"??$c0@H@n1@@YAHXZ"()
  %t7 = call i32 @"??$c1@H@n1@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$c2@H@n1@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t5, %t11
  %t13 = call i32 @"??$c1@_K@n2@@YAHXZ"()
  %t14 = call i32 @"??$c2@_K@n2@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"??$c3@_K@n2@@YAHXZ"()
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"??$c4@_K@n2@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  %t20 = add nsw i32 %t12, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??$c0@_K@n0@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c0@_K@n0@@YAHXZ" = comdat any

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

define linkonce_odr dso_local i32 @"??$c0@H@n1@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c0@H@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c1@H@n1@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c1@H@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@H@n1@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c2@H@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c1@_K@n2@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c1@_K@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@_K@n2@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$c2@_K@n2@@YAHXZ" = comdat any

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

define linkonce_odr dso_local i32 @"??$b@$00@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$b@$00@@YAHXZ" = comdat any

