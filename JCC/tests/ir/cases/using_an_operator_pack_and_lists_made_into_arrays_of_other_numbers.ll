target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %t0 = call i32 @"??$of@_S@?$which@DUwrapped@@@@SAHXZ"()
  store i32 %t0, ptr %v65, align 4
  %t1 = call i32 @"??$of@_S@?$which@HUwrapped@@@@SAHXZ"()
  store i32 %t1, ptr %v66, align 4
  %t2 = call i32 @"??$of@_S@?$which@Uwrapped@@D@@SAHXZ"()
  store i32 %t2, ptr %v67, align 4
  %t3 = call i32 @"??$of@_S@?$which@DD@@SAHXZ"()
  store i32 %t3, ptr %v68, align 4
  %t4 = load i32, ptr %v65, align 4
  %t5 = add nsw i32 %t4, 1
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v66, align 4
  %t8 = add nsw i32 %t7, 1
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v67, align 4
  %t12 = add nsw i32 %t11, 1
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr %v68, align 4
  %t15 = add nsw i32 %t14, 1
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$of@_S@?$which@DUwrapped@@@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$of@_S@?$which@DUwrapped@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@_S@?$which@HUwrapped@@@@SAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$of@_S@?$which@HUwrapped@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@_S@?$which@Uwrapped@@D@@SAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$of@_S@?$which@Uwrapped@@D@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@_S@?$which@DD@@SAHXZ"() comdat {
L0:
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$of@_S@?$which@DD@@SAHXZ" = comdat any

