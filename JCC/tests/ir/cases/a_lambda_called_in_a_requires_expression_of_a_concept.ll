target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$is_opt@U?$opt@D@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"??$is_opt@UOther@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$is_opt@H@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t5, 10
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$is_opt@U?$opt@D@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$is_opt@U?$opt@D@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$is_opt@UOther@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$is_opt@UOther@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$is_opt@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$is_opt@H@@YAHXZ" = comdat any

