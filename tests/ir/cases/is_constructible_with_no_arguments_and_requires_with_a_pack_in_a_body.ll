target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$has_make@UM@@H@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"??$has_make@UY@@H@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100000
  %t4 = add nsw i32 %t1, %t3
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t6 = add nsw i32 %t4, %t5
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 10, %L4 ], [ 20, %L5 ]
  %t8 = add nsw i32 %t6, %t7
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 100, %L7 ], [ 200, %L8 ]
  %t10 = add nsw i32 %t8, %t9
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t11 = phi i32 [ 1000, %L10 ], [ 2000, %L11 ]
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$has_make@UM@@H@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$has_make@UM@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$has_make@UY@@H@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$has_make@UY@@H@@YAHXZ" = comdat any

