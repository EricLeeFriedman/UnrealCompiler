target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$f@H@N@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$f@D@N@@YAHD@Z"(i8 99)
  %t2 = call i32 @"??$h@H@N@@YAHH@Z"(i32 1)
  %t3 = sub nsw i32 %t2, 3
  %t4 = call i32 @"??$h@D@N@@YAHD@Z"(i8 99)
  %t5 = sub nsw i32 %t4, 3
  %t6 = call ptr @"??$?0H@K@@QEAA@H@Z"(ptr %m0, i32 1)
  %t7 = load i32, ptr %m0, align 4
  %t8 = sub nsw i32 %t7, 5
  %t9 = call ptr @"??$?0D@K@@QEAA@D@Z"(ptr %m1, i8 99)
  %t10 = load i32, ptr %m1, align 4
  %t11 = sub nsw i32 %t10, 5
  %t12 = mul nsw i32 2, %t11
  %t13 = add nsw i32 %t8, %t12
  %t14 = mul nsw i32 2, %t13
  %t15 = add nsw i32 %t5, %t14
  %t16 = mul nsw i32 2, %t15
  %t17 = add nsw i32 %t3, %t16
  %t18 = mul nsw i32 7, %t17
  %t19 = add nsw i32 %t1, %t18
  %t20 = mul nsw i32 7, %t19
  %t21 = add nsw i32 %t0, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$f@H@N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 2
}

$"??$f@H@N@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@N@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v23 = alloca i8, align 1
  store i8 %a0, ptr %v23, align 1
  ret i32 1
}

$"??$f@D@N@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  ret i32 4
}

$"??$h@H@N@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@D@N@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v35 = alloca i8, align 1
  store i8 %a0, ptr %v35, align 1
  ret i32 3
}

$"??$h@D@N@@YAHD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@K@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 6, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@K@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0D@K@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v54, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0D@K@@QEAA@D@Z" = comdat any

