target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$get@$2U?$A@$$V@@H0A@@@@YAHXZ"()
  %t1 = call i32 @"??$get@$2U?$A@$$V@@H0A@@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$get2@$2U?$A@$$V@@H0A@@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$get@$2U?$A@$$V@@H0A@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2U?$A@$$V@@H0A@@@", align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

$"??$get@$2U?$A@$$V@@H0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get2@$2U?$A@$$V@@H0A@@@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$get2@$2U?$A@$$V@@H0A@@@@YAHXZ" = comdat any

$"??__N2U?$A@$$V@@H0A@@@" = comdat any

@"??__N2U?$A@$$V@@H0A@@@" = linkonce_odr dso_local constant [4 x i8] c"\00\00\00\00", comdat, align 4

