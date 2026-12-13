target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?touched@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?touch@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?touched@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?touched@@3HA", align 4
  %t2 = load i32, ptr @"?touched@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  br label %L1
L1:
  br label %L2
L2:
  %t0 = icmp ne i32 0, 0
  br i1 %t0, label %L1, label %L3
L3:
  %t1 = add nsw i32 0, 5
  %t2 = load i32, ptr @"?touched@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

