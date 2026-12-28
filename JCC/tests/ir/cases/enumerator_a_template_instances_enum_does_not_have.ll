target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 61 to i64
  %t1 = call i64 @"?clear@?$Info@$01@@SA_J_J@Z"(i64 %t0)
  %t2 = sext i32 1000 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = sext i32 61 to i64
  %t5 = call i64 @"?keep@?$Info@$01@@SA_J_J@Z"(i64 %t4)
  %t6 = sext i32 10 to i64
  %t7 = mul nsw i64 %t5, %t6
  %t8 = add nsw i64 %t3, %t7
  %t9 = zext i1 false to i32
  %t10 = mul nsw i32 %t9, 2
  %t11 = sext i32 %t10 to i64
  %t12 = add nsw i64 %t8, %t11
  %t13 = zext i1 true to i64
  %t14 = add nsw i64 %t12, %t13
  %t15 = trunc i64 %t14 to i32
  ret i32 %t15
}

define linkonce_odr dso_local i64 @"?clear@?$Info@$01@@SA_J_J@Z"(i64 %a0) comdat {
L0:
  %v48 = alloca i64, align 8
  store i64 %a0, ptr %v48, align 8
  %t0 = load i64, ptr %v48, align 8
  %t1 = xor i64 7, -1
  %t2 = and i64 %t0, %t1
  ret i64 %t2
}

$"?clear@?$Info@$01@@SA_J_J@Z" = comdat any

define linkonce_odr dso_local i64 @"?keep@?$Info@$01@@SA_J_J@Z"(i64 %a0) comdat {
L0:
  %v50 = alloca i64, align 8
  store i64 %a0, ptr %v50, align 8
  %t0 = load i64, ptr %v50, align 8
  %t1 = call i64 @"??$?SW4Marked@?$Info@$01@@X@@YA?AW4Marked@?$Info@$01@@W401@@Z"(i64 7)
  %t2 = and i64 %t0, %t1
  ret i64 %t2
}

$"?keep@?$Info@$01@@SA_J_J@Z" = comdat any

define linkonce_odr dso_local i64 @"??$?SW4Marked@?$Info@$01@@X@@YA?AW4Marked@?$Info@$01@@W401@@Z"(i64 %a0) comdat {
L0:
  %v36 = alloca i64, align 8
  store i64 %a0, ptr %v36, align 8
  %t0 = load i64, ptr %v36, align 8
  ret i64 %t0
}

$"??$?SW4Marked@?$Info@$01@@X@@YA?AW4Marked@?$Info@$01@@W401@@Z" = comdat any

