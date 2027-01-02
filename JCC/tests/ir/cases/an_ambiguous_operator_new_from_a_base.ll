target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$makes@U?$Both@$00@@@@YAHXZ"()
  %t1 = call i32 @"??$makes@U?$One@$00@@@@YAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$makes@UPlain@@@@YAHXZ"()
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca i32, align 4
  store i32 0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v57, align 4
  %t4 = load i32, ptr %v57, align 4
  %t5 = and i32 %t4, 2147483647
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$makes@U?$Both@$00@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$makes@U?$Both@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$makes@U?$One@$00@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = add nsw i32 1, %t0
  ret i32 %t1
L1:
  ret i32 0
}

$"??$makes@U?$One@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$makes@UPlain@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$makes@UPlain@@@@YAHXZ" = comdat any

