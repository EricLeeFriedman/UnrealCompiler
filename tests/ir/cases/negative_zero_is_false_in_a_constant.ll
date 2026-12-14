target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?z@@3NC" = dso_local global double 0x8000000000000000, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t1 = add nsw i32 2, %t0
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t2 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?D@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = load atomic volatile double, ptr @"?z@@3NC" acquire, align 8
  %t8 = fcmp une double %t7, 0.0
  br i1 %t8, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 10000, %L7 ], [ 0, %L8 ]
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?D@@YAHXZ"() comdat {
L0:
  %t0 = fneg float 0x0000000000000000
  %t1 = fcmp une float %t0, 0.0
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
}

$"?D@@YAHXZ" = comdat any

