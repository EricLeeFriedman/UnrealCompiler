target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?picked@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?seven@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  %t0 = call i32 @"??$call@A6AHXZ@@YAHA6AHXZ@Z"(ptr @"?seven@@YAHXZ")
  store i32 %t0, ptr %v58, align 4
  %t1 = call ptr @"??$Forward@A6AHXZ@@YAA6AHXZA6AHXZ@Z"(ptr @"?seven@@YAHXZ")
  %t2 = call i32 %t1()
  store i32 %t2, ptr %v59, align 4
  call void @"??$Take@$$A6AHXZ@@YAXA6AHXZ@Z"(ptr @"?seven@@YAHXZ")
  call void @"??$Typed@$$A6AHXZ@@YAXA6AHXZ@Z"(ptr @"?seven@@YAHXZ")
  call void @"??$Typed@A6AHXZ@@YAXA6AHXZ@Z"(ptr @"?seven@@YAHXZ")
  %t3 = load i32, ptr %v58, align 4
  %t4 = load i32, ptr %v59, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr @"?picked@@3HA", align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$call@A6AHXZ@@YAHA6AHXZ@Z"(ptr %a0) comdat {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = call ptr @"??$Forward@A6AHXZ@@YAA6AHXZA6AHXZ@Z"(ptr %t0)
  %t2 = call i32 %t1()
  ret i32 %t2
}

$"??$call@A6AHXZ@@YAHA6AHXZ@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@A6AHXZ@@YAA6AHXZA6AHXZ@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load i32, ptr @"?picked@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?picked@@3HA", align 4
  %t2 = load ptr, ptr %v29, align 8
  ret ptr %t2
}

$"??$Forward@A6AHXZ@@YAA6AHXZA6AHXZ@Z" = comdat any

define linkonce_odr dso_local void @"??$Take@$$A6AHXZ@@YAXA6AHXZ@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load i32, ptr @"?picked@@3HA", align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr @"?picked@@3HA", align 4
  ret void
}

$"??$Take@$$A6AHXZ@@YAXA6AHXZ@Z" = comdat any

define linkonce_odr dso_local void @"??$Typed@$$A6AHXZ@@YAXA6AHXZ@Z"(ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load i32, ptr @"?picked@@3HA", align 4
  %t1 = add nsw i32 %t0, 10000
  store i32 %t1, ptr @"?picked@@3HA", align 4
  ret void
}

$"??$Typed@$$A6AHXZ@@YAXA6AHXZ@Z" = comdat any

define linkonce_odr dso_local void @"??$Typed@A6AHXZ@@YAXA6AHXZ@Z"(ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load i32, ptr @"?picked@@3HA", align 4
  %t1 = add nsw i32 %t0, 10000
  store i32 %t1, ptr @"?picked@@3HA", align 4
  ret void
}

$"??$Typed@A6AHXZ@@YAXA6AHXZ@Z" = comdat any

