target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"?f@@YAQEAHXZ"() {
L0:
  ret ptr @"?g@@3HA"
}

define dso_local ptr @"?h@@YAREAHXZ"() {
L0:
  ret ptr @"?g@@3HA"
}

define dso_local i32 @"?i@@YA?BHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f@@YAQEAHXZ"()
  %t1 = call ptr @"?h@@YAREAHXZ"()
  %t2 = icmp eq ptr %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call i32 @"?i@@YA?BHXZ"()
  %t4 = icmp eq i32 %t3, 1
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t6 = phi i32 [ 0, %L3 ], [ 1, %L4 ]
  ret i32 %t6
}

