target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca i32, align 4
  store i32 0, ptr %v42, align 4
  %t0 = call i32 @"??$pick@$00@@YAHXZ"()
  %t1 = load i32, ptr %v42, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v42, align 4
  %t3 = call i32 @"??$pick@$00@@YAHXZ"()
  %t4 = mul nsw i32 10, %t3
  %t5 = load i32, ptr %v42, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v42, align 4
  %t7 = load i32, ptr %v42, align 4
  %t8 = add nsw i32 %t7, 100
  store i32 %t8, ptr %v42, align 4
  %t9 = load i32, ptr %v42, align 4
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$pick@$00@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$pick@$00@@YAHXZ" = comdat any

