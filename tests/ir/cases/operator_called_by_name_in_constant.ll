target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?k@@3US@@B" = internal constant [4 x i8] c"\02\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@$03@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000000
  %t2 = call i32 @"??$g@$0MN@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$g@$06@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$g@$09@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"??$h@$2US@@H02@@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$g@$03@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$g@$03@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$0MN@@@YAHXZ"() comdat {
L0:
  ret i32 205
}

$"??$g@$0MN@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$06@@YAHXZ"() comdat {
L0:
  ret i32 7
}

$"??$g@$06@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$09@@YAHXZ"() comdat {
L0:
  ret i32 10
}

$"??$g@$09@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$2US@@H02@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$g@$0BDB@@@YAHXZ"()
  ret i32 %t0
}

$"??$h@$2US@@H02@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$0BDB@@@YAHXZ"() comdat {
L0:
  ret i32 305
}

$"??$g@$0BDB@@@YAHXZ" = comdat any

