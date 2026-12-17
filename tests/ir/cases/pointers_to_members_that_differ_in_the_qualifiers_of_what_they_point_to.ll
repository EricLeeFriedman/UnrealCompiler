target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  store i32 0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v38, align 4
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v38, align 4
  %t4 = load i32, ptr %v38, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v38, align 4
  store i32 -1, ptr %m0, align 4
  %t6 = call i32 @"??$pick@PERC@@H@@YAHAEBQERC@@H@Z"(ptr %m0)
  %t7 = load i32, ptr %v38, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v38, align 4
  %t9 = load i32, ptr %v38, align 4
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$pick@PERC@@H@@YAHAEBQERC@@H@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 1
}

$"??$pick@PERC@@H@@YAHAEBQERC@@H@Z" = comdat any

