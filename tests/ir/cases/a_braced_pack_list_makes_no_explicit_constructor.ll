target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$implicit_from@UE5@@PEAMH@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"??$implicit_from@UE7@@PEAMH@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$implicit_from@UE8@@PEAMD@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$implicit_from@UOk@@PEAMH@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$implicit_from@UE8@@PEAMH@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$implicit_from@UE7@@PEAMJ@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$implicit_from@UE5@@PEAMH@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$implicit_from@UE5@@PEAMH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$implicit_from@UE7@@PEAMH@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$implicit_from@UE7@@PEAMH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$implicit_from@UE8@@PEAMD@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$implicit_from@UE8@@PEAMD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$implicit_from@UOk@@PEAMH@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$implicit_from@UOk@@PEAMH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$implicit_from@UE8@@PEAMH@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$implicit_from@UE8@@PEAMH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$implicit_from@UE7@@PEAMJ@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$implicit_from@UE7@@PEAMJ@@YAHXZ" = comdat any

