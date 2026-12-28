target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = trunc i64 28 to i32
  %t1 = trunc i64 8 to i32
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = trunc i64 1 to i32
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = trunc i64 8 to i32
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 400000, %L1 ], [ 0, %L2 ]
  %t11 = add nsw i32 %t9, %t10
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t12 = phi i32 [ 800000, %L4 ], [ 0, %L5 ]
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

