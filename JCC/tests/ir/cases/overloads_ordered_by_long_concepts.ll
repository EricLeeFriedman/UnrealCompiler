target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 3, 4
  %t1 = add nsw i32 2, %t0
  %t2 = mul nsw i32 1, 16
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$which@H@@YAHH@Z"(i32 1)
  %t5 = mul nsw i32 %t4, 64
  %t6 = add nsw i32 %t3, %t5
  %t7 = trunc i32 1 to i16
  %t8 = call i32 @"??$which@F@@YAHF@Z"(i16 %t7)
  %t9 = mul nsw i32 %t8, 256
  %t10 = add nsw i32 %t6, %t9
  %t11 = call i32 @"??$named@H@@YAHH@Z"(i32 1)
  %t12 = mul nsw i32 %t11, 1024
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$named@_J@@YAH_J@Z"(i64 1)
  %t15 = mul nsw i32 %t14, 4096
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"??$deepest@H@@YAHH@Z"(i32 1)
  %t18 = mul nsw i32 %t17, 65536
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local i32 @"??$which@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  ret i32 2
}

$"??$which@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$which@F@@YAHF@Z"(i16 %a0) comdat {
L0:
  %v49 = alloca i16, align 2
  store i16 %a0, ptr %v49, align 2
  ret i32 3
}

$"??$which@F@@YAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$named@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  ret i32 2
}

$"??$named@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$named@_J@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v57 = alloca i64, align 8
  store i64 %a0, ptr %v57, align 8
  ret i32 3
}

$"??$named@_J@@YAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deepest@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v123, align 4
  ret i32 1
}

$"??$deepest@H@@YAHH@Z" = comdat any

