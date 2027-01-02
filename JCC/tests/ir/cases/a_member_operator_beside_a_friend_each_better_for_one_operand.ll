target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@UA@@@@YAHXZ"()
  %t1 = call i32 @"??$f@UB@@@@YAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$f@UC@@@@YAHXZ"()
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@UA@@@@YAHXZ"()
  %t1 = call i32 @"??$g@UB@@@@YAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$g@UC@@@@YAHXZ"()
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v54, align 4
  %t4 = load i32, ptr %v54, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v54, align 4
  %t8 = load i32, ptr %v54, align 4
  %t9 = and i32 %t8, 2147483647
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$f@UA@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$f@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UB@@@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$f@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UC@@@@YAHXZ"() comdat {
L0:
  ret i32 6
}

$"??$f@UC@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@UA@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$g@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@UB@@@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$g@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@UC@@@@YAHXZ"() comdat {
L0:
  ret i32 6
}

$"??$g@UC@@@@YAHXZ" = comdat any

@"?i@@3HA" = external dso_local global i32, align 4

@"?ci@@3HB" = external dso_local global i32, align 4

