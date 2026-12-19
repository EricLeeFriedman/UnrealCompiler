target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pf@@3P6AXAEAH@ZEA" = dso_local global ptr null, align 8

define dso_local i32 @"?bar@@YAHZZ"(...) {
L0:
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"?bar@@YAHZZ"(i32 42)
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 7, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

