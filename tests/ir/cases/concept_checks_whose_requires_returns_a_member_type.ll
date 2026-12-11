target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 1, 100
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 0, 1000
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t6, 5000
  ret i32 %t7
}

