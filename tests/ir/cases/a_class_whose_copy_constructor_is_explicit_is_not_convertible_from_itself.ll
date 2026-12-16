target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca i32, align 4
  %t0 = call i32 @"??$convertible_from_lvalue@UV@@@@YAHXZ"()
  store i32 %t0, ptr %v34, align 4
  %t1 = load i32, ptr %v34, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"??$convertible_from_lvalue@UW@@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v34, align 4
  %t5 = load i32, ptr %v34, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call i32 @"??$convertible_from_lvalue@UPlain@@@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v34, align 4
  %t9 = load i32, ptr %v34, align 4
  %t10 = mul nsw i32 %t9, 10
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t11 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v34, align 4
  %t13 = load i32, ptr %v34, align 4
  %t14 = mul nsw i32 %t13, 10
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t15 = phi i32 [ 1, %L4 ], [ 2, %L5 ]
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v34, align 4
  %t17 = load i32, ptr %v34, align 4
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$convertible_from_lvalue@UV@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$convertible_from_lvalue@UV@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$convertible_from_lvalue@UW@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$convertible_from_lvalue@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$convertible_from_lvalue@UPlain@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$convertible_from_lvalue@UPlain@@@@YAHXZ" = comdat any

