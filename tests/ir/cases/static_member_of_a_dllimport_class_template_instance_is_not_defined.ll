target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?id@?$np@D@@2Ulocid@@A", align 4
  %t1 = load i32, ptr @"?id@?$np@_W@@2Ulocid@@A", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

@"?id@?$np@D@@2Ulocid@@A" = external dllimport global [4 x i8], align 4

@"?id@?$np@_W@@2Ulocid@@A" = external dllimport global [4 x i8], align 4

