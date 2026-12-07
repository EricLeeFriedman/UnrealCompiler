target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v74 = alloca [12 x i8], align 4
  %v75 = alloca ptr, align 8
  %t0 = getelementptr inbounds i8, ptr %v74, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v74, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = trunc i32 5 to i8
  store i8 %t2, ptr %v74, align 1
  store ptr %v74, ptr %v75, align 8
  %t3 = call ptr @"??$get@$0A@HJD@@YAAEAHAEAU?$tuple@HJD@@@Z"(ptr %v74)
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = call ptr @"??$get@$00HJD@@YAAEAJAEAU?$tuple@HJD@@@Z"(ptr %v74)
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v75, align 8
  %t11 = call ptr @"??$get@$01HJD@@YAAEBDAEBU?$tuple@HJD@@@Z"(ptr %t10)
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t12 to i32
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??$get@$0A@HJD@@YAAEAHAEAU?$tuple@HJD@@@Z"(ptr %a0) comdat {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"??$get@$0A@HJD@@YAAEAHAEAU?$tuple@HJD@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00HJD@@YAAEAJAEAU?$tuple@HJD@@@Z"(ptr %a0) comdat {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"??$get@$00HJD@@YAAEAJAEAU?$tuple@HJD@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$01HJD@@YAAEBDAEBU?$tuple@HJD@@@Z"(ptr %a0) comdat {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  ret ptr %t0
}

$"??$get@$01HJD@@YAAEBDAEBU?$tuple@HJD@@@Z" = comdat any

