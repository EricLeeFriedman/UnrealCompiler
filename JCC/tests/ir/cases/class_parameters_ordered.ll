target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@$2UV@@H00@$2U1@H01@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"??$g@$2UV@@H01@$2U1@H00@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$h@$2UV@@H00@$2U1@H01@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?f@?$S@$2UV@@H00@@@SAHXZ"()
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?f@?$S@$2UV@@H03@@@SAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$g@$2UV@@H00@$2U1@H01@@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$g@$2UV@@H00@$2U1@H01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$2UV@@H01@$2U1@H00@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$g@$2UV@@H01@$2U1@H00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$2UV@@H00@$2U1@H01@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$h@$2UV@@H00@$2U1@H01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$S@$2UV@@H00@@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?f@?$S@$2UV@@H00@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$S@$2UV@@H03@@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?f@?$S@$2UV@@H03@@@SAHXZ" = comdat any

