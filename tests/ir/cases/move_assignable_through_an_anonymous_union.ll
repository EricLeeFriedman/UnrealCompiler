target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$pick@USettings@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$pick@U?$Ptr@H@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$pick@USettings@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$pick@USettings@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@U?$Ptr@H@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$pick@U?$Ptr@H@@@@YAHXZ" = comdat any

