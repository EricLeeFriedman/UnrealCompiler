target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$e6@U?$Ex@$00@@@@YAHXZ"()
  %t1 = call i32 @"??$e6@U?$Ex@$0A@@@@@YAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$e7@U?$Ex@$00@@@@YAHXZ"()
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$e8@US@@@@YAHXZ"()
  %t8 = mul nsw i32 1000, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$e9@US@@@@YAHXZ"()
  %t11 = mul nsw i32 10000, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$e10@US@@@@YAHXZ"()
  %t14 = mul nsw i32 100000, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$e6@U?$Ex@$00@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$e6@U?$Ex@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e6@U?$Ex@$0A@@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$0A@@@YAHXZ"()
  ret i32 %t0
}

$"??$e6@U?$Ex@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e7@U?$Ex@$00@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$e7@U?$Ex@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e8@US@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$e8@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e9@US@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$e9@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e10@US@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$e10@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@$00@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$b@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$b@$0A@@@YAHXZ" = comdat any

