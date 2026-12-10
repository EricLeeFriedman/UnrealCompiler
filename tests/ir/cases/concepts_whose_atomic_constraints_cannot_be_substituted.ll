target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$all@ULabel@@UMarker@@@P@@QEAAHXZ"(ptr %v54)
  %t1 = call i32 @"??$one@ULabel@@@P@@QEAAHXZ"(ptr %v54)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t5 = add nsw i32 %t3, %t4
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 10000, %L4 ], [ 0, %L5 ]
  %t7 = add nsw i32 %t5, %t6
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t8 = phi i32 [ 100000, %L7 ], [ 0, %L8 ]
  %t9 = add nsw i32 %t7, %t8
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t10 = phi i32 [ 1000000, %L10 ], [ 0, %L11 ]
  %t11 = add nsw i32 %t9, %t10
  br i1 false, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ 10000000, %L13 ], [ 0, %L14 ]
  %t13 = add nsw i32 %t11, %t12
  br i1 true, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t14 = phi i32 [ 100000000, %L16 ], [ 0, %L17 ]
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$all@ULabel@@UMarker@@@P@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$all@ULabel@@UMarker@@@P@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$one@ULabel@@@P@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$one@ULabel@@@P@@QEAAHXZ" = comdat any

