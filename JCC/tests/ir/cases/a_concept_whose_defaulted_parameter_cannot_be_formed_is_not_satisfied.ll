target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$which@UX@@@@YAHXZ"()
  %t1 = call i32 @"??$which@UY@@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$same@UX@@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$same@UY@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$which@UX@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$which@UX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@UY@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$which@UY@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$same@UX@@@@YAHXZ"() comdat {
L0:
  ret i32 10
}

$"??$same@UX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$same@UY@@@@YAHXZ"() comdat {
L0:
  ret i32 20
}

$"??$same@UY@@@@YAHXZ" = comdat any

