target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i64 @"??$given@$0BFO@@@YA_JXZ"()
  %t1 = call i64 @"??$given@$0HHK@@@YA_JXZ"()
  %t2 = sext i32 3 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = add nsw i64 %t0, %t3
  %t5 = call i64 @"??$given@$0HG@@@YA_JXZ"()
  %t6 = sext i32 5 to i64
  %t7 = mul nsw i64 %t5, %t6
  %t8 = add nsw i64 %t4, %t7
  %t9 = call i64 @"??$given@$0LMN@@@YA_JXZ"()
  %t10 = sext i32 7 to i64
  %t11 = mul nsw i64 %t9, %t10
  %t12 = add nsw i64 %t8, %t11
  %t13 = trunc i64 %t12 to i32
  ret i32 %t13
}

define linkonce_odr dso_local i64 @"??$given@$0BFO@@@YA_JXZ"() comdat {
L0:
  ret i64 350
}

$"??$given@$0BFO@@@YA_JXZ" = comdat any

define linkonce_odr dso_local i64 @"??$given@$0HHK@@@YA_JXZ"() comdat {
L0:
  ret i64 1914
}

$"??$given@$0HHK@@@YA_JXZ" = comdat any

define linkonce_odr dso_local i64 @"??$given@$0HG@@@YA_JXZ"() comdat {
L0:
  ret i64 118
}

$"??$given@$0HG@@@YA_JXZ" = comdat any

define linkonce_odr dso_local i64 @"??$given@$0LMN@@@YA_JXZ"() comdat {
L0:
  ret i64 3021
}

$"??$given@$0LMN@@@YA_JXZ" = comdat any

