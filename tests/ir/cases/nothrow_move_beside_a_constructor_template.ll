target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@U?$Box@UStr@@@@@@YAHXZ"()
  %t1 = call i32 @"??$k@U?$R@UStr@@@@@@YAHXZ"()
  %t2 = mul nsw i32 16, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$k@U?$R2@UStr@@@@@@YAHXZ"()
  %t5 = mul nsw i32 256, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$k@U?$R3@UStr@@@@@@YAHXZ"()
  %t8 = mul nsw i32 4096, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$k@U?$R@UMo@@@@@@YAHXZ"()
  %t11 = mul nsw i32 65536, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$k@U?$R3@UMo@@@@@@YAHXZ"()
  %t14 = mul nsw i32 1048576, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$k@U?$R@H@@@@YAHXZ"()
  %t17 = mul nsw i32 16777216, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$k@U?$Box@UStr@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$k@U?$Box@UStr@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$R@UStr@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$k@U?$R@UStr@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$R2@UStr@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$k@U?$R2@UStr@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$R3@UStr@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$k@U?$R3@UStr@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$R@UMo@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$k@U?$R@UMo@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$R3@UMo@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$k@U?$R3@UMo@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$R@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$k@U?$R@H@@@@YAHXZ" = comdat any

