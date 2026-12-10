target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$trivially@U?$V2@N@@@@YAHXZ"()
  %t1 = call i32 @"??$trivially@UB@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$trivially@UWithInit@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$trivially@UProvided@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$trivially@UDtor@@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$trivially@U?$V2@N@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$trivially@U?$V2@N@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$trivially@UB@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$trivially@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$trivially@UWithInit@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$trivially@UWithInit@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$trivially@UProvided@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$trivially@UProvided@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$trivially@UDtor@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$trivially@UDtor@@@@YAHXZ" = comdat any

