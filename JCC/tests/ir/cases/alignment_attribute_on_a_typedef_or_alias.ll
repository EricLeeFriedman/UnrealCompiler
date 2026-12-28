target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 32

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 32
  %t0 = add i64 32, 8
  %t1 = trunc i64 8 to i32
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t0, %t2
  %t4 = call i32 @"??$alias_align@H@@YAHXZ"()
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t3, %t5
  %t7 = ptrtoint ptr %v25 to i64
  %t8 = trunc i64 %t7 to i32
  %t9 = urem i32 %t8, 32
  %t10 = sext i32 %t9 to i64
  %t11 = add i64 %t6, %t10
  %t12 = ptrtoint ptr @"?g@@3HA" to i64
  %t13 = trunc i64 %t12 to i32
  %t14 = urem i32 %t13, 32
  %t15 = sext i32 %t14 to i64
  %t16 = add i64 %t11, %t15
  %t17 = trunc i64 %t16 to i32
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$alias_align@H@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$alias_align@H@@YAHXZ" = comdat any

