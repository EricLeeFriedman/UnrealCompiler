target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca i32, align 4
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
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t3 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v47, align 4
  %t5 = load i32, ptr %v47, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = mul nsw i32 5, 10
  %t8 = add nsw i32 %t6, %t7
  %t9 = add nsw i32 %t8, 2
  ret i32 %t9
}

