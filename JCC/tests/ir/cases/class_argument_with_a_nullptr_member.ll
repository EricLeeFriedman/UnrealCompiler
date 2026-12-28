target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?_single_inheritance@@3HA" = dso_local global i32 4, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"??$address@$2UV@@$$T0A@H0A@NBA@@@@YAPEB_PXZ"()
  %t1 = call ptr @"??$address@$2UV@@$$T0A@H0A@NBA@@@@YAPEB_PXZ"()
  %t2 = icmp eq ptr %t0, %t1
  %t3 = call ptr @"??$address@$2UV@@$$T0A@H0CI@NBA@@@@YAPEB_PXZ"()
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = zext i1 %t2 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call ptr @"??$address@$2UV@@$$T0A@H00NBEAAEAAAAAAAAAAAA@@@@YAPEB_PXZ"()
  %t9 = getelementptr inbounds i8, ptr %t8, i64 16
  %t10 = load double, ptr %t9, align 8
  %t11 = fptosi double %t10 to i32
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t7, %t12
  %t14 = load i32, ptr @"?_single_inheritance@@3HA", align 4
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??$address@$2UV@@$$T0A@H0A@NBA@@@@YAPEB_PXZ"() comdat {
L0:
  ret ptr @"??__N2UV@@$$T0A@H0A@NBA@@@"
}

$"??$address@$2UV@@$$T0A@H0A@NBA@@@@YAPEB_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$address@$2UV@@$$T0A@H0CI@NBA@@@@YAPEB_PXZ"() comdat {
L0:
  ret ptr @"??__N2UV@@$$T0A@H0CI@NBA@@@"
}

$"??$address@$2UV@@$$T0A@H0CI@NBA@@@@YAPEB_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$address@$2UV@@$$T0A@H00NBEAAEAAAAAAAAAAAA@@@@YAPEB_PXZ"() comdat {
L0:
  ret ptr @"??__N2UV@@$$T0A@H00NBEAAEAAAAAAAAAAAA@@@"
}

$"??$address@$2UV@@$$T0A@H00NBEAAEAAAAAAAAAAAA@@@@YAPEB_PXZ" = comdat any

$"??__N2UV@@$$T0A@H0A@NBA@@@" = comdat any

@"??__N2UV@@$$T0A@H0A@NBA@@@" = linkonce_odr dso_local constant [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 8

$"??__N2UV@@$$T0A@H0CI@NBA@@@" = comdat any

@"??__N2UV@@$$T0A@H0CI@NBA@@@" = linkonce_odr dso_local constant [24 x i8] c"\00\00\00\00\00\00\00\00(\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 8

$"??__N2UV@@$$T0A@H00NBEAAEAAAAAAAAAAAA@@@" = comdat any

@"??__N2UV@@$$T0A@H00NBEAAEAAAAAAAAAAAA@@@" = linkonce_odr dso_local constant [24 x i8] c"\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", comdat, align 8

