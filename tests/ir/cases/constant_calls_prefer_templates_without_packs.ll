target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$value@$08@@YAHXZ"()
  %t1 = call i32 @"??$value@$06@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$value@$09@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = trunc i64 8 to i32
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$value@$08@@YAHXZ"() comdat {
L0:
  ret i32 9
}

$"??$value@$08@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$value@$06@@YAHXZ"() comdat {
L0:
  ret i32 7
}

$"??$value@$06@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$value@$09@@YAHXZ"() comdat {
L0:
  ret i32 10
}

$"??$value@$09@@YAHXZ" = comdat any

