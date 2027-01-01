target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@$07@@YAHXZ"()
  %t1 = call i32 @"??$f@$01@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$f@$07@@YAHXZ"() comdat {
L0:
  ret i32 8
}

$"??$f@$07@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$01@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$f@$01@@YAHXZ" = comdat any

