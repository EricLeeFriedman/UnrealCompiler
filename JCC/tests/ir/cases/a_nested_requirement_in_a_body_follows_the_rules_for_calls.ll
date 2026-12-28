target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v48 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$a@UM@@@@YAHAEBUM@@@Z"(ptr %v48)
  %t1 = call i32 @"??$b@UM@@@@YAHAEBUM@@@Z"(ptr %v48)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$c@UM@@@@YAHAEBUM@@@Z"(ptr %v48)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$d@UM@@@@YAHAEBUM@@@Z"(ptr %v48)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$e@UM@@@@YAHAEBUM@@@Z"(ptr %v48)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i8, ptr %m0, align 1
  %t14 = call i32 @"??$f@UM@@@@YAHUM@@@Z"(i8 %t13)
  %t15 = mul nsw i32 %t14, 100000
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$a@UM@@@@YAHAEBUM@@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i32 2
}

$"??$a@UM@@@@YAHAEBUM@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b@UM@@@@YAHAEBUM@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 2
}

$"??$b@UM@@@@YAHAEBUM@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@UM@@@@YAHAEBUM@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 2
}

$"??$c@UM@@@@YAHAEBUM@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$d@UM@@@@YAHAEBUM@@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 1
}

$"??$d@UM@@@@YAHAEBUM@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$e@UM@@@@YAHAEBUM@@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 2
}

$"??$e@UM@@@@YAHAEBUM@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UM@@@@YAHUM@@@Z"(i8 %a0) comdat {
L0:
  %v44 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v44, align 1
  ret i32 1
}

$"??$f@UM@@@@YAHUM@@@Z" = comdat any

