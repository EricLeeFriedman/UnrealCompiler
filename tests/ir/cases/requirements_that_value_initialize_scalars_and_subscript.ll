target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  br i1 true, label %L1, label %L2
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
  %t1 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t2 = add nsw i32 %t0, %t1
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t3 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t4 = add nsw i32 %t2, %t3
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t5 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t6 = add nsw i32 %t4, %t5
  br i1 true, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t7 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t8 = add nsw i32 %t6, %t7
  br i1 true, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t9 = phi i32 [ 32, %L16 ], [ 0, %L17 ]
  %t10 = add nsw i32 %t8, %t9
  br i1 true, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t11 = phi i32 [ 64, %L19 ], [ 0, %L20 ]
  %t12 = add nsw i32 %t10, %t11
  br i1 true, label %L22, label %L23
L22:
  br label %L24
L23:
  br label %L24
L24:
  %t13 = phi i32 [ 128, %L22 ], [ 0, %L23 ]
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"??$pick@PEAN@@YAHXZ"()
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t14, %t16
  %t18 = call i32 @"??$pick@H@@YAHXZ"()
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??$pick@PEAN@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$pick@PEAN@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@H@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$pick@H@@YAHXZ" = comdat any

