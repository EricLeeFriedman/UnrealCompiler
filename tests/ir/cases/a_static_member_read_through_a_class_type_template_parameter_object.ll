target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$Value@$02@@YAHXZ"()
  %t1 = call i32 @"??$Value@$0M@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$Value@$01@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$Value@$01@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$Value@$0FK@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$Value@$02@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$Value@$02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Value@$0M@@@YAHXZ"() comdat {
L0:
  ret i32 12
}

$"??$Value@$0M@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Value@$01@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$Value@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Value@$0FK@@@YAHXZ"() comdat {
L0:
  ret i32 90
}

$"??$Value@$0FK@@@YAHXZ" = comdat any

