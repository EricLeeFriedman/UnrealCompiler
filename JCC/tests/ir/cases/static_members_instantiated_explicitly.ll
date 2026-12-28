target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?m@?$Y@J@@2HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"?m@?$Y@_N@@2HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?m@?$Y@J@@2HA" = comdat any

@"?m@?$Y@J@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"?m@?$Y@_N@@2HA" = comdat any

@"?m@?$Y@_N@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"?m@?$Y@H@@2HA" = comdat any

@"?m@?$Y@H@@2HA" = weak_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"?u@?$Y@D@@2HA" = comdat any

@"?u@?$Y@D@@2HA" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?arr@?$Y@H@@2PAHA" = comdat any

@"?arr@?$Y@H@@2PAHA" = weak_odr dso_local global [8 x i8] c"\01\00\00\00\02\00\00\00", comdat, align 4

