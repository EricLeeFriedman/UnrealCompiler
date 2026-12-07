target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?GCounter@@3HA" = dso_local global i32 5, align 4

@"?GInner@N@@3HA" = dso_local global i32 7, align 4

define dso_local i32 @"?f@N@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?GInner@N@@3HA", align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?GCounter@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?GCounter@@3HA", align 4
  %t2 = load i32, ptr @"?GCounter@@3HA", align 4
  %t3 = call i32 @"?f@N@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

