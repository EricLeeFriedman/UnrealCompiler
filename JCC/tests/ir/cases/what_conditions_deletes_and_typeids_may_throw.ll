target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 478, 3
  %t1 = add nsw i32 180, %t0
  %t2 = mul nsw i32 89, 5
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 413, 7
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 30, 11
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?conditions_are@@YAHXZ"() {
L0:
  ret i32 180
}

define dso_local i32 @"?results_are@@YAHXZ"() {
L0:
  ret i32 478
}

define dso_local i32 @"?deletes_are@@YAHXZ"() {
L0:
  ret i32 89
}

define dso_local i32 @"?types_are@@YAHXZ"() {
L0:
  ret i32 413
}

define dso_local i32 @"?others_are@@YAHXZ"() {
L0:
  ret i32 30
}

@"?ip@@3PEAHEA" = external dso_local global ptr, align 8

@"?ep@@3PEAUEnds@@EA" = external dso_local global ptr, align 8

@"?op@@3PEAUOwned@@EA" = external dso_local global ptr, align 8

@"?vp@@3PEAUVirtual@@EA" = external dso_local global ptr, align 8

