target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  store i32 0, ptr %v50, align 4
  store i32 0, ptr %v51, align 4
  %t0 = call i32 @"??$f@H@@YAHAEBH@Z"(ptr %v50)
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"??$g@HH@@YAHAEBH@Z"(ptr %v50)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$h@HH@@YAHAEBH@Z"(ptr %v50)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$f@H@@YAHAEAH@Z"(ptr %v51)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$g@HH@@YAHAEAH@Z"(ptr %v51)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$k@HH@@YAHHAEBH0@Z"(i32 1, ptr %v50, ptr %v50)
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  ret i32 2
}

$"??$f@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@HH@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  ret i32 2
}

$"??$g@HH@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@HH@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 2
}

$"??$h@HH@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  ret i32 1
}

$"??$f@H@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@HH@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  ret i32 1
}

$"??$g@HH@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@HH@@YAHHAEBH0@Z"(i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v45 = alloca i32, align 4
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store i32 %a0, ptr %v45, align 4
  store ptr %a1, ptr %v53, align 8
  store ptr %a2, ptr %v54, align 8
  ret i32 2
}

$"??$k@HH@@YAHHAEBH0@Z" = comdat any

