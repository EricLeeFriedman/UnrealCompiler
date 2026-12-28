target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@U?$NC@U?$DL@USt@@@@@@@@YAHXZ"()
  %t1 = call i32 @"??$k@U?$NM@U?$DL@USt@@@@USt@@@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$k@U?$NM@U?$DL@UZ@@@@UZ@@@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$k@U?$NM3@U?$DL@USt@@@@USt@@@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$k@U?$NC@U?$DL@USt@@@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$k@U?$NC@U?$DL@USt@@@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$NM@U?$DL@USt@@@@USt@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$k@U?$NM@U?$DL@USt@@@@USt@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$NM@U?$DL@UZ@@@@UZ@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$k@U?$NM@U?$DL@UZ@@@@UZ@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$NM3@U?$DL@USt@@@@USt@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$k@U?$NM3@U?$DL@USt@@@@USt@@@@@@YAHXZ" = comdat any

