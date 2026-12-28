target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$first@H@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$first@N@@YAHN@Z"(double 0x3FF8000000000000)
  %t2 = call i32 @"??$second@D@@YAHD@Z"(i8 99)
  %t3 = call i32 @"??$second@H@@YAHH@Z"(i32 1)
  %t4 = call i32 @"??$third@H@@YAHH@Z"(i32 1)
  %t5 = call i32 @"??$third@N@@YAHN@Z"(double 0x3FF8000000000000)
  %t6 = mul nsw i32 10, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = mul nsw i32 10, %t7
  %t9 = add nsw i32 %t3, %t8
  %t10 = mul nsw i32 10, %t9
  %t11 = add nsw i32 %t2, %t10
  %t12 = mul nsw i32 10, %t11
  %t13 = add nsw i32 %t1, %t12
  %t14 = mul nsw i32 10, %t13
  %t15 = add nsw i32 %t0, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$first@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  ret i32 2
}

$"??$first@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$first@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v21 = alloca double, align 8
  store double %a0, ptr %v21, align 8
  ret i32 1
}

$"??$first@N@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$second@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v34 = alloca i8, align 1
  store i8 %a0, ptr %v34, align 1
  ret i32 2
}

$"??$second@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$second@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  ret i32 3
}

$"??$second@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$third@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  ret i32 2
}

$"??$third@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$third@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v42 = alloca double, align 8
  store double %a0, ptr %v42, align 8
  ret i32 1
}

$"??$third@N@@YAHN@Z" = comdat any

