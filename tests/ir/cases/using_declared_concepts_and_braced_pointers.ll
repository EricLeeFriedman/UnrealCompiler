target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca i32, align 4
  %t0 = call i32 @"??$count_small@D@@YAHXZ"()
  %t1 = call i32 @"??$count_small@N@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr %v23, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 4, %L1 ], [ 0, %L2 ]
  %t5 = load i32, ptr %v23, align 4
  %t6 = or i32 %t5, %t4
  store i32 %t6, ptr %v23, align 4
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 8, %L4 ], [ 0, %L5 ]
  %t8 = load i32, ptr %v23, align 4
  %t9 = or i32 %t8, %t7
  store i32 %t9, ptr %v23, align 4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t10 = phi i32 [ 16, %L7 ], [ 0, %L8 ]
  %t11 = load i32, ptr %v23, align 4
  %t12 = or i32 %t11, %t10
  store i32 %t12, ptr %v23, align 4
  %t13 = load i32, ptr %v23, align 4
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$count_small@D@@YAHXZ"() comdat {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L1, label %L2
L1:
  ret i32 0
L2:
  ret i32 1
}

$"??$count_small@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$count_small@N@@YAHXZ"() comdat {
L0:
  %t0 = xor i1 false, true
  br i1 %t0, label %L1, label %L2
L1:
  ret i32 0
L2:
  ret i32 1
}

$"??$count_small@N@@YAHXZ" = comdat any

