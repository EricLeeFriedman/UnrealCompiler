target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?id@?$S@D@@2HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"?id@?$S@H@@2HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?id@?$S@H@@2HA" = comdat any

@"?id@?$S@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

@"?id@?$S@D@@2HA" = external dllimport global i32, align 4

