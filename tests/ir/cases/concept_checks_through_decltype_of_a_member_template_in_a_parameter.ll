target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$models@UCFuzzy@@UFuzzy@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"??$models@UCFuzzy@@UPlain@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$models@UCFoo@@UFuzzy@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$models@UCFoo@@UPlain@@@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$models@UCStat@@UFuzzy@@@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$models@UCStat@@UPlain@@@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  %t16 = sext i32 1000000 to i64
  %t17 = mul i64 2, %t16
  %t18 = sext i32 10000000 to i64
  %t19 = mul i64 1, %t18
  %t20 = add i64 %t17, %t19
  %t21 = trunc i64 %t20 to i32
  %t22 = add nsw i32 %t15, %t21
  ret i32 %t22
}

define linkonce_odr dso_local i32 @"??$models@UCFuzzy@@UFuzzy@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$models@UCFuzzy@@UFuzzy@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$models@UCFuzzy@@UPlain@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$models@UCFuzzy@@UPlain@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$models@UCFoo@@UFuzzy@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$models@UCFoo@@UFuzzy@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$models@UCFoo@@UPlain@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$models@UCFoo@@UPlain@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$models@UCStat@@UFuzzy@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$models@UCStat@@UFuzzy@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$models@UCStat@@UPlain@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$models@UCStat@@UPlain@@@@YAHXZ" = comdat any

