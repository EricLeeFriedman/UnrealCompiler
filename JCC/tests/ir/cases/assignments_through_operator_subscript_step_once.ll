target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$value@$0LFFJ@@@YAHXZ"()
  %t1 = srem i32 %t0, 1000000
  %t2 = call i32 @"??$value@$0OLD@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$value@$0LFFJ@@@YAHXZ"() comdat {
L0:
  ret i32 46425
}

$"??$value@$0LFFJ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$value@$0OLD@@@YAHXZ"() comdat {
L0:
  ret i32 3763
}

$"??$value@$0OLD@@@YAHXZ" = comdat any

