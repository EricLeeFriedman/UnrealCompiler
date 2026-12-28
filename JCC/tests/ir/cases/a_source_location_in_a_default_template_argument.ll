target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$where_line@$0BB@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"??$where_column@$0BI@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$where_names@$0A@$00@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$where_any@$00@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$where_line@$0BB@@@YAHXZ"() comdat {
L0:
  ret i32 17
}

$"??$where_line@$0BB@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$where_column@$0BI@@@YAHXZ"() comdat {
L0:
  ret i32 24
}

$"??$where_column@$0BI@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$where_names@$0A@$00@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 0, 10
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$where_names@$0A@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$where_any@$00@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$where_any@$00@@YAHXZ" = comdat any

