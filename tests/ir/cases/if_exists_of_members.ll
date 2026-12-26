target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@UA@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000000
  %t2 = call i32 @"??$f@UB@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$f@UD@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$f@UA@@@@YAHXZ"() comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v30, align 4
  %t2 = load i32, ptr %v30, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v30, align 4
  %t4 = load i32, ptr %v30, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v30, align 4
  %t6 = load i32, ptr %v30, align 4
  %t7 = or i32 %t6, 8
  store i32 %t7, ptr %v30, align 4
  %t8 = load i32, ptr %v30, align 4
  %t9 = or i32 %t8, 16
  store i32 %t9, ptr %v30, align 4
  %t10 = load i32, ptr %v30, align 4
  %t11 = or i32 %t10, 32
  store i32 %t11, ptr %v30, align 4
  %t12 = load i32, ptr %v30, align 4
  ret i32 %t12
}

$"??$f@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UB@@@@YAHXZ"() comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = or i32 %t0, 64
  store i32 %t1, ptr %v30, align 4
  %t2 = load i32, ptr %v30, align 4
  ret i32 %t2
}

$"??$f@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UD@@@@YAHXZ"() comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v30, align 4
  %t2 = load i32, ptr %v30, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v30, align 4
  %t4 = load i32, ptr %v30, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v30, align 4
  %t6 = load i32, ptr %v30, align 4
  %t7 = or i32 %t6, 8
  store i32 %t7, ptr %v30, align 4
  %t8 = load i32, ptr %v30, align 4
  %t9 = or i32 %t8, 16
  store i32 %t9, ptr %v30, align 4
  %t10 = load i32, ptr %v30, align 4
  %t11 = or i32 %t10, 32
  store i32 %t11, ptr %v30, align 4
  %t12 = load i32, ptr %v30, align 4
  ret i32 %t12
}

$"??$f@UD@@@@YAHXZ" = comdat any

