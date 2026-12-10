target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$get@H@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$get@UFString@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$get@US@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$get@PEAUUObject@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$get@H@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
}

$"??$get@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get@UFString@@@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
}

$"??$get@UFString@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get@US@@@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
}

$"??$get@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get@PEAUUObject@@@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
}

$"??$get@PEAUUObject@@@@YAHXZ" = comdat any

