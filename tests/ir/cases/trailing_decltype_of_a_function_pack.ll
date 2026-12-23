target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  store i32 3, ptr %v36, align 4
  %t0 = call i32 @"??$A1@HN@@YAHHN@Z"(i32 1, double 0x4000000000000000)
  store double 0x3FF8000000000000, ptr %m0, align 8
  store i8 99, ptr %m1, align 1
  %t1 = call i32 @"??$A2@HDN@@YAHAEBHAEBDAEBN@Z"(ptr %v36, ptr %m1, ptr %m0)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$A3@HHH@@YAHHHH@Z"(i32 100, i32 1, i32 2)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$A1@HN@@YAHHN@Z"(i32 %a0, double %a1) comdat {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca double, align 8
  store i32 %a0, ptr %v38, align 4
  store double %a1, ptr %v39, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$A1@HN@@YAHHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A2@HDN@@YAHAEBHAEBDAEBN@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  store ptr %a2, ptr %v40, align 8
  %t0 = trunc i64 3 to i32
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

$"??$A2@HDN@@YAHAEBHAEBDAEBN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A3@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v31 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v38, align 4
  store i32 %a2, ptr %v39, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = trunc i64 2 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$A3@HHH@@YAHHHH@Z" = comdat any

